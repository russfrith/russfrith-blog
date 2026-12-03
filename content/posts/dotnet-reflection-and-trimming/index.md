---
title: "Reflection Works Until You Trim"
description: "What the .NET trimmer can and can't see, how to catch the gaps before production, and which fix to reach for first, starting from an equality bug that throws no exception"
date: 2026-11-30T00:30:00-05:00
draft: true
cover:
  image: pexels-shkrabaanthony-4625620.jpg
  alt: "A modern barbershop interior with a barber trimming a bearded man's hair, reflecting in the mirror."
  caption: "Photo by [Antoni Shkraba](https://www.pexels.com/@shkrabaanthony/) on [Pexels](https://www.pexels.com/photo/customer-and-barber-in-mirror-4625620/)"
ShowToc: true
tags: ["dotnet", "csharp"]
categories: ["programming"]
---

In an ordinary .NET console or web project, trimming is off until you ask for it. People ask for it to get a smaller deployment, either with `PublishTrimmed` or as part of Native AOT, and in doing so they let the publish step delete code that appears to be unused. Reflection is where appearances mislead, because it decides at run time which members it wants. The publish step warns about this, and ignoring the warning can end in an exception.

A silent wrong answer takes a narrower set of circumstances, three at once:

- The app is published trimmed.
- Reflection looks for members that no other reachable code uses.
- Finding nothing is a legal result, so there is nothing to throw.

I built a small example where all three line up. A base class for value equality finds a type's public properties with reflection and compares their values. Under `dotnet run` it behaves. Published trimmed, it reports that a shipping restriction for hazard class 3 banning air freight is equal to one for hazard class 8 banning sea freight. The process runs to completion with that wrong answer.

This post started as a paragraph in [Domain-Driven Design: The Parts We Skip or Get Wrong](/posts/ddd-misunderstood-concepts/), where a version of this class appears with the attribute that protects it. The failure deserved more room than it had there.

<!-- AUTHOR-TODO: how I ran into this in my own code -->

Here is the repro under `dotnet run`:

```text
Reflection sees on ShippingRestriction: HazardClass, BannedModes
Reflection sees on Label: Code
ShippingRestriction("3", "Air") == ShippingRestriction("8", "Sea"): False

PASS  same values are equal
PASS  same values have the same hash code
PASS  different hazard classes are not equal
PASS  different banned modes are not equal
PASS  a HashSet keeps two different values
PASS  a [NotPartOfValue] property is ignored
PASS  different label codes are not equal

CHECKS: 7 passed, 0 failed
exit code: 0
```

And here is the same source after `dotnet publish` with `PublishTrimmed=true`:

```text
Reflection sees on ShippingRestriction: (none)
Reflection sees on Label: (none)
ShippingRestriction("3", "Air") == ShippingRestriction("8", "Sea"): True

PASS  same values are equal
PASS  same values have the same hash code
FAIL  different hazard classes are not equal
FAIL  different banned modes are not equal
FAIL  a HashSet keeps two different values
PASS  a [NotPartOfValue] property is ignored
FAIL  different label codes are not equal

CHECKS: 3 passed, 4 failed
exit code: 1
```

Reflection found no properties, so every instance of a type had the same empty list of things to compare. The checks that expect equality still pass, which means a test suite made mostly of "these two should be equal" assertions would stay green even if it ran against the trimmed binary.

{{< aside >}}
Version-sensitive statements here are as of November 30, 2026. I ran everything on .NET SDK 10.0.404 and again on 11.0.100, targeting linux-x64 inside the official Microsoft SDK containers on one machine. Sizes and outputs are observations from that machine, not benchmarks. The code and captured logs are in the [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/dotnet-reflection-and-trimming).
{{< /aside >}}

## What the trimmer does

A self-contained app ships the .NET runtime and libraries alongside your code, far more than any one app uses. Trimming removes the unused part, and it applies only to self-contained publishing[[1](#references)]. You turn it on in the project file:

```xml
<PropertyGroup>
  <PublishTrimmed>true</PublishTrimmed>
</PropertyGroup>
```

The trimmer does its work at publish time by static analysis. It starts at known entry points such as `Main`, follows the calls, type references and member accesses it can read in the compiled IL, and keeps what it reaches[[2](#references)]. Whatever is left over is a candidate for removal, including types, constructors, methods and properties.

Direct code is easy to follow. If you write `restriction.HazardClass`, there is a call to that getter in the IL, so the getter stays. `GetType().GetProperties()` contains no reference to any particular property. It asks a question at run time about whatever type the object turns out to be, and the trimmer has to answer it at publish time. It can't, so it keeps nothing on that call's behalf.

The trimmer is not blind to all reflection. When the type and the member are both spelled out where it can see them, such as `typeof(MemberPricing).GetMethod("ApplyDiscount")`, it follows that too. The trouble starts when either half comes from somewhere it can't trace: a variable, a parameter, configuration, `GetType()`, or a scan over an assembly.

This limit isn't special to .NET. A study of real Java projects found that static analysis could not ignore reflection in 78% of them[[3](#references)]. GraalVM, which builds native executables for the JVM, says static analysis cannot determine these targets in general and asks you to declare them[[4](#references)].

When the .NET trimmer meets a reflection call it can't satisfy, it is supposed to tell you, with a warning in the `IL2xxx` range. Microsoft's guidance is that a trimmed app should have none, and that an app with warnings needs thorough testing in its trimmed form[[5](#references)].

## Anatomy of the equality bug

These are the relevant parts of the base class and one type that uses it:

```csharp
[AttributeUsage(AttributeTargets.Property)]
public sealed class NotPartOfValueAttribute : Attribute;

public abstract class ValueObject : IEquatable<ValueObject>
{
    private static readonly ConcurrentDictionary<Type, PropertyInfo[]> Cache = new();

    public bool Equals(ValueObject? other) =>
        other is not null
        && other.GetType() == GetType()
        && Components().SequenceEqual(other.Components());

    // Equals(object), GetHashCode, ==, != and Flatten omitted

    private IEnumerable<object?> Components() =>
        Properties().SelectMany(p => Flatten(p.GetValue(this)));

    private PropertyInfo[] Properties()
    {
        if (Cache.TryGetValue(GetType(), out var cached))
            return cached;

        var found = GetType()
            .GetProperties(BindingFlags.Instance | BindingFlags.Public)
            .Where(p => p.GetIndexParameters().Length == 0
                && !p.IsDefined(typeof(NotPartOfValueAttribute)))
            .ToArray();

        return Cache.GetOrAdd(GetType(), found);
    }
}

public sealed class ShippingRestriction : ValueObject
{
    public ShippingRestriction(string hazardClass, params string[] bannedModes)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(hazardClass);
        HazardClass = hazardClass;
        BannedModes = Array.AsReadOnly(
            bannedModes.Distinct().Order(StringComparer.Ordinal).ToArray());
    }

    public string HazardClass { get; }
    public IReadOnlyList<string> BannedModes { get; }

    [NotPartOfValue]
    public bool CanShipByAir => !BannedModes.Contains("Air");
}
```

The checks also use a second type, `Label`, with a `Code` property and a `Note` marked `[NotPartOfValue]`. Here are the results for it and its alternatives, with row IDs I use from here on.

| Row | Configuration | Publish warnings | Equality checks | Published size |
|---|---|---|---|---|
| A | attribute removed, `dotnet run` | n/a | pass (7 of 7) | n/a |
| A2 | attribute removed, self-contained, not trimmed | none | pass (7 of 7) | 78.84 MiB |
| B | attribute removed, trimmed | IL2075 x1 | FAIL (3 of 7 pass) | 22.92 MiB |
| C | B plus an unused path that reads the properties | IL2075 x1 | pass (7 of 7) | 22.92 MiB |
| C2 | B plus an unused path that reads only `HazardClass` | IL2075 x1 | FAIL (5 of 7 pass) | 22.92 MiB |
| D | attribute present, trimmed | none | pass (7 of 7) | 22.92 MiB |
| E0 | attribute removed, Native AOT | IL2075 x1 | FAIL (3 of 7 pass) | 1.95 MiB |
| E | attribute present, Native AOT | none | pass (7 of 7) | 1.99 MiB |
| F | attribute removed, warning suppressed, trimmed | none | FAIL (3 of 7 pass) | 22.92 MiB |
| G | `GetEqualityComponents()`, no reflection, trimmed | none | pass (7 of 7) | 22.87 MiB |
| H0 | plain record, `dotnet run` | n/a | FAIL (4 of 7 pass) | n/a |
| H | plain record, trimmed | none | FAIL (4 of 7 pass) | 22.86 MiB |
| H2 | record with hand-written `Equals`, trimmed | none | pass (7 of 7) | 22.86 MiB |

"Attribute" means the fix I get to below, which the code above doesn't have yet.

### Why row B fails

The publish succeeded and printed the warning below. The compile-time analyzer reports the same problem once.

```text
/work/src/ValueEquality.Reflection/ValueObject.cs(75,9): Trim analysis warning IL2075: ValueObject.Properties(): 'this' argument does not satisfy 'DynamicallyAccessedMemberTypes.PublicProperties' in call to 'System.Type.GetProperties(BindingFlags)'. The return value of method 'System.Object.GetType()' does not have matching annotations. The source value must declare at least the same requirements as those declared on the target location it is assigned to.
```

It reads more easily from the middle outward:

- `ValueObject.Properties()` is the method with the problem.
- The "`this` argument" is the `Type` that `GetProperties` is being called on.
- `GetProperties` requires that type to have its public properties preserved (`PublicProperties`).
- The type came from `object.GetType()`, which makes no such promise.

The trimmer was right to worry. Nothing reachable read `HazardClass` through a normal call, so nothing kept it. `BannedModes` is read by `CanShipByAir`, but nothing calls `CanShipByAir`, so that read doesn't count either. Reflection returned an empty array, `SequenceEqual` compared two empty sequences, and two empty sequences are equal. The hash code fell back to the type alone, which is why the `HashSet` swallowed the second value.

### Row C passes by accident

For row C I added code that reads the properties directly, behind a command-line flag that the repro never passes:

```csharp
if (args.Contains("--audit"))
{
    var restriction = new ShippingRestriction("3", "Air");
    Console.WriteLine($"hazard class: {restriction.HazardClass}");
    Console.WriteLine($"banned modes: {string.Join(", ", restriction.BannedModes)}");
    Console.WriteLine($"label code: {new Label("A-1", "note").Code}");
}
```

All seven checks pass. The code never runs, but the trimmer can't know what arguments you'll pass, so the getters are reachable and survive, and reflection finds them. The warning is still there, unchanged.

Row C2 reduces that block to the `HazardClass` line:

```text
Reflection sees on ShippingRestriction: HazardClass
Reflection sees on Label: (none)
ShippingRestriction("3", "Air") == ShippingRestriction("8", "Sea"): False

PASS  same values are equal
PASS  same values have the same hash code
PASS  different hazard classes are not equal
FAIL  different banned modes are not equal
PASS  a HashSet keeps two different values
PASS  a [NotPartOfValue] property is ignored
FAIL  different label codes are not equal

CHECKS: 5 passed, 2 failed
exit code: 1
```

Now the headline comparison looks correct, while two restrictions that differ only in banned modes are equal. This is the dangerous version. Equality depends on which getters some unrelated code happens to call, so deleting a log statement or an unused report can change it. Adding a debug line can even hide the bug while you hunt for it.

### Why row D works

Row D adds one attribute to the base class:

```csharp
[DynamicallyAccessedMembers(DynamicallyAccessedMemberTypes.PublicProperties)]
public abstract class ValueObject : IEquatable<ValueObject>
```

On a type declaration, `DynamicallyAccessedMembers` tells the trimmer to keep the listed members on that type and every type derived from it, and to treat the result of `GetType()` on them as satisfying that requirement[[6](#references)]. `ShippingRestriction` and `Label` keep their public properties, the warning goes away because the contract is now provable, and `[NotPartOfValue]` still works (reflection reports `HazardClass, BannedModes` and `Code`, leaving out `CanShipByAir` and `Note`). The published size was the same as row B's, 22.92 MiB.

The shape of the reflection call matters as much as the attribute. A common refactoring moves the lookup into a cache factory:

```csharp
private PropertyInfo[] Properties() =>
    Cache.GetOrAdd(GetType(), static (Type type) => type
        .GetProperties(BindingFlags.Instance | BindingFlags.Public)
        .Where(p => p.GetIndexParameters().Length == 0
            && !p.IsDefined(typeof(NotPartOfValueAttribute)))
        .ToArray());
```

| Row | Reflection call | Class attribute | Publish warnings | Equality checks |
|---|---|---|---|---|
| V1 | `GetType().GetProperties()` | no | IL2075 x1 | FAIL (3 of 7 pass) |
| V2 | `GetType().GetProperties()` | yes | none | pass (7 of 7) |
| V3 | factory lambda | no | IL2070 x1 | FAIL (3 of 7 pass) |
| V4 | factory lambda | yes | IL2070 x1 | pass (7 of 7) |
| V5 | factory, lambda parameter annotated too | yes | IL2111 x1 | pass (7 of 7) |
| V6 | direct call that also asks for `NonPublic` | yes | IL2075 x1 | pass (7 of 7) |

IL2075 and IL2070 are the same complaint about different sources. IL2075 means the unannotated `Type` came back from a method (here `GetType()`)[[6](#references)], and IL2070 means it arrived as a parameter. In V4 the class attribute keeps the properties, so the answers are right, but inside the lambda `type` is just some `Type`, and the trimmer can't connect it to your annotated class. Annotating the lambda parameter (V5) trades that warning for IL2111, because the annotated method is now reached through a delegate. Calling `GetProperties` directly on `GetType()`, as the original code does, is the form the trimmer can verify.

V6 passes only because these two types have no non-public properties. The warning asks for `NonPublicProperties`, which my annotation doesn't cover, and a type that did have such a property would have no guarantee of keeping it.

## What the trimmer can and can't see

I published one small program per pattern, each compiled alone so that one couldn't keep another's types alive. All of them work under `dotnet run`. "Silently wrong" means the app finished without an exception and produced the wrong result.

| Row | Pattern | Trim warnings | Trimmed app | Native AOT warnings | Native AOT app |
|---|---|---|---|---|---|
| P1 | `Type.GetType("literal")` | none | works | none | works |
| P2a | `Type.GetType(configured)`, missing type is an error | IL2057 x1 | throws | IL2057 x1 | throws |
| P2b | same, falls back to a default | IL2057 x1 | silently wrong | IL2057 x1 | silently wrong |
| P2c | P2a plus `DynamicDependency` | IL2057 x1 | works | IL2057 x1 | works |
| P3 | `Activator.CreateInstance(typeParameter)` | IL2067 x1 | throws | IL2067 x1 | throws |
| P4a | `typeof(T).GetMethod("literal")` | none | works | none | works |
| P4b | `obj.GetType().GetMethod("literal")` | IL2075 x1 | silently wrong | IL2075 x1 | silently wrong |
| P5a | `MakeGenericType`, run-time argument | none | works | IL3050 x1 | throws |
| P5b | `MakeGenericMethod`, run-time argument | none | works | IL3050 x1 | throws |
| P6 | `Assembly.GetTypes()` scan | IL2026 x1, IL2067 x1 | silently wrong | IL2026 x1, IL2067 x1 | throws |
| P7a | `System.Text.Json` defaults | IL2026 x1 | throws | IL2026 x1, IL3050 x1 | throws |
| P7b | same, reflection switched back on | IL2026 x1 | silently wrong | IL2026 x1, IL3050 x1 | silently wrong |
| P7c | source-generated `JsonSerializerContext` | none | works | none | works |

### Looking up types by string

P1 works with no warning. A literal passed to `Type.GetType` is something the trimmer can resolve, even though no other code mentions the class. Move the same string into configuration (P2a) and you get IL2057, and the class is gone:

```text
TypeLoadException: Could not resolve type 'Patterns.CsvFormatter' in assembly 'Patterns, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null'.
```

That's the good outcome. P2b has the same lookup and the same warning, but treats a `null` result as "use the plain formatter". It prints `formatted: a b` where it should print `formatted: a,b`. Your null handling decides whether this bug is loud.

### Keeping a type is not keeping its constructor

P3 passes `typeof(SalesReport)` to a helper that calls `Activator.CreateInstance`. The `typeof` is right there in the source, but the helper's parameter is unannotated, so the requirement for a constructor never reaches it:

```text
MissingMethodException: Cannot dynamically create an instance of type 'Patterns.SalesReport'. Reason: No parameterless constructor defined.
```

P4a and P4b differ only in where the `Type` comes from. With `typeof(MemberPricing)` the method survives. With `pricing.GetType()` it is removed, `GetMethod` returns `null`, and the `?.Invoke(...) ?? 100` fallback charges full price (`price: 100`, expected 90). Optional hooks discovered by reflection fail this way by design, because "not found" is a normal answer.

### Generics built at run time

P5a and P5b produced no trim warnings and ran correctly when trimmed. The trimmed app still has a JIT compiler to produce the code for `Handler<Payment>` when asked. Native AOT doesn't, and both throw.

### Assembly scanning

P6 is the usual plugin or dependency injection registration loop, looking for every implementation of `IExporter`. One of the three is also constructed directly somewhere, as a default:

```text
default exporter: csv
found 1 of 3 exporters: csv
FAIL  silently wrong
```

The scan can't report what isn't there, so startup succeeds with a shorter list. The publish does warn, with IL2026 on `Assembly.GetTypes()` (the method is marked as incompatible with trimming) and IL2067 on the `CreateInstance` call.

### JSON serialization

By default, `System.Text.Json` learns about your types through reflection. When `PublishTrimmed` is on and you haven't said otherwise, `JsonSerializerIsReflectionEnabledByDefault` is false and the reflection path is disabled[[7](#references)]. P7a therefore fails loudly:

```text
JsonSerializer.IsReflectionEnabledByDefault: False
InvalidOperationException: Reflection-based serialization has been disabled for this application. Either use the source generator APIs or explicitly configure the 'JsonSerializerOptions.TypeInfoResolver' property.
```

The tempting response is to set the property back to true, and P7b shows what that buys:

```text
JsonSerializer.IsReflectionEnabledByDefault: True
json: {}
```

The object had an `Id` of 7 and a `Customer` of Ada. Nothing in the program read those getters directly, so the serializer found nothing to write. The default exception is protecting you from this.

<!-- AUTHOR-TODO: what surprised me -->

## Finding it early

### Where warnings show up

I ran the same unannotated code through several commands:

| Row | What ran | Exit code | IL warnings | IL errors |
|---|---|---|---|---|
| S1 | `dotnet build` | 0 | none | none |
| S2 | build, `EnableTrimAnalyzer=true` | 0 | IL2075 x1 | none |
| S3 | build, `PublishTrimmed=true` | 0 | IL2075 x1 | none |
| S4 | library build | 0 | none | none |
| S5 | library build, `IsTrimmable=true` | 0 | IL2075 x1 | none |
| S6 | build, analyzer on, `WarningsAsErrors=IL2075` | 1 | none | IL2075 x1 |
| S7 | publish trimmed, `TreatWarningsAsErrors=true` | 1 | none | IL2075 x1 |
| S8 | publish trimmed, analyzer off, `WarningsAsErrors=IL2075` | 1 | none | IL2075 x1 |

A plain build says nothing, and analysis comes in two layers. `EnableTrimAnalyzer` turns on a Roslyn analyzer that reports a subset of trim warnings while you compile, and `PublishTrimmed` enables it as well[[1](#references)]. The publish step runs the trimmer's own analysis over the whole app. A clean build is a useful early signal, and a clean publish is the one that counts.

Put `PublishTrimmed` in the project file and not only on the publish command line. The documentation recommends this so that analysis and the related feature switches apply to ordinary builds too[[1](#references)]. It also changes `dotnet run`. With `PublishTrimmed=true` on the build, the P7a program throws the same `InvalidOperationException` without being published, which is a welcome early failure.

For packages, `TrimmerSingleWarn` defaults to collapsing a dependency's problems into one warning per assembly. Set it to `false` to see them individually[[1](#references)].

### Make them errors

`TreatWarningsAsErrors` covers both layers (S7), and a project that already uses it will fail its first trimmed publish on any trim warning. To be more selective, list codes in `WarningsAsErrors`, which both the analyzer (S6) and the trimmer (S8) honored. For example:

```bash
dotnet build -p:EnableTrimAnalyzer=true -p:WarningsAsErrors=IL2075
dotnet publish -c Release -r linux-x64 -p:PublishTrimmed=true -p:TreatWarningsAsErrors=true
```

Marius Bughiu's guide to trim-safe code argues for treating each of these as a real defect rather than analyzer noise[[2](#references)]. Start with the codes in the matrix above (IL2026, IL2057, IL2067, IL2070, IL2075) and add IL3050 if you target Native AOT.

### Libraries

A library isn't trimmed on its own. Trimming happens later, when someone publishes an app that references it, so a consumer may be the first to learn that your code has a problem. A plain library build says nothing, even with the equality class in it (S4).

Two properties bring the warnings forward to your own build, and they make different statements[[8](#references)]:

- `EnableTrimAnalyzer` turns on the analyzer and promises nothing. Use it while you work through the list.
- `IsTrimmable` turns on the warnings (S5) and also marks the assembly as safe to trim. A consuming app may then remove its unused members, even under `TrimMode=partial`. Set it when you intend to stand behind that, with zero warnings.

Fix each warning with an annotation where you can. Where the code can't be made safe, mark it `RequiresUnreferencedCode`, so callers get a warning in their own builds that says why[[5](#references)].

A clean library build still isn't proof, because the analysis has limited information about the insides of your dependencies. For the full picture, create a console app that exists only to publish the library trimmed[[8](#references)]:

```xml
<PropertyGroup>
  <OutputType>Exe</OutputType>
  <TargetFramework>net10.0</TargetFramework>
  <PublishTrimmed>true</PublishTrimmed>
</PropertyGroup>
<ItemGroup>
  <ProjectReference Include="../MyLibrary/MyLibrary.csproj" />
  <TrimmerRootAssembly Include="MyLibrary" />
</ItemGroup>
```

The last item is the important one. Without `TrimmerRootAssembly`, the trimmer analyzes only what the test app calls, which for an empty `Main` is nothing in your library. With it, every part of the library is analyzed. Publish the app with `dotnet publish -c Release -r <RID>` and read the warnings.

### Test the published binary

Row A is the "works on my machine" row, and more untrimmed test coverage would never have found row B. Publish the way you deploy, run that output, and assert on results, including the negative ones such as "these two values are not equal" and "all three plugins registered". The repro does this with console programs that print PASS or FAIL and exit non-zero. AWS likewise tells Lambda developers that Native AOT calls for extra testing of the deployed function[[9](#references)].

### Don't let TrimMode hide it

The default `TrimMode` is `full`, which trims every assembly, including yours.

| Row | Setting (attribute removed, trimmed) | Publish warnings | Equality checks | App DLL, compiled | App DLL, published |
|---|---|---|---|---|---|
| T1 | not set | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes |
| T2 | `full` | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes |
| T3 | `partial` | IL2075 x1 | pass (7 of 7) | 15360 bytes | 15360 bytes |
| T4 | `partial`, app has `IsTrimmable=true` | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes |

`partial` trims only the assemblies that opted in, so the bug vanishes in T3 and returns in T4. The warning appeared in all four. If you find `TrimMode=partial` in a project, find out which warnings it is sitting on.

## Fixes, in order of preference

The first two follow Microsoft's order[[5](#references)]. After that the order is mine. Microsoft puts `RequiresUnreferencedCode` ahead of suppression.

### 1. Remove the reflection

Code that names its members directly needs no explanation to the trimmer. For the base class, that means each type lists its own components (row G):

```csharp
protected abstract IEnumerable<object?> GetEqualityComponents();

// in ShippingRestriction
protected override IEnumerable<object?> GetEqualityComponents()
{
    yield return HazardClass;
    foreach (var mode in BannedModes)
        yield return mode;
}
```

The cost is that a new property has to be added to the list by hand. In exchange, what takes part in equality is visible in the type, and `[NotPartOfValue]` is no longer needed.

A record is the other obvious replacement, with one catch. Row H fails three of seven checks, and row H0 shows it fails the same way under `dotnet run`, so trimming isn't the cause. A record compares a collection member by reference, and it includes every field, `Note` too. Row H2 writes those two decisions out and passes:

```csharp
public bool Equals(ShippingRestriction? other) =>
    other is not null
    && HazardClass == other.HazardClass
    && BannedModes.SequenceEqual(other.BannedModes);
```

Override `GetHashCode` to match.

Serializers lean heavily on reflection, which is why Andrew Lock reaches for a source generator to make YAML deserialization work under Native AOT[[10](#references)]. For `System.Text.Json`, the generator writes the type metadata at compile time[[7](#references)] (P7c):

```csharp
[JsonSerializable(typeof(Order))]
internal sealed partial class OrderJsonContext : JsonSerializerContext;

var json = JsonSerializer.Serialize(order, OrderJsonContext.Default.Order);
```

It printed `json: {"Id":7,"Customer":"Ada"}` with reflection still disabled and no warnings. The same thinking applies to P3 and P6. A generic `Create<T>() where T : new()`, or an explicit list of exporters, does the job with ordinary code.

### 2. Annotate

When the reflection earns its keep and the types are known at compile time, describe the requirement with `DynamicallyAccessedMembers`, as row D does. It can go on a parameter, field, return value, generic parameter or type, and the requirement has to be carried along the whole path from where the `Type` originates to where it's reflected over[[5](#references)].

Ask for exactly what the call uses. `PublicProperties` covers `GetProperties` with `Public` binding flags. Add `NonPublic` and you need `NonPublicProperties` as well (V6). `GetMethod` needs a method flag, and `Activator.CreateInstance` needs a constructor flag. Avoid reaching for `All`, which preserves far more than you need and can drag in new warnings[[5](#references)].

A type-level annotation applies to every derived type, so a widely used base class will keep properties on types that never needed them. That's usually a fair price for a correct answer.

### 3. Root it explicitly

If the trimmer can't infer a dependency but you know exactly what it is, state it with `DynamicDependency` (P2c):

```csharp
[DynamicDependency(DynamicallyAccessedMemberTypes.PublicParameterlessConstructor, typeof(CsvFormatter))]
private static (bool, string) Demo()
```

The app works, but IL2057 remains, because the method can still be handed any other string. The attribute fixed the one type I listed. It also has to be kept in step with configuration by hand, which is why it ranks below annotation.

### 4. Suppress

`UnconditionalSuppressMessage` removes a warning in a way the trimmer sees; `SuppressMessage` and `#pragma warning disable` don't reach it[[5](#references)]. Row F is the bug with this on `Properties()`:

```csharp
[UnconditionalSuppressMessage("Trimming", "IL2075",
    Justification = "Wrong on purpose, to show that a suppression does not keep any members.")]
```

No warnings from either layer, and still 3 of 7. A suppression preserves nothing. It records your claim that the code is safe, and the build believes you from then on, including after someone changes the code underneath it. Use it only when something else guarantees the members exist, such as P2c's attribute. Say so in the justification, back it with a test against the published app, and scope it to the smallest method you can.

### 5. Opt the code out

Sometimes the code is dynamic by nature, such as plugins loaded from disk or types chosen by users. The honest options are these:

- Mark the method `RequiresUnreferencedCode`, which moves the warning to its callers and documents why[[5](#references)]. It doesn't make anything work.
- Keep a whole assembly with `TrimmerRootAssembly`, or use `TrimMode=partial` and leave that assembly unmarked, remembering row T3's leftover warning[[8](#references)].
- Don't assume that rooting the assembly named in a warning settles it. AWS points out that the warned code may be reaching for a second type, which then needs rooting too[[9](#references)].
- Turn `PublishTrimmed` off. Row A2 is correct and self-contained at 78.84 MiB, against 22.92 MiB trimmed. A framework-dependent deployment is also a fine answer if size was never a requirement.

## Native AOT, the stricter sibling

Native AOT compiles your app to native code at publish time, requires trimming, and ships no JIT compiler[[11](#references)]. Add `<PublishAot>true</PublishAot>` and every trimming problem comes along, plus a few more. On Linux it needs a native toolchain. I used the `-aot` SDK images, which include the toolchain.

For the base class, the story didn't change. Row E0 (no attribute) warned IL2075 and failed the same four checks, and row E (attribute) passed all seven with no warnings. The published output was 1.99 MiB, against 22.92 MiB for the trimmed self-contained build of the same code.

The generic patterns are where it differs. P5a ran fine trimmed, then under AOT warned IL3050 and threw:

```text
NotSupportedException: 'Patterns.Handler`1[Patterns.Payment]' is missing native code or metadata. This can happen for code that is not compatible with trimming or AOT. Inspect and fix trimming and AOT related warnings that were generated when the app was published. For more information see https://aka.ms/nativeaot-compatibility
```

P6 also got worse. Trimmed, it found one exporter of three. Under AOT it threw `MissingMethodException` for `CsvExporter`, the class the program constructs directly, because the reflection path couldn't use its constructor. A direct `new` doesn't guarantee that reflection can do the same thing.

The fixes are the ones above, in the same order. Repeating all of this on .NET 11 produced the same warnings and outcomes in every row. Only the sizes changed. Row D, for example, was 19.51 MiB.

## Run it yourself

The only prerequisite is Docker with Compose. No .NET SDK is needed on your machine.

```bash
git clone https://github.com/russfrith/russfrith-blog.git
cd russfrith-blog/companion-code/dotnet-reflection-and-trimming
docker compose run --rm repro
```

It runs both SDK versions, which took about 14 minutes on my machine, and prints the tables. Logs and generated Markdown land in `results/net10/` and `results/net11/`. See the [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/dotnet-reflection-and-trimming) for the layout and the variant switches.

## What to check in your own codebase this week

- Publish one app with `PublishTrimmed=true` on a branch and read every IL warning, even if you have no plan to ship it trimmed yet.
- Search for `GetProperties`, `GetMethod`, `Type.GetType`, `Activator.CreateInstance`, `GetTypes` and `MakeGeneric`. For each hit, write down where the `Type` comes from.
- Look for loops over reflected members that do nothing, successfully, when the list is empty. Make them fail if zero is never a legitimate answer.
- Audit `SuppressMessage`, `UnconditionalSuppressMessage`, `NoWarn` and `TrimMode=partial`. Each trim-related one needs a reason you still believe.
- If you already ship trimmed, add a CI step that runs checks against the published output, and set `IsTrimmable` on the libraries you intend to support.
- Move `System.Text.Json` calls to a source-generated context.

## References

1. [Trimming options](https://learn.microsoft.com/en-us/dotnet/core/deploying/trimming/trimming-options), _Microsoft Learn_.
2. Marius Bughiu. [What is trim-safe code and how do I write it?](https://startdebugging.net/2026/07/what-is-trim-safe-code-and-how-do-i-write-it/), _Start Debugging_, July 9, 2026.
3. Davy Landman, Alexander Serebrenik and Jurgen J. Vinju. [Challenges for static analysis of Java reflection: literature review and empirical study](https://ir.cwi.nl/pub/26661), _International Conference on Software Engineering (ICSE)_, 2017.
4. [Reachability Metadata](https://www.graalvm.org/latest/reference-manual/native-image/metadata/), _GraalVM Native Image documentation_.
5. [Fixing trim warnings](https://learn.microsoft.com/en-us/dotnet/core/deploying/trimming/fixing-warnings), _Microsoft Learn_.
6. [IL2075 warning reference](https://learn.microsoft.com/en-us/dotnet/core/deploying/trimming/trim-warnings/il2075), _Microsoft Learn_.
7. [How to use source generation in System.Text.Json](https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/source-generation), _Microsoft Learn_.
8. [Prepare .NET libraries for trimming](https://learn.microsoft.com/en-us/dotnet/core/deploying/trimming/prepare-libraries-for-trimming), _Microsoft Learn_.
9. [Compile .NET Lambda Event Function code to a native runtime format](https://docs.aws.amazon.com/lambda/latest/dg/dotnet-native-aot.html), _AWS Lambda Developer Guide_.
10. Andrew Lock. [Using the YamlDotNet source generator for Native AOT](https://andrewlock.net/using-the-yamldotnet-source-generator-for-native-aot/), December 10, 2024.
11. [Native AOT deployment](https://learn.microsoft.com/en-us/dotnet/core/deploying/native-aot/), _Microsoft Learn_.

---
title: "Keep Your Enum (Until the Cases Start Carrying Data)"
description: "What the C# 15 compiler does and doesn't check for an enum switch, the sign you've outgrown the enum, and a refactor to a closed hierarchy with a System.Text.Json round trip"
date: 2026-12-06T02:30:00-05:00
draft: true
cover:
  image: Conveyor-Belt-Order-Status.png
  alt: "Conveyer belt with boxes on it showing different order statuses"
  caption: "Image created by author using [ChatGPT](https://chatgpt.com/)"
ShowToc: true
tags: ["csharp", "dotnet", "architecture"]
categories: ["programming"]
---

C# 15 added unions and closed hierarchies, and I wrote about both. This post started with a narrower question, which was whether an enum could be closed too. It can't. `closed` works on a class, but put it on an enum and the build fails, so any integer can still be cast to your `OrderStatus`. That left two follow-ups. How close can build settings get you to a closed enum, and should you replace the enum with one of the new types instead?

This post covers what the compiler checks for an enum switch, what it doesn't, whether a closed hierarchy does any better, and when I'd stop using an enum. In short, a couple of build settings recover the missing-case check for switch expressions, so I wouldn't give up an enum just to get that check. I'd give it up when the cases start needing their own data.

Everything below ran in Docker on the .NET 11.0.100 SDK (runtime 11.0.0), using a pinned `mcr.microsoft.com/dotnet/sdk:11.0.100` image. The code and the raw output are in the [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/keep-your-enum) <!-- TODO: confirm this link resolves after the folder is pushed -->, and every output line I quote comes from its `results/` folder. I only tested what is listed here, and in particular I did not touch a database.

## Where an enum still fits

If the cases are only names, an enum is the right tool and I'd leave it alone. It's one integer, it serializes in one line, it maps to a database column without ceremony, and every .NET developer reads it on sight. A `[Flags]` enum also does something neither a union nor a closed hierarchy does, which is combine several values in one field. `OrderStatus { Pending, Paid, Shipped }` with nothing hanging off it is the textbook fit.

The trouble starts later, and it starts in two places. One is the compiler's checking, which catches more than a bare enum suggests but has gaps. The other is what happens when cases begin to need data, which I'll get to after the compiler results.

## What the compiler tells you about an enum switch

An enum is not a closed set in C#. Any integer can be cast to it, so the compiler tracks two kinds of gap, a named member you left out and a value that has no name. Microsoft Learn documents both diagnostics.[[1](#references)] Here is the baseline I started from.

```csharp
public enum OrderStatus { Pending, Paid, Shipped }

public static string Describe(OrderStatus status) => status switch
{
    OrderStatus.Pending => "Waiting for payment",
    OrderStatus.Paid => "Ready to ship",
    OrderStatus.Shipped => "On the way",
};
```

Every named member is handled and there is no `_` arm. It still builds with a warning:

```
warning CS8524: The switch expression does not handle some values of its input type (it is not exhaustive) involving an unnamed enum value. For example, the pattern '(OrderStatus)3' is not covered.
```

At runtime, `(OrderStatus)42` throws a `SwitchExpressionException` ("Unmatched value was 42."). Remove the `Shipped` arm and the warning changes to CS8509 instead, "For example, the pattern 'OrderStatus.Shipped' is not covered." I expected CS8524 to show up alongside it, but the compiler reported only one diagnostic for that switch.

The usual advice is to add a `_` arm, which silences both. It also silences the check you wanted. With a `_ => throw ...` arm, I built the switch with three members and then with a fourth (`Cancelled`) added to the enum and got zero warnings both times. The new member went to the `_` arm, and the only signal was an `ArgumentOutOfRangeException` at runtime.

### The established technique

The better-known alternative is to leave out the `_` arm and tell the build which of those two diagnostics you care about. Make CS8509 an error and suppress CS8524:

```xml
<PropertyGroup>
  <WarningsAsErrors>$(WarningsAsErrors);CS8509</WarningsAsErrors>
  <NoWarn>$(NoWarn);CS8524</NoWarn>
</PropertyGroup>
```

With those settings the three-member version builds clean. Add `Cancelled` to the enum without touching the switch and the build fails:

```
error CS8509: The switch expression does not handle all possible values of its input type (it is not exhaustive). For example, the pattern 'OrderStatus.Cancelled' is not covered.
```

That is the behavior you want, since a forgotten member now stops the build. This is documented compiler behavior, not a discovery of mine, and I only confirmed it on the .NET 11.0.100 SDK. The same CS8509 error is how the [October post](/posts/the-case-you-forgot-to-handle/) catches a forgotten union case.

The tradeoff is that you've turned off the warning for unnamed values. Learn's example handles them with a discard arm that throws,[[2](#references)] and without one the switch will throw. With those settings:

- `(OrderStatus)42` still throws `SwitchExpressionException` ("Unmatched value was 42.").
- `default(OrderStatus)` returned "Waiting for payment", because `Pending` is the zero member.
- For an enum with no zero member (`Priority { Low = 1, High = 2 }`), `default(Priority)` throws ("Unmatched value was 0.") and `Enum.IsDefined` returns False. Learn says the default of an enum is `(E)0` even when no member has that value.[[3](#references)]

Suppression scope matters here. A project-wide `NoWarn` also applies to the next switch someone writes, including one where an unnamed value would have been worth knowing about. If you want it narrower, an `.editorconfig` rule can limit the severity change to part of the tree. I didn't test that.

### Where the check stops

Four results surprised me or at least stopped me from overstating this technique.

- **Switch statements get nothing.** A `switch` statement missing `Cancelled` built with no diagnostic under default and strict settings, and at runtime `Cancelled` quietly hit "No case matched".
- **Only a recompile sees a new member.** I built a consumer against library v1, then swapped in a v2 DLL with `Cancelled` and did not rebuild. It ran, and `Cancelled` threw `SwitchExpressionException`. Rebuilding the unchanged consumer against v2 gave CS8509 (an error under the strict settings). So the check works for code you rebuild, which is not the same as code that is already deployed.
- **`[Flags]` combinations fall through.** With `None`, `Read`, `Write` and `Execute` all handled, `Read | Write` threw ("Unmatched value was Read, Write."). The default build warned with CS8524 for `(Permissions)3`, and the strict build was clean.
- **A null gap can hide behind CS8524.** For a nullable enum, a switch with no `null` arm reported only CS8524 under default settings. Under the strict settings it reported nothing, and passing `null` threw. When I added an arm that covers the unnamed values, the compiler finally reported the null gap, but as CS8655, a warning that those settings don't escalate.

That last one is easy to miss, so if you suppress CS8524 and also have nullable enums, add the null arm yourself.

## Does a closed hierarchy do any better?

I assumed it would, so I repeated the checks on a union and on a closed hierarchy, adding a `Cancelled` case to each and leaving the handlers written for three cases. The results matched the enum's almost line for line. A switch expression gave the same CS8509, a switch statement gave no diagnostic at all (and a `default` union fell through to "No case matched"), and a consumer run against a v2 DLL without a rebuild threw on `Cancelled`, with CS8509 appearing once I rebuilt it. Next to the enum results, the picture looks like this:

| Check | Enum, with the strict settings | Closed hierarchy or union |
|---|---|---|
| Case missing from a rebuilt switch expression | CS8509, an error | CS8509, an error |
| Case missing from a switch statement | No diagnostic | No diagnostic |
| New library, consumer not rebuilt | Throws | Throws |
| A value nobody declared | `(OrderStatus)42` throws | No undeclared cases to construct |
| Null or default | Null gap on a nullable enum, hidden behind CS8524 | `null` or `default` union, no warning, throws |
| Data that applies to only some cases | Nullable fields, nothing enforced | Only on the case that owns it |

So for the "someone added a case" change, the compiler protects a configured enum and a closed hierarchy about equally. In the October post I compared unions and `closed` with `object` and interface switches, and that comparison still holds. Against an enum with the settings above, the exhaustiveness gain is small.

Each design still has gaps, just different ones. An enum can hold a value nobody declared. A hierarchy can't, but it can be null, and a `default` union has no value at all and gets no warning. The exception text differs too. The enum's says "Unmatched value was Cancelled." The closed hierarchy's shows the whole record, and the union's says only "Unmatched value was Lib.OrderState.", which is the hardest of the three to diagnose from a log.

The last row matters most, and it is the subject of the next few sections. I tested three-case examples with one added case, and I did not try tuple, `when` or property patterns, so treat the table as what I measured and not as a complete map.

## Enums are not closed in C# 15

None of this changes the underlying fact that an enum accepts any value of its underlying type, but there is a proposal for `closed` enums. As of December 6, 2026:

- A proposal exists in the csharplang repository.[[4](#references)] It describes a `closed` modifier, a required member for the value 0, and explicit conversions allowed only from a constant that matches a declared member (so `(Color)10` would be an error).
- Mads Torgersen's C# 16 feature focus post (July 21, 2026) calls closed enums the last of three exhaustiveness features, after unions and closed hierarchies shipped in C# 15.[[5](#references)] Thus, it's a C# 16 focus item.
- The What's new in C# 15 page doesn't mention it.[[6](#references)] I also didn't find it in Roslyn's Language Feature Status page.[[7](#references)]

Treat it as a candidate and not as something to design around, since any enum you write today stays open.

## The sign you've outgrown the enum

The sign I look for is an enum with a few nullable fields beside it that matter only for some values.

```csharp
public enum OrderStatus { Pending, Paid, Shipped, Cancelled }

public sealed record Order(
    string OrderId,
    OrderStatus Status,
    decimal? PaidAmount,
    string? TrackingNumber,
    DateTimeOffset? ShippedAt,
    string? CancelReason);
```

`CancelReason` means something only when the status is `Cancelled`, and `TrackingNumber` only when it's `Shipped`. Nothing enforces that, so I constructed a `Pending` order with a `CancelReason` and a `Shipped` order with no tracking number, and both were accepted. Describing the second one produced "Shipped, tracking " with nothing after the comma. This is the "make illegal states unrepresentable" idea,[[8](#references)][[9](#references)] and the enum-plus-nullables shape is a common way to violate it.

The wire format has the same problem. Reading `{"orderId":"A7","status":42}` with System.Text.Json succeeded under both the default number converter and a `JsonStringEnumConverter`, producing an `OrderStatus` of 42 that the switch then rejected ("Unmatched value was 42."). A string that isn't a member, like `"Refunded"`, was rejected at read time with a `JsonException`.

## The refactor

I changed the example to a closed hierarchy, and I'd pick that over a union here. The states are a family I own, and they all belong to one order. A union is for unrelated types that need a common label, and these aren't unrelated. The [October post](/posts/the-case-you-forgot-to-handle/) covers the difference in more detail.

```csharp
[JsonPolymorphic(InferClosedTypePolymorphism = true)]
public closed record OrderState;

public sealed record Pending : OrderState;
public sealed record Paid(decimal Amount) : OrderState;
public sealed record Shipped(decimal Amount, string TrackingNumber, DateTimeOffset ShippedAt) : OrderState;
public sealed record Cancelled(string Reason) : OrderState;

public sealed record Order(string OrderId, OrderState State);

public static string Describe(Order order) => order.State switch
{
    Pending => "Waiting for payment",
    Paid p => $"Paid {p.Amount}",
    Shipped s => $"Shipped, tracking {s.TrackingNumber}",
    Cancelled c => $"Cancelled: {c.Reason}",
};
```

`CancelReason` now exists only on `Cancelled`. A pending order with a cancel reason can't be written, and the `Shipped` constructor asks for a tracking number, though as the JSON results below show, nothing stops a null from arriving over the wire. The switch needs no `_` arm, and the missing-case diagnostic is CS8509 as before. In the closed-hierarchy experiment, a `Cancelled` subtype added without updating a switch produced CS8509 ("the pattern 'Hier.Cancelled' is not covered"), an error under the strict settings. No CS8524 equivalent appeared for the hierarchy.

### The JSON round trip

I round-tripped all four orders through System.Text.Json for both versions, and every one came back equal (record equality). The only difference is the shape:

```
{"orderId":"A2","status":1,"paidAmount":25,"trackingNumber":null,"shippedAt":null,"cancelReason":null}
{"orderId":"A2","state":{"$type":"Paid","amount":25}}
```

The `$type` property is the discriminator that `InferClosedTypePolymorphism` writes.[[10](#references)] On the way in, an unknown discriminator threw a `JsonException` ("Read unrecognized type discriminator id 'Refunded'"), and a state with no discriminator threw a `NotSupportedException`.

I also expected the refactor to protect the wire format more than it does. Three inputs got through without complaint, and one thing I left untested:

- A `Pending` state with an extra `reason` property was accepted and the property dropped.
- A `Shipped` state with only an `amount` deserialized, with a blank `TrackingNumber` and a `ShippedAt` of January 1, 0001.
- `"state":null` deserialized with a null `State`.
- Untested: the serializer's stricter options (required members, nullable annotation checks). I can't say whether they close those gaps.

The compiler only checks your switches, so you still have to validate incoming JSON.

<!-- AUTHOR-TODO: database persistence. I did not run it. If I cover it, say how the hierarchy maps (table per hierarchy, JSON column, etc.) and show the actual results. -->

### What the refactor costs

- **More types.** One enum became a base record and four subtypes, plus a wrapper.
- **A new wire shape.** Existing JSON and stored rows with a numeric `status` need a migration, and old and new readers stop agreeing. Adding a case to a union or closed hierarchy that is already in production raises the same compatibility question.
- **No free enumeration.** `Enum.GetValues` and a dropdown built from it have no equivalent. You'd write the list yourself.
- **Persistence work.** An enum maps to a column. A hierarchy needs a mapping decision, which I didn't test.
- **Nulls come back.** A reference type can be null where an enum value never was, as the `"state":null` result shows.

## Which one to use

| Your cases | Reach for |
|---|---|
| Only names, stored or sent as one value | enum |
| Combinable options in one field | `[Flags]` enum |
| Names, plus data that applies to only some of them, in a family you own | closed hierarchy |
| Unrelated types that need one common label | union |
| A set that other people must be able to extend | interface or open base class (no exhaustiveness check) |

I wouldn't move just for the switch check, since a configured enum gets you nearly the same one, but I would for the data. If you keep the enum, make CS8509 an error, decide deliberately about CS8524, and remember that the check only covers switch expressions you rebuild. If you outgrow it, I'd move when the second nullable field shows up, not the first. That rule is mine and not a measured result.

## References

1. Microsoft. [Resolve pattern-matching warnings (CS8509, CS8524 and related)](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/compiler-messages/pattern-matching-warnings), _Microsoft Learn_, last updated July 1, 2026.
2. Microsoft. [Switch expression](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/switch-expression), _Microsoft Learn_, last updated October 23, 2026.
3. Microsoft. [Enumeration types](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/enum), _Microsoft Learn_, last updated June 18, 2026.
4. dotnet/csharplang. [Closed Enums](https://github.com/dotnet/csharplang/blob/main/proposals/closed-enums.md), _GitHub_, champion issue [#9011](https://github.com/dotnet/csharplang/issues/9011). The page shows no date; checked December 6, 2026.
5. Mads Torgersen. [Feature focus in the C# 16 cycle](https://github.com/dotnet/csharplang/discussions/10276), _dotnet/csharplang discussions_, July 21, 2026.
6. Microsoft. [What's new in C# 15](https://learn.microsoft.com/en-us/dotnet/csharp/whats-new/csharp-15), _Microsoft Learn_, last updated November 19, 2026.
7. dotnet/roslyn. [Language Feature Status](https://github.com/dotnet/roslyn/blob/main/docs/Language%20Feature%20Status.md), _GitHub_, checked December 6, 2026.
8. Scott Wlaschin. [Designing with types: Making illegal states unrepresentable](https://fsharpforfunandprofit.com/posts/designing-with-types-making-illegal-states-unrepresentable/), _F# for Fun and Profit_, January 14, 2013.
9. Yaron Minsky. [Effective ML Revisited](https://blog.janestreet.com/effective-ml-revisited/), _Jane Street Blog_, March 9, 2011.
10. Microsoft. [How to serialize properties of derived classes with System.Text.Json](https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/polymorphism), _Microsoft Learn_, last updated September 29, 2026.

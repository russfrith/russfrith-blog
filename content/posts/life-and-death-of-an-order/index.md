---
title: "The Life and Death of an Order"
description: "Following one ordinary C# pricing method and the objects it creates through IL, the JIT, the heap and the garbage collector on .NET 8, 9, 10 and 11"
date: 2026-12-15T17:00:12-05:00
draft: false
cover:
  image: eluj-people-3131802_1280.jpg
  alt: "Hand drawing a maze solution on graph paper surrounded by crumpled paper."
  caption: "Image by [Eluj](https://pixabay.com/users/eluj-1927408/?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=3131802) from [Pixabay](https://pixabay.com//?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=3131802)"
ShowToc: true
tags: ["dotnet", "csharp"]
categories: ["programming"]
---

An order comes in with three lines: three widgets, one gadget, two cables. Something has to add up the lines, take 5 percent off orders of $100 or more, add sales tax for the customer's state, and hand back a quote. In most of the code I have written, that is a method nobody looks at twice. It compiles, it passes its tests, and it disappears into the request pipeline.

I wanted to follow that one method, and the objects it creates, from C# to IL, through the JIT, onto (or not onto) the heap, and into the garbage collector, and to see whether that life story differs between .NET 8, 9, 10 and 11. .NET 8 and 9 reached end of support on November 10, 2026,[[1](#references)] so many teams are moving from one of them to 10 or 11 right now, and "what does the runtime actually do with my code" is a fair question to ask before and after.

This is one small, decimal-heavy method on one laptop, so treat it as a case study, not a benchmark of .NET. Every behavior I describe comes from an experiment in the [companion code](#companion-code), and where I am inferring rather than observing, I say so. The short answer is that the story is mostly the same on all four versions, and [near the end](#where-the-versions-differ) I collect the few places where it differs, with how sure I am about each.

## The order

Here is the method the rest of this post follows:

```csharp
public static PriceQuote Price(Order order)
{
    decimal subtotal = 0m;
    foreach (OrderLine line in order.Lines)
    {
        subtotal += line.UnitPrice * line.Quantity;
    }

    decimal discount = subtotal >= 100m ? Math.Round(subtotal * 0.05m, 2) : 0m;
    decimal tax = Math.Round((subtotal - discount) * TaxRate(order.Region), 2);
    return new PriceQuote(subtotal, discount, tax);
}
```

`Order` holds a region and a `List<OrderLine>`, and `PriceQuote` is a small class with three `decimal` properties. `TaxRate` is a `switch` on the region string.

{{< aside >}}
**This is sample code, not how I'd write it for production.** It is shaped to give the runtime something to do: a loop, `decimal` arithmetic, a branch, and one object that has to outlive the call. A production version would use a `Money` value object instead of bare `decimal`s, validate its input, read its rules from configuration, and likely sit behind an interface. I kept it static and self-contained so interface dispatch isn't one more variable. A `Money` type in particular could change what the JIT does with the arithmetic.
{{< /aside >}}

I built the same source with the .NET 11 SDK (11.0.100), with `LangVersion` fixed at 12 so every target compiles the same language, for `net8.0` through `net11.0`. Each build ran on its own runtime: 8.0.34, 9.0.23, 10.0.15 and 11.0.0. Everything ran in one Docker image with all four runtimes installed side by side, because the official runtime images for those four versions sit on three different Linux releases (Debian 12, Ubuntu 24.04 and Ubuntu 26.04), and I did not want the operating system to be a fifth variable.

Here is the whole trip in one picture. Each section below covers one part of it.

![Diagram of the order's life in three stages. First, C# source compiles to IL, which the JIT compiles to quick Tier0 code that counts what runs, then to optimized Tier1 code that uses those counts; ReadyToRun and Native AOT precompile instead, and on-stack replacement can switch a running loop to Tier1. Second, objects live either on the heap, which the garbage collector cleans up, or on the method's stack, which is freed when it returns; the returned PriceQuote is always on the heap, and a helper object moves to the stack on .NET 9 and later with PGO. Third, heap objects start in gen0, move to gen1 and then gen2 if they survive collections, and are freed once nothing uses them. Markers show where .NET 8, 9, 10 and 11 differed: Tier1 code and speed, where the helper lives, and server GC memory and pause time.](order-life-diagram.svg)

## Birth: C# becomes IL

The C# compiler turns `Price` into 171 bytes of IL. I disassembled the library for each target with Microsoft's `ildasm` and compared the results. The method bodies are identical on all four targets. The only differences anywhere in the assembly are the versions of the referenced framework assemblies and the `TargetFramework` attribute. So whatever differs between .NET 8 and .NET 11 from here on is the runtime's doing, not the compiler's.

## Infancy: the first call

IL is not something a CPU can run, so the first time anything calls `Price`, the JIT compiler has to produce machine code for it. You can watch this happen on a release runtime: `DOTNET_JitDisasmSummary=1` lists every method the JIT compiles, and `DOTNET_JitStdOutFile` sends the list to a file.[[2](#references)] Here are the lines for `Price` on .NET 11:

```text
 7: JIT compiled OrderLife.Pricing:Price(OrderLife.Order) [Instrumented Tier0, IL size=171, code size=1049]
43: JIT compiled OrderLife.Pricing:Price(OrderLife.Order) [Instrumented Tier0, IL size=171, code size=1049]
69: JIT compiled OrderLife.Pricing:Price(OrderLife.Order) [Tier1 with Synthesized PGO, IL size=171, code size=2620]
```

Tier0 is the quick, barely optimized first pass. "Instrumented" means the code also counts what happens as it runs (which branches are taken, which types show up) so the JIT can use that profile later. That is dynamic profile-guided optimization (PGO), on by default since .NET 8.[[3](#references)] Tier1 is the optimized version that replaces it once the method has proven it is worth the effort. The "Synthesized PGO" label on the last line comes back later in this story. Every runtime compiled it the same way, instrumented Tier0 and then Tier1. The instrumented Tier0 compile appears twice because `Price` has a loop. With on-stack replacement (OSR, covered in a sidebar below) turned off, or with the loop unrolled by hand, the first compile became plain Tier0.

One detail contradicted the documentation. Microsoft Learn's compilation settings page says quick JIT is not used for methods that contain loops unless you turn it on.[[4](#references)] `Price` has a loop, and it was compiled at Tier0 on all four runtimes. When I set `DOTNET_TC_QuickJitForLoops=0` explicitly, the summary changed to "Tier-0 switched to FullOpts" and the method was never recompiled. So on these versions, quick JIT for loops is on by default.

How long does that first call take? I launched fresh processes 30 times per configuration, alternating the order of runtimes, and timed the first call to `Price` inside the process:

- JIT (the default): a median of 340 to 480 microseconds, depending on the version.
- ReadyToRun, which ships precompiled code inside the assembly: 114 to 153 microseconds.
- Native AOT, which compiles everything to a native executable at publish time: about 1 microsecond.

With tiered compilation turned off (`DOTNET_TieredCompilation=0`), the JIT compiles `Price` once, fully optimized, and the first call took 1.1 to 1.2 milliseconds, roughly three times the default. That is the trade tiering exists to make.

Whole-process startup was much noisier, with a spread of 25 to 50 percent of the median. From launch to the first quote, Native AOT took 12 to 23 milliseconds against 30 to 69 for the JIT, and ReadyToRun was indistinguishable from the JIT. One version difference stood out anyway. With the JIT, .NET 8 took a median of 69 milliseconds against 30 to 37 on 9, 10 and 11, and the interquartile ranges did not overlap. It showed up with ReadyToRun and with tiering off too, but not with Native AOT, and I don't know why. Turning off the framework's own precompiled code with `DOTNET_ReadyToRun=0` made the JIT compile 937 to 1,020 methods instead of 110 to 125, and launch took 1.4 to 1.9 times as long.

## Growing up: Tier1 and the profile

With default settings, `Price` settled into its Tier1 speed about 300 milliseconds into the run on .NET 8 and about 200 to 210 milliseconds on 9, 10 and 11. After that, BenchmarkDotNet gives the steady-state cost:

| Runtime | `Price`, defaults | `Price`, `DOTNET_TieredPGO=0` |
|---|---|---|
| .NET 8 | 55 ns | 83 ns |
| .NET 9 | 55 ns | 83 ns |
| .NET 10 | 73 ns | 79 ns |
| .NET 11 | 74 ns | 79 ns |

Two things stand out. The profile is worth about a third of the method's cost on .NET 8 and 9. And this method is about a third slower on .NET 10 and 11 than on 8 and 9 with default settings, while it is slightly faster on 10 and 11 when PGO is off. Two rounds of BenchmarkDotNet agreed within 2 percent for `Price`. A stripped-down loop with no tax, discount or allocation showed the same pattern in three later rounds that also agreed within 2 percent: about 19 ns on 8 and 9 against 25 to 26 on 10 and 11, and 6 to 10 percent faster on 10 and 11 with PGO off. A separate fresh-process harness showed the default slowdown too (about 79 ns against 63), but not the reversal. With PGO off, 10 and 11 were 6 to 12 percent slower there.

Here is what I observed in the generated code. The differences I could see are inlining decisions, where the JIT copies a called method's body into the caller instead of calling it. On 8 and 9, the Tier1 summary says "with Dynamic PGO", the code calls the runtime's decimal multiply routine (`DecCalc.VarDecMul`) and inlines `TaxRate`. On 10 and 11, it says "with Synthesized PGO", the decimal multiply inside the loop is inlined (two calls to `VarDecMul` remain instead of three), `TaxRate` is a call instead of being inlined, and the code is 1.4 times (.NET 10) to 2.3 times (.NET 11) larger. With PGO off, all four produce similar, smaller code.

What I can't tell you is why. As I read the JIT source, "Synthesized" on .NET 11 mostly means the JIT repaired a profile that inlining left inconsistent, not that the collected counts were thrown away, so the label doesn't explain the slowdown. I didn't establish which of the code differences, if any, is the cause. This is one decimal-heavy method; I would not generalize it to ".NET 10 is slower". I would generalize it to "measure your hot paths", when you upgrade and as a habit. Nothing about this method looked slow when I read it, and two of its behaviors didn't match what the documentation or release notes led me to expect, so neither the code nor the docs would have told me what I measured.

{{< aside >}}
**Growing up in the middle of a call.** A method that is called once and loops a long time would never reach Tier1 if tiering only happened between calls. On-stack replacement (OSR) handles that by switching the running loop to optimized code mid-call.[[5](#references)] I called a method once that priced orders 20 million times, timing each million. On all four runtimes the summary showed `Tier1-OSR`, and the switch happened inside the first million iterations (22 to 34 ns per iteration from then on). With `DOTNET_TC_OnStackReplacement=0`, which isn't on Learn's compilation settings page, the loop stayed in Tier0 for all 20 million iterations at 74 to 107 ns each.
{{< /aside >}}

## Where the order's helpers live

`Price` creates one object on purpose: the `PriceQuote` it returns, 64 bytes on every runtime. A returned object has to outlive the method, so it has to live on the heap.

Real code creates other objects along the way, and some of them never leave the method. If the JIT can prove that, it can put the object on the stack instead, where it costs nothing to collect. To see when that happens, I wrote variations of the subtotal loop that differ in one thing: what happens to a small helper object, a `LineAccumulator` with a `decimal` and an `int`.

```csharp
// Local: created, used and abandoned inside the method
var acc = new LineAccumulator();
foreach (OrderLine line in order.Lines) acc.Add(line);
return acc.Subtotal;

// Returned: the same object handed back to the caller
var acc = new LineAccumulator();
foreach (OrderLine line in order.Lines) acc.Add(line);
return acc;
```

Every variant is marked `[MethodImpl(MethodImplOptions.NoInlining)]`, so "leaves the method" means the same thing on every runtime. I measured bytes per call in fresh processes and with BenchmarkDotNet's memory diagnoser, and they agreed exactly:

- **Local**: 40 B on .NET 8, 0 B on 9, 10 and 11.
- **Local, typed as an interface** (`ILineAccumulator acc = new LineAccumulator()`): the same, 40 B on 8 and 0 B after.
- **Returned** or **stored in a static field**: 40 B everywhere. The object really does escape.
- **A lambda that captures nothing**: 0 B everywhere. The compiler caches the delegate.
- **A lambda that captures a local**: 96 B on 8 and 9, 32 B on 10 and 11.
- **The same capturing lambda passed to LINQ's `Sum`**: 136 B on 8 and 9, 72 B on 10 and 11.
- **`foreach` over the `List<T>` through `IEnumerable<T>`**: 40 B everywhere.

The disassembly agrees with every one of those numbers. Where a variant allocates, the Tier1 code calls the runtime's allocation helper; where it doesn't, the call is gone. On 10 and 11, the capturing lambda's remaining 32 bytes are the closure that holds the captured variable, not the delegate. That matches Microsoft's notes for .NET 10, which describe stack allocation of delegates and say closures are planned for a future release.[[6](#references)]

Two results I did not expect:

- **The stack allocation depends on PGO.** With `DOTNET_TieredPGO=0` or `DOTNET_TieredCompilation=0`, the Local and interface variants allocate 40 B on 9, 10 and 11, just like .NET 8. And at Tier0, before any optimization, every variant that creates an object allocates it on every runtime. So the helper starts life on the heap and moves to the stack only once the method is hot and has a profile.
- **The `foreach` box survives on 10 and 11.** The release notes for .NET 10 and Stephen Toub's .NET 11 post both describe escape analysis for enumerators,[[6](#references)][[7](#references)] and on all four runtimes the Tier1 code does guess that the `IEnumerable<T>` is a `List<T>` and inlines its enumerator. It still allocates the box on the heap, and an array passed as `IEnumerable<T>` did the same. Toub's example iterates a readonly field while mine takes a parameter, which may matter, but I didn't test it.

## Survival: gen0, gen1, gen2

The quote `Price` returns does have to live somewhere, and how long it lives decides how much it costs. .NET's GC is generational. New objects start in generation 0, which is collected most often. Objects that survive a gen0 collection move to generation 1, and objects that survive a gen1 collection move to generation 2.[[8](#references)]

To watch that happen, I priced one quote and kept it in a static field, priced a second and dropped it, then kept pricing orders and checked both after every collection:

```text
after collection #1 (gen1 count=0, gen2 count=0): retainedGen=1 droppedAlive=False ordersPriced=39154
after collection #1537 (gen1 count=1, gen2 count=0): retainedGen=2 droppedAlive=False ordersPriced=60260640
```

That is .NET 11 with workstation GC, and the other runtimes looked the same. The dropped quote was gone after the first gen0 collection. The kept one moved to gen1 at that same collection and then waited, because nothing else in this loop survives, so the GC had no reason to collect gen1 until 970 to 1,537 gen0 collections later. Workstation GC, the default for a standalone app like this one, collects on the thread that triggered the collection. Server GC gives each logical CPU its own heap and a dedicated GC thread, and collects those heaps at the same time.[[9](#references)] Under .NET 8's server GC there was no gen1 collection at all in 500 million orders, so the kept quote never reached gen2 on its own. Calling `GC.Collect` for each generation moved it 0, 1, 2 on every runtime.

## Death, and who cleans up

A single quote dying is cheap. What matters in a service is the steady churn of millions of them. I ran a fixed load of 2,000,000 orders per second on four threads for 30 seconds, building a new `Order` for each request, pricing it, and keeping every tenth quote in a 200,000-slot cache of recent quotes, so a kept quote lives about one second and then becomes old garbage. The container had 8 CPUs and 4 GB. Each configuration ran five times, alternating runtimes, and every run hit its target rate within 0.1 percent.

I read the effective settings from inside each process to confirm which GC was running and whether dynamic adaptation to application sizes (DATAS) was on. DATAS is the server GC mode that adjusts the number of heaps to the application, introduced as opt-in in .NET 8 and on by default since .NET 9.[[10](#references)][[11](#references)]

- **Workstation GC** (the console app default): about 1,590 collections in 30 seconds, 7.7 to 9.7 percent of wall time paused (highest on .NET 8 and lowest on 10, an ordering that held over twelve later rounds with the starting runtime rotated), and a peak working set of 70 to 79 MB on every runtime.
- **Server GC on .NET 8** (no DATAS): about 154 collections, 5 percent paused, and 201 MB.
- **Server GC on 9, 10 and 11** (DATAS on): 85 to 115 MB, and 10.5 to 11.7 percent paused.

The setting, not the version, makes the difference. Turning DATAS off on 9, 10 and 11 put them back at 192 to 207 MB and about 5 percent paused, and turning it on for .NET 8 brought it down to 82 MB. Without the container limits, on all 20 of the VM's processors, the gap was wider: about 390 to 400 MB without DATAS against about 131 MB with it.

So DATAS roughly halves server GC's memory here and roughly doubles its pause time. Neither is free, and which one you care about depends on whether you pay for memory or for latency. One limit of this test is that I couldn't watch DATAS change the number of heaps. The configuration value read 8 throughout every run, so I can only see its effect in the heap and working set numbers.

Toub's .NET 11 post also describes several GC changes: fewer array covariance checks and better write-barrier use on stores, Arm64 sorting work in compacting collections, and dependent handles that are now aged so young collections can skip old ones.[[7](#references)] Our order has no dependent handles and runs on x64, and it didn't notice. Server GC numbers for 10 and 11 overlapped, and so did their workstation pause times once I repeated the runs.

{{< aside >}}
**A specialized case: dependent handles.** `ConditionalWeakTable` attaches data to an object without keeping it alive, and it does that with dependent handles. Following the shape of Toub's benchmark, I filled a table with entries whose keys were already in gen2 and timed an induced gen0 collection. With 1,000,000 entries, it took a median of 10.9 ms on .NET 10 and 172 microseconds on .NET 11, about 63 times faster (8 and 9 were close to 10, and Toub's post shows about 35 times on his machine). With no entries it took 13 to 17 microseconds everywhere. If your app uses `ConditionalWeakTable` heavily, this one is worth measuring. If it doesn't, our order suggests you won't see it.
{{< /aside >}}

## Where the versions differ

Most of the order's life was the same on all four versions. The IL is identical, objects are promoted from gen0 to gen1 to gen2 the same way, and launch times on 9, 10 and 11 were the same within the noise. Here is where I did see differences, grouped by how much weight I'd put on them.

- **Exact and repeatable.** A local helper object is stack-allocated from .NET 9, but only with PGO on. A capturing lambda's delegate is stack-allocated from .NET 10.
- **Outside the noise, but a changed default.** Server GC uses about half the memory and pauses about twice as long on 9 and later, because DATAS is on by default.
- **Outside the noise, but specialized.** Gen0 collections with a million old dependent handles were about 63 times faster on .NET 11.
- **Outside the noise, but unexplained.** `Price` is about a third slower on 10 and 11 with default settings. With PGO off it was slightly faster in BenchmarkDotNet, though not in a fresh-process harness. I don't know why, or whether it is specific to `decimal`.
- **Outside the noise, unexplained, and not about the order's code.** With the JIT, .NET 8 took about twice as long to get from launch to the first quote.
- **Repeated, but modest and unexplained.** Under workstation GC, .NET 8 spent about 10 percent of wall time paused, .NET 9 about 9, and 10 and 11 about 8.
- **Too noisy to rank.** Launch-time differences among .NET 9, 10 and 11, and between the JIT and ReadyToRun within a version.

Read together, settings mattered more than versions here. PGO decided whether the helper lived on the stack and most of `Price`'s speed. DATAS decided the memory and pause trade-off. Tiering, ReadyToRun and Native AOT decided how the first call behaved. The version mostly changed what those settings could do, or which default you got. That is one method on one laptop, but it suggests a better upgrade question. Instead of asking whether .NET 11 is faster, ask which defaults changed and whether your hot path noticed.

## The whole life, side by side

The same numbers in one place. The `Price` row is unexplained, as described above.

| | .NET 8 | .NET 9 | .NET 10 | .NET 11 |
|---|---|---|---|---|
| IL for `Price` | 171 B | identical | identical | identical |
| First call, JIT / ReadyToRun / AOT (median) | 340 / 114 / 1 µs | 373 / 132 / 1 µs | 480 / 153 / 1 µs | 442 / 122 / 1 µs |
| Launch to first quote, JIT (median) | 69 ms | 37 ms | 30 ms | 36 ms |
| Tier1 profile | Dynamic PGO | Dynamic PGO | Synthesized PGO | Synthesized PGO |
| `Price`, steady state | 55 ns | 55 ns | 73 ns | 74 ns |
| Local helper object | 40 B | 0 B | 0 B | 0 B |
| Capturing lambda | 96 B | 96 B | 32 B | 32 B |
| `foreach` via `IEnumerable<T>` | 40 B | 40 B | 40 B | 40 B |
| Server GC working set, DATAS on / off | 82 / 201 MB | 85 / 207 MB | 115 / 192 MB | 85 / 203 MB |
| Gen0 with 1M old dependent handles | 9.0 ms | 9.8 ms | 10.9 ms | 0.17 ms |

DATAS is off by default on .NET 8, so its "on" figure is with `DOTNET_GCDynamicAdaptationMode=1`.

## Limits of this test

- One method, heavy on `decimal`. A method dominated by I/O, strings or spans could tell a different story, especially about the 10/11 slowdown. An integer-cents version of the loop ran in 2 to 3 ns and varied by 9 to 45 percent between rounds, too much to say whether the slowdown is specific to `decimal`.
- One laptop (Intel i7-13700H, Windows 11) running Linux containers under WSL2, so I can't control which physical cores or clock speeds the work got.
- The BenchmarkDotNet figures come from two rounds per runtime (three for the stripped-down loop), most within 2 percent of each other. Two methods were outliers: the LINQ lambda on .NET 8 differed by 6 percent between rounds and the capturing lambda on .NET 11 by 19 percent, so I don't rank their timings. The smaller differences I do report, such as `Price` with PGO off, come from methods whose rounds agreed within 2 percent.
- Startup numbers are noisy (25 to 50 percent spread) even with 30 runs, and include process launch and runtime host startup.
- The warm-up runs lasted one second. In that window, ReadyToRun code was still slower than JIT code on every runtime, so I can't say when or whether it catches up.
- Arm64, runtime-async (which is opt-in in .NET 11 and irrelevant to this synchronous method[[7](#references)]) and hardware counters (the Docker container exposes none) were not tested.

## Things to check in your own app

- **Which tier is your hot path running?** Set `DOTNET_JitDisasmSummary=1` and `DOTNET_JitStdOutFile=jit.txt` on a test run and search for your method. The method filter for `DOTNET_JitDisasm` includes the namespace in the class name, so `Variants:Local` matched nothing for me while `*Variants:Local` worked.[[2](#references)]
- **Is an allocation you think is gone actually gone?** Check it after warm-up, not on the first calls, and not with PGO turned off. BenchmarkDotNet's `[MemoryDiagnoser]` makes this a one-line change.
- **What GC are you really running?** Print `GCSettings.IsServerGC` and the output of `GC.GetConfigurationVariables()` at startup. In my runs, `GCDynamicAdaptationMode` read 1 on .NET 9 and later even under workstation GC, where Microsoft says the setting has no effect,[[11](#references)] so check `IsServerGC` too.
- **Did the upgrade make your hot path faster?** Benchmark it on both versions before you assume so. This method got slower.

## Companion code

The [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/life-and-death-of-an-order) runs every experiment with `docker compose up --build` and writes the raw output, the predictions I wrote before each experiment, and their results to `results/`. Two entries aren't blind, and `hypotheses.md` marks both: the allocation predictions, written after a pilot run had already shown the byte counts, and the hardware-counter check, written after I had already probed the container.

## References

1. Microsoft. [.NET and .NET Core Support Policy](https://dotnet.microsoft.com/platform/support/policy/dotnet-core), _dotnet.microsoft.com_, last updated December 8, 2026.
2. .NET runtime team. [Viewing JIT disassembly and dumps](https://github.com/dotnet/runtime/blob/main/docs/design/coreclr/jit/viewing-jit-dumps.md), _dotnet/runtime on GitHub_, 2026.
3. Microsoft. [What's new in .NET 8 runtime](https://learn.microsoft.com/en-us/dotnet/core/whats-new/dotnet-8/runtime), _Microsoft Learn_, 2026.
4. Microsoft. [Compilation config settings](https://learn.microsoft.com/en-us/dotnet/core/runtime-config/compilation), _Microsoft Learn_, 2026.
5. Andy Ayers. [On Stack Replacement in the CLR](https://github.com/dotnet/runtime/blob/main/docs/design/features/OnStackReplacement.md), _dotnet/runtime on GitHub_, revised May 2, 2022.
6. Microsoft. [What's new in .NET 10 runtime](https://learn.microsoft.com/en-us/dotnet/core/whats-new/dotnet-10/runtime), _Microsoft Learn_, 2026.
7. Stephen Toub. [Performance Improvements in .NET 11](https://devblogs.microsoft.com/dotnet/performance-improvements-in-net-11/), _.NET Blog_, September 15, 2026.
8. Microsoft. [Fundamentals of garbage collection](https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/fundamentals), _Microsoft Learn_, 2026.
9. Microsoft. [Workstation vs. server garbage collection (GC)](https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/workstation-server-gc), _Microsoft Learn_, 2023.
10. Microsoft. [Dynamic adaptation to application sizes (DATAS)](https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/datas), _Microsoft Learn_, 2024.
11. Microsoft. [Garbage collector config settings](https://learn.microsoft.com/en-us/dotnet/core/runtime-config/garbage-collector), _Microsoft Learn_, 2026.
# Hypotheses

Each entry is written before its experiment runs. The prediction text is never edited afterward; the result is appended under it.

**Disclosure.** H6 (allocation) was written *after* a pilot run of `Lab allocs` (2026-12-04) had already shown per-variant bytes. Its predictions are therefore not blind and are marked as such. H25 (hardware counters) was written after the probe it describes had already run, and its entry says so. Everything else below was written before any output of that experiment existed.

---

## H1. IL is the same across targets

- **Question:** Does the C# compiler (SDK 11.0.100, LangVersion 12) emit different IL for `Pricing.Price` and the variants when targeting net8.0, net9.0, net10.0 and net11.0?
- **Prediction:** Method bodies are byte-for-byte identical. Only metadata differs (TargetFramework attribute, referenced assembly versions).
- **Proven wrong if:** Any method body in OrderLife.dll differs between targets after normalizing assembly versions. Most likely place: `SampleOrders.Create` (collection expression into `List<T>`), which may use different helper APIs depending on what the target framework exposes.
- **Result (2026-12-04):** **CONFIRMED.** Method bodies are identical on all four targets. The only differences are assembly reference versions (`.ver 8:0:0:0` vs `9:0:0:0` ...) and the TargetFramework attribute bytes. Evidence: `main/il/diff.txt`.


## H2. Tiering timeline of `Pricing.Price`

- **Question:** When is `Pricing.Price` first compiled and when is it recompiled, with default settings?
- **Prediction:** On all four runtimes: Tier0 at first call, then an instrumented Tier0 version (dynamic PGO), then Tier1. Because the method has a loop, the instrumented stage still appears. No OSR entry, since no single call runs long.
- **Proven wrong if:** The JitStdOutFile summary shows a different sequence on any runtime, or Price is compiled only once.
- **Result (2026-12-04):** **REFUTED in detail.** On all four runtimes: Instrumented Tier0 (listed twice, same IL and code size), then Tier1. There is no uninstrumented Tier0 first. Tier1 is "with Dynamic PGO" on 8/9 and "with Synthesized PGO" on 10/11. No OSR for Price. Why Instrumented Tier0 appears twice is not explained by anything we captured. Evidence: `main/jit/summary-warmup-*-default.txt`.

## H3. Tiered compilation off, dynamic PGO off

- **Question:** What changes with `DOTNET_TieredCompilation=0` and with `DOTNET_TieredPGO=0`?
- **Prediction:** TC=0: Price is compiled exactly once, fully optimized, at first call; the first call is slower than default; steady state is within noise of default. PGO=0: Tier0 then Tier1 with no instrumented stage; steady state of Price within noise of default (nothing virtual to devirtualize). The allocation result of the ThroughInterface/Local variants does not depend on PGO.
- **Proven wrong if:** The summary sequence differs as stated, or the steady-state difference exceeds the measured run-to-run spread.
- **Result (2026-12-04):** **PARTLY REFUTED.** TC=0: one FullOpts compile (confirmed); first call median 1.13-1.24 ms vs 0.34-0.48 ms default (confirmed); steady state NOT within noise: BDN Price 78.6-85.4 ns vs 54.9-74.0 ns default. PGO=0: Tier0 then Tier1 (confirmed); steady state NOT within noise: 8/9 83 ns vs 55 ns default, 10/11 78.7 ns vs 73.7 ns. Allocation DOES depend on PGO: with PGO=0 or TC=0, Local and ThroughInterface allocate 40 B on 9/10/11. Evidence: `main/jit/`, `main/summary/bdn.csv`, `main/allocs/*-pgo0.txt`, `*-tc0.txt`, `main/summary/startup.csv`.

## H4. On-stack replacement

- **Question:** Can a long loop in a method called once be replaced while it runs?
- **Prediction:** On all four runtimes the summary shows the method compiled at Tier0 and later an OSR version, and per-chunk ns/iteration drops sharply after the first chunk. With `DOTNET_TC_OnStackReplacement=0` (or with QuickJitForLoops off) no OSR entry appears; with QuickJitForLoops off the method is optimized from the start.
- **Proven wrong if:** No OSR compile appears with defaults, or chunk timings stay flat.
- **Result (2026-12-04):** **CONFIRMED, with a correction to the "sharp drop" detail.** Default: Instrumented Tier0 then "Tier1-OSR @0x61" on all four. The switch happened inside the first 1M-iteration chunk, so chunk timings are flat (about 22-34 ns/iteration) rather than dropping after chunk 1. With `DOTNET_TC_OnStackReplacement=0` the loop stays at Tier0 for all 20 chunks (74-107 ns/iteration). With `DOTNET_TC_QuickJitForLoops=0`: "Tier-0 switched to FullOpts", no OSR, 22-35 ns. Evidence: `main/jit/summary-osr-*`, `main/jit/osr-*-noinstr.txt`.

## H5. JIT vs ReadyToRun vs Native AOT

- **Question:** How do first-call time, warm-up and steady state differ?
- **Prediction:** Launch-to-first-result: AOT fastest by a wide margin, R2R slightly faster than JIT (the framework is already R2R in both, so only our two small assemblies differ). First call of Price: AOT < R2R < JIT. Steady state: JIT and R2R converge (R2R code is rejitted at Tier1); AOT steady state within ±20% of JIT, likely a little slower because it has no dynamic PGO.
- **Proven wrong if:** Ordering differs beyond spread, or R2R never converges with JIT.
- **Result (2026-12-04):** **PARTLY REFUTED.** Launch to first result (median of 30): AOT 12.2-22.6 ms vs JIT 29.8-69.2 ms, so AOT is fastest (IQRs touch on 9-11). R2R vs JIT launch: within noise, so "R2R slightly faster" is inconclusive. First call of Price: AOT about 1 us < R2R 114-153 us < JIT 340-480 us (confirmed). Steady state: R2R did NOT converge with JIT within the 1 s run (8/9: 70.5 vs 62.9 ns; 10/11: 89-91 vs 79.4 ns), refuted. AOT 97.5-99 ns vs JIT 62-79 ns, 24-58% slower, outside the predicted +-20%, refuted. Evidence: `main/summary/startup.csv`.

## H6. Which objects reach the heap (NOT BLIND, see disclosure)

- **Question:** Bytes per call for each variant, after warm-up, per runtime.
- **Prediction (from pilot):** NoHelper 0 B everywhere. Local and ThroughInterface 40 B on .NET 8, 0 B on 9/10/11. Returned and StoredInField 40 B everywhere. LambdaNoCapture 0 B everywhere. LambdaCapture 96 B on 8/9, 32 B on 10/11. LambdaCaptureLinq 136 B on 8/9, 72 B on 10/11. ForeachInterface 40 B everywhere. Tier0 code (first 30 calls) allocates on every runtime. BenchmarkDotNet agrees with the fresh-process numbers.
- **Blind part (written before any disassembly was captured):** Where a variant drops to 0 B, its Tier1 disassembly contains no allocation helper call (`CORINFO_HELP_NEWSFAST` / `CORINFO_HELP_NEW*`); where it allocates, the helper is present. The 32 B left in LambdaCapture on 10/11 is the closure (display class) object, not the delegate.
- **Proven wrong if:** BDN disagrees with the pilot, or disassembly contradicts the byte counts.
- **Result (2026-12-04):** **CONFIRMED.** BDN and fresh-process bytes match the pilot for every variant and runtime; Tier0 allocates everywhere. Blind part confirmed: Tier1 listings contain an allocation helper exactly where bytes are non-zero (Local/ThroughInterface: 1 on 8, 0 on 9-11; LambdaCapture: 2 on 8/9, 1 on 10/11 with the `Invoke` call gone, so the remaining 32 B is the closure; ForeachInterface: 1 everywhere). Evidence: `main/summary/allocs.csv`, `main/summary/bdn.csv`, `main/disasm/*.asm`.

## H7. Instrumentation does not change the behavior

- **Question:** Do JIT diagnostics env vars or BenchmarkDotNet's harness change the allocation results?
- **Prediction:** `Lab allocs` gives the same bytes/call with `DOTNET_JitStdOutFile` + `DOTNET_JitDisasmSummary=1` + `DOTNET_JitDisasm=<variant>` set as without.
- **Proven wrong if:** Any variant's bytes/call differs.
- **Result (2026-12-04):** **CONFIRMED.** Bytes per call are identical with `DOTNET_JitStdOutFile`, `DOTNET_JitDisasmSummary=1` and `DOTNET_JitDisasm=*Variants:*` set. Note: the first attempt used the pattern `Variants:*`, which matches nothing (tested in isolation: `Variants:Local` matches nothing, `*Variants:Local` and `OrderLife.Variants:Local` do); the stage was rerun with the fixed pattern. Evidence: `main/allocs/*-instrumented.txt`.

## H8. Noise

- **Question:** How large is run-to-run spread on this machine?
- **Prediction:** BDN steady-state means vary < 5% between repeated runs of the same runtime; fresh-process launch-to-first-result varies 10-20%.
- **Proven wrong if:** Spread exceeds those bounds.
- **Result (2026-12-04):** **PARTLY REFUTED.** BDN repeat spread was <= 2% for most methods but 6% for LambdaCaptureLinq on .NET 8 and 19% for LambdaCapture on .NET 11 (38.00 vs 45.42 ns). Fresh-process launch-to-first-result IQR is roughly +-25-50% of the median, worse than predicted. Evidence: `main/summary/bdn.csv`, `main/summary/startup.csv`.

---

Entries below were written 2026-12-04 after the pilot (see `results/pilot/SUMMARY.md`) and before the step 3 runs. Where the pilot already touched a question, that is stated.

## H9. Why Price is slower on .NET 10/11 (pilot observation, cause unknown)

- **Question:** What makes Price and NoHelper ~25-30% slower on 10/11 than on 8/9?
- **Prediction:** It is the "Synthesized PGO" at Tier1: on 10/11 the dynamic profile from the instrumented Tier0 is not used for Price, so block layout around the decimal loop is worse. With `DOTNET_TieredPGO=0` on all four runtimes the gap shrinks to within noise.
- **Proven wrong if:** The gap persists with PGO off, or with tiering off (fully optimized code with no profile at all on every runtime).
- **Result (2026-12-04):** **PARTLY CONFIRMED; mechanism inconclusive.** With PGO off the gap does not just shrink, it reverses: Price 78.7 ns on 10/11 vs 83.1-83.5 ns on 8/9 (TC=0 similar). So the gap lives in the PGO-on path. Disassembly: on 10/11 the "Synthesized PGO" Tier1 code inlines decimal multiply internals (`VarDecMul`) and is 2.5-3x larger (NoHelper 716-831 B vs 269-279 B); on 8/9 the "Dynamic PGO" code calls `VarDecMul` and inlines `TaxRate`. Block layout (the predicted cause) was not examined; why the profile is "synthesized" was not determined. Evidence: `main/disasm/*-Price*.asm`, `*-NoHelper.asm`, `main/summary/bdn.csv`.

## H10. Quick JIT for loops default

- **Question:** Microsoft Learn's compilation-config page says quick JIT is not used for methods with loops unless enabled. The pilot showed Price (which has a loop) compiled at Tier0. Which is true on these runtimes?
- **Prediction:** Quick JIT for loops is on by default on all four; setting `DOTNET_TC_QuickJitForLoops=0` makes Price's first compile optimized (no Tier0 entry) and makes OSR disappear.
- **Proven wrong if:** Setting it to 0 changes nothing in the JIT summary.
- **Result (2026-12-04):** **CONFIRMED, contradicting Microsoft Learn's compilation-config page.** Quick JIT for loops is on by default on all four runtimes; with `DOTNET_TC_QuickJitForLoops=0` Price is "Tier-0 switched to FullOpts" and never recompiled, and OSR disappears. Evidence: `main/jit/summary-warmup-*-qjfl0.txt`, `summary-osr-*-qjfl0.txt`.

## H11. foreach over IEnumerable<T> on .NET 10/11

- **Question:** Why does ForeachInterface still allocate 40 B on 10/11 in the pilot, when both releases describe conditional escape analysis of enumerators?
- **Prediction:** The Tier1 disassembly on 10/11 contains an allocation helper for the `List<T>.Enumerator` box, guarded by a type check (GDV) that did happen; the escape analysis did not apply because the boxed enumerator is used through `IDisposable` in the `finally`. With `DOTNET_TieredPGO=0` there is no GDV and it allocates the same.
- **Proven wrong if:** Disassembly shows no allocation helper (then the 40 B comes from somewhere else).
- **Result (2026-12-04):** **PARTLY CONFIRMED; cause inconclusive.** The .NET 11 Tier1 listing has GDV for `GetEnumerator` (inlined `List<T>` fast path with the version check) and a `CORINFO_HELP_NEWSFAST` for the enumerator box, with interface-call fallbacks. PGO=0 allocates the same 40 B. The predicted reason (the `IDisposable` call in the `finally`) was not tested. Evidence: `main/disasm/net11.0-ForeachInterface.asm`, `main/allocs/*-pgo0.txt`.

## H12. Startup: JIT vs ReadyToRun vs Native AOT (supersedes the startup half of H5 for method; H5's prediction stands as written)

- **Method:** 30 fresh processes per configuration, apphost launch for JIT and R2R, the native binary for AOT, order alternated. Report median and interquartile range.
- **Prediction:** As H5. Additionally, `DOTNET_ReadyToRun=0` (framework code also JIT-compiled) makes launch-to-first-result at least 2x slower than default JIT.
- **Result (2026-12-04):** **PARTLY REFUTED.** As H5 for ordering. `DOTNET_ReadyToRun=0` slowed launch-to-first-result 1.4-1.9x (52-101 ms vs 30-69 ms medians), not "at least 2x"; the JIT compiled 937-1,020 methods instead of 110-125. Evidence: `main/summary/startup.csv`, `main/jit/summary-warmup-*-r2r0.txt`.

## H13. Sustained fixed-rate load, workstation vs server GC, DATAS

- **Method:** Container limited to 8 CPUs and 4 GB. 4 threads, 2,000,000 orders/s total, 30 s, 5 repeats, runtimes alternated. Every 10th quote kept in a 200,000-slot ring (each kept quote lives about 1 s).
- **Prediction:**
  - Workstation GC: gen0 collections are > 80% of all collections on every runtime; GC pause time < 5% of wall time; peak working set < 150 MB.
  - Server GC on .NET 8 (DATAS off by default): fewer collections than workstation, peak working set at least 2x workstation's.
  - Server GC on .NET 9/10/11 (DATAS on by default): heap count seen starts at 1 and changes during the run; peak working set well below .NET 8 server GC (< 60% of it).
  - `DOTNET_GCDynamicAdaptationMode=0` on 9/10/11 server GC brings working set up to .NET 8 server GC levels (within 25%); `=1` on .NET 8 server GC brings it down to 9+ levels.
  - Every run achieves the target rate within 1%.
- **Proven wrong if:** any bullet fails beyond the 5-repeat spread.
- **Result (2026-12-04):** **MOSTLY CONFIRMED.** Workstation: gen0-only collections are 77-79% of all collections (refuted, narrowly); pause time 7.7-9.7% of wall time (refuted, > 5%); peak working set 70-79 MB (confirmed). .NET 8 server: about 154 collections vs about 1,590 workstation, working set 201 MB vs 70 MB (confirmed). 9/10/11 server: heap count could not be observed (the config value reads 8 throughout), so that bullet is inconclusive; working set 85-115 MB, 42-57% of .NET 8 server (confirmed). DATAS=0 on 9/10/11: 192-207 MB (confirmed); DATAS=1 on .NET 8: 82 MB (confirmed). DATAS trades memory for pauses: server pause time 10.5-11.7% with DATAS vs 4.8-5.1% without. Target rate achieved within 0.1% in every run (confirmed). Unlimited container (20 CPUs, 3 repeats): same direction, DATAS off 388-402 MB vs on about 131 MB. Evidence: `main/summary/load.csv`, `unlimited/summary/load.csv`.

## H14. Promotion

- **Prediction:** On every runtime, with workstation GC: a dropped quote is dead after the first gen0 collection; a retained quote is in gen1 after the first gen0 collection and in gen2 after the first gen1 collection. Induced GC.Collect(0/1/2) shows the same steps.
- **Proven wrong if:** generations differ, or the dropped quote survives a gen0 collection.
- **Result (2026-12-04):** **CONFIRMED for workstation on all four and server on 9/10/11.** Exception: .NET 8 server GC (DATAS off) never ran a gen1 collection in 500M orders, so the retained quote stayed in gen1 by natural collections; induced collections matched the prediction everywhere. Also observed: with nothing else surviving, the first natural gen1 collection came after 970-1,537 gen0 collections. Evidence: `main/promote/`.

## H15. Can our example detect the .NET 11 GC changes?

- **Background (Toub, .NET 11):** the GC changes described are cheaper write barriers / covariance checks, Arm64 mark-list sorting, and ageing dependent handles so ephemeral GCs can skip old ones.
- **Prediction:** No. Our order workload has no dependent handles and runs on x64; .NET 10 and 11 fixed-rate load metrics (collections, pause total, working set) are within the 5-repeat spread of each other.
- **Proven wrong if:** .NET 11 differs from .NET 10 beyond the spread on pause or count metrics.
- **Result (2026-12-04):** **PARTLY REFUTED.** Server metrics overlap between 10 and 11. Workstation: .NET 11 pause time 8.23% vs 7.74% and mean pause 1.554 vs 1.463 ms, with non-overlapping IQRs over 5 runs, and identical collection counts. That is a small difference beyond our spread, in .NET 11's disfavor; nothing we captured ties it to any described change. Evidence: `main/summary/load.csv`.

## H16. Sidebar: gen0 GC with many dependent handles

- **Prediction:** With 1,000,000 ConditionalWeakTable entries whose keys are old (gen2), an induced gen0 collection takes at least 5x less time on .NET 11 than .NET 10; 8, 9 and 10 are similar to each other.
- **Proven wrong if:** .NET 11 is less than 2x faster than 10.
- **Result (2026-12-04):** **CONFIRMED.** Induced gen0 with 1,000,000 old CWT entries: .NET 11 171.5 us median vs .NET 10 10,877 us (63x); 100,000 entries: 38.3 vs 1,096 us (29x). 8/9/10: 9.0/9.8/10.9 ms at 1M. Control with 0 entries: 13-17 us on all. Keys were gen2 in every run. Evidence: `main/summary/handles.csv`.

## H17. OSR controls

- **Prediction:** With defaults, OSR appears on all four runtimes (pilot already saw it for the harness loop on 11, so this is partly informed). `DOTNET_TC_OnStackReplacement=0` (not documented on Learn) either removes the OSR entry or is ignored; whichever happens will be reported, not assumed.
- **Result (2026-12-04):** **CONFIRMED.** OSR appears on all four. `DOTNET_TC_OnStackReplacement=0` took effect (no OSR entry; the loop stays at Tier0). It is not documented on the Learn compilation-config page. Evidence: as H4.

---

Follow-up on the open questions. Written 2026-12-04 before any of these runs. Observations already in hand when writing: on .NET 11 the Tier1 label for `TaxRate` (no loop) is also "Synthesized PGO"; .NET 8's summaries contain "Dynamic PGO" and "Static PGO" but never "Synthesized PGO"; `Price` is the only method in the warm-up run compiled at Instrumented Tier0 twice.

## H18. Why "Instrumented Tier0" appears twice for Price

- **Question:** Is the first Instrumented Tier0 compile of Price tied to it having a loop (OSR support), with the second being the ordinary promotion to an instrumented tier after the call count is reached?
- **Prediction:** With `DOTNET_TC_OnStackReplacement=0`, Price's first compile becomes plain "Tier0" on all four runtimes and the sequence becomes Tier0, Instrumented Tier0, Tier1. A copy of the subtotal loop without the loop (three lines unrolled by hand) shows Tier0, Instrumented Tier0, Tier1 with defaults.
- **Proven wrong if:** The double Instrumented Tier0 persists with OSR off, or the loop-free copy also shows it twice.
- **Result (2026-12-04):** **CONFIRMED.** On all four runtimes, methods with a loop (Price, NoHelper, Local) start as Instrumented Tier0, then Instrumented Tier0 again, then Tier1. With `DOTNET_TC_OnStackReplacement=0` the first compile becomes plain Tier0 (Tier0, Instrumented Tier0, Tier1). The loop-free NoHelperUnrolled shows Tier0, Instrumented Tier0, Tier1 with defaults. So the first instrumented compile is tied to OSR support for loops. Also observed: NoHelperUnrolled's Tier1 has no PGO label at all, so no instrumentation schema was recorded for it. Evidence: `main/followup/summary-allocs-*`, `summary-warmup-*-osr0.txt`.

## H19. foreach over IEnumerable<T>: List vs array

- **Question:** Does conditional escape analysis on 10/11 remove the enumerator allocation for some collections but not for `List<T>`?
- **Method:** Two methods with identical bodies (`foreach` over an `IEnumerable<OrderLine>` parameter, `NoInlining`), one only ever called with the order's `List<OrderLine>`, the other only with an `OrderLine[]` holding the same three lines. Separate methods so each call site sees one type.
- **Prediction:** List: 40 B on all four runtimes (as before). Array: allocates on 8 and 9 (32 B, the array enumerator) and 0 B on 10 and 11 after warm-up, with no allocation helper in the 10/11 Tier1 code. With PGO off the array version allocates on 10/11 as well.
- **Proven wrong if:** The array version allocates on 10/11 after warm-up, or the List version stops allocating.
- **Result (2026-12-04):** **REFUTED.** The array version allocates 32 B on all four runtimes after warm-up, the List version 40 B, defaults and PGO off alike. Neither is stack-allocated on 10/11. On 8/9 the array method's Tier1 code has no allocation helper (the allocation happens inside the non-inlined `GetEnumerator`); on 10/11 both methods' Tier1 code inlines the enumerator creation (one allocation helper each) but still allocates on the heap. Conditional escape analysis did not apply to either collection when the type is only known through PGO at a parameter. Why not was not determined. Evidence: `main/followup/allocs-*`, `main/followup/*-ForeachEnumerable*.asm`, `main/followup/bdn-*`.

## H20. Is the 10/11 slowdown specific to decimal?

- **Question:** Does the "slower on 10/11 with PGO" pattern also hit the same loop when it sums integer cents instead of `decimal`?
- **Method:** A `NoHelperCents` variant: same loop and same order, multiplying `long` cents by `int` quantity. BenchmarkDotNet, defaults and PGO off, two rounds, all four runtimes.
- **Prediction:** No slowdown: the cents loop is within noise across all four runtimes with defaults. The decimal slowdown comes from how the JIT treats `decimal` arithmetic (inlining `VarDecMul`), not from loops in general.
- **Proven wrong if:** NoHelperCents is also 15% or more slower on 10/11 than 8/9 with defaults.
- **Result (2026-12-04):** **INCONCLUSIVE (leaning confirmed); this run was noisy.** BenchmarkDotNet round 1 (order 8, 9, 10, 11) was 25-35% slower than round 2 (reversed order) for every method on every runtime, so a machine-level change happened during the run (on AC power at the end; cause unknown). Within round 2: NoHelperCents 3.12 / 2.57 / 2.46 / 2.52 ns (8/9/10/11), no 10/11 penalty; NoHelper (decimal) 23.2 / 22.7 / 29.1 / 28.4 ns, the 10/11 penalty again. Round 1 is too noisy to rank. The cents loop runs in 2-5 ns, where small absolute changes are large ratios. A clean rerun is needed before stating this in the post. Evidence: `main/followup/bdn-*`.

## H21. What the "Synthesized PGO" label means (source reading, not an experiment)

- **Question:** In the dotnet/runtime JIT source, under what condition does the JIT report "Synthesized PGO" rather than "Dynamic PGO"?
- **Prediction:** On 10/11 the label means the JIT ran profile synthesis on top of (or in place of) the instrumented counts, for example to repair inconsistent counts, not that no dynamic data was collected. Evidence for "data was collected": the Tier1 headers on 10/11 report an fgCalledCount in the tens of thousands, the same order as the "Dynamic PGO" headers on 8/9.
- **Proven wrong if:** The source shows "Synthesized" is reported only when no instrumented data was available.
- **Result (2026-12-04):** **CONFIRMED by source reading, with gaps.** In `release/11.0`, the label is `compGetPgoSourceName()` switching on `fgPgoSource`, printed only when an instrumentation schema exists (`fgHaveProfileData()`). `ProfileSynthesis::Run` sets `fgPgoSource = Synthesis` for every option except RepairLikelihoods (keeps the source) and BlendLikelihoods with prior weights (Blend). `Compiler::fgRepairProfile()`, called in the optimizing phases PHASE_REPAIR_PROFILE_POST_MORPH and PHASE_REPAIR_PROFILE_PRE_LAYOUT (after inlining and morph), runs synthesis with RetainLikelihoods when the profile is in use but not consistent (`fgPgoConsistent` false), which keeps the instrumented likelihoods but relabels the source as Synthesis. So a method with dynamic data can be labeled "Synthesized PGO". `release/8.0` has the same label strings but no PHASE_REPAIR_PROFILE_* phase in the part of `compCompile` read. Gaps: only parts of `compiler.cpp`, `fgprofile.cpp` and `fgprofilesynthesis.cpp` were read; `release/10.0` was not read; why Price's profile becomes inconsistent was not determined; the label explains bookkeeping, not the slowdown. Sources: `raw.githubusercontent.com/dotnet/runtime/release/11.0/src/coreclr/jit/{compiler,fgprofile,fgprofilesynthesis}.cpp`, `release/8.0/src/coreclr/jit/{compiler,fgprofile}.cpp`.

## H22. Is .NET 11's slightly higher workstation pause time real?

- **Question:** The main run showed .NET 11 at 8.23% vs .NET 10 at 7.74% pause time under workstation GC (5 runs each, IQRs not overlapping).
- **Method:** 10 more runs each of the same fixed-rate workstation load on 10 and 11 only, alternating, same container limits.
- **Prediction:** The difference shrinks to within the spread (regression to the mean); medians differ by less than 3%.
- **Proven wrong if:** .NET 11 is again higher with non-overlapping IQRs and a median difference of 3% or more.
- **Result (2026-12-04):** **CONFIRMED.** Ten more runs each: .NET 10 pause time 8.29-9.47% (median about 8.55%), .NET 11 8.26-9.53% (median about 8.72%), ranges overlapping, median difference about 2%. Mean pause 1.56-1.79 vs 1.56-1.80 ms. Collections and rate identical. The earlier 6% gap did not reproduce. Both runtimes paused more than in the main run (7.7% and 8.2%), another sign the machine was in a different state for this follow-up. Evidence: `main/followup/load/`.

---

Second follow-up. Written 2026-12-14, before any of these runs, after the review pass. Output goes to `main/followup2/` (and, in a clean-clone rerun, to the same path in that clone's `results/`).

## H23. Is the 10/11 slowdown specific to decimal? (clean rerun of H20)

- **Question:** H20 was inconclusive because round 1 and round 2 differed by 25-35% on every runtime. With three alternating rounds on AC power and nothing else running, does a loop that sums integer cents show the same 10/11 penalty as the decimal loop?
- **Method:** BenchmarkDotNet (in-process), `NoHelper` (decimal) and `NoHelperCents` (long cents times int), defaults and `DOTNET_TieredPGO=0`, three rounds, runtimes alternated (ascending, descending, ascending). A round is usable only if, for each runtime, each method's mean differs by less than 10% from the other rounds' means in the same configuration; otherwise it is reported as unusable and that comparison stays inconclusive.
- **Prediction:** `NoHelper` shows the penalty again (10/11 at least 15% slower than 8/9 with defaults, reversed or gone with PGO off). `NoHelperCents` does not (10/11 within 15% of 8/9 with defaults). The cents loop runs in about 2-3 ns, so a small absolute difference is a large ratio; I am treating anything under 0.5 ns as noise.
- **Proven wrong if:** `NoHelper` does not show a 15% penalty on 10/11, or `NoHelperCents` is 15% or more slower on 10/11 than on 8/9 with defaults and a difference of at least 0.5 ns.
- **Result (2026-12-15):** **`NoHelper` part CONFIRMED; `NoHelperCents` part inconclusive under the rule above.** (A first attempt on 2026-12-14 was interrupted when the laptop entered Modern Standby during its load stage; its BenchmarkDotNet output is kept in `main/followup2-interrupted/` and was not used for the result below. The stage was rerun from the start, plugged in, with sleep blocked.) `NoHelper`, mean of three rounds, spread between rounds at most 2%: default settings .NET 8 18.8 ns, 9 19.3, 10 26.3, 11 25.5 (10/11 are 32 to 40% slower than 8/9); `DOTNET_TieredPGO=0` .NET 8 18.7, 9 19.3, 10 17.5, 11 17.4 (10/11 are 6 to 10% faster). The interrupted attempt's `NoHelper` numbers agree (default 19.0 to 19.9 on 8/9 against 25.4 to 26.4 on 10/11). `NoHelperCents` means are 2.4 to 3.2 ns, so absolute differences between runtimes are under 0.7 ns; with defaults .NET 10 and 11 (2.4 ns) are not slower than .NET 9 (2.4) or 8 (3.0), so the "proven wrong" condition did not occur. But the spread between rounds is 9 to 29% with defaults and 12 to 45% with PGO off, which fails the 10% usability rule, so by that rule the cents comparison is unusable and whether the penalty is specific to `decimal` stays unresolved. Evidence: `main/followup2/bdn-*.txt`, `main/summary/followup2-bdn.csv`.

## H24. Is the workstation pause-share ordering across runtimes real, or session drift?

- **Question:** Under workstation GC at a fixed 2,000,000 orders/s, the main run showed pause share of 9.7% (.NET 8), 8.7% (9), 7.7% (10) and 8.2% (11), and the unlimited run showed 10.1, 9.0, 8.4 and 8.3, with identical collection counts. A later 10-run rerun of 10 and 11 alone drifted up by about 10% against the main run. Does the ordering survive a design in which every runtime sits in every start position equally often?
- **Method:** 12 rounds. Each round runs all four runtimes once, 30 s each, 4 threads, the same load parameters and container limits as H13 (8 CPUs, 4 GB), with the starting runtime rotated every round so each runtime starts first, second, third and fourth three times. Each run records its start time. On AC power, nothing else running.
- **Prediction:** The ordering holds. .NET 8's median pause share is at least 15% above .NET 10's, with .NET 8's lowest run above .NET 10's highest; .NET 10 and 11 medians are within 5% of each other; and the median pause share across all four runtimes in the first four rounds differs from the last four by less than the 8-vs-10 gap, so drift cannot explain it.
- **Proven wrong if:** .NET 8's median is less than 10% above .NET 10's, or its range overlaps .NET 10's completely, or the first-four-versus-last-four drift is at least as large as the 8-vs-10 gap.
- **Result (2026-12-15):** **CONFIRMED.** Twelve runs per runtime, pause share (min, median, max): .NET 8 9.32, 9.58, 9.76%; .NET 9 8.26, 8.63, 8.83%; .NET 10 7.57, 7.72, 8.12%; .NET 11 7.84, 8.04, 8.25%. .NET 8's median is 24% above .NET 10's and its lowest run (9.32) is above .NET 10's highest (8.12). .NET 11's median is 4.1% above .NET 10's (within 5%), and their ranges overlap, so I don't rank 10 against 11. The median across all four runtimes was 8.16% in rounds 1 to 4 and 8.40% in rounds 9 to 12, a drift of 0.24 percentage points against an 8-vs-10 gap of 1.87. Collections stayed at 1,585 to 1,595 and the rate at 1.999 to 2.000 million orders/s in every run. These medians are within 0.2 percentage points of the main run (9.7, 8.7, 7.7, 8.2). The earlier rerun that drifted 6 to 10% was a different session; this design did not show drift within a session. Evidence: `main/followup2/load/`, `main/summary/followup2-load.csv`.

## H25. Can this setup read hardware performance counters?

- **Disclosure:** the probe below was run before this entry was written, so this is a recorded observation, not a blind prediction.
- **Question:** Can the slowdown's cause be examined with hardware counters (branch mispredictions, cache misses, instructions retired)?
- **Prediction:** No. The Docker VM runs under WSL2, which usually exposes no hardware PMU to its containers, and the Windows shell used here is not elevated, which BenchmarkDotNet's hardware-counter diagnoser needs on Windows.
- **Proven wrong if:** `/sys/bus/event_source/devices` in the container lists a `cpu` device.
- **Result (2026-12-14):** **CONFIRMED.** The container lists `breakpoint`, `kprobe`, `msr`, `power`, `software`, `tracepoint` and `uprobe`, and no `cpu` device. `perf_event_paranoid` could not be read. Not attempted on the Windows host (not elevated; Hyper-V-backed WSL2 may also hide the PMU there). Hardware counters therefore stay untested, and the cause of the slowdown stays unexplained.

# Working notes

Status, decisions and next commands for this experiment. The README (to come) explains how to run it.

## Status

- Step 1 (voice summary, prior coverage): done, confirmed.
- Step 2 (harness and pilot): done. `results/pilot/SUMMARY.md`.
- Step 3 (experiments): done 2026-12-04. Predictions and results: `results/hypotheses.md`. Summaries: `results/main/summary/*.csv`, `results/unlimited/summary/load.csv`.
- Step 4 (draft): waiting for approval of the story and outline.
- Step 5 (review and clean rerun): not started.

## Environment

- One image: `mcr.microsoft.com/dotnet/sdk:11.0-resolute-aot` (SDK 11.0.100, runtime 11.0.0, Ubuntu 26.04, gcc for Native AOT), pinned by digest.
- .NET 8.0.34, 9.0.23 and 10.0.15 shared runtimes copied from the official `runtime:*-noble` images (pinned by digest), so all four runtimes run on the same OS, libc and kernel. The official images otherwise differ in OS (8/9 Debian 12, 10 Ubuntu 24.04, 11 Ubuntu 26.04).
- ReadyToRun and Native AOT toolchain packages resolved to the matching runtime versions (8.0.34, 9.0.23, 10.0.15, 11.0.0): `results/main/startup/toolchain-packages.txt`.
- `InvariantGlobalization=true`.
- Host: i7-13700H (14 cores / 20 threads), 15.6 GB, Windows 11, Docker Desktop on WSL2. Step 3 ran on AC power, Balanced plan. The pilot ran on battery.
- "main" container: 8 CPUs (CFS quota), 4 GB. The runtime sees ProcessorCount 8; the GC caps itself at 3 GB (75%). "unlimited": 20 CPUs, about 7.6 GiB VM.

## Design decisions

- Same source, `LangVersion 12.0`, built once per target with the .NET 11 SDK.
- BenchmarkDotNet 0.15.8, in-process emit toolchain, so each run uses its process's runtime and `DOTNET_*` settings.
- Variants are `[MethodImpl(NoInlining)]`, so "escapes" is judged at a fixed method boundary.
- Fixed-rate load: 2,000,000 orders/s, 4 threads, 30 s, 5 repeats, every 10th quote kept in a 200,000-slot ring. The saturated load is kept as a labeled variant.
- Startup: launched via apphost (JIT, R2R) or the native binary (AOT); 30 rounds, order alternated; 1 s warm-up window.
- Runtime-async: opt-in in .NET 11 (Toub's .NET 11 post), and our code is synchronous, so it is not a variable.

## Incidents

- First full run: the JIT and OSR stages wrote empty files (`env` cannot run a bash function) and the disassembly stage wrote nothing (`JitDisasm=Variants:X` matches nothing; `*Variants:X` does). Both fixed in `run.sh`; those stages plus allocs were rerun the same day under the same limits.
- The host slept between about 04:00 and 09:38 during the unlimited check. `results/unlimited/load/net8.0-server-r1.txt.excluded-spanned-host-sleep` is excluded from the summary.
- The Claude Code session killed the `docker compose` client for low memory after the main run had finished; the unlimited container kept running and completed.

## Follow-up (2026-12-04, H18-H22 in results/hypotheses.md; output in results/main/followup/)

- Double Instrumented Tier0: explained, it comes from OSR support for methods with loops (H18).
- "Synthesized PGO": explained as bookkeeping from the 11.0 JIT source (profile repair relabels the source); it does not explain the slowdown (H21).
- foreach over IEnumerable<T>: neither List nor array enumerators are stack-allocated on 10/11 when the type is only known via PGO at a parameter; cause not determined (H19).
- .NET 11 workstation pause gap: did not reproduce in 10 more runs (H22).
- Decimal-specific slowdown (H20): inconclusive. BenchmarkDotNet round 1 was 25-35% slower than round 2 across the board (machine-level drift). Needs a clean rerun.

## Next commands

```bash
docker compose up --build             # everything (main, then unlimited)
bash scripts/summarize.sh results/main
bash scripts/summarize.sh results/unlimited
```

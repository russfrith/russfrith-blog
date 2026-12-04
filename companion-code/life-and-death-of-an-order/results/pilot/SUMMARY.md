# Pilot summary (2026-12-04, laptop on battery, Balanced plan)

Raw files are in this folder; `scripts/pilot.sh` produced them. Pilot numbers are for sizing the experiments only; they are not results.

## Noise
- BenchmarkDotNet, same runtime run twice, order alternated (8, 11, 11, 8):
  - Price: .NET 8 82.62 / 79.08 ns (4.4%), .NET 11 106.44 / 105.68 ns (0.7%)
  - NoHelper: 27.34 / 27.67 ns and 37.19 / 37.17 ns (<= 1.2%)
  - Local: 50.54 / 50.78 ns and 37.73 / 37.43 ns (<= 0.8%)
- Fresh-process steady state of Price (5 runs each): 8: 87.2-91.7, 9: 86.6-88.0, 10: 110.9-113.0, 11: 111.4-113.3 ns/call.
- Fresh-process launch to first result (5 runs each, ms): 8: 73-119, 9: 65-97, 10: 49-99, 11: 38-108. Ranges overlap; too noisy to rank with 5 runs.
- First call of Price: 0.46-2.24 ms. Also too noisy at n=5.
- Allocation counts are exact and identical between fresh-process runs and BDN where both measured them (Price 64 B, Local 40 B on 8, 0 B on 11).

## Observations that need step 3 to explain (not conclusions)
- Price steady state is ~25-30% slower on 10/11 than 8/9, in both BDN and fresh processes.
- JIT summary: Price is compiled as Instrumented Tier0 twice, then Tier1. Tier1 is "with Dynamic PGO" on 8/9 and "with Synthesized PGO" on 10/11.
- The warm-up harness's own loop (Warmup.Run) is OSR-compiled during the run.
- IL of OrderLife.dll is identical across all four targets except the TargetFramework attribute.
- Load (4 threads, saturating): 33-37% of wall time in GC pauses on workstation GC. This is a saturation stress test, not a "sustained load".

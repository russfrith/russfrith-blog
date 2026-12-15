# The Life and Death of an Order: companion code

Experiments for the post "The Life and Death of an Order". They follow one C# pricing method (`src/OrderLife/Order.cs`) and the objects it creates through IL, JIT tiers, stack and heap allocation, and garbage collection on .NET 8, 9, 10 and 11.

## Run everything

Requires Docker (Linux containers, x64).

```bash
docker compose up --build
```

This runs two containers in sequence:

- `main`: every experiment, limited to 8 CPUs and 4 GB. Takes about three and a half hours: about two for the main stages and about 40 minutes for each of the two follow-up stages.
- `unlimited`: the environment check and the fixed-rate GC load again with no container limits, as a check on the GC results. About 20 minutes.

Raw output goes to `results/main/` and `results/unlimited/`. Those folders already hold my results, and a rerun overwrites them file by file, so if you want to compare your numbers with mine, run into a different folder with `OUT` (see below) or copy `results/` somewhere first. To produce the summary CSVs afterwards:

```bash
bash scripts/summarize.sh results/main
bash scripts/summarize.sh results/unlimited
```

To run a subset, set `STAGES` (any of `env il jit disasm allocs bdn startup promote load handles followup followup2`) and `OUT`:

```bash
docker build -t life-and-death-of-an-order .
docker run --rm --cpus=8 --memory=4g -e OUT=try -e STAGES="jit allocs" \
  -v "$PWD/results:/results" life-and-death-of-an-order
```

## What is in the image

- `mcr.microsoft.com/dotnet/sdk:11.0-resolute-aot` (SDK 11.0.100, runtime 11.0.0, Ubuntu 26.04), pinned by digest. It includes the native toolchain Native AOT needs.
- The .NET 8.0.34, 9.0.23 and 10.0.15 shared runtimes, copied from the official `runtime:*-noble` images (also pinned by digest), so all four runtimes run on the same OS. The official images otherwise differ in OS (8 and 9 on Debian 12, 10 on Ubuntu 24.04, 11 on Ubuntu 26.04).
- The ReadyToRun and Native AOT toolchain packages resolve to the matching runtime versions; `results/main/startup/toolchain-packages.txt` lists them.
- `InvariantGlobalization=true`, so no runtime depends on the image's ICU.

## Design decisions

- Same source, `LangVersion 12.0`, built once per target with the .NET 11 SDK.
- BenchmarkDotNet 0.15.8 with the in-process emit toolchain, so each run uses its own process's runtime and `DOTNET_*` settings.
- The allocation variants are `[MethodImpl(NoInlining)]`, so "escapes" is judged at the same method boundary on every runtime.
- Fixed-rate load: 2,000,000 orders/s on 4 threads for 30 s, 5 repeats, with every 10th quote kept in a 200,000-slot ring. A saturated (as fast as possible) load is kept as a labeled variant. GC pause figures are totals from `GC.GetTotalPauseDuration()` plus a sampled maximum, not every individual pause.
- Startup: launched through the apphost (JIT, ReadyToRun) or the native binary (Native AOT), 30 rounds with the order of runtimes alternated, and a 1 s warm-up window.

## Machine and incidents

My results came from an Intel i7-13700H (14 cores, 20 threads, 15.6 GB) running Windows 11 and Docker Desktop on WSL2. The pilot ran on battery; everything else ran on AC power with the Balanced power plan. Inside the `main` container the runtime sees 8 processors, and the GC caps its heap at 3 GB (75 percent of the 4 GB limit). The `unlimited` container saw 20 processors and a VM of about 7.6 GiB.

- In the first full run, the JIT and OSR stages wrote empty files (`env` cannot run a bash function), and the disassembly stage wrote nothing (`DOTNET_JitDisasm=Variants:X` matches nothing; `*Variants:X` does). Both are fixed in `run.sh`, and those stages plus `allocs` were rerun the same day under the same limits (`results/rerun-jit-log.txt`).
- The host went to sleep between about 04:00 and 09:38 during the unlimited check. The run that spanned it is renamed `results/unlimited/load/net8.0-server-r1.txt.excluded-spanned-host-sleep` and left out of the summary.
- The `docker compose` client was stopped for low host memory after the main run had finished, so `results/compose-log.txt` is empty. The unlimited container kept running and completed.
- The first attempt at the second follow-up was interrupted when the laptop entered Modern Standby. Its BenchmarkDotNet output is kept in `results/main/followup2-interrupted/` and is not used; the stage was rerun from the start.

## Layout

- `src/OrderLife`: the order, `Pricing.Price`, and the allocation variants (`Variants.cs`). Built for `net8.0` to `net11.0` with `LangVersion 12`.
- `src/Bench`: BenchmarkDotNet 0.15.8 benchmarks, in-process, so each run uses the runtime and `DOTNET_*` settings of the process that launched it.
- `src/Lab`: fresh-process experiments, one mode per process: `info`, `allocs`, `warmup`, `osr`, `load`, `promote`, `handles`.
- `tools/IlDump`: only downloads Microsoft's `ildasm` package.
- `run.sh`: every stage, with the exact settings used.
- `results/hypotheses.md`: the question, prediction and disproof condition for each experiment, written before it ran, with the result appended afterwards. The two exceptions (H6 and H25) are marked.

## What is in `results/`

- `pilot/`: the first, shorter pass used to shape the experiments. `SUMMARY.md` describes it.
- `main/`: the full run in the limited container, one folder per stage, with summary CSVs in `main/summary/`.
- `main/followup/` and `main/followup2/`: the two follow-up stages (H18 to H22 and H23 to H24 in `hypotheses.md`).
- `main/followup2-interrupted/`: the interrupted first attempt at the second follow-up, kept for the record and not used.
- `unlimited/`: the environment check and fixed-rate load with no container limits.
- `*-log.txt`: console logs from the individual runs.
- `host-pilot.txt`: the host's hardware, OS, power state and Docker version, recorded at the pilot.

## Running a mode locally

With the .NET 11 SDK and the 8, 9 and 10 runtimes installed:

```bash
dotnet build src/Lab -c Release
artifacts/bin/Lab/release_net11.0/Lab allocs
DOTNET_JitDisasmSummary=1 artifacts/bin/Lab/release_net8.0/Lab warmup 1
dotnet run -c Release --project src/Bench -f net9.0 -- --filter '*Local*'
```

Timing results depend heavily on hardware; allocation counts should not.

# The Life and Death of an Order: companion code

Experiments for the post "The Life and Death of an Order". They follow one C# pricing method (`src/OrderLife/Order.cs`) and the objects it creates through IL, JIT tiers, stack and heap allocation, and garbage collection on .NET 8, 9, 10 and 11.

## Run everything

Requires Docker (Linux containers, x64).

```bash
docker compose up --build
```

This runs two containers in sequence:

- `main`: every experiment, limited to 8 CPUs and 4 GB. Takes about two hours.
- `unlimited`: the environment check and the fixed-rate GC load again with no container limits, as a check on the GC results. About 20 minutes.

Raw output goes to `results/main/` and `results/unlimited/`. To produce the summary CSVs afterwards:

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
- The .NET 8.0.34, 9.0.23 and 10.0.15 shared runtimes, copied from the official `runtime:*-noble` images (also pinned by digest), so all four runtimes run on the same OS.

## Layout

- `src/OrderLife`: the order, `Pricing.Price`, and the allocation variants (`Variants.cs`). Built for `net8.0` to `net11.0` with `LangVersion 12`.
- `src/Bench`: BenchmarkDotNet 0.15.8 benchmarks, in-process, so each run uses the runtime and `DOTNET_*` settings of the process that launched it.
- `src/Lab`: fresh-process experiments, one mode per process: `info`, `allocs`, `warmup`, `osr`, `load`, `promote`, `handles`.
- `tools/IlDump`: only downloads Microsoft's `ildasm` package.
- `run.sh`: every stage, with the exact settings used.
- `results/hypotheses.md`: the question, prediction and disproof condition for each experiment, written before it ran, with the result appended afterwards.
- `NOTES.md`: working notes, decisions and known incidents.

## Running a mode locally

With the .NET 11 SDK and the 8, 9 and 10 runtimes installed:

```bash
dotnet build src/Lab -c Release
artifacts/bin/Lab/release_net11.0/Lab allocs
DOTNET_JitDisasmSummary=1 artifacts/bin/Lab/release_net8.0/Lab warmup 1
dotnet run -c Release --project src/Bench -f net9.0 -- --filter '*Local*'
```

Timing results depend heavily on hardware; allocation counts should not.

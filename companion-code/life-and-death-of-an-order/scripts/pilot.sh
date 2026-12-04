#!/usr/bin/env bash
# Pilot: small runs to measure noise and check that the harness works. Writes to /results/pilot.
set -uo pipefail
R=/results/pilot
mkdir -p "$R"
cd /src
dotnet build src/Lab -c Release > "$R/build-lab.txt" 2>&1
dotnet build src/Bench -c Release > "$R/build-bench.txt" 2>&1
lab() { dotnet "artifacts/bin/Lab/release_$1/Lab.dll" "${@:2}"; }
{ dotnet --info; nproc; cat /proc/cpuinfo | grep "model name" | sort | uniq -c; free -b; cat /sys/fs/cgroup/cpu.max /sys/fs/cgroup/memory.max 2>/dev/null; } > "$R/env.txt" 2>&1

for f in net8.0 net9.0 net10.0 net11.0; do lab $f info > "$R/info-$f.txt"; lab $f allocs > "$R/allocs-$f.txt"; done

# JIT tier evidence for Price during the warm-up mode
for f in net8.0 net9.0 net10.0 net11.0; do
  DOTNET_JitStdOutFile="$R/jit-summary-$f.txt" DOTNET_JitDisasmSummary=1 lab $f warmup 2 > "$R/warmup-jitsummary-run-$f.txt"
done

# Fresh-process warm-up, 5 rounds, order alternated each round
order=(net8.0 net9.0 net10.0 net11.0)
for round in 1 2 3 4 5; do
  if (( round % 2 == 0 )); then seq=(net11.0 net10.0 net9.0 net8.0); else seq=("${order[@]}"); fi
  for f in "${seq[@]}"; do
    LAUNCH_US=$(( $(date +%s%N) / 1000 )) lab $f warmup 2 "$R/warmup-$f-r$round.csv" > "$R/warmup-$f-r$round.txt"
  done
done

# BDN noise: net8 and net11, two runs each, alternated
for f in net8.0 net11.0 net11.0 net8.0; do
  n=$(ls "$R" | grep -c "^bdn-$f-" || true)
  dotnet "artifacts/bin/Bench/release_$f/Bench.dll" --filter '*Price*' '*NoHelper*' '*.Local' --artifacts "$R/bdn-$f-$n" > "$R/bdn-$f-$n.txt" 2>&1
done

for f in net8.0 net11.0; do lab $f load 5 4 > "$R/load-$f.txt"; done
echo done

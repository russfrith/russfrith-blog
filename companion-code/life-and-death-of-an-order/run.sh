#!/usr/bin/env bash
# Runs every experiment inside the container and writes raw output to /results.
# From the host: docker compose up --build   (see README.md)
# STAGES selects a subset, e.g. STAGES="jit allocs". OUT names the results subfolder.
set -uo pipefail

STAGES=${STAGES:-"env il jit disasm allocs bdn startup promote load handles followup followup2"}
R=/results/${OUT:-main}
TFMS=(net8.0 net9.0 net10.0 net11.0)
mkdir -p "$R"
W=/work
rm -rf "$W" && cp -r /src "$W" && cd "$W"

has() { [[ " $STAGES " == *" $1 "* ]]; }
lab() { "$W/artifacts/bin/Lab/release_$1/Lab" "${@:2}"; }      # apphost, framework-dependent JIT
labexe() { echo "$W/artifacts/bin/Lab/release_$1/Lab"; }       # for use after `env`, which cannot run shell functions
order() { if (( $1 % 2 == 1 )); then echo "${TFMS[@]}"; else echo "net11.0 net10.0 net9.0 net8.0"; fi; }
log() { echo "== $(date -u +%H:%M:%S) $*"; }

log "build"
dotnet build src/Lab -c Release > "$R/build-lab.txt" 2>&1; echo "exit code: $?" >> "$R/build-lab.txt"
dotnet build src/Bench -c Release > "$R/build-bench.txt" 2>&1; echo "exit code: $?" >> "$R/build-bench.txt"

if has env; then
  log "env"
  { echo "date: $(date -u +%FT%TZ)"; dotnet --info; echo; echo "nproc: $(nproc)"; grep "model name" /proc/cpuinfo | sort | uniq -c
    free -b; echo "cpu.max: $(cat /sys/fs/cgroup/cpu.max 2>/dev/null)"; echo "memory.max: $(cat /sys/fs/cgroup/memory.max 2>/dev/null)"; uname -a; } > "$R/env.txt" 2>&1
  for f in "${TFMS[@]}"; do
    lab $f info > "$R/info-$f-default.txt"
    DOTNET_gcServer=1 lab $f info > "$R/info-$f-server.txt"
    DOTNET_gcServer=1 DOTNET_GCDynamicAdaptationMode=0 lab $f info > "$R/info-$f-server-datas0.txt"
    DOTNET_gcServer=1 DOTNET_GCDynamicAdaptationMode=1 lab $f info > "$R/info-$f-server-datas1.txt"
  done
fi

if has il; then
  log "il"
  dotnet restore tools/IlDump > /dev/null 2>&1
  ILDASM=$(find ~/.nuget/packages/runtime.linux-x64.microsoft.netcore.ildasm -name ildasm -type f | head -1)
  mkdir -p "$R/il"
  echo "ildasm: $ILDASM" > "$R/il/diff.txt"
  for f in "${TFMS[@]}"; do
    "$ILDASM" -out="$R/il/OrderLife-$f.il" "artifacts/bin/OrderLife/release_$f/OrderLife.dll" > /dev/null 2>&1
    sed -E 's://.*$::' "$R/il/OrderLife-$f.il" | grep -vE '^\s*$' > "/tmp/$f.norm"
  done
  for f in net9.0 net10.0 net11.0; do echo "### diff net8.0 vs $f (comments stripped)"; diff /tmp/net8.0.norm "/tmp/$f.norm"; done >> "$R/il/diff.txt"
  sed -n '/\.method public hidebysig static class OrderLife.PriceQuote/,/end of method Pricing::Price/p' "$R/il/OrderLife-net11.0.il" > "$R/il/Price.il"
fi

if has jit; then
  log "jit tiers"
  mkdir -p "$R/jit"
  declare -A JV=( [default]="" [tc0]="DOTNET_TieredCompilation=0" [pgo0]="DOTNET_TieredPGO=0" [qjfl0]="DOTNET_TC_QuickJitForLoops=0" [r2r0]="DOTNET_ReadyToRun=0" )
  for v in default tc0 pgo0 qjfl0 r2r0; do
    for f in "${TFMS[@]}"; do
      env ${JV[$v]} DOTNET_JitStdOutFile="$R/jit/summary-warmup-$f-$v.txt" DOTNET_JitDisasmSummary=1 "$(labexe $f)" warmup 1 > "$R/jit/warmup-$f-$v.txt"
    done
  done
  log "osr"
  declare -A OV=( [default]="" [osr0]="DOTNET_TC_OnStackReplacement=0" [qjfl0]="DOTNET_TC_QuickJitForLoops=0" )
  for v in default osr0 qjfl0; do
    for f in "${TFMS[@]}"; do
      env ${OV[$v]} DOTNET_JitStdOutFile="$R/jit/summary-osr-$f-$v.txt" DOTNET_JitDisasmSummary=1 "$(labexe $f)" osr > "$R/jit/osr-$f-$v.txt"
      env ${OV[$v]} "$(labexe $f)" osr > "$R/jit/osr-$f-$v-noinstr.txt"
    done
  done
fi

if has disasm; then
  log "disasm"
  mkdir -p "$R/disasm"
  for f in "${TFMS[@]}"; do
    for m in Price NoHelper Local ThroughInterface LambdaCapture ForeachInterface; do
      sel=$m; [[ $m == Price ]] && sel="*Pricing:Price"
      variant=$m; [[ $m == Price ]] && variant=NoHelper   # Price is exercised by the warm-up mode instead
      if [[ $m == Price ]]; then
        DOTNET_JitStdOutFile="$R/disasm/$f-$m.asm" DOTNET_JitDisasm="$sel" lab $f warmup 1 > /dev/null
        DOTNET_TieredPGO=0 DOTNET_JitStdOutFile="$R/disasm/$f-$m-pgo0.asm" DOTNET_JitDisasm="$sel" lab $f warmup 1 > /dev/null
      else
        DOTNET_JitStdOutFile="$R/disasm/$f-$m.asm" DOTNET_JitDisasm="*Variants:$m" lab $f allocs $variant > "$R/disasm/$f-$m-allocs-instrumented.txt"
      fi
    done
  done
fi

if has allocs; then
  log "allocs"
  mkdir -p "$R/allocs"
  for round in 1 2; do for f in $(order $round); do lab $f allocs > "$R/allocs/$f-r$round.txt"; done; done
  for f in "${TFMS[@]}"; do
    DOTNET_TieredPGO=0 lab $f allocs > "$R/allocs/$f-pgo0.txt"
    DOTNET_TieredCompilation=0 lab $f allocs > "$R/allocs/$f-tc0.txt"
    DOTNET_JitStdOutFile=/tmp/x.txt DOTNET_JitDisasmSummary=1 DOTNET_JitDisasm="*Variants:*" lab $f allocs > "$R/allocs/$f-instrumented.txt"
  done
fi

if has bdn; then
  log "bdn"
  mkdir -p "$R/bdn"
  bdn() { dotnet "$W/artifacts/bin/Bench/release_$1/Bench.dll" "${@:3}" --artifacts "$R/bdn/$2" > "$R/bdn/$2.txt" 2>&1; }
  for round in 1 2; do for f in $(order $round); do bdn $f "$f-default-r$round" --filter '*'; done; done
  SUBSET=('*.Price' '*.NoHelper' '*.Local' '*.ForeachInterface' '*.LambdaCapture')
  for round in 1 2; do for f in $(order $round); do
    DOTNET_TieredPGO=0 bdn $f "$f-pgo0-r$round" --filter "${SUBSET[@]}"
    DOTNET_TieredCompilation=0 bdn $f "$f-tc0-r$round" --filter "${SUBSET[@]}"
  done; done
fi

if has startup; then
  log "startup: publish R2R and Native AOT"
  mkdir -p "$R/startup"
  rm -f "$R"/startup/*.txt   # the runs below append, so start from empty files on a rerun
  for f in "${TFMS[@]}"; do
    dotnet publish src/Lab -c Release -f $f -r linux-x64 --self-contained false -p:PublishReadyToRun=true -o "$W/pub/r2r-$f" > "$R/startup/publish-r2r-$f.txt" 2>&1
    dotnet publish src/Lab -c Release -f $f -r linux-x64 -p:PublishAot=true -o "$W/pub/aot-$f" > "$R/startup/publish-aot-$f.txt" 2>&1
  done
  ls ~/.nuget/packages | grep -iE 'ilcompiler|crossgen' | while read -r p; do echo "$p: $(ls ~/.nuget/packages/$p | tr '\n' ' ')"; done > "$R/startup/toolchain-packages.txt"
  ls -l "$W"/pub/aot-*/Lab >> "$R/startup/toolchain-packages.txt"
  run1() { # run1 <label> <exe> [env...]
    local label=$1 exe=$2; shift 2
    env "$@" LAUNCH_US=$(( $(date +%s%N) / 1000 )) "$exe" warmup 1 >> "$R/startup/$label.txt"; echo "---" >> "$R/startup/$label.txt"
  }
  log "startup: 30 rounds"
  for round in $(seq 1 30); do for f in $(order $round); do
    run1 "$f-jit" "$W/artifacts/bin/Lab/release_$f/Lab"
    run1 "$f-r2r" "$W/pub/r2r-$f/Lab"
    run1 "$f-aot" "$W/pub/aot-$f/Lab"
    LAUNCH_US=$(( $(date +%s%N) / 1000 )) "$W/artifacts/bin/Lab/release_$f/Lab" warmup 1 - control >> "$R/startup/$f-jit-control.txt"; echo "---" >> "$R/startup/$f-jit-control.txt"
  done; done
  log "startup: setting variants, 10 rounds"
  for round in $(seq 1 10); do for f in $(order $round); do
    run1 "$f-jit-tc0" "$W/artifacts/bin/Lab/release_$f/Lab" DOTNET_TieredCompilation=0
    run1 "$f-jit-pgo0" "$W/artifacts/bin/Lab/release_$f/Lab" DOTNET_TieredPGO=0
    run1 "$f-jit-r2r0" "$W/artifacts/bin/Lab/release_$f/Lab" DOTNET_ReadyToRun=0
  done; done
fi

if has promote; then
  log "promote"
  mkdir -p "$R/promote"
  for f in "${TFMS[@]}"; do
    lab $f promote > "$R/promote/$f-workstation.txt"
    DOTNET_gcServer=1 lab $f promote > "$R/promote/$f-server.txt"
  done
fi

if has load; then
  log "load: fixed rate, 30 s x 5"
  mkdir -p "$R/load"
  RATE=${RATE:-2000000}; SECS=${SECS:-30}; REPS=${REPS:-5}
  for round in $(seq 1 "$REPS"); do for f in $(order $round); do
    lab $f load "$SECS" 4 200000 10 "$RATE" > "$R/load/$f-workstation-r$round.txt"
    DOTNET_gcServer=1 lab $f load "$SECS" 4 200000 10 "$RATE" > "$R/load/$f-server-r$round.txt"
    if [[ $f == net8.0 ]]; then flip=1; else flip=0; fi
    DOTNET_gcServer=1 DOTNET_GCDynamicAdaptationMode=$flip lab $f load "$SECS" 4 200000 10 "$RATE" > "$R/load/$f-server-datas$flip-r$round.txt"
  done; done
  if [[ ${SATURATE:-1} == 1 ]]; then
    log "load: saturated variant, 10 s x 3"
    for round in 1 2 3; do for f in $(order $round); do
      lab $f load 10 4 200000 10 0 > "$R/load/$f-workstation-saturated-r$round.txt"
      DOTNET_gcServer=1 lab $f load 10 4 200000 10 0 > "$R/load/$f-server-saturated-r$round.txt"
    done; done
  fi
fi

if has handles; then
  log "handles sidebar"
  mkdir -p "$R/handles"
  rm -f "$R"/handles/*.txt   # appended below, as for startup
  for round in $(seq 1 5); do for f in $(order $round); do
    for n in 0 100000 1000000; do lab $f handles $n >> "$R/handles/$f-$n.txt"; echo "---" >> "$R/handles/$f-$n.txt"; done
  done; done
fi

if has followup; then
  # Follow-up on the open questions (results/hypotheses.md H18-H22), added after the main run.
  log "followup"
  F="$R/followup"; mkdir -p "$F"
  for f in "${TFMS[@]}"; do
    # H18: tier sequence for methods with and without a loop, OSR on and off
    DOTNET_JitStdOutFile="$F/summary-allocs-$f-default.txt" DOTNET_JitDisasmSummary=1 lab $f allocs > "$F/allocs-$f-default.txt"
    DOTNET_TC_OnStackReplacement=0 DOTNET_JitStdOutFile="$F/summary-allocs-$f-osr0.txt" DOTNET_JitDisasmSummary=1 lab $f allocs > "$F/allocs-$f-osr0.txt"
    DOTNET_TC_OnStackReplacement=0 DOTNET_JitStdOutFile="$F/summary-warmup-$f-osr0.txt" DOTNET_JitDisasmSummary=1 lab $f warmup 1 > /dev/null
    # H19: allocation with PGO off, and disassembly of both foreach methods
    DOTNET_TieredPGO=0 lab $f allocs > "$F/allocs-$f-pgo0.txt"
    for m in ForeachEnumerableList ForeachEnumerableArray NoHelperCents; do
      DOTNET_JitStdOutFile="$F/$f-$m.asm" DOTNET_JitDisasm="*Variants:$m" lab $f allocs $m > /dev/null
    done
  done
  # H19, H20: BenchmarkDotNet, defaults and PGO off, two rounds
  FSUB=('*.NoHelper' '*.NoHelperCents' '*.ForeachEnumerableList' '*.ForeachEnumerableArray')
  for round in 1 2; do for f in $(order $round); do
    dotnet "$W/artifacts/bin/Bench/release_$f/Bench.dll" --filter "${FSUB[@]}" --artifacts "$F/bdn-$f-default-r$round" > "$F/bdn-$f-default-r$round.txt" 2>&1
    DOTNET_TieredPGO=0 dotnet "$W/artifacts/bin/Bench/release_$f/Bench.dll" --filter "${FSUB[@]}" --artifacts "$F/bdn-$f-pgo0-r$round" > "$F/bdn-$f-pgo0-r$round.txt" 2>&1
  done; done
  # H22: 10 more workstation fixed-rate runs on .NET 10 and 11, alternating
  mkdir -p "$F/load"
  for round in $(seq 1 10); do
    if (( round % 2 == 1 )); then seq="net10.0 net11.0"; else seq="net11.0 net10.0"; fi
    for f in $seq; do lab $f load 30 4 200000 10 2000000 > "$F/load/$f-workstation-r$round.txt"; done
  done
fi

if has followup2; then
  # Second follow-up (results/hypotheses.md H23-H24), added after the review pass.
  log "followup2"
  F="$R/followup2"; mkdir -p "$F/load"
  # H23: is the 10/11 slowdown specific to decimal? Three alternating rounds, defaults and PGO off.
  FSUB=('*.NoHelper' '*.NoHelperCents')
  for round in 1 2 3; do for f in $(order $round); do
    dotnet "$W/artifacts/bin/Bench/release_$f/Bench.dll" --filter "${FSUB[@]}" --artifacts "$F/bdn-$f-default-r$round" > "$F/bdn-$f-default-r$round.txt" 2>&1
    DOTNET_TieredPGO=0 dotnet "$W/artifacts/bin/Bench/release_$f/Bench.dll" --filter "${FSUB[@]}" --artifacts "$F/bdn-$f-pgo0-r$round" > "$F/bdn-$f-pgo0-r$round.txt" 2>&1
  done; done
  # H24: workstation pause share, all four runtimes, 12 rounds, start position rotated each round
  for round in $(seq 1 12); do
    rot=$(( (round - 1) % 4 ))
    seq=("${TFMS[@]:$rot}" "${TFMS[@]:0:$rot}")
    for f in "${seq[@]}"; do
      { echo "startedAt: $(date -u +%FT%TZ)"; lab $f load 30 4 200000 10 2000000; } > "$F/load/$f-workstation-r$round.txt"
    done
  done
fi

log "done"

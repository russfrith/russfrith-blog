#!/usr/bin/env bash
# Summarizes raw output in results/<run> into results/<run>/summary/*.csv.
# Usage: scripts/summarize.sh results/main
set -euo pipefail
R=${1:-results/main}
S="$R/summary"
mkdir -p "$S"
TFMS="net8.0 net9.0 net10.0 net11.0"

# stats <values...> -> n,median,p25,p75,min,max  (nearest-rank percentiles)
stats() {
  printf '%s\n' "$@" | sort -g | awk '
    function rank(p) { i = int(p * NR + 0.999999); if (i < 1) i = 1; if (i > NR) i = NR; return v[i] }
    { v[NR] = $1 }
    END { if (NR == 0) { print "0,,,,,"; exit }
          printf "%d,%s,%s,%s,%s,%s\n", NR, rank(0.5), rank(0.25), rank(0.75), v[1], v[NR] }'
}
vals() { grep -h "^$2: " $1 2>/dev/null | awk -F': ' '{print $2}'; }

if [ -d "$R/startup" ]; then
  out="$S/startup.csv"
  echo "config,metric,n,median,p25,p75,min,max" > "$out"
  for f in $TFMS; do
    for c in jit r2r aot jit-control jit-tc0 jit-pgo0 jit-r2r0; do
      file="$R/startup/$f-$c.txt"; [ -f "$file" ] || continue
      for m in launchToMainUs firstCallUs launchToFirstResultUs steadyNsPerCall settledAtMs; do
        # shellcheck disable=SC2046
        echo "$f-$c,$m,$(stats $(vals "$file" $m))" >> "$out"
      done
    done
  done
fi

if [ -d "$R/load" ]; then
  out="$S/load.csv"
  echo "config,metric,n,median,p25,p75,min,max" > "$out"
  for file in "$R"/load/*-r1.txt; do
    base=$(basename "$file" -r1.txt)
    for m in requestsPerSec gen0 gen1 gen2 collectionsTotal pauseTotalMs pauseMeanMs pauseTimePercent maxSampledPauseMs peakHeapMB peakCommittedMB peakWorkingSetMB; do
      echo "$base,$m,$(stats $(vals "$R/load/$base-r*.txt" $m))" >> "$out"
    done
    echo "$base,heapCountsSeen,$(grep -h '^gcConfigHeapCountSeen' "$R"/load/"$base"-r*.txt | awk -F': ' '{print $2}' | sort -u | tr '\n' ' ')" >> "$out"
  done
fi

if [ -d "$R/handles" ]; then
  out="$S/handles.csv"
  echo "config,metric,n,median,p25,p75,min,max" > "$out"
  for f in $TFMS; do for n in 0 100000 1000000; do
    file="$R/handles/$f-$n.txt"; [ -f "$file" ] || continue
    echo "$f-$n,gen0CollectMedianUs,$(stats $(vals "$file" gen0CollectMedianUs))" >> "$out"
  done; done
fi

if [ -d "$R/bdn" ]; then
  out="$S/bdn.csv"
  echo "run,method,mean,error,stddev,allocated" > "$out"
  for file in "$R"/bdn/*.txt; do
    run=$(basename "$file" .txt)
    grep -E '^\| [A-Za-z]+ +\|' "$file" | grep -v '^| Method' | awk -F'|' -v run="$run" '{
      gsub(/^ +| +$/, "", $2); gsub(/^ +| +$/, "", $3); gsub(/^ +| +$/, "", $4); gsub(/^ +| +$/, "", $5);
      a = $(NF-2); gsub(/^ +| +$/, "", a); print run "," $2 "," $3 "," $4 "," $5 "," a }' >> "$out"
  done
fi

if [ -d "$R/allocs" ]; then
  out="$S/allocs.csv"
  echo "file,variant,phase,bytesPerCall" > "$out"
  for file in "$R"/allocs/*.txt; do
    grep -E '^[A-Za-z]+,(first30|afterWarmup),' "$file" | awk -F, -v f="$(basename "$file" .txt)" '{print f "," $1 "," $2 "," $4}' >> "$out"
  done
fi
if [ -d "$R/followup2" ]; then
  F="$R/followup2"
  # H23: NoHelper (decimal) vs NoHelperCents, per round
  out="$S/followup2-bdn.csv"
  echo "run,method,mean" > "$out"
  for file in "$F"/bdn-*.txt; do
    run=$(basename "$file" .txt)
    grep -E '^\| (NoHelper|NoHelperCents) +\|' "$file" | awk -F'|' -v run="$run" '{
      gsub(/^ +| +$/, "", $2); gsub(/^ +| +$/, "", $3); print run "," $2 "," $3 }' >> "$out"
  done
  # H24: one row per load run, in the order the runs started
  out="$S/followup2-load.csv"
  echo "startedAt,runtime,round,pauseTimePercent,pauseMeanMs,collectionsTotal,requestsPerSec" > "$out"
  for file in "$F"/load/*.txt; do
    base=$(basename "$file" .txt)
    echo "$(grep -h '^startedAt: ' "$file" | cut -d' ' -f2),${base%%-*},${base##*-r},$(vals "$file" pauseTimePercent),$(vals "$file" pauseMeanMs),$(vals "$file" collectionsTotal),$(vals "$file" requestsPerSec)"
  done | sort >> "$out"
fi
echo "wrote $S"

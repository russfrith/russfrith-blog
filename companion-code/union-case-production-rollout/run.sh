#!/usr/bin/env bash
# Runs every scenario inside the SDK container and writes raw output to /results.
# Start it from the host with: docker compose up --build --exit-code-from experiments
set -uo pipefail

R=/results
W=/work
V2S="2twin 2overlap 2distinct"
rm -rf "$W" && cp -r /src "$W" && cd "$W"
mkdir -p "$R"
rm -rf "$R"/*.txt "$R"/stored

bin() { echo "$W/artifacts/v$1${3:-}/bin/$2/release"; }
build() { # build <project> <version> <output file> [extra msbuild args]
  local p=$1 v=$2 out=$3; shift 3
  dotnet build "src/$p" -c Release -nologo -p:ContractVersion="$v" "$@" > "$R/$out" 2>&1
  echo "exit code: $?" >> "$R/$out"
}
wire() { local v=$1; shift; dotnet "$(bin "$v" Wire "${SUFFIX:-}")/Wire.dll" "$@"; }

{ echo "dotnet --version: $(dotnet --version)"; dotnet --list-runtimes; } > "$R/00-versions.txt"

echo "== Building Callers and Wire against each contract version"
for v in 1 $V2S; do
  build Callers "$v" "build-callers-v$v.txt"
  build Wire "$v" "build-wire-v$v.txt"
done

echo "== Scenario 1: caller built against v1, v2 DLL swapped in"
dotnet "$(bin 1 Callers)/Callers.dll" samples > "$R/s1-baseline-v1-caller-v1-dll.txt" 2>&1
for v in $V2S; do
  d="$W/s1-$v"
  rm -rf "$d" && cp -r "$(bin 1 Callers)" "$d"
  cp "$(bin "$v" Contracts)/Contracts.dll" "$d/"
  dotnet "$d/Callers.dll" samples > "$R/s1-v1-caller-v$v-dll.txt" 2>&1
  echo "exit code: $?" >> "$R/s1-v1-caller-v$v-dll.txt"
done

echo "== Scenario 2: same callers recompiled against v2"
for v in $V2S; do
  cp "$R/build-callers-v$v.txt" "$R/s2-recompile-v$v.txt"
  build Callers "$v" "s2-recompile-v$v-warnaserror.txt" -p:TreatWarningsAsErrors=true -p:ArtifactsSuffix=-werror
done

echo "== Mitigation build: consumers updated for NeedsReview"
for v in $V2S; do
  build Callers "$v" "m1-build-callers-updated-v$v.txt" -p:ConsumerUpdated=true -p:ArtifactsSuffix=-updated -p:TreatWarningsAsErrors=true
  build Wire "$v" "m1-build-wire-updated-v$v.txt" -p:ConsumerUpdated=true -p:ArtifactsSuffix=-updated -p:TreatWarningsAsErrors=true
  dotnet "$(bin "$v" Callers -updated)/Callers.dll" samples > "$R/m1-updated-caller-v$v-dll.txt" 2>&1
done

echo "== Scenario 3: old HTTP client, new server (and updated clients for the mitigation)"
declare -A PORT
port=5100
PIDS=""
for v in 1 $V2S; do
  PORT[$v]=$port
  wire "$v" serve $port & PIDS="$PIDS $!"
  port=$((port + 1))
done
for v in 1 $V2S; do
  for _ in $(seq 1 60); do curl -sf "http://localhost:${PORT[$v]}/health" > /dev/null && break; sleep 0.5; done
done
wire 1 fetch "http://localhost:${PORT[1]}" > "$R/s3-baseline-v1-client-v1-server.txt" 2>&1
for v in $V2S; do
  wire 1 fetch "http://localhost:${PORT[$v]}" > "$R/s3-v1-client-v$v-server.txt" 2>&1
  # Consumers first: the updated client talks to the old server, then to the new one.
  SUFFIX=-updated wire "$v" fetch "http://localhost:${PORT[1]}" > "$R/m1-updated-v$v-client-v1-server.txt" 2>&1
  SUFFIX=-updated wire "$v" fetch "http://localhost:${PORT[$v]}" > "$R/m1-updated-v$v-client-v$v-server.txt" 2>&1
done
kill $PIDS 2>/dev/null; wait 2>/dev/null

echo "== Scenario 4: stored JSON in both directions"
wire 1 write "$R/stored/v1" > "$R/s4-write-v1.txt" 2>&1
for v in $V2S; do
  wire "$v" write "$R/stored/v$v" > "$R/s4-write-v$v.txt" 2>&1
  wire 1 read "$R/stored/v$v" > "$R/s4-v1-reads-v$v.txt" 2>&1
  wire "$v" read "$R/stored/v1" > "$R/s4-v$v-reads-v1.txt" 2>&1
  SUFFIX=-updated wire "$v" read "$R/stored/v1" > "$R/m1-updated-v$v-reads-v1.txt" 2>&1
  SUFFIX=-updated wire "$v" read "$R/stored/v$v" > "$R/m1-updated-v$v-reads-v$v.txt" 2>&1
done

echo "== Scenario 5: queue consumer (v2 publisher, v1 consumer)"
for v in 2twin 2overlap 2distinct; do
  build Queue "$v" "build-queue-v$v.txt"
done
build Queue 1 "build-queue-v1.txt"
RUN_ID=$(date +%s)
qbin() { echo "$(bin "$1" Queue)/Queue.dll"; }
for v in 2twin 2overlap 2distinct; do
  for ack in nack-requeue auto-ack; do
    q="decisions-$v-$ack-$RUN_ID"
    out="$R/s5-v$v-publisher-v1-consumer-$ack.txt"
    { dotnet "$(qbin "$v")" publish "$AMQP_URI" "$q"; dotnet "$(qbin 1)" consume "$AMQP_URI" "$q" "$ack"; } > "$out" 2>&1
  done
done

echo "== Scenario 6: default(union)"
dotnet "$(bin 1 Callers)/Callers.dll" default > "$R/s6-default.txt" 2>&1

echo "== Scenario 7: a contract written to fail loudly"
build Strict 1 "s7-build-v1.txt"
strict() { dotnet "$(bin "$1" Strict)/Strict.dll" "${@:2}"; }
strict 1 match > "$R/s7-match-baseline-v1-dll.txt" 2>&1
strict 1 write "$R/stored/strict-v1" > "$R/s7-write-v1.txt" 2>&1
strict 1 extra > "$R/s7-extra-property.txt" 2>&1
for v in $V2S; do
  d="$W/s7-$v"
  rm -rf "$d" && cp -r "$(bin 1 Strict)" "$d"
  cp "$(bin "$v" Contracts)/Contracts.dll" "$d/"
  dotnet "$d/Strict.dll" match > "$R/s7-match-v1-caller-v$v-dll.txt" 2>&1
  # Expected to fail: the v1 call to Match has one delegate too few for v2.
  build Strict "$v" "s7-match-recompile-v$v.txt"
  # The v2 writer is the same Strict.dll, run with the v2 contract swapped in; write does not call Match.
  dotnet "$d/Strict.dll" write "$R/stored/strict-v$v" > "$R/s7-write-v$v.txt" 2>&1
  strict 1 read "$R/stored/strict-v$v" > "$R/s7-v1-reads-v$v.txt" 2>&1
  dotnet "$d/Strict.dll" read "$R/stored/strict-v1" > "$R/s7-v$v-reads-v1.txt" 2>&1
done

echo "== Done."

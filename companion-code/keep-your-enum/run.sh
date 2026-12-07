#!/usr/bin/env bash
# Runs every experiment inside the SDK container and writes raw output to /results.
# Start it from the host with: docker compose up --build --exit-code-from experiments
set -uo pipefail

R=/results
W=/work
rm -rf "$W" && cp -r /src "$W" && cd "$W"
mkdir -p "$R"
rm -f "$R"/*.txt

# build <project dir> <csproj name> <label> [msbuild args...]
# Writes the full build output plus the exit code to results/<label>-build.txt.
build() {
  local dir=$1 proj=$2 label=$3; shift 3
  rm -rf "src/$dir/bin" "src/$dir/obj" "$W/out/$label"
  dotnet build "src/$dir/$proj.csproj" -c Release -nologo --no-incremental -o "$W/out/$label" "$@" > "$R/$label-build.txt" 2>&1
  echo "exit code: $?" >> "$R/$label-build.txt"
}
# run <label> <dll>: writes results/<label>-run.txt, only if the build produced the dll.
run() {
  local label=$1 dll=$2
  if [ -f "$W/out/$label/$dll" ]; then
    dotnet "$W/out/$label/$dll" > "$R/$label-run.txt" 2>&1
    echo "exit code: $?" >> "$R/$label-run.txt"
  else
    echo "not run: build failed" > "$R/$label-run.txt"
  fi
}
both() { build "$1" "$2" "$3" "${@:4}"; run "$3" "$2.dll"; }

{ echo "dotnet --version: $(dotnet --version)"; dotnet --list-runtimes; } > "$R/00-versions.txt"

echo "== 0. closed modifier on an enum"
build e00-closed-enum E00 e00-closed-enum

echo "== 1. All named members, no discard arm"
both e01-all-named E01 e01-all-named

echo "== 2. One member missing"
both e02-missing-member E02 e02-missing-member

echo "== 3. Discard arm, before and after adding Cancelled"
both e03-discard-arm E03 e03-discard-before
both e03-discard-arm E03 e03-discard-after -p:Extra=V2

echo "== 4. CS8509 as error, CS8524 suppressed"
both e04-strict-settings E04 e04-strict-before -p:Strict=true
both e04-strict-settings E04 e04-strict-after -p:Strict=true -p:Extra=V2

echo "== 5. Switch statement, same settings"
both e05-switch-statement E05 e05-statement-default -p:Extra=V2
both e05-switch-statement E05 e05-statement-strict -p:Extra=V2 -p:Strict=true

echo "== 6. [Flags] enum"
both e06-flags E06 e06-flags-default
both e06-flags E06 e06-flags-strict -p:Strict=true

echo "== 7. Nullable enum"
both e07-nullable E07 e07-nullable-default
both e07-nullable E07 e07-nullable-strict -p:Strict=true

echo "== 8. Member added in a referenced library, consumer not recompiled"
both e08-consumer Consumer e08-consumer-v1 -p:Strict=true
# Build Lib v2 on its own, then drop its DLL next to the consumer built against v1.
build e08-lib Lib e08-lib-v2 -p:Extra=V2
rm -rf "$W/out/e08-swap" && cp -r "$W/out/e08-consumer-v1" "$W/out/e08-swap"
cp "$W/out/e08-lib-v2/Lib.dll" "$W/out/e08-swap/Lib.dll"
dotnet "$W/out/e08-swap/Consumer.dll" > "$R/e08-swap-run.txt" 2>&1; echo "exit code: $?" >> "$R/e08-swap-run.txt"
# Now recompile the unchanged consumer against v2.
both e08-consumer Consumer e08-consumer-v2-default -p:Extra=V2
both e08-consumer Consumer e08-consumer-v2-strict -p:Extra=V2 -p:Strict=true

echo "== 9. Union and closed hierarchy"
both e09-union-and-closed E09 e09-v1-default
both e09-union-and-closed E09 e09-v2-default -p:Extra=V2
both e09-union-and-closed E09 e09-v2-strict -p:Extra=V2 -p:Strict=true
both e09-union-and-closed E09 e09-v1-strict -p:Strict=true

echo "== 10. Switch statements over a union and a closed hierarchy"
both e10-statements-union-closed E10 e10-statements-default -p:Extra=V2
both e10-statements-union-closed E10 e10-statements-strict -p:Extra=V2 -p:Strict=true

echo "== 11. Member added in a referenced library (union and closed hierarchy), consumer not recompiled"
both e11-consumer Consumer e11-consumer-v1 -p:Strict=true
build e11-lib Lib e11-lib-v2 -p:Extra=V2
rm -rf "$W/out/e11-swap" && cp -r "$W/out/e11-consumer-v1" "$W/out/e11-swap"
cp "$W/out/e11-lib-v2/Lib.dll" "$W/out/e11-swap/Lib.dll"
dotnet "$W/out/e11-swap/Consumer.dll" > "$R/e11-swap-run.txt" 2>&1; echo "exit code: $?" >> "$R/e11-swap-run.txt"
both e11-consumer Consumer e11-consumer-v2-default -p:Extra=V2
both e11-consumer Consumer e11-consumer-v2-strict -p:Extra=V2 -p:Strict=true

echo "== Refactor: enum plus optional fields versus closed hierarchy"
both f01-refactor F01 f01-refactor

echo "Done. Output is in $R"

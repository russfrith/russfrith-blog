#!/usr/bin/env bash
# Builds every configuration, runs every check, and writes the logs and tables
# to /results/net<major>/. Runs inside the SDK container only.
set -uo pipefail

SDK_VERSION=$(dotnet --version)
MAJOR=${SDK_VERSION%%.*}
export TargetFramework="net$MAJOR.0"
case "$(uname -m)" in
    aarch64) RID=linux-arm64 ;;
    *) RID=linux-x64 ;;
esac
STRICT=${REPRO_STRICT:-1}

OUT=/results/net$MAJOR
LOGS=$OUT/logs
rm -rf "$OUT"
mkdir -p "$LOGS"

# Give the results to whoever owns the mounted folder, not to root.
trap 'chown -R "$(stat -c %u:%g /repro)" /results 2>/dev/null || true' EXIT

unexpected=0
ROWS=$OUT/rows.tsv
: >"$ROWS"

# ---------------------------------------------------------------- helpers

# A clean copy of the sources for every row, so nothing is reused between builds.
fresh() {
    rm -rf /work
    mkdir -p /work
    cp -r /repro/src /work/src
    find /work/src -type d \( -name bin -o -name obj \) -prune -exec rm -rf {} +
    cd /work/src || exit 1
}

# dn <log name> <dotnet arguments...>; the log starts with the command that ran.
dn() {
    local log=$LOGS/$1.log
    shift
    echo "\$ TargetFramework=$TargetFramework dotnet $*" >"$log"
    dotnet "$@" -tl:off -nologo >>"$log" 2>&1
    local status=$?
    echo "exit code: $status" >>"$log"
    return $status
}

# Unique IL diagnostics of one severity ("warning" or "error") from a log,
# without the trailing project path that MSBuild appends.
diagnostics() {
    grep -E "(: |analysis )$2 IL[0-9]{4}" "$LOGS/$1.log" 2>/dev/null |
        sed -E 's/ \[[^][]*proj[^][]*\]$//; s/^ +//' | sort -u
}

# "IL2070 x1, IL2075 x2" for the lines on stdin, or "none".
tally() {
    local result
    result=$(grep -oE '(warning|error) IL[0-9]{4}' | awk '{print $2}' | sort | uniq -c |
        awk '{printf "%s%s x%d", sep, $2, $1; sep=", "}')
    echo "${result:-none}"
}

# Compiler (Roslyn analyzer) diagnostics carry (line,column); the trimmer and the
# AOT compiler report "analysis warning" with a line number only.
from_analyzer() { grep -E '\.cs\([0-9]+,[0-9]+\): (warning|error) IL' || true; }
from_publish() { grep -vE '\.cs\([0-9]+,[0-9]+\): (warning|error) IL' || true; }

analyzer_tally() { diagnostics "$1" "$2" | from_analyzer | tally; }
publish_tally() { diagnostics "$1" "$2" | from_publish | tally; }

save_warnings() {
    diagnostics "$1" warning >"$LOGS/$1.warnings.txt"
    [ -s "$LOGS/$1.warnings.txt" ] || rm "$LOGS/$1.warnings.txt"
}

# Size of a publish folder, leaving out debug symbol files.
folder_bytes() {
    find "$1" -type f ! -name '*.pdb' ! -name '*.dbg' -printf '%s\n' | awk '{s+=$1} END {print s+0}'
}
mib() { awk -v b="$1" 'BEGIN {printf "%.2f MiB", b/1048576}'; }

# run_app <log name> <command...>
run_app() {
    local log=$LOGS/$1.log
    shift
    FORMATTER_TYPE=Patterns.CsvFormatter timeout 600 "$@" >"$log" 2>&1
    local status=$?
    echo "exit code: $status" >>"$log"
    return $status
}

# build_and_run <id> <mode: run|selfcontained|trimmed|aot> <project dir> <assembly> [msbuild properties...]
# Sets: B_STATUS (build), R_STATUS (program), SIZE
build_and_run() {
    local id=$1 mode=$2 project=$3 assembly=$4
    shift 4
    local props=() p
    for p in "$@"; do props+=("--property:$p"); done
    fresh
    SIZE="n/a"
    R_STATUS="-"
    case $mode in
        run)
            dn "$id.build" build "$project" "${props[@]}"
            B_STATUS=$?
            [ $B_STATUS -eq 0 ] || return
            run_app "$id.run" dotnet run --no-build --project "$project" "${props[@]}"
            R_STATUS=$?
            ;;
        *)
            case $mode in
                selfcontained) props+=(--property:PublishTrimmed=false) ;;
                trimmed) props+=(--property:PublishTrimmed=true) ;;
                aot) props+=(--property:PublishAot=true) ;;
            esac
            dn "$id.build" publish "$project" -c Release -r "$RID" --self-contained true -o /work/out "${props[@]}"
            B_STATUS=$?
            save_warnings "$id.build"
            [ $B_STATUS -eq 0 ] || return
            SIZE=$(mib "$(folder_bytes /work/out)")
            run_app "$id.run" "/work/out/$assembly"
            R_STATUS=$?
            ;;
    esac
}

# expect <table> <id> <expected> <actual>; sets NOTE when they differ.
expect() {
    NOTE=""
    if [ "$3" != "$4" ]; then
        NOTE=" (expected: $3)"
        unexpected=$((unexpected + 1))
    fi
}

# The "CHECKS: n passed, m failed" line, as "pass (7 of 7)" or "FAIL (3 of 7 pass)".
checks_result() {
    if [ "$B_STATUS" -ne 0 ]; then
        echo "build failed"
        return
    fi
    awk -v st="$R_STATUS" '/^CHECKS:/ {p=$2; f=$4; found=1}
        END { if (!found) print "crashed (exit " st ")";
              else if (f==0) printf "pass (%d of %d)", p, p;
              else printf "FAIL (%d of %d pass)", p, p+f }' "$LOGS/$1.run.log"
}

pattern_outcome() {
    if [ "$B_STATUS" -ne 0 ]; then
        echo "build failed"
        return
    fi
    case $R_STATUS in
        0) echo "works" ;;
        1) echo "silently wrong" ;;
        2) echo "throws" ;;
        *) echo "crashed (exit $R_STATUS)" ;;
    esac
}

# ---------------------------------------------------------------- environment

{
    echo "# Environment (.NET $MAJOR run, recorded inside the container)"
    echo
    echo "- Date (UTC): $(date -u +%Y-%m-%d)"
    echo "- SDK image: \`${SDK_IMAGE:-unknown}\`"
    echo "- SDK version: $SDK_VERSION"
    echo "- Target framework: $TargetFramework, runtime identifier: $RID"
    echo "- Container OS: $(. /etc/os-release && echo "$PRETTY_NAME")"
    echo "- Kernel: $(uname -sr)"
    echo "- CPU: $(awk -F': ' '/model name/ {print $2; exit}' /proc/cpuinfo) ($(nproc) logical processors visible)"
    echo "- Native AOT toolchain already in the image (nothing was installed on top):"
    for tool in clang gcc ld; do
        if command -v "$tool" >/dev/null; then
            echo "  - $tool: $("$tool" --version | head -1)"
        else
            echo "  - $tool: not present"
        fi
    done
    echo "  - zlib1g-dev: $(dpkg-query -W -f='${Version}' zlib1g-dev 2>/dev/null || echo 'not installed')"
    echo
    echo "## Installed runtimes"
    echo
    echo '```'
    dotnet --list-runtimes
    echo '```'
} >"$OUT/environment.md"

echo "== .NET SDK $SDK_VERSION ($RID)"

# ---------------------------------------------------------------- matrix 1

M1=$OUT/matrix1.md
{
    echo "# Matrix 1: value equality (.NET SDK $SDK_VERSION, $RID)"
    echo
    echo "Warning counts are unique diagnostics. Size is the publish folder without symbol files."
    echo
    echo "| Row | Configuration | Analyzer warnings | Publish warnings | Equality checks | Published size |"
    echo "|---|---|---|---|---|---|"
} >"$M1"

# row <id> <expected> <label> <mode> <project> [props...]
row() {
    local id=$1 expected=$2 label=$3 mode=$4 project=$5
    shift 5
    echo "-- matrix 1, row $id: $label"
    build_and_run "m1-$id" "$mode" "$project" ValueEquality "$@"
    local result analyzer publish
    result=$(checks_result "m1-$id")
    analyzer=$(analyzer_tally "m1-$id.build" warning)
    publish=$(publish_tally "m1-$id.build" warning)
    [ "$mode" = run ] && publish="n/a"
    expect m1 "$id" "$expected" "${result%% *}"
    echo "| $id | $label | $analyzer | $publish | $result$NOTE | $SIZE |" >>"$M1"
    printf 'matrix1\t%s\t%s\t%s\t%s\t%s\n' "$id" "$analyzer" "$publish" "$result" "$SIZE" >>"$ROWS"
}

R=ValueEquality.Reflection
row A pass "attribute removed, dotnet run" run $R
row A2 pass "attribute removed, self-contained publish, not trimmed" selfcontained $R
row B FAIL "attribute removed, trimmed" trimmed $R
row C pass "attribute removed, trimmed, unused audit path reads the properties" trimmed $R DirectRead=all
row C2 FAIL "attribute removed, trimmed, unused audit path reads only HazardClass" trimmed $R DirectRead=one
row D pass "attribute present, trimmed" trimmed $R Annotate=true
row E0 FAIL "attribute removed, Native AOT" aot $R
row E pass "attribute present, Native AOT" aot $R Annotate=true
row F FAIL "attribute removed, warning suppressed, trimmed" trimmed $R Suppress=true
row G pass "GetEqualityComponents(), no reflection, trimmed" trimmed ValueEquality.Components
row H0 FAIL "plain record, dotnet run" run ValueEquality.Record
row H FAIL "plain record, trimmed" trimmed ValueEquality.Record
row H2 pass "record with hand-written Equals, trimmed" trimmed ValueEquality.Record CustomEquality=true

# ---------------------------------------------------------------- the warning-code claims

CL=$OUT/claims.md
{
    echo "# Where the Type comes from, and what the annotation covers (.NET SDK $SDK_VERSION, trimmed)"
    echo
    echo "| Row | Shape of the reflection call | Class attribute | Analyzer warnings | Publish warnings | Equality checks |"
    echo "|---|---|---|---|---|---|"
} >"$CL"

# claim <id> <expected> <shape> <attribute: yes|no> [props...]
claim() {
    local id=$1 expected=$2 shape=$3 attribute=$4
    shift 4
    echo "-- claims, row $id"
    build_and_run "claim-$id" trimmed ValueEquality.Reflection ValueEquality "$@"
    local result analyzer publish
    result=$(checks_result "claim-$id")
    analyzer=$(analyzer_tally "claim-$id.build" warning)
    publish=$(publish_tally "claim-$id.build" warning)
    expect claims "$id" "$expected" "${result%% *}"
    echo "| $id | $shape | $attribute | $analyzer | $publish | $result$NOTE |" >>"$CL"
    printf 'claims\t%s\t%s\t%s\t%s\t%s\n' "$id" "$analyzer" "$publish" "$result" "$SIZE" >>"$ROWS"
}

claim V1 FAIL "GetType().GetProperties()" no
claim V2 pass "GetType().GetProperties()" yes Annotate=true
claim V3 FAIL "GetOrAdd factory, type => type.GetProperties()" no Factory=true
claim V4 pass "GetOrAdd factory, type => type.GetProperties()" yes Factory=true Annotate=true
claim V5 pass "factory with the lambda parameter annotated too" yes Factory=true Annotate=true AnnotateLambda=true
claim V6 pass "GetType().GetProperties() asking for NonPublic as well" yes Annotate=true NonPublic=true

# ---------------------------------------------------------------- TrimMode

TM=$OUT/trimmode.md
echo "-- TrimMode"
fresh
dn trimmode.restore restore ValueEquality.Reflection -r "$RID" --property:PublishTrimmed=true
EVALUATED=$(dotnet msbuild ValueEquality.Reflection -getProperty:TrimMode \
    --property:PublishTrimmed=true --property:RuntimeIdentifier="$RID" 2>&1)
{
    echo "# Places where the SDK and its trimming targets set TrimMode"
    grep -rnE "<TrimMode[ >]" "$(dirname "$(command -v dotnet)")/sdk/$SDK_VERSION" \
        /usr/share/dotnet/sdk/"$SDK_VERSION" /root/.nuget/packages/microsoft.net.illink.tasks 2>/dev/null |
        sed -E 's/^ +//' | sort -u
} >"$LOGS/trimmode.targets.txt"
{
    echo "# TrimMode (.NET SDK $SDK_VERSION)"
    echo
    echo "- \`dotnet msbuild -getProperty:TrimMode\` with PublishTrimmed=true and nothing else set: \`${EVALUATED:-(empty)}\`"
    echo "- The default is applied while publishing, by this line in Microsoft.NET.ILLink.targets:"
    grep -m1 -E "<TrimMode .*>full</TrimMode>" "$LOGS/trimmode.targets.txt" |
        sed -E 's#.*/microsoft.net.illink.tasks/([^/]+)/.*:([0-9]+):[[:space:]]*(.*)#  - package version \1, line \2: `\3`#'
    echo
    echo "All rows have the attribute removed and publish with PublishTrimmed=true."
    echo
    echo "| Row | Setting | Analyzer warnings | Publish warnings | Equality checks | ValueEquality.dll compiled | ValueEquality.dll published | Published size |"
    echo "|---|---|---|---|---|---|---|---|"
} >"$TM"

# trim_row <id> <expected> <label> [props...]
trim_row() {
    local id=$1 expected=$2 label=$3
    shift 3
    echo "-- TrimMode, row $id"
    build_and_run "trimmode-$id" trimmed ValueEquality.Reflection ValueEquality "$@"
    local result analyzer publish compiled="n/a" dll="n/a" obj
    result=$(checks_result "trimmode-$id")
    analyzer=$(analyzer_tally "trimmode-$id.build" warning)
    publish=$(publish_tally "trimmode-$id.build" warning)
    obj=ValueEquality.Reflection/obj/Release/$TargetFramework/$RID/ValueEquality.dll
    [ -f "$obj" ] && compiled="$(stat -c %s "$obj") bytes"
    [ -f /work/out/ValueEquality.dll ] && dll="$(stat -c %s /work/out/ValueEquality.dll) bytes"
    expect trimmode "$id" "$expected" "${result%% *}"
    echo "| $id | $label | $analyzer | $publish | $result$NOTE | $compiled | $dll | $SIZE |" >>"$TM"
    printf 'trimmode\t%s\t%s\t%s\t%s\t%s\n' "$id" "$analyzer" "$publish" "$result" "$SIZE" >>"$ROWS"
}

trim_row T1 FAIL "TrimMode not set"
trim_row T2 FAIL "TrimMode=full" TrimMode=full
trim_row T3 pass "TrimMode=partial" TrimMode=partial
trim_row T4 FAIL "TrimMode=partial, app marked IsTrimmable=true" TrimMode=partial IsTrimmable=true

# ---------------------------------------------------------------- how warnings surface

SU=$OUT/surfacing.md
{
    echo "# How trim warnings surface (.NET SDK $SDK_VERSION, attribute removed)"
    echo
    echo "| Row | Command | Exit code | IL warnings | IL errors |"
    echo "|---|---|---|---|---|"
} >"$SU"

# surface <id> <expected exit: 0|fail> <dotnet arguments...>
surface() {
    local id=$1 expected=$2
    shift 2
    echo "-- surfacing, row $id"
    fresh
    dn "surface-$id" "$@"
    local status=$? warnings errors kind=0
    [ $status -ne 0 ] && kind=fail
    warnings=$(diagnostics "surface-$id" warning | tally)
    errors=$(diagnostics "surface-$id" error | tally)
    diagnostics "surface-$id" '(warning|error)' >"$LOGS/surface-$id.diagnostics.txt"
    [ -s "$LOGS/surface-$id.diagnostics.txt" ] || rm "$LOGS/surface-$id.diagnostics.txt"
    expect surfacing "$id" "$expected" "$kind"
    echo "| $id | \`dotnet $*\` | $status$NOTE | $warnings | $errors |" >>"$SU"
    printf 'surfacing\t%s\t%s\t%s\t%s\t-\n' "$id" "$warnings" "$errors" "exit $status" >>"$ROWS"
}

APP=ValueEquality.Reflection
LIB=ValueEquality.Library
PUB=(publish $APP -c Release -r "$RID" --property:PublishTrimmed=true)
surface S1 0 build $APP
surface S2 0 build $APP --property:EnableTrimAnalyzer=true
surface S3 0 build $APP --property:PublishTrimmed=true
surface S4 0 build $LIB
surface S5 0 build $LIB --property:IsTrimmable=true
surface S6 fail build $APP --property:EnableTrimAnalyzer=true --property:WarningsAsErrors=IL2075
surface S7 fail "${PUB[@]}" --property:TreatWarningsAsErrors=true
surface S8 fail "${PUB[@]}" --property:EnableTrimAnalyzer=false --property:WarningsAsErrors=IL2075

# ---------------------------------------------------------------- matrix 2

M2=$OUT/matrix2.md
{
    echo "# Matrix 2: reflection patterns (.NET SDK $SDK_VERSION, $RID)"
    echo
    echo "| Row | Pattern | dotnet run | Trim warnings (analyzer) | Trim warnings (publish) | Trimmed app | AOT warnings (publish) | Native AOT app |"
    echo "|---|---|---|---|---|---|---|---|"
} >"$M2"

# pattern <id> <source folder> <expected trimmed> <expected aot> <label> [props...]
pattern() {
    local id=$1 folder=$2 want_trim=$3 want_aot=$4 label=$5
    shift 5
    echo "-- matrix 2, row $id: $label"
    local base analyzer publish trimmed aot_publish aot note_trim

    build_and_run "m2-$id-run" run Patterns Patterns "Pattern=$folder" "$@"
    base=$(pattern_outcome)
    expect m2 "$id" works "$base"
    base="$base$NOTE"

    build_and_run "m2-$id-trim" trimmed Patterns Patterns "Pattern=$folder" "$@"
    analyzer=$(analyzer_tally "m2-$id-trim.build" warning)
    publish=$(publish_tally "m2-$id-trim.build" warning)
    trimmed=$(pattern_outcome)
    expect m2 "$id" "$want_trim" "$trimmed"
    note_trim=$NOTE

    build_and_run "m2-$id-aot" aot Patterns Patterns "Pattern=$folder" "$@"
    aot_publish=$(publish_tally "m2-$id-aot.build" warning)
    aot=$(pattern_outcome)
    expect m2 "$id" "$want_aot" "$aot"

    echo "| $id | $label | $base | $analyzer | $publish | $trimmed$note_trim | $aot_publish | $aot$NOTE |" >>"$M2"
    printf 'matrix2\t%s\t%s\t%s\t%s\t-\n' "$id" "$analyzer" "$publish" "$trimmed" >>"$ROWS"
    printf 'matrix2-aot\t%s\t-\t%s\t%s\t-\n' "$id" "$aot_publish" "$aot" >>"$ROWS"
}

pattern P1 P1 works works 'Type.GetType with a string literal'
pattern P2a P2a throws throws 'Type.GetType(name from config), missing type is an error'
pattern P2b P2b "silently wrong" "silently wrong" 'Type.GetType(name from config), falls back to a default'
pattern P2c P2c works works 'P2a plus DynamicDependency on the expected type'
pattern P3 P3 throws throws 'Activator.CreateInstance(Type parameter)'
pattern P4a P4a works works 'typeof(T).GetMethod("literal"), then Invoke'
pattern P4b P4b "silently wrong" "silently wrong" 'obj.GetType().GetMethod("literal"), then Invoke'
pattern P5a P5a works throws 'MakeGenericType with a runtime type argument'
pattern P5b P5b works throws 'MakeGenericMethod with a runtime type argument'
pattern P6 P6 "silently wrong" throws 'Assembly.GetTypes() scan for an interface'
pattern P7a P7a throws throws 'System.Text.Json, defaults'
pattern P7b P7a "silently wrong" "silently wrong" 'System.Text.Json, reflection switched back on' \
    JsonSerializerIsReflectionEnabledByDefault=true
pattern P7c P7c works works 'System.Text.Json, source-generated context'

# What PublishTrimmed in the project does to an ordinary dotnet run of P7a.
echo "-- PublishTrimmed and dotnet run"
build_and_run "run-with-publishtrimmed" run Patterns Patterns Pattern=P7a PublishTrimmed=true
WITH_PROP=$(pattern_outcome)
expect surfacing run-with-publishtrimmed throws "$WITH_PROP"
{
    echo
    echo "\`dotnet run\` of pattern P7a with PublishTrimmed=true set on the build: $WITH_PROP$NOTE"
} >>"$SU"
printf 'surfacing\trun-with-publishtrimmed\t-\t-\t%s\t-\n' "$WITH_PROP" >>"$ROWS"

# Versions of the packages the SDK restored to do the trimming and compiling.
{
    echo
    echo "## Packages restored during this run"
    echo
    for p in microsoft.net.illink.tasks microsoft.dotnet.ilcompiler "microsoft.netcore.app.runtime.$RID"; do
        echo "- $p: $(ls "/root/.nuget/packages/$p" 2>/dev/null | tr '\n' ' ')"
    done
} >>"$OUT/environment.md"

# ---------------------------------------------------------------- report

print_tables() {
    local dir=$1 f
    for f in environment matrix1 claims trimmode surfacing matrix2; do
        [ -f "$dir/$f.md" ] && { echo; cat "$dir/$f.md"; }
    done
}

# The .NET 10 run goes last and compares itself with the .NET 11 run, if present.
if [ "$MAJOR" = 10 ] && [ -f /results/net11/rows.tsv ]; then
    {
        echo "# Differences between the .NET 10 and .NET 11 runs"
        echo
        echo "Warnings and outcomes that differ (sizes are listed separately below):"
        echo
        awk -F'\t' 'NR==FNR {a[$1" "$2]=$3" | "$4" | "$5; next}
            { k=$1" "$2; v=$3" | "$4" | "$5
              if (a[k]!=v) {printf "- %s: .NET 10 [%s], .NET 11 [%s]\n", k, v, a[k]; n++} }
            END {if (!n) print "- none"}' /results/net11/rows.tsv "$ROWS"
        echo
        echo "| Matrix 1 row | .NET 10 size | .NET 11 size |"
        echo "|---|---|---|"
        awk -F'\t' '$1!="matrix1" {next} NR==FNR {a[$2]=$6; next} {printf "| %s | %s | %s |\n", $2, $6, a[$2]}' \
            /results/net11/rows.tsv "$ROWS"
    } >/results/comparison.md
    echo
    echo "################ .NET 11 results (results/net11) ################"
    print_tables /results/net11
    echo
    echo "################ .NET 10 results (results/net10) ################"
fi

print_tables "$OUT"
[ "$MAJOR" = 10 ] && [ -f /results/comparison.md ] && { echo; cat /results/comparison.md; }

echo
if [ "$unexpected" -eq 0 ]; then
    echo "All rows matched their expected outcomes (.NET $MAJOR)."
else
    echo "$unexpected row(s) differed from the expected outcome (.NET $MAJOR). Look for '(expected:' above."
    [ "$STRICT" = 1 ] && exit 1
fi
exit 0

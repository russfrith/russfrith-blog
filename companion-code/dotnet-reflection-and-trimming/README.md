# Reflection and trimming: companion code

Runnable code for the post ["Reflection Works Until You Trim"](../../content/posts/dotnet-reflection-and-trimming/index.md). It publishes small console programs with trimming and Native AOT, runs them, and records which ones warn, which ones throw, and which ones quietly return the wrong answer.

## Run it

The only prerequisite on the host is Docker with Compose. No .NET SDK is needed.

```bash
cd companion-code/dotnet-reflection-and-trimming
docker compose run --rm repro
```

That runs the .NET 11 matrices first (as a Compose dependency, so its output isn't streamed), then the .NET 10 matrices, then prints both sets of tables. On the machine listed in `results/host.md` it took roughly a quarter of an hour, most of it publishing. To run only .NET 10:

```bash
docker compose run --rm --no-deps repro
```

The first run pulls two SDK images and restores the runtime and compiler packages from NuGet, so it needs network access.

The command exits non-zero if a .NET 10 row builds or behaves differently from the expected outcome written in `repro.sh`. Differences on .NET 11 are marked in its tables and listed in `results/comparison.md`, but don't fail the run.

## Layout

| Path | What it is |
|---|---|
| `repro.sh` | The whole repro: builds, publishes, runs, writes tables |
| `Dockerfile`, `docker-compose.yml` | Pinned SDK images (tag and digest) |
| `src/ValueEquality.Reflection/` | The reflection-based value-equality base class; MSBuild properties switch the variants |
| `src/ValueEquality.Components/` | The same types with `GetEqualityComponents()` and no reflection |
| `src/ValueEquality.Record/` | The same types as records |
| `src/ValueEquality.Library/` | The base class alone as a library, for the `IsTrimmable` row |
| `src/Shared/Checks.cs` | Seven equality checks shared by the three value-equality projects |
| `src/Patterns/` | One small program per reflection pattern, compiled one at a time |
| `results/` | Captured logs and generated tables |

## Results

Each of `results/net10/` and `results/net11/` contains:

- `matrix1.md`: the value-equality rows (warnings, checks, published size)
- `claims.md`: which warning code appears for which shape of the reflection call
- `trimmode.md`: what `TrimMode` does to the same bug
- `surfacing.md`: where warnings show up and how to turn them into errors
- `matrix2.md`: the reflection patterns under `dotnet run`, trimming and Native AOT
- `environment.md`: SDK image, versions, CPU
- `logs/`: the command, output and exit code for every build and run

`results/host.md` records the Docker and host details. It was written by hand, because the container can't see them. Sizes are observations from one machine in a container, not benchmarks.

## Variants

The reflection project takes these properties, so a single row can be reproduced inside any matching SDK container:

| Property | Effect |
|---|---|
| `Annotate=true` | Adds `[DynamicallyAccessedMembers(PublicProperties)]` to the base class |
| `DirectRead=all` / `one` | Adds an `--audit` path (never executed by the repro) that reads properties directly |
| `Suppress=true` | Hides IL2075 with `UnconditionalSuppressMessage` (deliberately wrong) |
| `Factory=true` | Moves the reflection into a `GetOrAdd` factory lambda |
| `AnnotateLambda=true` | Annotates that lambda's parameter |
| `NonPublic=true` | Adds `BindingFlags.NonPublic` to the call |

For example:

```bash
docker compose run --rm --no-deps --entrypoint bash repro -c \
  "cp -r /repro/src /tmp/src && cd /tmp/src && dotnet publish ValueEquality.Reflection -c Release -r linux-x64 -p:PublishTrimmed=true -p:Annotate=true -o /tmp/out && /tmp/out/ValueEquality"
```

On an Arm64 machine, use `linux-arm64`. The recorded results are from x64 only.

`ReflectedPropertyNames()` in the base class is a diagnostic added for this repro. It goes through the same reflection call that equality uses, so it reports what equality can see without preserving anything extra.

## Native AOT prerequisites

The images are the `-aot` flavor of the official SDK image, which already contains the native toolchain, so nothing extra is installed. The .NET 10 image has clang and the zlib development package; the .NET 11 image has gcc instead of clang. Exact versions are in each `environment.md`.

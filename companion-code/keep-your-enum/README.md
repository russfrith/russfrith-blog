# Keep Your Enum

Companion code for the blog post of the same name. It tests what the C# 15 compiler says about
`enum` switches (CS8509 and CS8524), what happens at runtime when the compiler stays quiet,
how unions and closed hierarchies compare, and what an enum-to-closed-hierarchy refactor
does to System.Text.Json round trips.

## Run it

Everything runs in Docker. No local .NET SDK is needed.

```
docker compose up --build --exit-code-from experiments
```

The container builds every experiment, runs it and writes raw output to `results/`
(about 20 seconds on a warm Docker cache). The image is pinned to
`mcr.microsoft.com/dotnet/sdk:11.0.100` by digest; see the `Dockerfile`.

## What's in here

| Path | What it is |
|---|---|
| `src/e00-*` to `src/e11-*` | One small program per compiler experiment (see the table below) |
| `src/f01-refactor` | The enum with optional fields versus a closed hierarchy, with JSON round trips |
| `Directory.Build.props` | `-p:Extra=V2` adds the `Cancelled` case; `-p:Strict=true` makes CS8509 an error and suppresses CS8524 |
| `run.sh` | The whole experiment, run inside the container |
| `results/` | Raw output from the last run: `<label>-build.txt` (full build output and exit code) and `<label>-run.txt` |

| Experiment | Question |
|---|---|
| e00 | Can an enum be marked `closed`? |
| e01 | Enum switch expression, every member named, no discard arm |
| e02 | Same, one member missing |
| e03 | Same, with a discard arm, before and after adding a member |
| e04 | CS8509 as an error and CS8524 suppressed; `(E)42`, `default`, an enum with no zero member |
| e05 | A switch statement under the same settings |
| e06 | A `[Flags]` enum and a combined value |
| e07 | A nullable enum, with and without a null arm |
| e08 | A member added in a referenced library; consumer recompiled and not recompiled |
| e09 | A union and a closed hierarchy: missing case, null, `default` union |
| e10 | Switch statements over a union and a closed hierarchy, with `Cancelled` added |
| e11 | A case added in a referenced library, for a union and a closed hierarchy; consumer rebuilt and not rebuilt |

Not covered: database persistence. Nothing here talks to a database.

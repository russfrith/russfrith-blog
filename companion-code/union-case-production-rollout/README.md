# You Added a Union Case. Who Breaks in Production?

Companion code for the blog post of the same name. It shows what happens to compiled callers,
HTTP clients and stored JSON when a C# 15 union gains a case and only the producer is upgraded,
and how four mitigations change the outcome.

## Run it

Everything runs in Docker. No local .NET SDK is needed. Compose also starts RabbitMQ 4.2.9 for scenario 5.

```
docker compose up --build --exit-code-from experiments
```

The container builds every combination, runs every scenario and writes raw output to `results/`
(about a minute on a warm Docker cache). The image is pinned to
`mcr.microsoft.com/dotnet/sdk:11.0.100` by digest; see the `Dockerfile`.

## What's in here

| Path | What it is |
|---|---|
| `src/Contracts` | The producer's contract, built four ways with `-p:ContractVersion=` (`1`, `2twin`, `2overlap`, `2distinct`) |
| `src/Shared/Handlers.cs` | Consumer code written against v1. `-p:ConsumerUpdated=true` adds the `NeedsReview` arms |
| `src/Callers` | In-process caller (scenario 1) and the `default(union)` test (scenario 6) |
| `src/Wire` | HTTP server and client, and the stored-JSON writer and reader (scenarios 3 and 4) |
| `src/Queue` | RabbitMQ publisher (v2) and consumer (v1) (scenario 5) |
| `src/Strict` | A contract written to fail loudly: a `Match` method and a union that rejects unknown properties (scenario 7) |
| `run.sh` | The whole experiment, run inside the container |
| `results/` | Raw output from the last run |

Each contract exists in six forms: a union with the structural classifier (`union`), a closed
hierarchy with `$type` (`closed`), a flat DTO (`dto`), and three mitigation variants:
a union with a `kind` discriminator (`tagged`), the same with an `Unknown` case (`open`), and a
closed hierarchy with `IgnoreUnrecognizedTypeDiscriminators` (`lenient`).

## Reading the results

| File prefix | Scenario |
|---|---|
| `s1-` | Caller compiled against v1, v2 `Contracts.dll` copied over it |
| `s2-` | Same callers rebuilt against v2, with and without warnings as errors |
| `s3-` | v1 HTTP client calling each server version |
| `s4-` | v2 writes and v1 reads, and v1 writes and v2 reads; the JSON itself is in `results/stored/` |
| `s5-` | v2 publisher, v1 consumer on RabbitMQ, with nack-and-requeue or auto-ack |
| `s6-` | `default(union)` |
| `s7-` | `Match` with a swapped DLL and a rebuild (the v2 rebuilds are meant to fail), and a strict union with `JsonUnmappedMemberHandling.Disallow` |
| `m1-` | Consumers updated and deployed first |
| `build-` | Build output for each version |

Queue settings for scenario 5: quorum queue, `x-delivery-limit` 2, dead-lettering to `<queue>.dlq` through the default exchange. Queue names get a per-run suffix, so reruns against a still-running broker don't mix messages.

Lines that say "No case matched" or "No branch matched" stand in for consumer code that silently
did nothing.

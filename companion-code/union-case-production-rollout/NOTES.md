# Working notes

Status, decisions and next commands for this experiment. The README explains how to run it.

## Status

- Done: scenarios 1-7 and the four mitigations (`run.sh`). Raw output is in `results/`.
- Draft post written: `content/posts/union-case-production-rollout/index.md` (draft: true).

## Environment

- Image: `mcr.microsoft.com/dotnet/sdk:11.0.100@sha256:df45bb838cf806ad4436aac1bf2246187824dd6b87c7c6d08b35238a33a57112`
- SDK 11.0.100, Microsoft.NETCore.App 11.0.0, Microsoft.AspNetCore.App 11.0.0 (see `results/00-versions.txt`)
- Unions and `closed` need no `LangVersion` setting on the .NET 11 SDK (Microsoft Learn, What's new in C# 15).

## Design decisions

- One Contracts library, four builds selected with `-p:ContractVersion=`:
  - `1`: `Decision = Approved | Rejected`
  - `2twin`: adds `NeedsReview(string Reason)`, the same JSON shape as `Rejected`
  - `2overlap`: adds `NeedsReview(string Reason, [JsonRequired] string Reviewer)`
  - `2distinct`: adds `NeedsReview(string Queue, int Priority)`
- The same outcomes exist three ways: a union with `JsonUnionTypeStructuralClassifier`, a `closed` record hierarchy with `InferClosedTypePolymorphism = true`, and a flat `DecisionDto` with a status string.
- Consumer code (`src/Shared/Handlers.cs`) is written once against v1 and never edited. The "No case matched" strings stand in for code that silently does nothing.
- `2twin` was added after a first run showed the structural classifier refuses the twin-shaped union even when serializing, so a v2 producer with that shape cannot ship. `2overlap` is the twin-like shape a producer can actually ship.
- All JSON uses `JsonSerializerOptions.Web`.
- Mitigations: `tagged` (kind discriminator + custom classifier), `open` (same plus an `Unknown` case), `lenient` (closed with `IgnoreUnrecognizedTypeDiscriminators`), DTO `unknown-status path`, and consumers first (`-p:ConsumerUpdated=true`, `m1-` files).
- Scenario 5: RabbitMQ 4.2.9 (`rabbitmq:4.2-management`, pinned by digest), RabbitMQ.Client 7.3.0. Quorum queue, `x-delivery-limit` 2, dead-letter to `<queue>.dlq`. Consumer modes: `nack-requeue` and `auto-ack`.
- Scenario 7: separate project and `Contracts/Strict.cs`, so scenarios 1-6 are untouched. The v2 build of `src/Strict` fails by design (CS7036); the v2 writer is the v1 `Strict.dll` with the v2 contract swapped in.

## Next commands

```
docker compose up --build --exit-code-from experiments
```

Nothing left to build. Next: author review of the draft.

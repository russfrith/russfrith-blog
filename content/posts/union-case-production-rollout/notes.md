# Cross-session notes: union-case-production-rollout

Temporary handoff notes while switching machines. Delete when the post is published.

## Where things stand (2026-12-08)

- Final review done; ready to publish. `draft: true` until I flip it and update `date`. About 3,050 words (over the brief's 2,200 cap, accepted).
- All scenarios (1-7) and all four mitigations ran. Raw output: `companion-code/union-case-production-rollout/results/`. Status and design decisions: that folder's `NOTES.md`.
- Not pushed. The companion code link resolves only after a push.

## Decisions

- Stay on master; `draft: true` keeps it off the site (the task prompt's "new branch" was wrong).
- Voice: 2022 posts, first person throughout, light humor only where it isn't contrived, structure follows scope. CLAUDE.md punctuation rules still apply.
- Link to the Oct 15 post rather than re-explain CS8509. The only Oct post edit is its release update note.
- Prior coverage (Microsoft change rules, ABP article, csharp-unions-probed) is cited up front as already known; the post claims only the wire, storage, queue and mitigation results as new.

## Open for me

- "What stood out" paragraph was drafted by Claude; I may still edit it lightly.
- Possible follow-up post (not this one): the `Result<T>` angle, e.g. `Result<T> = Ok<T> | Error`. Kept out of this post because it's a different change (the error set grows inside `Error` rather than the union gaining a case), there are no measured results for it, and this draft is already long. A follow-up would need its own experiment: a generic union through the structural classifier, new error codes in v2, old readers, and whether `Result<T>` across an API boundary repeats the overlap misclassification.
- When this post publishes, add a link to it in the update note at the top of the Oct 15 post (it can't link now: it would 404 while this is a draft).

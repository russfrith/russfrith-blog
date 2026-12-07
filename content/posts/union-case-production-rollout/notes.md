# Cross-session notes: union-case-production-rollout

Temporary handoff notes while switching machines. Delete when the post is published.

## Where things stand (2026-12-03)

- Draft written (`index.md`, draft: true). Rewritten 2026-12-04 to be more explanatory: about 2,730 words after the 2026-12-06 cuts (closing rewritten as prose, library advice added, silent-failures paragraph added, four cuts made) by `wc -w` excluding front matter, code blocks and references, over the brief's 2,200 cap. Decide whether to trim.
- All scenarios (1-6) and all four mitigations ran. Raw output: `companion-code/union-case-production-rollout/results/`. Status and design decisions: that folder's `NOTES.md`.
- Committed on master 2026-12-04 (draft, companion code, these notes). Not pushed.

## Decisions

- Stay on master; `draft: true` keeps it off the site (the task prompt's "new branch" was wrong).
- Voice: 2022 posts, first person throughout, light humor only where it isn't contrived, structure follows scope. CLAUDE.md punctuation rules still apply.
- Link to the Oct 15 post rather than re-explain CS8509. Don't edit the Oct post.
- Prior coverage (Microsoft change rules, ABP article, csharp-unions-probed) is cited up front as already known; the post claims only the wire, storage, queue and mitigation results as new.

## Open for me

- Silent-failures paragraph after the queue section (replaced the AUTHOR-TODO comment). Drafted by Claude; I plan to edit it lightly. The closing's second paragraph partly repeats it, so consider trimming one.
- Companion code link: TODO comment to confirm it resolves after push.
- Possible follow-up post (not this one): the `Result<T>` angle, e.g. `Result<T> = Ok<T> | Error`. Kept out of this post because it's a different change (the error set grows inside `Error` rather than the union gaining a case), there are no measured results for it, and the draft is at the word limit. A follow-up would need its own experiment: a generic union through the structural classifier, new error codes in v2, old readers, and whether `Result<T>` across an API boundary repeats the overlap misclassification.
- The Oct 15 post says unions and `closed` are preview, which was accurate when written; Learn (What's new in C# 15, updated 2026-11-19) says they aren't at GA. The new post now says "when I wrote the October post, they still needed a preview language version" (the earlier "my October post now gets wrong" wording was dropped as unfair). Decide whether to add an update note to the Oct post.

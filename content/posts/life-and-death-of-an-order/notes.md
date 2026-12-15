# Editorial notes: life-and-death-of-an-order

Cross-session handoff notes. Not published. Experiment predictions and results live in `companion-code/life-and-death-of-an-order/results/hypotheses.md`; environment, design decisions and run incidents live in that folder's `README.md`.

## Open before publishing

- Clean rerun from a fresh clone (the old "step 5"): not done. A full `docker compose up --build` now takes about three and a half hours plus 20 minutes for `unlimited`. Russ to decide whether it's needed before publishing; the current data is internally consistent.
- On publish: flip `draft`, update `date`, and decide whether to delete this file.

## Resolved, for context

- H20 (decimal-specific slowdown) was rerun as H23: the decimal loop's 10/11 penalty reproduced, the integer-cents comparison stayed inconclusive.
- The "what surprised me" `AUTHOR-TODO` was dropped (2026-12-15); the post has no remaining TODO markers.
- Toub's .NET 11 GC section (the "about 35 times" dependent-handle figure and the list of GC changes) couldn't be re-fetched in the 2026-12-15 review; it rests on the earlier review.
- The old `companion-code/.../NOTES.md` was folded into the companion README and this file, and deleted.

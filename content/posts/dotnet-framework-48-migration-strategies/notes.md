# Editorial notes (cross-session handoff)

Working notes for `content/posts/dotnet-framework-48-migration-strategies/index.md`, so a fresh session on either machine can resume. This file is public. No secrets, client details, business strategy, or pasted source text. Prune resolved items.

## What this post is

- **Goal:** help readers choose a migration strategy for .NET Framework 4.8 systems, including not migrating. Credibility over hype. The decision framework lays out trade-offs instead of taking one side.
- **Audience:** .NET leads and CTOs at mid-size companies still on .NET Framework 4.8.
- **Length:** 2,200 to 2,800 words, `draft: true` (the author alone changes that).
- **Slug:** `dotnet-framework-48-migration-strategies`
- **Branch:** `draft/dotnet-framework-48-migration-strategies`
- **Post:** `content/posts/dotnet-framework-48-migration-strategies/index.md`
- **Notes:** this file
- **Demo code, if any:** `companion-code/dotnet-framework-48-migration-strategies/` (not created yet; keeps code out of the published site)
- **Private research folder:** outside the repo, path not yet confirmed. Nothing in it gets copied here.

## Brief

1. **Usage data:** every public figure on .NET Framework usage (JetBrains State of .NET, Stack Overflow survey, others), with sample, question, and developers vs. organizations. No organization-level percentage unless a source measures organizations. Verify 4.8 lifecycle, .NET 10 LTS, .NET 11 STS, and .NET 8/9 end of support (Nov 10, 2026) on Microsoft pages.
2. **Schools of thought,** steelmanned: big-bang rewrite (Spolsky, Caudill's six rewrite stories); Feathers' incremental approach applied to .NET; strangler fig with YARP and System.Web adapters; branch by abstraction and parallel runs; automated and AI-assisted upgrade; non-migration (stay on 4.8.1 and harden, isolate, retire); any credible school missing from this list. Establish whether .NET Upgrade Assistant or the GitHub Copilot modernization agent is current.
3. **Scenario matrix** (scenario, best-fit strategy, why, main risk): MVC/Web API, Web Forms, WCF, WinForms/WPF, Windows services, shared libraries, no-tests/no-authors apps, vendor-dependent apps, maintenance-only apps. Show real conflicts between schools.
4. **Demo** (skippable): small 4.8 app (MVC, library, WCF service) migrated two ways: tests then project-by-project, and strangler fig with YARP. Report only what was run, with real output.

**Post outline:** hook (how many teams are still on 4.8, and why there is no clean number); data with caveats; schools of thought; scenario matrix; demo findings; when not to migrate; short call to action for an assessment call; References. State once that .NET 8/9 support has ended, so migrations target .NET 10 (LTS) or .NET 11, and that 4.8 has no comparable deadline.

## Rules

- **Citations:** only where a reader would ask "says who?". Read each source in full. Tier 1 documentation and primary authorities; tier 2 individual experience reports, framed as anecdote; tier 3 summaries, not cited. Note vendor interest neutrally. Say so if no independent large-scale case study exists. Aim for 8 to 10 references, one best page per point. Paraphrase; quotes under 15 words, one per source. Inline citations and References must match both ways.
- **Verification:** recheck every statistic, date, and tool claim; remove citations on mundane observations and report the count; run the site build.
- **Style:** `CLAUDE.md` governs (straight quotes, no em-dashes, no "a lot", sparing colons, scoped commits, no AI attribution). Citation format: inline `[[1](#references)]`, numbered list under `## References` with title, URL, author, year.
- **Process:** commit and push after each step.

## Voice (proposed, awaiting author confirmation)

From the three 2022 posts (excluding the later UUIDv7 update). Match tone and structure, never reuse sentences.

- Sentences average 14 to 18 words, plain declaratives, occasional short punchline.
- Conversational but measured; contractions occasional.
- "I" for opinion and experience, "we" for working through a problem, "you" for advice.
- Dry, self-deprecating humor in passing.
- Open with a personal stake or admitted uncertainty, then scope and assumptions.
- Close with a conditional verdict, sometimes a bulleted recommendation list, or a wry admission.
- "Introduction", short topical H2/H3 headings, "Conclusion" or "Wrapping Up".
- Prose first; bullets mainly for recommendations; small tables to show a problem.
- Code fenced with a language, introduced and then explained in plain terms.

## Status

| Step | Status | Date | Machine |
|---|---|---|---|
| Repo and voice review | Done, voice awaiting confirmation | 2026-11-29 | laptop |
| Branch, post folder, front matter, cover | In progress | 2026-11-29 | laptop |
| Usage data research | Not started | | |
| Strategy research | Not started | | |
| Scenario matrix | Not started | | |
| Demo | Not started, awaiting go/skip | | |
| Draft | Not started | | |
| Verify and build | Not started | | |

## Decisions

- Cover is a Pixabay image supplied by the author; caption converted to Markdown because the site omits raw HTML.
- Title and description in front matter are working placeholders.
- Tags and category reuse existing site taxonomy.
- A local `--buildDrafts` test (Hugo 0.159.1) showed a bundle `notes.md` is not published. Recheck with this post. Other bundle files can be published, so demo code stays in `companion-code/`.
- Pushing this branch does not deploy; a pull request to `master` would run the deploy workflow.

## Sources, statistics, dropped sources

None yet. Record each chosen source (title, URL, one neutral line on what it supports), each statistic (source URL, last-verified date), and dropped sources.

## Demo state

Not started. Laptop has Visual Studio 2022 and 2026, .NET Framework 4.8.1 runtime, 4.8 targeting pack, IIS Express, .NET SDK 9 and 11, .NET 10 runtime. Web build components not checked. Desktop not checked.

## Open questions

- Is the voice description right?
- Private research folder path?
- Keep this as the only handoff file (`CLAUDE.md` normally uses `companion-code/<slug>/NOTES.md`)?
- Run the demo or skip it?
- Call to action target: email, LinkedIn, or booking link?
- References: linked titles, or visible URLs?

## Next actions

1. Add the cover image to the post folder, commit, push.
2. Get the answers above and the OK to start research.
3. Preview with `hugo server -D`; build with `hugo`.

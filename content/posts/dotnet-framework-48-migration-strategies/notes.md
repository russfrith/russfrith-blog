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
- **Demo code:** `companion-code/dotnet-framework-48-migration-strategies/` (outside `content/`, so it is not published)
- **Private research folder:** none in use. Temporary research files stay outside the repo.

## Brief

1. **Usage data:** every public figure on .NET Framework usage (JetBrains State of .NET, Stack Overflow survey, others), with sample, question, and developers vs. organizations. No organization-level percentage unless a source measures organizations. Verify 4.8 lifecycle, .NET 10 LTS, .NET 11 STS, and .NET 8/9 end of support (Nov 10, 2026) on Microsoft pages.
2. **Schools of thought,** steelmanned: big-bang rewrite (Spolsky, Caudill's six rewrite stories); Feathers' incremental approach applied to .NET; strangler fig with YARP and System.Web adapters; branch by abstraction and parallel runs; automated and AI-assisted upgrade; non-migration (stay on 4.8.1 and harden, isolate, retire); any credible school missing from this list. Establish whether .NET Upgrade Assistant or the GitHub Copilot modernization agent is current.
3. **Scenario matrix** (scenario, best-fit strategy, why, main risk): MVC/Web API, Web Forms, WCF, WinForms/WPF, Windows services, shared libraries, no-tests/no-authors apps, vendor-dependent apps, maintenance-only apps. Show real conflicts between schools.
4. **Demo** (skippable): small 4.8 app (MVC, library, WCF service) migrated two ways: tests then project-by-project, and strangler fig with YARP. Report only what was run, with real output.

**Post outline:** hook (how many teams are still on 4.8, and why there is no clean number); data with caveats; schools of thought; scenario matrix; demo findings; when not to migrate; short call to action for an assessment call (no email address in the post; the blog already shows it); References. State once that .NET 8/9 support has ended, so migrations target .NET 10 (LTS) or .NET 11, and that 4.8 has no comparable deadline.

## Rules

- **Citations:** only where a reader would ask "says who?". Read each source in full. Tier 1 documentation and primary authorities; tier 2 individual experience reports, framed as anecdote; tier 3 summaries, not cited. Note vendor interest neutrally. Say so if no independent large-scale case study exists. Aim for 8 to 10 references, one best page per point. Paraphrase; quotes under 15 words, one per source. Inline citations and References must match both ways.
- **Verification:** recheck every statistic, date, and tool claim; remove citations on mundane observations and report the count; run the site build.
- **Style:** `CLAUDE.md` governs (straight quotes, no em-dashes, no "a lot", sparing colons, scoped commits, no AI attribution). Citation format: inline `[[1](#references)]`, numbered list under `## References`, linked titles with author and year, as in earlier posts.
- **Process:** commit and push after each step.

## Voice (in use; no corrections from the author)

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
| Repo and voice review | Done | 2026-11-29 | laptop |
| Branch, post folder, front matter | Done; cover image file still missing | 2026-11-29 | laptop |
| Usage data research | Done | 2026-11-29 | laptop |
| Strategy and tooling research | Done | 2026-11-29 | laptop |
| Sample code, tested in Docker and on Windows | Done | 2026-11-29 | laptop |
| Draft with scenario matrix | Done, awaiting author review | 2026-11-29 | laptop |
| Verify and build | Done; cover image file still missing | 2026-11-29 | laptop |

## Decisions

- Cover is a Pixabay image supplied by the author; caption converted to Markdown because the site omits raw HTML.
- Title and description were written with the draft; the author may change them.
- Draft is about 2,800 words including code blocks (2,714 without).
- 17 references. More than the 8 to 10 target because each supports something no other one does. Five repeated or mundane inline citations were removed (24 in the first draft, 19 now).
- No survey percentage is presented as an organization figure.
- Michael Feathers' book was not read. Sprout, wrap and seam are described without citation; check those descriptions against the book.
- Recommendations and the scenario matrix are written in the author's voice and are not sourced. The demo is told in first person although it was run by an assistant on the author's laptop.
- Tags and category reuse existing site taxonomy.
- A local `--buildDrafts` test (Hugo 0.159.1) showed a bundle `notes.md` is not published, confirmed again with this post. Other bundle files can be published, so demo code stays in `companion-code/`.
- The author asked for the code to be run in Docker for testing and snippets, and was unsure whether to keep it in `companion-code/`. It is there so it survives a machine switch.
- Docker on this laptop runs Linux containers only (Windows 11 Home), so .NET Framework code runs on the host and .NET 10 code in containers.
- This post folder is where the post belongs, and this file is the only handoff file.
- On this laptop, `git push` needs `$env:GIT_SSH = "$env:SystemRoot\System32\OpenSSH\ssh.exe"`.
- Pushing this branch does not deploy; a pull request to `master` would run the deploy workflow.

## Statistics (all last verified 2026-11-29)

| Figure | Question and sample | Counts | Source |
|---|---|---|---|
| 35% regularly use .NET Framework (.NET 9 44%, .NET 8 56%) | "What runtimes do you regularly use?", multi-select; .NET respondents in the JetBrains 2025 survey (3,800+, 34 countries) | developers | https://lp.jetbrains.com/the-state-of-dotnet-2025/ |
| .NET Framework 16.4% (all respondents, n=45,841), 18.1% (professionals, n=35,100) | "Extensive development work in over the past year", other frameworks and libraries; all survey takers, not only .NET; self-selected, 65,437 total | developers | https://survey.stackoverflow.co/2024/technology and /2024/methodology |
| No .NET Framework entry found on the 2025 or 2026 technology pages | 2026: 30,903 valid responses; ASP.NET 13.9% and ASP.NET Core 19.9% (n=10,281) do not isolate 4.8 | developers | https://survey.stackoverflow.co/2026/technology/data |

No source found that measures organizations, or 4.8 specifically. Post must not claim an organization-level percentage.

Lifecycle: 4.8 and 4.8.1 list no end date; .NET Framework follows the Windows version it is installed on; 4.8.1 ships with future Windows; 4.6.2 ends Jan 12, 2027; 3.5 SP1 Jan 9, 2029 (https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-framework). .NET 10 LTS (Nov 11, 2025) and .NET 11 STS (Nov 10, 2026) both end Nov 14, 2028; .NET 8 and 9 ended Nov 10, 2026 (https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core).

## Tooling finding

- .NET Upgrade Assistant: deprecated (https://learn.microsoft.com/en-us/dotnet/core/porting/, updated 2026-06-02, and the tool's own overview page).
- The successor docs have been renamed. As of 2026-11-19 the upgrade agent is "GitHub Copilot upgrade" and "GitHub Copilot modernization" covers Azure migration (https://learn.microsoft.com/en-us/dotnet/core/porting/github-copilot-upgrade/overview). Older pages still say "modernization".
- https://learn.microsoft.com/en-us/dotnet/core/porting/framework-overview (updated 2025-09-16) still presents Upgrade Assistant as an option, without a deprecation label.
- Agent needs a Copilot subscription (free tier allowed per the FAQ, updated 2026-09-25). Not tested here.

## Cited sources (read in full), in reference order

| Title | URL | Supports |
|---|---|---|
| The State of .NET 2025 (JetBrains; vendor of .NET tools) | https://lp.jetbrains.com/the-state-of-dotnet-2025/ | 35% developer figure |
| 2024 Developer Survey (Stack Overflow) | https://survey.stackoverflow.co/2024/technology | 16.4% and 18.1% |
| 2026 Developer Survey (Stack Overflow) | https://survey.stackoverflow.co/2026/technology/data | no .NET Framework entry |
| .NET Framework support policy (Microsoft) | https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-framework | 4.8 lifecycle |
| .NET support policy (Microsoft) | https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core | modern .NET dates |
| .NET vs. .NET Framework for server apps (Microsoft, 2026) | https://learn.microsoft.com/en-us/dotnet/standard/choosing-core-framework-server | most existing apps need not migrate; Web Forms is Framework only |
| Things You Should Never Do, Part I (Spolsky, 2000) | https://www.joelonsoftware.com/2000/04/06/things-you-should-never-do-part-i/ | case against rewrites |
| Lessons from 6 software rewrite stories (Caudill, 2019) | https://herbcaudill.com/words/20190219-rewrite-refactor-reinvent | six cases, mixed outcomes |
| Characterization Testing (Feathers, 2016) | https://michaelfeathers.silvrback.com/characterization-testing | record actual behavior |
| Strangler Fig (Fowler, 2024) | https://martinfowler.com/bliki/StranglerFigApplication.html | gradual replacement and its transitional cost |
| Scientist: Measure Twice, Cut Once (Toth, GitHub, 2016) | https://github.blog/developer-skills/application-development/scientist/ | parallel run; unsafe for side effects |
| Get started with incremental migration (Microsoft) | https://learn.microsoft.com/en-us/aspnet/core/migration/fx-to-core/start | YARP proxy, adapters, leaf-first library order |
| Overview of porting from .NET Framework to .NET (Microsoft, 2025) | https://learn.microsoft.com/en-us/dotnet/core/porting/framework-overview | still lists Upgrade Assistant; WinForms and WPF context |
| GitHub Copilot upgrade overview (Microsoft; sells the product) | https://learn.microsoft.com/en-us/dotnet/core/porting/github-copilot-upgrade/overview | current tool |
| Overview of upgrading .NET apps (Microsoft) | https://learn.microsoft.com/en-us/dotnet/core/porting/ | Upgrade Assistant deprecation |
| CoreWCF support policy (Microsoft) | https://dotnet.microsoft.com/en-us/platform/support/policy/corewcf | CoreWCF versions and support |
| Tales from the .NET Migration Trenches (Bogard, 2023-2024) | https://www.jimmybogard.com/tales-from-the-net-migration-trenches/ | one practitioner's account (anecdote) |

No independent large-scale migration case study found in this search; the post says so.

## Dropped sources

- Legacy Seam and Branch By Abstraction (martinfowler.com): read, cut to limit the reference count.
- DraftKings guest post on the AWS blog (https://aws.amazon.com/blogs/modernizing-with-aws/modernizing-legacy-net-applications-draftkings-principles-for-success/): read, cut; one company's account, useful on changed default behavior if a second anecdote is wanted.
- Aggregator, vendor-marketing, and listicle pages from search results (tier 3).
- Sumble technology page: organization counts of unclear method, not a survey.
- JetBrains 2021 to 2023 pages: runtime percentages are only in charts that were not extracted.
- Medium copy of the Caudill essay: refused the fetch; the author's own site has it.
- Feathers' book: not available to read in full here, so only the Characterization Testing article is cited.

## Demo state (run 2026-11-29, laptop, from a clean build)

Rebuild steps are in the sample's README. Environment: Visual Studio 2026 MSBuild, IIS Express 10, Docker 29.9.3 (Linux containers), SDK 10.0.404 in the container, SDK 11 on the host.

- Tests: net48 4 of 4 pass. Naive retarget on net10.0, Windows and Linux: 2 of 4 fail (double formatting "ABC|0.30000000000000004"; encoding 1252 NotSupportedException). The expected newline IndexOf difference did not appear. Fixed library: 4 of 4 on both.
- The library also builds for net48 inside the Linux container; net48 code only ran on the Windows host.
- The old web app built and ran against the migrated library.
- Through the proxy, the home page first returned IIS Express 400 "Invalid Hostname" until AddOriginalHost(true).
- compare.ps1: default JSON casing 3 of 3 differ; casing matched 0 of 3; casing matched with the naive library 1 of 3.
- A net48 WCF client got identical results from the old service and CoreWCF 1.9.1 (basicHttpBinding).
- Not tested: session, authentication, System.Web adapters, HTTPS, database, other bindings, Windows containers, the Copilot upgrade agent.

## Open questions

- Cover image `wolfgang-1958-hamburg-8573427_1280.jpg` is not in the post folder, so the cover is broken until it is copied there (it was in the laptop's Downloads folder).
- Keep the sample in `companion-code/`, or remove it and the post's link to it?
- The companion code link points at `master`, so it resolves only after this branch is merged.

## Next actions

1. Copy the cover image into the post folder and commit it.
2. Author review: voice, first-person demo, recommendations, call to action.
3. Before publishing: recheck dates and tool names (the upgrade tool docs changed in November 2026), and 4.6.2 wording if after January 12, 2027. The author sets `draft: false` and the date.

Commands, from the repo root:

```powershell
git switch draft/dotnet-framework-48-migration-strategies
git submodule update --init      # theme, on a fresh clone
hugo server -D                   # preview
hugo                             # production build, drafts excluded
```

Last build (2026-11-29, Hugo 0.159.1; CI pins 0.158.0): production and draft builds succeeded. The only warning shown by the draft build is about raw HTML in another post. No `.md` file, notes text or sample file reached the output.

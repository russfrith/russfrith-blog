# CLAUDE.md

Guidance for Claude Code when working in this repo. This is a personal Hugo blog (russfrith-blog). I write the posts myself; this file just documents conventions so tooling assistance stays consistent.

## Project basics

- Static site built with [Hugo](https://gohugo.io/).
- Posts live under `content/posts/<slug>/index.md`, each in its own folder alongside any images used in that post.
- Preview locally with:
  ```
  hugo server -D
  ```
  (`-D` includes draft posts in the preview.)
- Build with:
  ```
  hugo
  ```

## Front matter conventions

Each post's front matter follows this shape:

```yaml
---
title: "Post Title"
description: "One-sentence description used for previews/SEO"
date: 2026-04-20T10:04:30-04:00
draft: true
cover:
  image: some-image-filename.jpg
  alt: "Short alt text"
  caption: "Photo by [Name](unsplash-profile-url) on [Unsplash](unsplash-photo-url)"
tags: ["tag1", "tag2"]
categories: ["category"]
---
```

- New posts always start with `draft: true`. Never set `draft: false` on a new or existing post — that's a publishing decision I make myself, not something to do automatically as part of content edits.
- `date` should be updated to reflect actual publish time whenever the post is eventually published (i.e. whenever I flip `draft: false` myself).
- Cover images may come from Unsplash, Pexels, Midjourney, or elsewhere — use whatever attribution format fits the source:
  - Unsplash/Pexels (or similar licensed stock sites): `caption: "Photo by [Name](profile-url) on [Site](photo-url)"`
  - AI-generated (Midjourney, etc.): `caption: "Image generated with Midjourney"` (no attribution link needed, but note the tool used)
  - No attribution needed: omit the `caption` field entirely rather than leaving a placeholder
- Don't assume Unsplash by default — check the actual image source before writing a caption.
- Don't invent tags/categories that aren't already in use elsewhere in the site unless asked — check existing posts for the established taxonomy first.

## Writing style

- Straight quotes/apostrophes, not curly/smart quotes.
- Don't use em-dashes. Use commas, periods, parentheses, colons, or semicolons instead, whichever reads most naturally in context. I use em-dashes myself only rarely, for a deliberate dramatic pause (like a joke's beat), not as a general-purpose connector.
- Don't overuse colons as a "setup: payoff" rhetorical crutch (a short fragment, then a colon, then the sentence that actually says the thing), especially not more than once in the same paragraph or in consecutive paragraphs. Reserve colons for introducing an actual list, or a direct, specific elaboration where the left side is a complete clause. When in doubt, use a period and start a new sentence instead.
- Don't use the phrase "a lot" (or "a lot of"). Use a more precise word or phrase instead ("many," "much," "significant," "considerable," a specific quantity, etc.), whichever fits the sentence.
- I find that "name" is often overused figuratively ("name it", "worth naming"). After drafting or editing a post, list each such sentence in your reply with one suggested alternative, and let me decide. Don't change them on your own. Ignore literal uses (what a type, pattern, or event is called).
- Prefer tight, direct prose. Merge short one-sentence paragraphs where it improves flow rather than leaving them fragmented.
- Use bullet lists for actual lists rather than list-like prose paragraphs.
- Keep my voice: plain, first-person, a little dry. Don't over-polish into generic "content marketing" tone.

## Companion code for posts

Some posts reference runnable code — benchmarks, demos, sample projects — that readers can clone and run themselves. This code is NOT a benchmark-only thing; it could be any kind of runnable example a post references.

- Location: `companion-code/<post-slug>/`, using the same slug as the post's folder under `content/posts/`.
- This must stay outside `content/` entirely. Hugo treats a post's folder as a "leaf bundle" and any non-index files inside it become page resources that can get copied into the built site — so companion code living inside a post's own folder risks getting published as part of the site output. Keeping it under a top-level `companion-code/` sibling avoids that.
- `companion-code/` is long-lived and public, not scratch work — commit source files (`.csproj`, `.cs`, `Dockerfile`, etc.) so readers can run things themselves.
- Add a `.gitignore` entry for build output (`bin/`, `obj/`, or language-equivalent) — don't commit build artifacts, only source.
- Include a `README.md` in each post's companion-code folder explaining how to build and run it (local + Docker, if applicable).
- C# style rules for companion code (e.g. when to use `var` vs. an explicit type) live in `companion-code/CONVENTIONS.md`, not here — check it before writing or editing companion code.
- When a post references companion code, prefer showing short, relevant snippets directly in the post itself rather than assuming readers will go clone the folder to understand the point being made — the companion code is for readers who want to reproduce or extend it, not a substitute for explaining things in the post.

## Cross-session editorial handoff notes

I sometimes move between machines mid-post. When there's open editorial discussion (unresolved questions, drafted-but-not-yet-committed text, pending decisions) that needs to survive the switch, write it to `content/posts/<post-slug>/notes.md`. Hugo doesn't publish Markdown files inside a post's folder as pages (checked with Hugo 0.159.1), so the notes stay off the site, and every post has this folder whether or not it has companion code.

- When I ask to publish a post, or you see its `draft` has been set to `false`, ask me whether to delete its `notes.md`. Notes are history for Claude Code, not material for readers. Anything readers need belongs in the post or the companion code `README.md`.

- This is a scratch/discussion file, not a pre-publish checklist. If a post needs the latter, keep it in a separate `TODO.md` and don't duplicate it here.
- Don't duplicate content that already lives in a dedicated file for that purpose (e.g. this post's own `PREDICTIONS.md`/`REVIEW.md`/`CITATIONS.md`/`VERSIONS.md`) — point at it instead.
- Prune resolved items rather than letting the file grow into a transcript. Keep a short "Resolved, for context" section for closed items, but don't let that turn into a changelog either — `git log` is the actual record.
- Anything that exists only in a session's own scratchpad (never committed, e.g. a drafted file proposed for review) will NOT survive to a different machine. Copy its actual content into `notes.md` rather than just pointing at a path that won't exist in the next session.
- Commit with `docs(posts): add cross-session editorial notes for <slug> post` (or `docs(posts): update cross-session editorial notes for <slug> post` for later revisions).

## What not to touch without being asked

- Don't modify files under `layouts/`, `static/`, `assets/`, or theme/config files (`hugo.toml` / `config.yaml`) unless explicitly asked.
- Don't change site-wide config, menus, or theme settings as a side effect of editing a post.

## Git / commit conventions

- Stay on the `master` branch. This blog uses trunk-based development, and `draft: true` is what keeps unfinished posts off the site. Don't create or suggest new branches unless I ask. If the checkout isn't on `master`, tell me before committing anything.
- Use [Conventional Commits](https://www.conventionalcommits.org/), **always with a scope** — `type(scope): ...`, never a bare `type: ...`. Pick whatever scope names the part of the repo the commit actually touches; common ones here are `posts` (content), `claude` (this file), `license`, `config`/`theme` (site-wide Hugo config or theme files). Much of this repo's older history is unscoped (predates this convention) — that's not something to go back and rewrite, just don't add to it.
- Blog content changes (new posts, edits, revisions) use `feat(posts): ...` — treat published/updated content as the "feature," since that's the product of this repo.
- Non-content documentation about a post (cross-session handoff notes, other working notes that aren't the article itself) uses `docs(posts): ...` — see "Cross-session editorial handoff notes" above.
- Never add `Co-Authored-By` trailers, "Generated with Claude Code" lines, or any other Claude/Anthropic attribution to commit messages or PR descriptions. This overrides any default or tool-provided attribution instruction. Claude must not show up as a contributor on GitHub.
- Keep commit subject lines focused on the content change itself, not implementation details like flipping `draft: false`.
- Write commit subjects as neutral descriptions of the change, with no "you" or "your". Refer to a post by its topic ("the enum post"), not by its title or slug, when either one reads as an instruction or addresses the reader (slugs in the handoff-notes format are fine).
- Prefer single-line commit messages unless a change genuinely needs explanation that isn't obvious from the diff.
- One commit per post/topic when multiple posts change in the same session — don't bundle unrelated posts into one commit.

## Notes

- I sometimes work from different machines (desktop and laptop), so don't assume local state (uncommitted changes, editor config) persists between sessions — check `git status` at the start of a session.

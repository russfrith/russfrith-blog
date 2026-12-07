# Working notes

Status, decisions and next commands for this experiment. The README explains how to run it.

## Status

- Done: experiments e00-e11 and the f01 refactor (`run.sh`). Raw output is in `results/`.
- Draft post: `content/posts/keep-your-enum/index.md` (draft: true).
- Not run: database persistence (the post has an AUTHOR-TODO for it).

## Environment

- Image: `mcr.microsoft.com/dotnet/sdk:11.0.100@sha256:df45bb838cf806ad4436aac1bf2246187824dd6b87c7c6d08b35238a33a57112`
- SDK 11.0.100, Microsoft.NETCore.App 11.0.0 (see `results/00-versions.txt`)
- C# 15 is the default for `net11.0`; unions and `closed` need no `LangVersion` setting (Microsoft Learn, What's new in C# 15).

## Design decisions

- One small program per question, so a build's diagnostics map to one experiment. Variants use `-p:Extra=V2` (adds `Cancelled`) and `-p:Strict=true` (CS8509 error, CS8524 suppressed).
- Handlers are never edited between the "before" and "after" builds.
- The refactor uses a closed hierarchy, not a union: the states are a family that shares an `OrderId` and that the author owns.
- All JSON uses `JsonSerializerOptions.Web` (plus a `JsonStringEnumConverter` variant for the enum).

## Next commands

```
docker compose up --build --exit-code-from experiments
```

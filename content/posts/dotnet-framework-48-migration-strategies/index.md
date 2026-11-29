---
title: "Still on .NET Framework 4.8? Weighing Your Migration Options"
description: "What the usage data can and cannot tell you, the main schools of migration, and when staying put is the better call"
date: 2026-11-29T15:47:31-05:00
draft: true
cover:
  image: wolfgang-1958-hamburg-8573427_1280.jpg
  alt: "Elbphilharmonie in Hamburg by the harbor with iconic glass facade"
  caption: "Image by [Wolfgang Weiser](https://pixabay.com/users/wolfgang-1958-32693390/?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=8573427) from [Pixabay](https://pixabay.com//?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=8573427)"
ShowToc: true
tags: ["dotnet", "csharp", "aspnetcore", "architecture"]
categories: ["programming"]
---

## Introduction

How many teams are really still on .NET Framework 4.8? I wanted to open with a clean number, and I could not find one. The public figures count developers, they lump every version of .NET Framework together, and they come from people who chose to answer a survey. None that I found tells you how many companies run 4.8 in production.

That gap matters if you lead a .NET team or sign off on its budget. "Everyone has moved" and "everyone is still on it" are both comfortable stories, and either can mislead you. This post covers the data, the main migration strategies, where each fits, what happened when I tried two, and when I would leave things alone. I assume a system that earns money today and a team that also ships features.

## What the numbers say

| Source | Who answered | Result for .NET Framework |
|---|---|---|
| JetBrains, 2025[[1](#references)] | .NET respondents, from a report drawing on 3,800+ professionals in 34 countries | 35% regularly use it |
| Stack Overflow, 2024[[2](#references)] | All respondents to that question (45,841) | 16.4% did extensive work with it in the past year |
| Stack Overflow, 2024 | Professional developers (35,100) | 18.1% |

The JetBrains question, "What runtimes do you regularly use?", allowed several answers. The same chart shows 56% using .NET 8 and 44% using .NET 9, so some of the 35% surely work in both worlds. JetBrains also sells .NET tools, and its respondents are not a random draw from the industry.

The Stack Overflow figures count every developer who answered that question, whether or not they write .NET, so comparing 16.4% with 35% tells you nothing about a trend. I did not find a .NET Framework entry in the 2026 technology results. They list ASP.NET and ASP.NET Core, neither of which isolates version 4.8.[[3](#references)]

In short, a meaningful share of surveyed developers still touch .NET Framework. How many organizations that represents, and how many are on 4.8, I cannot tell you. If someone quotes you a percentage of companies, ask who was counted.

## The clock you do and do not have

.NET Framework 4.8 and 4.8.1 have no published end-of-support date. The framework is a Windows component that follows the lifecycle of the Windows version it is installed on, and 4.8.1 will ship with future Windows releases. Check your servers before relaxing, though, because version 4.6.2 reaches end of support on January 12, 2027.[[4](#references)]

Modern .NET runs on a schedule. .NET 8 and .NET 9 reached end of support on November 10, 2026, so a migration started today should target .NET 10, the long-term support (LTS) release, or .NET 11, the standard-term support (STS) release. Both are currently scheduled to end support on November 14, 2028.[[5](#references)] Picking the newer one buys no extra time on this cycle. .NET Framework 4.8 has no comparable deadline.

So you are rarely migrating because 4.8 is about to stop working. You migrate for what you cannot get where you are; you should be able to identify it.

## Schools of thought

### The big-bang rewrite

Joel Spolsky wrote the classic argument against it in 2000, calling a rewrite from scratch "the single worst strategic mistake that any software company can make."[[6](#references)] The reasoning holds up. Ugly code often contains years of bug fixes, a rewrite throws that knowledge away, you stop shipping while you rebuild, and nothing guarantees the second attempt will be better.

The case for rewriting is that incremental change sometimes costs more than it saves, or that the product you need is no longer the product you have. Herb Caudill examined six rewrite stories and found more variety than the rule suggests, from Netscape's damaging rewrite to Basecamp rebuilding successfully while still running its old version. The others include Visual Studio Code and a FreshBooks rewrite that its founder estimated at $7 million. Caudill concludes that when the product you can imagine has drifted far from the one you have, you should build something new beside it rather than replace it outright.[[7](#references)]

Those are product companies changing their products. A platform migration usually aims to behave as before, which brings the cost of a rewrite with little of the upside. I would consider one for a small, well understood application, or one that needs a new user interface anyway.

### Feathers: get it under test, then move it piece by piece

Michael Feathers, author of *Working Effectively with Legacy Code*, describes characterization tests as tests that record what the code actually does, whether or not that is what anyone intended. In Feathers' words, "when a system goes into production, in a way, it becomes its own specification."[[8](#references)] The article adds that the hardest part is breaking dependencies well enough to get the code into a test harness.

In .NET terms, the recipe looks like this:

- Pin current behavior with tests running on .NET Framework.
- Create seams, places where you can change behavior in a test without editing the code at that spot, around clocks, files, databases and `HttpContext`.
- Put new behavior in new methods or classes (sprout), or wrap an old call to add behavior around it (wrap), so untested code changes as little as possible.
- Move projects from the bottom of the dependency graph upward, multi-targeting libraries so old and new applications can share them. Microsoft's incremental guidance prescribes the same leaf-first order for the libraries a migrated route needs.[[9](#references)]

The strength is evidence, since a break on the new runtime shows up in a failing test before a customer sees it. The cost is early weeks with no visible progress, and some code resists testing badly enough that a team gives up. Tests also cover only what you thought to ask.

### Strangler fig with YARP

Martin Fowler named this pattern after vines that grow around a host tree. New pieces take over from the legacy system gradually, and Fowler accepts that you will build temporary architecture to let the two coexist.[[10](#references)] For ASP.NET, that means a new ASP.NET Core application in front, using the YARP reverse proxy to forward everything it does not yet handle to the old application. The System.Web adapters let libraries that depend on types such as `HttpContext` serve both sides.[[9](#references)]

You get value early and can stop partway with a working system. You also run two applications and a proxy, possibly for years. Session state and authentication need deliberate design, and a shared database can keep the halves tightly coupled.

Jimmy Bogard published a first-person account of moving a decade-old codebase from .NET Framework 4.8 to .NET 6 this way. The team went live a little over four months after starting, with few issues at cutover. Writing later about recent teams, Bogard reports migrating about a dozen controllers a week with three or four developers, with testing as the bottleneck.[[11](#references)] Your controllers are not those controllers. I found no independent, large-scale study comparing migration strategies, only first-person and vendor accounts.

### Branch by abstraction and parallel runs

Strangler fig splits a system at its edge. Branch by abstraction splits it inside. You put an interface in front of the part you want to replace, move callers to that interface, build the new implementation behind it, and switch over when ready. A parallel run goes further by executing both implementations, returning the old result, and recording any difference. GitHub's write-up of its Scientist library is a good description, including the important warning that the approach is unsafe for code with side effects.[[12](#references)]

This suits a calculation or permissions engine where wrong answers are expensive, and is poor value for ordinary data entry code.

### Automated and AI-assisted upgrades

The case here is speed. Project files, package references and well-known API replacements are repetitive work, which is what tools are for.

The tool names need care. Microsoft's upgrade overview says .NET Upgrade Assistant is deprecated and no longer actively developed, and points to the GitHub Copilot modernization agent.[[13](#references)] As of November 29, 2026, newer documentation calls the code upgrade agent GitHub Copilot upgrade and sends Azure migration work to GitHub Copilot modernization. Meanwhile, an older porting overview still presents Upgrade Assistant as an option without a deprecation notice.[[14](#references)] I treat the newest page as current and suggest you check again.

Microsoft, which sells Copilot, describes an agent that assesses the solution, writes a plan, applies changes as separate commits and validates builds and tests, working bottom-up, top-down or all at once.[[15](#references)] I did not test it. My view is that it belongs inside one of the other schools. An agent can do much of the typing, but a passing build does not show that behavior survived.

### Not migrating

Microsoft's own server guidance says, "In most cases, you don't need to migrate your existing applications to .NET." It recommends using modern .NET when you extend them.[[16](#references)] This school has three versions:

- **Stay and harden.** Get to 4.8.1 where your Windows versions allow, keep patching and add tests around risky parts.
- **Isolate.** Freeze the old system behind a clear interface and build new capabilities in new services.
- **Retire.** Deleting an application nobody needs is the cheapest migration there is.

The risk is drift. Libraries stop supporting your target, hiring gets harder, and "stay" turns into "never looked again". You can also buy a product to replace a commodity system, or move it to newer infrastructure without changing its framework. Either may solve the actual problem.

## Which strategy for which application

Treat the second column as a position to argue with.

| Scenario | Best starting fit | Why | Main risk |
|---|---|---|---|
| MVC or Web API | Strangler fig with YARP | Routes can move one at a time | Shared session, authentication and data keep the halves coupled |
| Web Forms | Stay, or rewrite screen by screen behind a proxy | Web Forms exists only on .NET Framework[[16](#references)] | A UI rewrite that quietly becomes a product rewrite |
| WCF services | CoreWCF, or a new API beside the old service | CoreWCF can preserve the contract for existing clients | Bindings and security features you rely on may behave differently or be missing |
| WinForms or WPF | Project-by-project upgrade, tool assisted | Both run on .NET, Windows only | Third-party controls that were never ported |
| Windows services | Port to a worker service hosted as a Windows service | The hosting model changes, the job can stay | Service account, paths and startup behavior differ |
| Shared libraries | Multi-target, bottom-up | Old and new applications can consume them during the move | Behavior that differs by runtime |
| No tests, no original authors | Characterization tests first, or leave it alone | You do not know what it does | Spending heavily to rediscover requirements |
| Vendor-dependent | Ask the vendor, then isolate or replace | Your schedule is their schedule | A dependency with no supported path |
| Maintenance only | Stay and harden, or retire | Little change means little return | An unsupported dependency or operating system sneaks up on you |

On WCF, note that CoreWCF has its own support policy, tied to the .NET versions it runs on, and an older minor release ages out months after its successor ships. Plan to keep it updated.[[17](#references)]

### Where the schools disagree

- **Tests first or proxy first?** Tests lower the chance of surprises. A proxy in production shows progress sooner and teaches you from real traffic.
- **Bottom-up or route by route?** Leaf-first is orderly but can take months before users see anything. Route by route upgrades only what comes next, and leaves a mixed codebase for longer.
- **Rewrite or preserve?** Spolsky's argument favors keeping old code. Web Forms forces new UI code anyway, which weakens that argument for the screens but not for the business logic.
- **Big batch or small steps?** Tools make an all-at-once upgrade tempting. Small steps are slower, and much easier to roll back.

## I tried two of them

I built a tiny quoting application on .NET Framework 4.8, with an ASP.NET MVC 5 site, a class library and a WCF service, and migrated it two ways. The [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/dotnet-framework-48-migration-strategies) lets you run it again.

Two caveats come first. I planted behaviors in the library that I expected to differ on modern .NET, so this shows how you catch such things, not how often they occur. Also, my machine runs Linux containers, so the .NET 10 code ran in Docker (and the tests on Windows too), while .NET Framework code ran only on Windows.

### Tests, then project by project

The first test records how a quote reference looked on .NET Framework.

```csharp
[Fact]
public void Reference_embeds_the_total()
{
    Quote quote = _calculator.Calculate("ABC", 3, 0.1);

    Assert.Equal("ABC|0.3", quote.Reference);
}
```

The `_calculator` field is a small subclass that fixes the day of the week. The original method read `DateTime.Today` directly and halved totals on Fridays, so my one change to the legacy logic was a virtual `Today` property. Without that seam, the results would depend on when I ran them.

All four tests passed on .NET Framework 4.8. I then compiled the same source files for .NET 10 with no edits. Two tests failed. This is the relevant output, trimmed:

```text
System.NotSupportedException : No data is available for encoding 1252.
...
Expected: "ABC|0.3"
Actual:   "ABC|0.30000000000000004"
...
Failed!  - Failed:     2, Passed:     2, Skipped:     0, Total:     4
```

The number did not change, but its default text did. If that string is a lookup key, you have a production bug that compiles cleanly. I fixed it with `ToString("G15", ...)` and registered `CodePagesEncodingProvider` for the Windows-1252 export. All four tests then passed on both runtimes, and the old web application ran against the updated library.

I also expected a third failure, from a culture-aware search for `\n` in a string with Windows line endings. Both runtimes returned the same answer. My prediction was wrong, which is a decent argument for running the test.

For WCF, I compiled the same contract and service file against CoreWCF on .NET 10, switching the namespace with `#if NET`. A .NET Framework client got identical results from both services over `basicHttpBinding`, which says nothing about message security or transactions.

### Strangler fig with YARP

The new front end serves one route itself and forwards everything else.

```csharp
// Migrated route: served here.
app.MapGet("/Quote/Get", (string sku, int quantity, double unitPrice) =>
    new QuoteCalculator().Calculate(sku, quantity, unitPrice));

// Everything else still goes to the .NET Framework app.
// Pass the browser's Host header through. Without it the proxy sends
// "host.docker.internal", which IIS Express rejects with a 400.
app.MapForwarder("/{**catch-all}", legacyUrl,
    transforms => transforms.AddOriginalHost(true));
```

The comment records my first failure. The proxy ran in a container, the old site ran in IIS Express on the host, and the home page came back as "Invalid Hostname". Test host names, headers and URLs on day one.

Next, I did a simple parallel run, a script that sends the same three read-only requests to both applications and compares the raw responses. With ASP.NET Core's default JSON settings, all three differed:

```text
legacy: {"Reference":"XYZ|20","Total":20}
modern: {"reference":"XYZ|20","total":20}
```

After matching the old property casing, all three matched. Then I swapped in the unfixed library, and only one of the three differed, because only that input produced a long decimal. A parallel run finds what your traffic exercises and nothing else. The tests and the comparison caught different problems, which is why I would use both.

I did not test session state, authentication, the System.Web adapters, HTTPS or a database, where I would expect much of the real effort. Please do not estimate your project from mine.

## When not to migrate

I would hold off, or say no, when most of these are true:

- The application changes rarely and does its job.
- You cannot identify a business or technical problem that the new platform solves.
- It depends on Web Forms, Windows Workflow Foundation or a vendor library with no supported path, and a rewrite cannot pay for itself.
- Nobody can say what correct behavior is, and nobody will fund finding out.
- A replacement or retirement is already planned.

Staying is a decision, so write it down, with the Windows versions you depend on, the dependencies that could force your hand, an owner and a review date. If you need performance, Linux hosting or libraries that exist only on modern .NET, those are reasons to move, and you can measure whether the move delivered them.

## Conclusion

I found no reliable count of teams on .NET Framework 4.8, and you do not need one. You need to know which applications change, which ones hurt, and what you cannot do today. My recommendations are:

- Inventory applications and dependencies before choosing a strategy, and fix anything below a supported version first,
- Write characterization tests around whatever you intend to move,
- Use a strangler fig for web applications that must stay in production,
- Add parallel runs where wrong answers are expensive and reads can be compared safely,
- Let tools do repetitive work, and verify behavior yourself,
- Leave quiet, working systems alone, with a review date.

If you would like a second opinion, use any of the contact links on this site to set up an assessment call. "Stay where you are" is one of the possible answers.

## References

1. JetBrains. [The State of .NET 2025](https://lp.jetbrains.com/the-state-of-dotnet-2025/), _JetBrains_, 2025.
2. Stack Overflow. [2024 Developer Survey: Technology](https://survey.stackoverflow.co/2024/technology), _Stack Overflow_, 2024.
3. Stack Overflow. [2026 Developer Survey: Technology data](https://survey.stackoverflow.co/2026/technology/data), _Stack Overflow_, 2026.
4. Microsoft. [.NET Framework official support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-framework), _.NET_, 2025.
5. Microsoft. [.NET and .NET Core official support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core), _.NET_, 2026.
6. Joel Spolsky. [Things You Should Never Do, Part I](https://www.joelonsoftware.com/2000/04/06/things-you-should-never-do-part-i/), _Joel on Software_, 2000.
7. Herb Caudill. [Lessons from 6 software rewrite stories](https://herbcaudill.com/words/20190219-rewrite-refactor-reinvent), _herbcaudill.com_, 2019.
8. Michael Feathers. [Characterization Testing](https://michaelfeathers.silvrback.com/characterization-testing), _Michael Feathers_, 2016.
9. Microsoft. [Get started with incremental ASP.NET to ASP.NET Core migration](https://learn.microsoft.com/en-us/aspnet/core/migration/fx-to-core/inc/start), _Microsoft Learn_, 2026.
10. Martin Fowler. [Strangler Fig](https://martinfowler.com/bliki/StranglerFigApplication.html), _martinfowler.com_, 2024.
11. Jimmy Bogard. Tales from the .NET Migration Trenches: [Intro](https://www.jimmybogard.com/tales-from-the-net-migration-trenches/) (2023) and [Turning Off the Lights](https://www.jimmybogard.com/tales-from-the-net-migration-trenches-turning-off-the-lights/) (2024), _Jimmy Bogard_.
12. Jesse Toth. [Scientist: Measure Twice, Cut Once](https://github.blog/developer-skills/application-development/scientist/), _The GitHub Blog_, 2016.
13. Microsoft. [Overview of upgrading .NET apps](https://learn.microsoft.com/en-us/dotnet/core/porting/), _Microsoft Learn_, 2026.
14. Microsoft. [Overview of porting from .NET Framework to .NET](https://learn.microsoft.com/en-us/dotnet/core/porting/framework-overview), _Microsoft Learn_, 2025.
15. Microsoft. [What is GitHub Copilot upgrade?](https://learn.microsoft.com/en-us/dotnet/core/porting/github-copilot-upgrade/overview), _Microsoft Learn_, 2026.
16. Microsoft. [.NET vs. .NET Framework for server apps](https://learn.microsoft.com/en-us/dotnet/standard/choosing-core-framework-server), _Microsoft Learn_, 2026.
17. Microsoft. [The official CoreWCF support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/corewcf), _.NET_, 2026.

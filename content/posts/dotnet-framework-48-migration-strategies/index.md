---
title: "Still on .NET Framework 4.8? Weighing Your Migration Options"
description: "What the usage data can and cannot tell you, the main schools of migration, and when staying put is the better call"
date: 2026-12-03T14:01:06-05:00
draft: false
cover:
  image: wolfgang-1958-hamburg-8573427_1280.jpg
  alt: "Elbphilharmonie in Hamburg by the harbor with iconic glass facade"
  caption: "Image by [Wolfgang Weiser](https://pixabay.com/users/wolfgang-1958-32693390/?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=8573427) from [Pixabay](https://pixabay.com//?utm_source=link-attribution&utm_medium=referral&utm_campaign=image&utm_content=8573427)"
ShowToc: true
tags: ["dotnet", "csharp", "aspnetcore", "architecture"]
categories: ["programming"]
---

## Introduction

How many teams are really still on .NET Framework 4.8? I wanted to open with a reasonably accurate number, but I couldn't find one. The public figures count developers, they lump every version of .NET Framework together, and they come from people who chose to answer a survey. None that I found tells you how many companies run 4.8 in production.

That gap matters if you lead a .NET team or approve its budget, because it is tempting to fill it with an assumption. If you believe nearly every company has moved its systems off 4.8, you may migrate out of fear of falling behind. If you believe plenty of companies still run 4.8 in production, staying may feel safer than it is, and you may put off a move you actually need. This post covers the data, the main migration strategies, where each fits, what happened when I tried two, and when I would leave things alone. I assume a system that earns money today and a team that also ships features.

{{< aside >}}
**A note on names.** .NET Framework, sometimes called the full framework, is the original runtime. It runs only on Windows, and its latest version is 4.8.1. Its cross-platform successor started as .NET Core and dropped "Core" from its name with .NET 5 in 2020. I call that one modern .NET. In this post, ".NET Framework" and "4.8" always mean the original, and version numbers such as .NET 8 or .NET 10 always mean modern .NET.
{{< /aside >}}

## What the numbers say

| Source | Who answered | Result for .NET Framework |
|---|---|---|
| JetBrains, 2025[[1](#references)] | .NET respondents, from a report drawing on 3,800+ professionals in 34 countries | 35% regularly use it |
| Stack Overflow, 2024[[2](#references)] | All respondents to that question (45,841) | 16.4% did extensive work with it in the past year |
| Stack Overflow, 2024 | Professional developers (35,100) | 18.1% |

Neither survey has published an updated .NET Framework figure as of this writing; Stack Overflow dropped the entry from its 2026 results.

The JetBrains question, "What runtimes do you regularly use?", allowed several answers. The same chart shows 56% using .NET 8 and 44% using .NET 9, so some of the 35% surely use .NET Framework and modern .NET side by side. JetBrains also sells .NET tools, and its respondents come largely from its own audience, not a random draw from the industry.

The Stack Overflow figures count every developer who answered that question, whether or not they use any kind of .NET, so comparing 16.4% with 35% tells you nothing about a trend. The 2026 results list ASP.NET (the .NET Framework web stack) and ASP.NET Core (the modern .NET one), neither of which isolates version 4.8.[[3](#references)]

In short, a meaningful share of surveyed developers still touch .NET Framework. How many organizations that represents, and how many are on 4.8, I can't tell you. If someone quotes you a percentage of companies, ask who was counted.

## The clock you do and do not have

.NET Framework 4.8 and 4.8.1 have no published end-of-support date. .NET Framework is a Windows component that follows the lifecycle of the Windows version it is installed on, and 4.8.1 will ship with future Windows releases. Check your servers before relaxing, though, because version 4.6.2 reaches end of support on January 12, 2027.[[4](#references)]

Modern .NET runs on a schedule. .NET 8 and .NET 9 reached end of support on November 10, 2026, so a migration started today should target .NET 10, the long-term support (LTS) release, or .NET 11, the standard-term support (STS) release. Both are currently scheduled to end support on November 14, 2028.[[5](#references)] Picking the newer one buys no extra time on this cycle.

So you are rarely migrating because 4.8 is about to stop working. You migrate for what you can't get where you are; you should be able to identify your reason to move.

## Schools of thought

### The big-bang rewrite

Joel Spolsky wrote the classic argument against it in 2000, calling a rewrite from scratch "the single worst strategic mistake that any software company can make."[[6](#references)] While I have disagreed with some of his conclusions, his reasoning holds up here. Ugly code often contains years of bug fixes, a rewrite throws that knowledge away, you stop shipping while you rebuild, and nothing guarantees the second attempt will be better.

The case for rewriting is that incremental change sometimes costs more than it saves, or that the product you need is no longer the product you have. Herb Caudill examined six rewrite stories and found more variety than the rule suggests, from Netscape's damaging rewrite to Basecamp rebuilding successfully while still running its old version. The others include Visual Studio Code and a FreshBooks rewrite that its founder estimated at $7 million. Caudill concludes that when the product you can imagine has drifted far from the one you have, you should build something new beside it rather than replace it outright.[[7](#references)]

Those are product companies changing their products. A platform migration usually aims to behave as before, which brings the cost of a rewrite with little of the upside. I would consider one for a small, well understood application, or one that needs a new user interface anyway.

### Feathers: get it under test, then move it piece by piece

Michael Feathers, author of *Working Effectively with Legacy Code*, describes characterization tests as tests that record what the code actually does, whether or not that is what anyone intended. In Feathers' words, "when a system goes into production, in a way, it becomes its own specification."[[8](#references)] The same article notes that the hardest part is breaking dependencies well enough to get the code into a test harness.

In .NET terms, the recipe looks like this:

- Pin current behavior with tests running on .NET Framework.
- Create seams around anything a test can't control, such as the current date and time (`DateTime.Now`), files, databases and `HttpContext`. A seam is a place where you can change behavior in a test without editing the code at that spot.
- Put new behavior in new methods or classes (sprout), or wrap an old call to add behavior around it (wrap), so untested code changes as little as possible.
- Move projects from the bottom of the dependency graph upward, multi-targeting libraries so old and new applications can share them. Microsoft's incremental guidance prescribes the same leaf-first order for the libraries a migrated route needs.[[9](#references)]

The strength is evidence, since a break on the new runtime shows up in a failing test before a customer sees it. The cost is early weeks with no visible progress, and some code resists testing badly enough that a team gives up. Tests also cover only what you thought to ask.

### Strangler Fig with YARP

Martin Fowler named the Strangler Fig pattern after vines that grow around a host tree. New pieces take over from the legacy system gradually, and Fowler accepts that you will build temporary architecture to let the two coexist.[[10](#references)] For an ASP.NET application on .NET Framework, that means a new ASP.NET Core application on modern .NET in front, using the YARP reverse proxy to forward everything it does not yet handle to the old application. The System.Web adapters let libraries that depend on types such as `HttpContext` serve both sides.[[9](#references)]

You get value early and can stop partway with a working system. You also run two applications and a proxy, possibly for years. Session state and authentication need deliberate design, and a shared database can keep the halves tightly coupled.

Jimmy Bogard published a first-person account of moving a decade-old codebase from .NET Framework 4.8 to .NET 6 this way. The team went live a little over four months after starting, with few issues at cutover. Writing later about recent teams, Bogard reports migrating about a dozen controllers a week with three or four developers, with testing as the bottleneck.[[11](#references)] Your controllers are not those controllers. I found no independent, large-scale study comparing migration strategies, only first-person and vendor accounts.

### Branch by abstraction and parallel runs

Strangler Fig splits a system at its edge. Branch by abstraction splits it inside. You put an interface in front of the part you want to replace, move callers to that interface, build the new implementation behind it, and switch over when ready. A parallel run goes further by executing both implementations, returning the old result, and recording any difference. GitHub's write-up of its Scientist library is a good description, including the important warning that the approach is unsafe for code with side effects.[[12](#references)]

This suits a calculation or permissions engine where wrong answers are expensive, and is poor value for ordinary data entry code.

### Automated and AI-assisted upgrades

The case here is speed. Project files, package references and well-known API replacements are repetitive work, which is what tools are for.

Microsoft has renamed its upgrade tooling more than once. The original .NET Upgrade Assistant is deprecated.[[13](#references)] Its replacement, an AI agent now called GitHub Copilot upgrade, handles code upgrades, and a separate product, GitHub Copilot modernization, handles moving apps to Azure.[[14](#references)] Some older Microsoft pages still recommend Upgrade Assistant, so check the date on whatever you read.

Microsoft, which sells Copilot, describes an agent that assesses the solution, writes a plan, applies changes as separate commits and validates builds and tests, working bottom-up, top-down or all at once.[[14](#references)] I did not test it. My view is that it belongs inside one of the other schools. An agent can do much of the typing, but a passing build does not show that behavior survived.

### Not migrating

Microsoft's own server guidance says, "In most cases, you don't need to migrate your existing applications to .NET." It recommends using modern .NET when you extend them.[[15](#references)] This school has three versions:

- **Stay and harden.** Get to 4.8.1 where your Windows versions allow, keep patching and add tests around risky parts.
- **Isolate.** Freeze the old system behind a clear interface and build new capabilities in new services.
- **Retire.** Deleting an application nobody needs is the cheapest migration there is.

The risk is drift. Libraries stop supporting your target, hiring gets harder, and "stay" turns into "never looked again". You can also buy a product to replace a commodity system, or move it to newer infrastructure without changing its framework. Either may solve the actual problem.

## Which strategy for which application

This table gives my starting recommendation for common kinds of .NET Framework application. The "Best starting fit" column is my opinion, not a rule, so test it against what you know about your own systems.

| Scenario | Best starting fit | Why | Main risk |
|---|---|---|---|
| MVC or Web API | Strangler Fig with YARP | Routes can move one at a time | Shared session, authentication and data keep the halves coupled |
| Web Forms | Stay, or rewrite screen by screen behind a proxy | Web Forms exists only on .NET Framework[[15](#references)] | A UI rewrite that quietly becomes a product rewrite |
| WCF services | CoreWCF, or a new API beside the old service | CoreWCF can preserve the contract for existing clients | Bindings and security features you rely on may behave differently or be missing |
| WinForms or WPF | Project-by-project upgrade, tool assisted | Both run on modern .NET, Windows only | Third-party controls that were never ported |
| Windows services | Port to a worker service hosted as a Windows service | The hosting model changes, the job can stay | Service account, paths and startup behavior differ |
| Shared libraries | Multi-target, bottom-up | Old and new applications can consume them during the move | Behavior that differs by runtime |
| No tests, no original authors | Characterization tests first, or leave it alone | You don't know what it does | Spending heavily to rediscover requirements |
| Vendor-dependent | Ask the vendor, then isolate or replace | Your schedule is their schedule | A dependency with no supported path |
| Maintenance only | Stay and harden, or retire | Little change means little return | An unsupported dependency or operating system sneaks up on you |

{{< aside >}}
**CoreWCF support.** CoreWCF has its own support policy, tied to the .NET versions it runs on, and an older minor release ages out months after its successor ships. Plan to keep it updated.[[16](#references)]
{{< /aside >}}

### Where the schools disagree

- **Tests first or proxy first?** Tests lower the chance of surprises. A proxy in production shows progress sooner and teaches you from real traffic.
- **Bottom-up or route by route?** Leaf-first is orderly but can take months before users see anything. Route by route upgrades only what comes next, and leaves a mixed codebase for longer.
- **Rewrite or preserve?** Spolsky's argument favors keeping old code. Web Forms forces new UI code anyway, which weakens that argument for the screens but not for the business logic.
- **Big batch or small steps?** Tools make an all-at-once upgrade tempting. Small steps are slower, but each one is easier to test, and when a test fails you know which change caused it and can roll that change back.

## I tried two of them

I built a tiny quoting application on .NET Framework 4.8, with an ASP.NET MVC 5 site, a class library and a WCF service, and migrated it two ways. The [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/dotnet-framework-48-migration-strategies) lets you run it again.

I deliberately wrote library code that I expected to behave differently on modern .NET, so this shows how you catch such problems, not how often they occur.

{{< aside >}}
**Test setup.** .NET Framework needs Windows, and the test laptop runs Windows 11 Home, which can't run Windows containers. The .NET 10 code ran in Linux containers and on Windows, and the .NET Framework code ran directly on Windows.
{{< /aside >}}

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

All four tests, plus a `decimal` control for the first one (see the aside below), passed on .NET Framework 4.8. I then compiled the same source files for .NET 10 with no edits. Two tests failed. This is the relevant output, trimmed:

```text
Failed Pricing.Tests.CharacterizationTests.Export_line_encodes_an_accented_name
  System.NotSupportedException : No data is available for encoding 1252.

Failed Pricing.Tests.CharacterizationTests.Reference_embeds_the_total
  Assert.Equal() Failure: Strings differ
  Expected: "ABC|0.3"
  Actual:   "ABC|0.30000000000000004"

Failed!  - Failed:     2, Passed:     3, Skipped:     0, Total:     5
```

Both failures are documented behavior changes in modern .NET, not .NET bugs, and neither produced a compiler warning. The reference test failed because .NET Core 3.0 changed how a `double` becomes text. .NET Framework rounds to 15 significant digits by default, so three times 0.1 printed as 0.3. Modern .NET prints the shortest string that converts back to exactly the same value, which exposes a rounding error that was always there. The total didn't change, only its text, but if that string is a lookup key, you have a production bug. Formatting with `ToString("G15", ...)` restores the old 15 digits.

The export test failed because modern .NET includes only ASCII, Latin-1 and the Unicode encodings by default. Windows code pages such as 1252 need `CodePagesEncodingProvider` registered at startup, and registering it fixed the export. All five tests then passed on both runtimes, and the old web application ran against the updated library.

{{< aside >}}
**Why a double?** Money belongs in `decimal`, which stores base-10 values such as 0.1 exactly. The .NET Core 3.0 formatting change applies only to `float` and `double`, and the `decimal` control returned "0.3" on both runtimes. I used `double` because plenty of legacy code does, often for prices, rates or measurements, and that is where this change bites. Searching for `double` and `float` values that end up in strings is a cheap first check before a migration.
{{< /aside >}}

I also expected a third failure. .NET 5 changed culture-aware string searches on Windows, and the well-known example is a search for `\n` in text with Windows line endings. Both runtimes returned the same answer here. My prediction was wrong, which is a decent argument for running tests rather than trusting a list of breaking changes.

For WCF, I compiled the same contract and service file against CoreWCF on .NET 10, switching the namespace with `#if NET`. A .NET Framework client got identical results from both services over `basicHttpBinding`, which says nothing about message security or transactions.

### The YARP front end

The new front end is an ASP.NET Core application on .NET 10. It serves one migrated route itself and uses YARP to forward everything else to the old application.

```csharp
// Migrated route: served by .NET 10.
app.MapGet("/Quote/Get", (string sku, int quantity, double unitPrice) =>
    new QuoteCalculator().Calculate(sku, quantity, unitPrice));

// Everything else goes to the .NET Framework app.
app.MapForwarder("/{**catch-all}", legacyUrl,
    transforms => transforms.AddOriginalHost(true));
```

The `AddOriginalHost(true)` call was my first fix. The proxy ran in a container and the old site ran in IIS Express on the host. Without that call, YARP passed along the address it forwarded to, `host.docker.internal`, as the host name, and IIS Express rejected it. The home page came back as "Invalid Hostname". Test host names, headers and URLs on day one.

For a simple parallel run, I wrote a script that sends the same three read-only requests to both applications and compares the raw responses. With ASP.NET Core's default JSON settings, all three differed:

```text
legacy: {"Reference":"XYZ|20","Total":20}
modern: {"reference":"XYZ|20","total":20}
```

The old application wrote property names as declared, and ASP.NET Core uses camelCase by default. After I set the naming policy to match the old output, all three matched. Then I swapped in the unfixed library, and one of the three differed, because only that input produced a total whose text changed. A parallel run finds what your traffic exercises and nothing else. The tests and the comparison caught different problems, which is why I would use both.

I did not test session state, authentication, the System.Web adapters, HTTPS or a database, which is where I would expect much of the real effort. Please do not estimate your project from mine.

## When not to migrate

I would hold off, or say no, when most of these are true:

- The application changes rarely and does its job.
- You can't identify a business or technical problem that the new platform solves.
- It depends on Web Forms, Windows Workflow Foundation or a vendor library with no supported path, and a rewrite can't pay for itself.
- Nobody can say what correct behavior is, and nobody will fund finding out.
- A replacement or retirement is already planned.

Staying is a decision, so write it down, with the Windows versions you depend on, the dependencies that could force your hand, an owner and a review date. If you need performance, Linux hosting or libraries that exist only on modern .NET, those are reasons to move, and you can measure whether the move delivered them.

## Conclusion

I found no reliable count of teams on .NET Framework 4.8, and you don't need one. You need to know which applications change, which ones hurt, and what you cannot do today. My recommendations are:

- Inventory applications and dependencies before choosing a strategy, and fix anything below a supported version first
- Before you move code, record what it does today with characterization tests
- Use a Strangler Fig approach for web applications that must stay in production
- Add parallel runs where wrong answers are expensive and reads can be compared safely
- Let tools do repetitive work, and verify behavior yourself
- Leave quiet, working systems alone, with a review date

Whatever you decide, "stay where you are" belongs on the list of possible answers, and for a quiet, working system it may be the best one.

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
14. Microsoft. [What is GitHub Copilot upgrade?](https://learn.microsoft.com/en-us/dotnet/core/porting/github-copilot-upgrade/overview), _Microsoft Learn_, 2026.
15. Microsoft. [.NET vs. .NET Framework for server apps](https://learn.microsoft.com/en-us/dotnet/standard/choosing-core-framework-server), _Microsoft Learn_, 2026.
16. Microsoft. [The official CoreWCF support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/corewcf), _.NET_, 2026.

---
title: "You Added a Union Case. Who Breaks in Production?"
description: "What happens to compiled callers, HTTP clients, stored JSON and rollbacks when a C# 15 union gains a case, and which mitigations actually help"
date: 2026-12-03T16:00:00-05:00
draft: true
cover:
  image: pexels-javierbalseiro-40149838.jpg
  alt: "A close-up of a vintage industrial control panel with gauges and levers, showcasing retro technology"
  caption: "Photo by [Javier Balseiro](https://www.pexels.com/@javierbalseiro/) on [Pexels](https://www.pexels.com/photo/vintage-industrial-control-panel-with-gauges-40149838/)"
ShowToc: true
tags: ["csharp", "dotnet", "architecture"]
categories: ["programming"]
---

Say a loan service returns a `Decision`, and for years a decision has been either `Approved` or `Rejected`. Now the business wants a third answer, `NeedsReview`, and the team that owns the service adds it and ships a new release. The services, clients and queue consumers that read those decisions belong to other teams, on other release schedules, and they won't all upgrade the same day. So what does each of them do with a `NeedsReview` it has never heard of?

I wrote about C# 15 unions [in October](/posts/the-case-you-forgot-to-handle/). That post was about the compiler. Add a case, rebuild, and the compiler warns you about every `switch` that doesn't handle it. That only works when every piece of code that reads the union gets rebuilt at the same time as the change. This post is about the period in between, when some consumers have the new version and some don't.

## What's already known

Some of this has been covered already, so I'll start with what other people have shown.

- Microsoft's rules for library changes list adding or removing a union case as a disallowed change. It breaks both compiled callers (a binary break) and code that gets rebuilt (a source break), and the rules warn that old code will throw when it meets a value it doesn't expect.[[1](#references)]
- Engincan Veske's ABP article dropped a newer library into an older consumer on .NET 11 RC1 and got a `SwitchExpressionException`.[[2](#references)]
- The csharp-unions-probed repository reproduces that on the released SDK. It also shows that a `default` union holds a null value, and that a union's JSON doesn't record which case it holds.[[3](#references)]

All three stay inside a single process. None of them follows the change out to an HTTP client, a stored document, a message queue or a rollback, and none compares fixes side by side. That's the part I tested.

## The experiment

Everything ran in Docker on the .NET 11.0.100 SDK and runtime 11.0.0, using a pinned `mcr.microsoft.com/dotnet/sdk:11.0.100` image, with System.Text.Json for all serialization (I didn't test Newtonsoft.Json). When I wrote the October post, unions and `closed` hierarchies still needed a preview language version. On the released SDK they don't.[[4](#references)]

Version 1 of the contract looks like this:

```csharp
public sealed record Approved(string ApprovedBy);
public sealed record Rejected(string Reason);

[JsonUnion(TypeClassifier = typeof(JsonUnionTypeStructuralClassifier))]
public union Decision(Approved, Rejected);
```

The attribute needs some explaining. When System.Text.Json writes a union, it writes only the case the union currently holds. An approved decision becomes `{"approvedBy":"alice"}`, and nothing in that JSON says "this is a `Decision`, and the case is `Approved`." To read it back, the serializer needs a *classifier*, a piece of code that looks at the JSON and decides which case it is. The structural classifier ships with .NET and decides by property names: `approvedBy` means `Approved`, `reason` means `Rejected`.

Version 2 adds `NeedsReview`. Because the structural classifier decides by property names, I expected the shape of the new case to matter, so I tried three:

- **Twin:** `NeedsReview(string Reason)`, exactly the same properties as `Rejected`.
- **Overlap:** `NeedsReview(string Reason, string Reviewer)`, sharing `Reason` with `Rejected` and adding a required `Reviewer`.
- **Distinct:** `NeedsReview(string Queue, int Priority)`, sharing nothing with the existing cases.

For comparison, I built the same three outcomes two other ways:

- A `closed` record hierarchy (an abstract base record whose subtypes all live in the same assembly), serialized with `InferClosedTypePolymorphism`. That writes a `$type` property, a *discriminator* that states the subtype outright: `{"$type":"Approved","approvedBy":"alice"}`.[[5](#references)]
- A flat `DecisionDto` class with a `Status` string, the way many APIs model this today.

The consumer code was written once against version 1 and never edited. It handles a decision in four styles, since each behaves differently when a case is missing: a switch expression without a discard arm (no `_ => ...` catch-all), a switch expression with one, a switch statement, and an `if`/`else if` chain.

## What broke, and how

Two tables summarize the results, and the sections after them explain each row. The first covers code running in a single process. "Old DLL" means a caller compiled against version 1 that runs with version 2's DLL dropped in, with no rebuild. "Rebuilt" means the same unchanged source compiled against version 2.

| Handler style | Old DLL, no rebuild | Rebuilt against v2 |
|---|---|---|
| Switch expression, no discard arm | **Throws** | Warning CS8509 |
| Switch expression, discard arm | Runs the fallback, **silently** | No warning |
| Switch statement | Matches nothing, **silently** | No warning |
| `if` / `else if` chain | Matches nothing, **silently** | No warning |

The closed hierarchy behaved the same way in all four styles. The DTO has no compiled union to swap or rebuild, so it isn't in this table.

The second table covers JSON. "Old reader" means a consumer built against version 1 that deserializes data from version 2: an old HTTP client calling the new server, or an old build reading JSON the new build stored.

| New case's shape | Union, structural classifier | Closed hierarchy, `$type` | DTO with status string |
|---|---|---|---|
| Distinct | **Throws** `JsonException` | **Throws** `JsonException` | Deserializes; the client's mapping code decides |
| Overlap | **Silently read as `Rejected`** | **Throws** `JsonException` | Deserializes; the client's mapping code decides |
| Twin | **Fails on the v2 side**: can't write or read any `Decision`, even `Approved` | Works | Works |

Version 2 could read everything version 1 had stored, except in the twin case, where the union couldn't be read at all.

The HTTP client and the stored JSON produced the same results in every case. That makes sense once you think about a rollback: if version 2 writes a `NeedsReview` to the database and you roll back to version 1, version 1 is now an old reader of that data.

### The old DLL

First, the case the other sources covered: a caller compiled against version 1, running with version 2's DLL in place of the old one, no rebuild. This is the less common path (most callers get a new version through a rebuild), but it's what plugins and shared deployments do.

The switch expression without a discard arm threw, as expected. The other three styles didn't throw. The discard arm ran its fallback, and the switch statement and the `if` chain matched nothing and moved on. If your fallback is "log and continue," then every `NeedsReview` is now being logged and continued.

The exception messages also differ. Each line of raw output below shows the type, the sample value, the handler style and the result. The closed hierarchy's message shows the value that slipped through, but the union's shows only the union type:

```
union   | needs-review | switch expression, no discard      | THROWS SwitchExpressionException: Non-exhaustive switch expression failed to match its input. Unmatched value was Contracts.Unions.Decision.
closed  | needs-review | switch expression, no discard      | THROWS SwitchExpressionException: Non-exhaustive switch expression failed to match its input. Unmatched value was NeedsReview { Queue = fraud-team, Priority = 2 }.
```

A `default(Decision)`, such as an unassigned array element, holds no case at all and produces exactly the same union message. Reading the log, you can't tell whether you received a new case or an uninitialized value.

### The rebuild

Rebuilding the same unchanged callers against version 2 produced warning CS8509 ("The switch expression does not handle all possible values of its input type") on each switch expression without a discard arm. The discard arm, the switch statement and the `if` chain got no warning at all. With `TreatWarningsAsErrors` turned on, the build failed. So the October advice holds, but only for code that actually gets rebuilt, and only where it's written as a switch expression without a catch-all.

### The wire

Over HTTP and in storage, the shape of the new case decided everything.

With the **distinct** shape, the old reader failed loudly. Its classifier knows only `Approved` and `Rejected`, and `{"queue":"fraud-team","priority":2}` matches neither, so deserialization threw a `JsonException`.

With the **overlap** shape, the old reader found a match. The JSON contains `reason`, which is `Rejected`'s property, plus a `reviewer` property the old reader has never seen and so ignores. As far as version 1 can tell, that's a `Rejected`:

```
union   | needs-review | wire: {"reason":"manual check requested","reviewer":"bob"}
union   | needs-review | deserialize: Decision holding Rejected Rejected { Reason = manual check requested }
```

Every handler style then rejected the loan, including the one with a discard arm, because by the time the `switch` ran, the value really was a `Rejected`. Nothing threw and nothing was logged. A loan that needed a human to look at it was rejected for "manual check requested."

The **twin** shape failed differently. This time the problem was on the version 2 side, not in an old reader. When two cases have identical properties, no JSON can ever tell them apart, and the structural classifier refuses the whole union type:

```
NotSupportedException: The JsonUnionTypeStructuralClassifier cannot classify union type 'Contracts.Unions.Decision' because the case type 'Contracts.Unions.Rejected' can never be selected uniquely.
```

It does this the first time the type is used, for writing as well as reading. The version 2 server returned a 500 for every decision, including `Approved`. The overlap shape avoided this only because `Reviewer` is required, which gives version 2's classifier a way to tell the two cases apart.

The closed hierarchy never misread anything. Its JSON records the subtype in `$type`, so an old reader that saw `"$type":"NeedsReview"` threw `JsonException: Read unrecognized type discriminator id 'NeedsReview'` for all three shapes. That's loud, but it's correct.

The DTO never failed to deserialize, because a status string accepts any value. That just moves the decision into the client's mapping code. A strict `switch` on the status threw `Unknown status 'NeedsReview'`. The familiar shortcut, `Status == "Approved" ? approve : reject`, silently rejected `NeedsReview`. So with that shortcut, the DTO (which I included as a control) misread the new value in all three shapes, where the union misread it in only one. A DTO isn't safer by itself; it just puts the risky line of code somewhere you can find it with a search.

### The queue

Finally, I published the same messages to a RabbitMQ 4.2.9 queue and read them with a version 1 consumer. The queue was a quorum queue with `x-delivery-limit` set to 2, which tells RabbitMQ to stop redelivering a message after two retries and move it to a dead-letter queue instead. An acknowledgement is how a consumer tells RabbitMQ it has finished with a message, so RabbitMQ can delete it. I ran the consumer two ways:

- **Manual acknowledgement**, where the consumer reports the outcome itself. When handling failed, it called `BasicNack(requeue: true)`, which hands the message back to the queue. Each failing message was delivered three times (the first attempt plus two retries) and then moved to the dead-letter queue, where someone can inspect it.
- **Automatic acknowledgement** (`autoAck: true`), where RabbitMQ treats a message as handled as soon as it's delivered, so a handler that fails afterward has nothing left to retry. The same failures simply disappeared. Afterward, both the queue and the dead-letter queue were empty.

The overlap union didn't fail in either mode. The consumer read it as `Rejected`, handled it successfully and acknowledged it on the first delivery. A retry policy can only help with a message that fails.

### What stood out

What stood out to me wasn't any single result. It was how many of them were silent. With the swapped DLL, three of the four handler styles carried on without a word. The overlap shape was read as `Rejected` by every style, including the one with a discard arm. The consumer with automatic acknowledgement lost its failures, and the one-line status shortcut rejected the new case in all three shapes. The versions that threw, the closed hierarchy and the distinct-shape union, are the ones I'd call the good outcomes, because a loud failure at least tells you something happened. The mitigations that helped old readers worked the same way. The discriminator turned the overlap misread into a `JsonException`, and the unknown path parked the message with its data instead of guessing. Neither made the old reader smarter. They just stopped it from being confidently wrong.

## What the mitigations fix

I tested four common mitigations against the same scenarios:

- **Deploy updated consumers first**, before any producer sends `NeedsReview`.
- **An explicit discriminator.** Every case writes a `kind` property, and a custom classifier picks the case by it instead of by property shape.
- **An explicit unknown path.** The same discriminator, plus an `Unknown` case for any `kind` the classifier doesn't recognize.
- **A contract DTO.** An internal union mapped to a DTO at the edge, so consumers never see the union.

| Mitigation | Fixed | Didn't fix |
|---|---|---|
| Deploy updated consumers first | Updated consumers handled `NeedsReview` from v2 and still read v1 correctly, in process, over HTTP and from storage | Rollback (the old producer is an old reader); consumers you don't control; the twin shape |
| Explicit discriminator | The overlap misread became a loud `JsonException`; the twin shape could be written and read again | Old readers still failed; an old caller with the new DLL still threw |
| Explicit unknown path | Old readers set `NeedsReview` aside with its data intact, for all three shapes | An old caller with the new DLL still threw; `default` still threw; no equivalent for the closed hierarchy |
| Contract DTO mapped from an internal union | Deserialization never failed; the internal union could change shape freely, twin included | Whatever the client's mapping does with an unknown status |

The unknown path was the only mitigation that let an old reader carry on with the new case without misreading it, so here's the gist of it:

```csharp
public sealed record Unknown
{
    public string? Kind { get; init; }

    [JsonExtensionData]
    public Dictionary<string, JsonElement>? Data { get; init; }
}

[JsonUnion(TypeClassifier = typeof(KindClassifier))]
public union OpenDecision(Approved, Rejected, Unknown);
```

`[JsonExtensionData]` collects every property the record doesn't declare, so nothing in the message is lost. Given the overlap shape, an old reader with this union put the decision aside instead of rejecting the loan:

```
open    | needs-review | switch expression with Unknown arm: Parked: Unknown { Kind = NeedsReview, Data = reason: "manual check requested", reviewer: "bob" }
```

It doesn't help inside a single process. There, `NeedsReview` is a real case in the version 2 DLL, not an unknown one, so the old caller's switch still threw. It also doesn't hide the change from the compiler. Rebuilding against version 2 still raised CS8509 on that switch, which is what you want. The 35-line classifier is in the companion code.

## A rollout playbook

Here's the order I'd follow. I didn't test the flag in step 5, but the rest comes out of my runs.

1. **List every consumer, not just every caller.** That includes processes that reference the DLL, clients that deserialize the response, queue consumers, anything that reads stored JSON, and the previous release of the producer itself, which becomes a consumer the moment you roll back.
2. **Give readers a way to say "I don't know this" one release before you need it.** An unknown path or a discriminator only helps a reader that already has it. Adding `Unknown` in the same release as `NeedsReview` protects nobody still running the old version. Ignoring what you don't recognize isn't the same thing, and it's how the overlap case became a rejection.
3. **Consider failing fast, and know what it costs.** I like code that fails early, but I'm not convinced every contract should be written this way. A `Match` method with one delegate per case makes a new case a compile error for rebuilt callers. Callers that weren't rebuilt get a `MissingMethodException` on every value, `Approved` included, and callers who write their own `switch` get no protection at all. For JSON, `JsonUnmappedMemberHandling.Disallow` turned the overlap misread into a `JsonException`, but it also rejected a harmless new property. I'd reach for these where a wrong answer is worse than no answer. Either one has to be in version 1 to help.
4. **Ship updated consumers first.** In my runs they worked against both the old and new producer, except with the twin shape, where the updated union reader couldn't even read version 1 data.
5. **Ship the producer, but hold back the new case.** Deploy the code that can produce `NeedsReview` behind a flag that keeps it from being sent until consumers have confirmed they're ready. A rollback stays cheap until the first `NeedsReview` gets stored.
6. **Test the rollback before you roll forward.** Point the previous build at data the new build wrote. In my results, that was exactly as dangerous as an old client calling a new server.
7. **Check the shape of every new case.** If it shares properties with an existing case and you rely on the structural classifier, an old reader will pick the existing case and say nothing.

## When a union should stay internal

Everything that went well in October went well because the union never left one compilation. Inside a bounded context, where one model and one team own every `switch`,[[6](#references)] adding a case is a refactoring, and the compiler gives you the list of places to change. I covered bounded contexts in more depth in [an earlier post](/posts/ddd-misunderstood-concepts/#bounded-contexts).

Once a union crosses that boundary, in a public package, an API response, a message or a stored document, it becomes part of what Eric Evans calls a published language: a documented format that other parties build against, and that you can't change on your own schedule.[[7](#references)] Every reader of that format runs on its own release cycle, and the compiler sees none of them. In those cases I would keep the union inside the context and map it to a contract type at the edge, with an explicit discriminator and a documented rule for what a reader should do with a status it doesn't recognize. Microsoft already treats adding a case to a public union as a breaking change,[[1](#references)] so if a union is part of a library's public API, a new case means a new major version. So in a library, a union belongs in the public API only when its cases will never change. Otherwise, expose something that can grow, and keep the union for the code you own on both ends.

## What I'd take from this

Most of this won't happen to most teams. Libraries usually get a new case through a package upgrade and a rebuild, and then the October advice is enough: the compiler finds the switches. The rest of this post is about the paths the compiler can't see, and they're worth knowing about before a union ends up in a response or a database, not after. The simplest way to avoid most of it is to keep unions where you own both the producer and every consumer, which is where they work best anyway.

## Companion code

The [companion code](https://github.com/russfrith/russfrith-blog/tree/master/companion-code/union-case-production-rollout) runs every scenario with `docker compose up --build --exit-code-from experiments` and writes the raw output quoted above to `results/`. <!-- TODO: confirm the companion code link resolves once it's pushed -->

## References

1. Microsoft. [.NET API changes that affect compatibility](https://learn.microsoft.com/en-us/dotnet/core/compatibility/library-change-rules), _Microsoft Learn_, 2026.
2. Engincan Veske. [C# 15 Union Types and Closed Hierarchies in .NET 11](https://abp.io/community/articles/c-15-union-types-and-closed-hierarchies-in-.net-11-ixs91te3), _ABP Community_, September 23, 2026.
3. robertodalmonte. [csharp-unions-probed](https://github.com/robertodalmonte/csharp-unions-probed), _GitHub_, 2026.
4. Microsoft. [What's new in C# 15](https://learn.microsoft.com/en-us/dotnet/csharp/whats-new/csharp-15), _Microsoft Learn_, 2026.
5. Microsoft. [How to serialize properties of derived classes with System.Text.Json](https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/polymorphism), _Microsoft Learn_, 2026.
6. Martin Fowler. [Bounded Context](https://martinfowler.com/bliki/BoundedContext.html), _martinfowler.com_, January 15, 2014.
7. Eric Evans. [Domain-Driven Design Reference](https://domainlanguage.com/wp-content/uploads/2016/05/DDD_Reference_2015-03.pdf), _Domain Language_, 2015.

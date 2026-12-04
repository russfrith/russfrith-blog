using Contracts.Dto;
using U = Contracts.Unions;
using C = Contracts.Closed;
using T = Contracts.Tagged;
using L = Contracts.Lenient;

// Consumer code written against v1. Scenarios 1-4 compile it unchanged.
// The "consumers first" mitigation compiles it with CONSUMER_UPDATED, which adds
// the NeedsReview arms a team would write once they know about the new case.
// The "No case matched" strings stand in for "this code did nothing".
public static class UnionHandlers
{
    public static string SwitchExpression(U.Decision d) => d switch
    {
        U.Approved a => $"Approved by {a.ApprovedBy}",
        U.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        U.NeedsReview n => $"Needs review: {n}",
#endif
    };

    public static string SwitchExpressionWithDiscard(U.Decision d) => d switch
    {
        U.Approved a => $"Approved by {a.ApprovedBy}",
        U.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        U.NeedsReview n => $"Needs review: {n}",
#endif
        _ => "Discard arm ran",
    };

    public static string SwitchStatement(U.Decision d)
    {
        switch (d)
        {
            case U.Approved a:
                return $"Approved by {a.ApprovedBy}";
            case U.Rejected r:
                return $"Rejected: {r.Reason}";
#if CONSUMER_UPDATED
            case U.NeedsReview n:
                return $"Needs review: {n}";
#endif
        }
        return "No case matched";
    }

    public static string IfElseChain(U.Decision d)
    {
        if (d is U.Approved a)
        {
            return $"Approved by {a.ApprovedBy}";
        }
        else if (d is U.Rejected r)
        {
            return $"Rejected: {r.Reason}";
        }
#if CONSUMER_UPDATED
        else if (d is U.NeedsReview n)
        {
            return $"Needs review: {n}";
        }
#endif
        return "No branch matched";
    }

    public static readonly (string Name, Func<U.Decision, string> Run)[] All =
    [
        ("switch expression, no discard", SwitchExpression),
        ("switch expression, discard arm", SwitchExpressionWithDiscard),
        ("switch statement", SwitchStatement),
        ("if/else chain", IfElseChain),
    ];
}

public static class ClosedHandlers
{
    public static string SwitchExpression(C.Outcome o) => o switch
    {
        C.Approved a => $"Approved by {a.ApprovedBy}",
        C.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        C.NeedsReview n => $"Needs review: {n}",
#endif
    };

    public static string SwitchExpressionWithDiscard(C.Outcome o) => o switch
    {
        C.Approved a => $"Approved by {a.ApprovedBy}",
        C.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        C.NeedsReview n => $"Needs review: {n}",
#endif
        _ => "Discard arm ran",
    };

    public static string SwitchStatement(C.Outcome o)
    {
        switch (o)
        {
            case C.Approved a:
                return $"Approved by {a.ApprovedBy}";
            case C.Rejected r:
                return $"Rejected: {r.Reason}";
#if CONSUMER_UPDATED
            case C.NeedsReview n:
                return $"Needs review: {n}";
#endif
        }
        return "No case matched";
    }

    public static string IfElseChain(C.Outcome o)
    {
        if (o is C.Approved a)
        {
            return $"Approved by {a.ApprovedBy}";
        }
        else if (o is C.Rejected r)
        {
            return $"Rejected: {r.Reason}";
        }
#if CONSUMER_UPDATED
        else if (o is C.NeedsReview n)
        {
            return $"Needs review: {n}";
        }
#endif
        return "No branch matched";
    }

    public static readonly (string Name, Func<C.Outcome, string> Run)[] All =
    [
        ("switch expression, no discard", SwitchExpression),
        ("switch expression, discard arm", SwitchExpressionWithDiscard),
        ("switch statement", SwitchStatement),
        ("if/else chain", IfElseChain),
    ];
}

// Mitigation: explicit discriminator. Same switch shape as UnionHandlers.SwitchExpression.
public static class TaggedHandlers
{
    public static string SwitchExpression(T.TaggedDecision d) => d switch
    {
        T.Approved a => $"Approved by {a.ApprovedBy}",
        T.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        T.NeedsReview n => $"Needs review: {n}",
#endif
    };

    public static readonly (string Name, Func<T.TaggedDecision, string> Run)[] All =
    [
        ("switch expression, no discard", SwitchExpression),
    ];
}

// Mitigation: explicit unknown path. Unknown is a real case, so this switch is exhaustive
// in v1 without a discard arm, and an unrecognized kind gets parked instead of guessed.
public static class OpenHandlers
{
    public static string SwitchExpression(T.OpenDecision d) => d switch
    {
        T.Approved a => $"Approved by {a.ApprovedBy}",
        T.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        T.NeedsReview n => $"Needs review: {n}",
#endif
        T.Unknown u => $"Parked: {u}",
    };

    public static readonly (string Name, Func<T.OpenDecision, string> Run)[] All =
    [
        ("switch expression with Unknown arm", SwitchExpression),
    ];
}

public static class LenientHandlers
{
    public static string SwitchExpression(L.Outcome o) => o switch
    {
        L.Approved a => $"Approved by {a.ApprovedBy}",
        L.Rejected r => $"Rejected: {r.Reason}",
#if CONSUMER_UPDATED
        L.NeedsReview n => $"Needs review: {n}",
#endif
    };

    public static readonly (string Name, Func<L.Outcome, string> Run)[] All =
    [
        ("switch expression, no discard", SwitchExpression),
    ];
}

public static class DtoHandlers
{
    // A strict mapping that refuses statuses it doesn't know.
    public static string StrictSwitch(DecisionDto dto) => dto.Status switch
    {
        "Approved" => $"Approved by {dto.ApprovedBy}",
        "Rejected" => $"Rejected: {dto.Reason}",
#if CONSUMER_UPDATED
        "NeedsReview" => $"Needs review: {dto}",
#endif
        _ => throw new InvalidOperationException($"Unknown status '{dto.Status}'"),
    };

    // The shortcut: anything that isn't approved is treated as rejected.
    public static string ApprovedOrElse(DecisionDto dto) =>
        dto.Status == "Approved" ? $"Approved by {dto.ApprovedBy}" : $"Rejected: {dto.Reason}";

    // Mitigation: explicit unknown path on the DTO side.
    public static string UnknownPath(DecisionDto dto) => dto.Status switch
    {
        "Approved" => $"Approved by {dto.ApprovedBy}",
        "Rejected" => $"Rejected: {dto.Reason}",
#if CONSUMER_UPDATED
        "NeedsReview" => $"Needs review: {dto}",
#endif
        _ => $"Parked: unknown status '{dto.Status}'",
    };

    public static readonly (string Name, Func<DecisionDto, string> Run)[] All =
    [
        ("strict status switch", StrictSwitch),
        ("approved-or-else", ApprovedOrElse),
        ("unknown-status path", UnknownPath),
    ];
}

public static class Report
{
    public static string Try(Func<string> f)
    {
        try
        {
            return f();
        }
        catch (Exception e)
        {
            return $"THROWS {e.GetType().Name}: {OneLine(e.Message)}";
        }
    }

    public static string OneLine(string s) => s.ReplaceLineEndings(" ");

    public static string Describe(object? value) => value switch
    {
        null => "<null>",
        _ => $"{value.GetType().Name} {value}",
    };
}

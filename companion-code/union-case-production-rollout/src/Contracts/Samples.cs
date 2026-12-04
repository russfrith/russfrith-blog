using U = Contracts.Unions;
using C = Contracts.Closed;
using T = Contracts.Tagged;
using L = Contracts.Lenient;

namespace Contracts;

// What the producer emits. v2 adds a needs-review sample; nothing else changes.
public static class Samples
{
    public static string ContractVersion =>
#if V1
        "1";
#elif V2_TWIN
        "2twin";
#elif V2_OVERLAP
        "2overlap";
#else
        "2distinct";
#endif

    public static IReadOnlyList<(string Label, U.Decision Value)> Decisions()
    {
        List<(string, U.Decision)> list = [("approved", new U.Approved("alice")), ("rejected", new U.Rejected("missing documents"))];
#if V2_TWIN
        list.Add(("needs-review", new U.NeedsReview("manual check requested")));
#elif V2_OVERLAP
        list.Add(("needs-review", new U.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
        list.Add(("needs-review", new U.NeedsReview("fraud-team", 2)));
#endif
        return list;
    }

    public static IReadOnlyList<(string Label, C.Outcome Value)> Outcomes()
    {
        List<(string, C.Outcome)> list = [("approved", new C.Approved("alice")), ("rejected", new C.Rejected("missing documents"))];
#if V2_TWIN
        list.Add(("needs-review", new C.NeedsReview("manual check requested")));
#elif V2_OVERLAP
        list.Add(("needs-review", new C.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
        list.Add(("needs-review", new C.NeedsReview("fraud-team", 2)));
#endif
        return list;
    }

    public static IReadOnlyList<(string Label, T.TaggedDecision Value)> TaggedDecisions()
    {
        List<(string, T.TaggedDecision)> list = [("approved", new T.Approved("alice")), ("rejected", new T.Rejected("missing documents"))];
#if V2_TWIN
        list.Add(("needs-review", new T.NeedsReview("manual check requested")));
#elif V2_OVERLAP
        list.Add(("needs-review", new T.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
        list.Add(("needs-review", new T.NeedsReview("fraud-team", 2)));
#endif
        return list;
    }

    public static IReadOnlyList<(string Label, T.OpenDecision Value)> OpenDecisions()
    {
        List<(string, T.OpenDecision)> list = [("approved", new T.Approved("alice")), ("rejected", new T.Rejected("missing documents"))];
#if V2_TWIN
        list.Add(("needs-review", new T.NeedsReview("manual check requested")));
#elif V2_OVERLAP
        list.Add(("needs-review", new T.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
        list.Add(("needs-review", new T.NeedsReview("fraud-team", 2)));
#endif
        return list;
    }

    public static IReadOnlyList<(string Label, L.Outcome Value)> LenientOutcomes()
    {
        List<(string, L.Outcome)> list = [("approved", new L.Approved("alice")), ("rejected", new L.Rejected("missing documents"))];
#if V2_TWIN
        list.Add(("needs-review", new L.NeedsReview("manual check requested")));
#elif V2_OVERLAP
        list.Add(("needs-review", new L.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
        list.Add(("needs-review", new L.NeedsReview("fraud-team", 2)));
#endif
        return list;
    }
}

using System.Text.Json.Serialization;
using U = Contracts.Unions;

// Scenario 7: can the contract be written so that a violation fails loudly?
namespace Contracts.Strict
{
    // Part 1: a Match method that takes one delegate per case. Adding a case changes its signature.
#if V1
    public union MatchedDecision(U.Approved, U.Rejected)
    {
        public TResult Match<TResult>(Func<U.Approved, TResult> approved, Func<U.Rejected, TResult> rejected) => this switch
        {
            U.Approved a => approved(a),
            U.Rejected r => rejected(r),
        };
    }
#else
    public union MatchedDecision(U.Approved, U.Rejected, U.NeedsReview)
    {
        public TResult Match<TResult>(Func<U.Approved, TResult> approved, Func<U.Rejected, TResult> rejected, Func<U.NeedsReview, TResult> needsReview) => this switch
        {
            U.Approved a => approved(a),
            U.Rejected r => rejected(r),
            U.NeedsReview n => needsReview(n),
        };
    }
#endif

    // Part 2: cases that refuse JSON properties they don't declare. Same wire shape as Contracts.Unions.
    [JsonUnmappedMemberHandling(JsonUnmappedMemberHandling.Disallow)]
    public sealed record Approved(string ApprovedBy);

    [JsonUnmappedMemberHandling(JsonUnmappedMemberHandling.Disallow)]
    public sealed record Rejected(string Reason);

#if V2_TWIN
    [JsonUnmappedMemberHandling(JsonUnmappedMemberHandling.Disallow)]
    public sealed record NeedsReview(string Reason);
#elif V2_OVERLAP
    [JsonUnmappedMemberHandling(JsonUnmappedMemberHandling.Disallow)]
    public sealed record NeedsReview(string Reason, [property: JsonRequired] string Reviewer);
#elif V2_DISTINCT
    [JsonUnmappedMemberHandling(JsonUnmappedMemberHandling.Disallow)]
    public sealed record NeedsReview(string Queue, int Priority);
#endif

#if V1
    [JsonUnion(TypeClassifier = typeof(JsonUnionTypeStructuralClassifier))]
    public union StrictDecision(Approved, Rejected);
#else
    [JsonUnion(TypeClassifier = typeof(JsonUnionTypeStructuralClassifier))]
    public union StrictDecision(Approved, Rejected, NeedsReview);
#endif

    public static class StrictSamples
    {
        public static IReadOnlyList<(string Label, MatchedDecision Value)> Matched()
        {
            List<(string, MatchedDecision)> list = [("approved", new U.Approved("alice")), ("rejected", new U.Rejected("missing documents"))];
#if V2_TWIN
            list.Add(("needs-review", new U.NeedsReview("manual check requested")));
#elif V2_OVERLAP
            list.Add(("needs-review", new U.NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
            list.Add(("needs-review", new U.NeedsReview("fraud-team", 2)));
#endif
            return list;
        }

        public static IReadOnlyList<(string Label, StrictDecision Value)> Decisions()
        {
            List<(string, StrictDecision)> list = [("approved", new Approved("alice")), ("rejected", new Rejected("missing documents"))];
#if V2_TWIN
            list.Add(("needs-review", new NeedsReview("manual check requested")));
#elif V2_OVERLAP
            list.Add(("needs-review", new NeedsReview("manual check requested", "bob")));
#elif V2_DISTINCT
            list.Add(("needs-review", new NeedsReview("fraud-team", 2)));
#endif
            return list;
        }
    }
}

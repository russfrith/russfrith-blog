using System.Text.Json.Serialization;

namespace Contracts.Unions;

public sealed record Approved(string ApprovedBy);
public sealed record Rejected(string Reason);

#if V2_TWIN
// Exactly Rejected's JSON shape: {"reason": "..."}
public sealed record NeedsReview(string Reason);
#elif V2_OVERLAP
// Rejected's shape plus a required field: {"reason": "...", "reviewer": "..."}
public sealed record NeedsReview(string Reason, [property: JsonRequired] string Reviewer);
#elif V2_DISTINCT
// A shape no v1 case has: {"queue": "...", "priority": 2}
public sealed record NeedsReview(string Queue, int Priority);
#endif

#if V1
[JsonUnion(TypeClassifier = typeof(JsonUnionTypeStructuralClassifier))]
public union Decision(Approved, Rejected);
#else
[JsonUnion(TypeClassifier = typeof(JsonUnionTypeStructuralClassifier))]
public union Decision(Approved, Rejected, NeedsReview);
#endif

using System.Text.Json.Serialization;

namespace Contracts.Lenient;

// The closed hierarchy again, with IgnoreUnrecognizedTypeDiscriminators = true,
// to see whether System.Text.Json offers an unknown path for a closed base.
[JsonPolymorphic(InferClosedTypePolymorphism = true, IgnoreUnrecognizedTypeDiscriminators = true)]
public closed record Outcome;

public sealed record Approved(string ApprovedBy) : Outcome;
public sealed record Rejected(string Reason) : Outcome;

#if V2_TWIN
public sealed record NeedsReview(string Reason) : Outcome;
#elif V2_OVERLAP
public sealed record NeedsReview(string Reason, [property: JsonRequired] string Reviewer) : Outcome;
#elif V2_DISTINCT
public sealed record NeedsReview(string Queue, int Priority) : Outcome;
#endif

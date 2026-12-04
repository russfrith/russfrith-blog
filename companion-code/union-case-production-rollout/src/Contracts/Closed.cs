using System.Text.Json.Serialization;

namespace Contracts.Closed;

// The same outcomes as a closed hierarchy. JSON carries a "$type" discriminator.
[JsonPolymorphic(InferClosedTypePolymorphism = true)]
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

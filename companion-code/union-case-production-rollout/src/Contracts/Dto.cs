using Contracts.Unions;

namespace Contracts.Dto;

// The control: a flat DTO with a status string, mapped from the internal union.
#if V2_OVERLAP
public sealed record DecisionDto(string Status, string? ApprovedBy = null, string? Reason = null, string? Reviewer = null);
#elif V2_DISTINCT
public sealed record DecisionDto(string Status, string? ApprovedBy = null, string? Reason = null, string? Queue = null, int? Priority = null);
#else
public sealed record DecisionDto(string Status, string? ApprovedBy = null, string? Reason = null);
#endif

public static class DecisionMapper
{
    public static DecisionDto ToDto(Decision decision) => decision switch
    {
        Approved a => new DecisionDto("Approved", ApprovedBy: a.ApprovedBy),
        Rejected r => new DecisionDto("Rejected", Reason: r.Reason),
#if V2_TWIN
        NeedsReview n => new DecisionDto("NeedsReview", Reason: n.Reason),
#elif V2_OVERLAP
        NeedsReview n => new DecisionDto("NeedsReview", Reason: n.Reason, Reviewer: n.Reviewer),
#elif V2_DISTINCT
        NeedsReview n => new DecisionDto("NeedsReview", Queue: n.Queue, Priority: n.Priority),
#endif
        null => throw new ArgumentException("Uninitialized decision", nameof(decision)),
    };
}

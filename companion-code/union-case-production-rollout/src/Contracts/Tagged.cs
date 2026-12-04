using System.Text.Json;
using System.Text.Json.Serialization;

namespace Contracts.Tagged;

// Mitigations for the union: every case writes an explicit "kind" discriminator,
// and a custom classifier reads it instead of guessing from the shape.
//   TaggedDecision: discriminator only; an unknown kind fails.
//   OpenDecision:   discriminator plus an Unknown case that catches any kind it doesn't recognize.

public sealed record Approved(string ApprovedBy)
{
    public string Kind => nameof(Approved);
}

public sealed record Rejected(string Reason)
{
    public string Kind => nameof(Rejected);
}

#if V2_TWIN
public sealed record NeedsReview(string Reason)
{
    public string Kind => nameof(NeedsReview);
}
#elif V2_OVERLAP
public sealed record NeedsReview(string Reason, [property: JsonRequired] string Reviewer)
{
    public string Kind => nameof(NeedsReview);
}
#elif V2_DISTINCT
public sealed record NeedsReview(string Queue, int Priority)
{
    public string Kind => nameof(NeedsReview);
}
#endif

// Holds whatever arrived, so it can be logged, parked or forwarded rather than guessed at.
public sealed record Unknown
{
    public string? Kind { get; init; }

    [JsonExtensionData]
    public Dictionary<string, JsonElement>? Data { get; init; }

    public override string ToString() =>
        $"Unknown {{ Kind = {Kind}, Data = {string.Join(", ", Data?.Select(p => $"{p.Key}: {p.Value.GetRawText()}") ?? [])} }}";
}

#if V1
[JsonUnion(TypeClassifier = typeof(KindClassifier))]
public union TaggedDecision(Approved, Rejected);

[JsonUnion(TypeClassifier = typeof(KindClassifier))]
public union OpenDecision(Approved, Rejected, Unknown);
#else
[JsonUnion(TypeClassifier = typeof(KindClassifier))]
public union TaggedDecision(Approved, Rejected, NeedsReview);

[JsonUnion(TypeClassifier = typeof(KindClassifier))]
public union OpenDecision(Approved, Rejected, NeedsReview, Unknown);
#endif

// Picks the case whose type name matches "kind". An unrecognized kind maps to the
// union's Unknown case if it has one; otherwise the classifier returns null and
// System.Text.Json throws.
public sealed class KindClassifier : JsonTypeClassifierFactory
{
    public override bool CanClassify(JsonTypeClassifierContext context) =>
        context.Kind == JsonTypeClassifierKind.Union;

    public override JsonTypeClassifier CreateJsonClassifier(JsonTypeClassifierContext context, JsonSerializerOptions options)
    {
        Dictionary<string, Type> byKind = context.UnionCases.ToDictionary(c => c.CaseType.Name, c => c.CaseType);
        byKind.TryGetValue(nameof(Unknown), out Type? unknown);

        return (ref Utf8JsonReader reader) =>
        {
            Utf8JsonReader copy = reader; // read ahead without moving the caller's reader
            if (copy.TokenType != JsonTokenType.StartObject)
            {
                return null;
            }
            int depth = copy.CurrentDepth;
            while (copy.Read() && !(copy.TokenType == JsonTokenType.EndObject && copy.CurrentDepth == depth))
            {
                if (copy.TokenType == JsonTokenType.PropertyName && copy.CurrentDepth == depth + 1 && copy.ValueTextEquals("kind"))
                {
                    copy.Read();
                    string? kind = copy.GetString();
                    return kind is not null && kind != nameof(Unknown) && byKind.TryGetValue(kind, out Type? match) ? match : unknown;
                }
                if (copy.TokenType is JsonTokenType.StartObject or JsonTokenType.StartArray)
                {
                    copy.Skip();
                }
            }
            return unknown;
        };
    }
}

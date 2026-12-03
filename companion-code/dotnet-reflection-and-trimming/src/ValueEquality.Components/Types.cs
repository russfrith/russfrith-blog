public sealed class ShippingRestriction : ValueObject
{
    public ShippingRestriction(string hazardClass, params string[] bannedModes)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(hazardClass);
        HazardClass = hazardClass;
        BannedModes = Array.AsReadOnly(
            bannedModes.Distinct().Order(StringComparer.Ordinal).ToArray());
    }

    public string HazardClass { get; }
    public IReadOnlyList<string> BannedModes { get; }
    public bool CanShipByAir => !BannedModes.Contains("Air");

    protected override IEnumerable<object?> GetEqualityComponents()
    {
        yield return HazardClass;
        foreach (var mode in BannedModes)
            yield return mode;
    }
}

public sealed class Label(string code, string note) : ValueObject
{
    public string Code { get; } = code;
    public string Note { get; } = note;

    // Note is left out by not listing it.
    protected override IEnumerable<object?> GetEqualityComponents() => [Code];
}

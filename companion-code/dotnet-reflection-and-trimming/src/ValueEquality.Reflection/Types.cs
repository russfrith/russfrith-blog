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

    [NotPartOfValue]
    public bool CanShipByAir => !BannedModes.Contains("Air");
}

public sealed class Label(string code, string note) : ValueObject
{
    public string Code { get; } = code;

    [NotPartOfValue]
    public string Note { get; } = note;
}

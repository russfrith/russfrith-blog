public sealed record ShippingRestriction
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

#if CUSTOM_EQUALITY
    // A record compares a collection member by reference, so spell it out.
    public bool Equals(ShippingRestriction? other) =>
        other is not null
        && HazardClass == other.HazardClass
        && BannedModes.SequenceEqual(other.BannedModes);

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(HazardClass);
        foreach (var mode in BannedModes)
            hash.Add(mode);
        return hash.ToHashCode();
    }
#endif
}

public sealed record Label(string Code, string Note)
{
#if CUSTOM_EQUALITY
    // A record includes every field, so leaving Note out is also manual.
    public bool Equals(Label? other) => other is not null && Code == other.Code;
    public override int GetHashCode() => Code.GetHashCode();
#endif
}

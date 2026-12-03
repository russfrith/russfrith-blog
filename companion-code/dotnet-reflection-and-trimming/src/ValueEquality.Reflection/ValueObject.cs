using System.Collections;
using System.Collections.Concurrent;
using System.Diagnostics.CodeAnalysis;
using System.Reflection;

[AttributeUsage(AttributeTargets.Property)]
public sealed class NotPartOfValueAttribute : Attribute;

#if ANNOTATE
[DynamicallyAccessedMembers(DynamicallyAccessedMemberTypes.PublicProperties)]
#endif
public abstract class ValueObject : IEquatable<ValueObject>
{
    private static readonly ConcurrentDictionary<Type, PropertyInfo[]> Cache = new();
    private static readonly object Start = new(), End = new();

    public bool Equals(ValueObject? other) =>
        other is not null
        && other.GetType() == GetType()
        && Components().SequenceEqual(other.Components());

    public override bool Equals(object? obj) => Equals(obj as ValueObject);

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(GetType());
        foreach (var component in Components())
            hash.Add(component);
        return hash.ToHashCode();
    }

    public static bool operator ==(ValueObject? a, ValueObject? b) => Equals(a, b);
    public static bool operator !=(ValueObject? a, ValueObject? b) => !Equals(a, b);

    // Diagnostic for the repro only. It goes through the same reflection call as
    // equality, and reading PropertyInfo.Name does not preserve anything extra.
    internal string ReflectedPropertyNames()
    {
        var names = string.Join(", ", Properties().Select(p => p.Name));
        return names.Length == 0 ? "(none)" : names;
    }

    private IEnumerable<object?> Components() =>
        Properties().SelectMany(p => Flatten(p.GetValue(this)));

    private static IEnumerable<object?> Flatten(object? value) =>
        value is IEnumerable items and not string
            ? items.Cast<object?>().SelectMany(Flatten).Prepend(Start).Append(End)
            : [value];

#if FACTORY
    // The Type now arrives as a lambda parameter instead of coming straight from GetType().
    private PropertyInfo[] Properties() =>
        Cache.GetOrAdd(GetType(), static (
#if ANNOTATE_LAMBDA
            [DynamicallyAccessedMembers(DynamicallyAccessedMemberTypes.PublicProperties)]
#endif
            Type type) => type
                .GetProperties(BindingFlags.Instance | BindingFlags.Public)
                .Where(p => p.GetIndexParameters().Length == 0
                    && !p.IsDefined(typeof(NotPartOfValueAttribute)))
                .ToArray());
#else
#if SUPPRESS
    // Deliberately wrong: this hides the warning without preserving anything.
    [UnconditionalSuppressMessage("Trimming", "IL2075",
        Justification = "Wrong on purpose, to show that a suppression does not keep any members.")]
#endif
    private PropertyInfo[] Properties()
    {
        if (Cache.TryGetValue(GetType(), out var cached))
            return cached;

        var found = GetType()
#if NON_PUBLIC
            // Asks for more than PublicProperties covers.
            .GetProperties(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic)
#else
            .GetProperties(BindingFlags.Instance | BindingFlags.Public)
#endif
            .Where(p => p.GetIndexParameters().Length == 0
                && !p.IsDefined(typeof(NotPartOfValueAttribute)))
            .ToArray();

        return Cache.GetOrAdd(GetType(), found);
    }
#endif
}

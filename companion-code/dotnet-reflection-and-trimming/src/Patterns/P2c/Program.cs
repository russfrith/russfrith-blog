// P2c: P2a, with the one expected type rooted explicitly.
using System.Diagnostics.CodeAnalysis;

namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    [DynamicDependency(DynamicallyAccessedMemberTypes.PublicParameterlessConstructor, typeof(CsvFormatter))]
    private static (bool, string) Demo()
    {
        var name = Environment.GetEnvironmentVariable("FORMATTER_TYPE")!;

        var type = Type.GetType(name, throwOnError: true)!;
        var formatter = (IFormatter)Activator.CreateInstance(type)!;

        var line = formatter.Format("a", "b");
        return (line == "a,b", $"formatted: {line}");
    }
}

public interface IFormatter
{
    string Format(string left, string right);
}

public sealed class CsvFormatter : IFormatter
{
    public string Format(string left, string right) => $"{left},{right}";
}

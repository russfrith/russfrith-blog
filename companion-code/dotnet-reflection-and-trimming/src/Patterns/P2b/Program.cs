// P2b: the same lookup, but a missing type falls back to a default.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        var name = Environment.GetEnvironmentVariable("FORMATTER_TYPE")!;

        var type = Type.GetType(name);
        IFormatter formatter = type is null
            ? new PlainFormatter()
            : (IFormatter)Activator.CreateInstance(type)!;

        var line = formatter.Format("a", "b");
        return (line == "a,b", $"formatted: {line}");
    }
}

public interface IFormatter
{
    string Format(string left, string right);
}

public sealed class PlainFormatter : IFormatter
{
    public string Format(string left, string right) => $"{left} {right}";
}

// Chosen by FORMATTER_TYPE=Patterns.CsvFormatter. No code refers to it.
public sealed class CsvFormatter : IFormatter
{
    public string Format(string left, string right) => $"{left},{right}";
}

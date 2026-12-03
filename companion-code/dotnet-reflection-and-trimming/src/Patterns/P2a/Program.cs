// P2a: Type.GetType with a name from configuration; a missing type is an error.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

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

// Chosen by FORMATTER_TYPE=Patterns.CsvFormatter. No code refers to it.
public sealed class CsvFormatter : IFormatter
{
    public string Format(string left, string right) => $"{left},{right}";
}

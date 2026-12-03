// P6: scan an assembly for every implementation of an interface.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        // One exporter is also used directly somewhere, as a default.
        IExporter fallback = new CsvExporter();
        Console.WriteLine($"default exporter: {fallback.Format}");

        var found = typeof(IExporter).Assembly.GetTypes()
            .Where(t => t is { IsClass: true, IsAbstract: false } && t.IsAssignableTo(typeof(IExporter)))
            .Select(t => ((IExporter)Activator.CreateInstance(t)!).Format)
            .Order()
            .ToArray();

        return (found.Length == 3, $"found {found.Length} of 3 exporters: {string.Join(", ", found)}");
    }
}

public interface IExporter
{
    string Format { get; }
}

public sealed class CsvExporter : IExporter
{
    public string Format => "csv";
}

public sealed class JsonExporter : IExporter
{
    public string Format => "json";
}

public sealed class XmlExporter : IExporter
{
    public string Format => "xml";
}

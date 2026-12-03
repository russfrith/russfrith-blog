// P3: Activator.CreateInstance on a Type that arrives as a parameter.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        var report = (IReport)Create(typeof(SalesReport));

        var title = report.Title();
        return (title == "Sales", $"title: {title}");
    }

    private static object Create(Type type) => Activator.CreateInstance(type)!;
}

public interface IReport
{
    string Title();
}

public sealed class SalesReport : IReport
{
    public string Title() => "Sales";
}

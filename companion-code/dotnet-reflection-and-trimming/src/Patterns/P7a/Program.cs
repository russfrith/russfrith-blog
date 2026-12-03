// P7a: System.Text.Json with its reflection-based defaults.
// P7b builds this same file with -p:JsonSerializerIsReflectionEnabledByDefault=true.
using System.Text.Json;

namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        Console.WriteLine($"JsonSerializer.IsReflectionEnabledByDefault: {JsonSerializer.IsReflectionEnabledByDefault}");

        var json = JsonSerializer.Serialize(new Order { Id = 7, Customer = "Ada" });

        return (json == """{"Id":7,"Customer":"Ada"}""", $"json: {json}");
    }
}

public sealed class Order
{
    public int Id { get; set; }
    public string Customer { get; set; } = "";
}

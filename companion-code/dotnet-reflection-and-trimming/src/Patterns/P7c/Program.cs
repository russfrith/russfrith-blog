// P7c: System.Text.Json with a source-generated context.
using System.Text.Json;
using System.Text.Json.Serialization;

namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        Console.WriteLine($"JsonSerializer.IsReflectionEnabledByDefault: {JsonSerializer.IsReflectionEnabledByDefault}");

        var json = JsonSerializer.Serialize(
            new Order { Id = 7, Customer = "Ada" },
            OrderJsonContext.Default.Order);

        return (json == """{"Id":7,"Customer":"Ada"}""", $"json: {json}");
    }
}

public sealed class Order
{
    public int Id { get; set; }
    public string Customer { get; set; } = "";
}

[JsonSerializable(typeof(Order))]
internal sealed partial class OrderJsonContext : JsonSerializerContext;

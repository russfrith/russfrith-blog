// The refactor: an enum plus optional fields, then a closed hierarchy. Round trips both through System.Text.Json.
using System.Text.Json;
using System.Text.Json.Serialization;

DateTimeOffset when = new(2026, 12, 1, 9, 30, 0, TimeSpan.Zero);
JsonSerializerOptions numbers = new(JsonSerializerOptions.Web);
JsonSerializerOptions strings = new(JsonSerializerOptions.Web) { Converters = { new JsonStringEnumConverter() } };

Console.WriteLine("== Before: enum and optional fields (enum as number, the System.Text.Json default)");
Before.Order[] beforeOrders =
[
    new("A1", Before.OrderStatus.Pending, null, null, null, null),
    new("A2", Before.OrderStatus.Paid, 25m, null, null, null),
    new("A3", Before.OrderStatus.Shipped, 25m, "1Z999", when, null),
    new("A4", Before.OrderStatus.Cancelled, null, null, null, "out of stock"),
];
foreach (Before.Order o in beforeOrders)
{
    string json = JsonSerializer.Serialize(o, numbers);
    Before.Order? back = JsonSerializer.Deserialize<Before.Order>(json, numbers);
    Console.WriteLine($"{o.Status,-9} | {json} | round trip equal: {o == back}");
}

Console.WriteLine("== Before: states the type allows but the business does not");
Before.Order pendingWithReason = new("A5", Before.OrderStatus.Pending, null, null, null, "changed my mind");
Before.Order shippedNoTracking = new("A6", Before.OrderStatus.Shipped, null, null, null, null);
Console.WriteLine("Pending with a CancelReason  | constructed; JSON " + JsonSerializer.Serialize(pendingWithReason, numbers));
Console.WriteLine("Shipped with no tracking     | constructed; " + Report.Try(() => Before.Handlers.Describe(shippedNoTracking)));

Console.WriteLine("== Before: values the enum accepts from the wire");
string[] beforeWire =
[
    """{"orderId":"A7","status":42}""",
    """{"orderId":"A7","status":"Refunded"}""",
];
foreach (string json in beforeWire)
{
    Console.WriteLine($"{json} | number converter | " + Report.Try(() => Describe(JsonSerializer.Deserialize<Before.Order>(json, numbers)!)));
    Console.WriteLine($"{json} | string converter | " + Report.Try(() => Describe(JsonSerializer.Deserialize<Before.Order>(json, strings)!)));
}
static string Describe(Before.Order o) => $"deserialized Status={o.Status}; Describe: {Before.Handlers.Describe(o)}";

Console.WriteLine("== After: closed hierarchy (InferClosedTypePolymorphism)");
After.Order[] afterOrders =
[
    new("A1", new After.Pending()),
    new("A2", new After.Paid(25m)),
    new("A3", new After.Shipped(25m, "1Z999", when)),
    new("A4", new After.Cancelled("out of stock")),
];
foreach (After.Order o in afterOrders)
{
    string json = JsonSerializer.Serialize(o, JsonSerializerOptions.Web);
    After.Order? back = JsonSerializer.Deserialize<After.Order>(json, JsonSerializerOptions.Web);
    Console.WriteLine($"{o.State.GetType().Name,-9} | {json} | round trip equal: {o == back}");
}

Console.WriteLine("== After: input from the wire");
string[] afterWire =
[
    """{"orderId":"A7","state":{"$type":"Refunded"}}""",
    """{"orderId":"A7","state":{"amount":25}}""",
    """{"orderId":"A7","state":{"$type":"Pending","reason":"changed my mind"}}""",
    """{"orderId":"A7","state":{"$type":"Shipped","amount":25}}""",
    """{"orderId":"A7","state":null}""",
];
foreach (string json in afterWire)
{
    Console.WriteLine($"{json} | " + Report.Try(() =>
    {
        After.Order o = JsonSerializer.Deserialize<After.Order>(json, JsonSerializerOptions.Web)!;
        return $"deserialized {o}";
    }));
}

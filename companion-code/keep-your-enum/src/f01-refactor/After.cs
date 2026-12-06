using System.Text.Json.Serialization;

namespace After;

// A closed hierarchy: the compiler knows every subtype, and each one carries only its own data.
[JsonPolymorphic(InferClosedTypePolymorphism = true)]
public closed record OrderState;

public sealed record Pending : OrderState;
public sealed record Paid(decimal Amount) : OrderState;
public sealed record Shipped(decimal Amount, string TrackingNumber, DateTimeOffset ShippedAt) : OrderState;
public sealed record Cancelled(string Reason) : OrderState;

public sealed record Order(string OrderId, OrderState State);

public static class Handlers
{
    public static string Describe(Order order) => order.State switch
    {
        Pending => "Waiting for payment",
        Paid p => $"Paid {p.Amount}",
        Shipped s => $"Shipped, tracking {s.TrackingNumber}",
        Cancelled c => $"Cancelled: {c.Reason}",
    };
}

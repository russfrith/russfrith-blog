namespace Before;

public enum OrderStatus { Pending, Paid, Shipped, Cancelled }

// One shape for every status. Each optional field matters for only some statuses,
// and nothing stops a caller from filling in the wrong ones.
public sealed record Order(
    string OrderId,
    OrderStatus Status,
    decimal? PaidAmount,
    string? TrackingNumber,
    DateTimeOffset? ShippedAt,
    string? CancelReason);

public static class Handlers
{
    public static string Describe(Order order) => order.Status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => $"Paid {order.PaidAmount}",
        OrderStatus.Shipped => $"Shipped, tracking {order.TrackingNumber}",
        OrderStatus.Cancelled => $"Cancelled: {order.CancelReason}",
    };
}

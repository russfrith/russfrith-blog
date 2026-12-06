// Experiment 3: a discard arm. Built twice: without and with the Cancelled member (-p:Extra=V2).
foreach (OrderStatus s in Enum.GetValues<OrderStatus>())
{
    Console.WriteLine($"{s,-9} | " + Report.Try(() => Handlers.Describe(s)));
}

public enum OrderStatus
{
    Pending,
    Paid,
    Shipped,
#if V2
    Cancelled,
#endif
}

public static class Handlers
{
    public static string Describe(OrderStatus status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
        _ => throw new ArgumentOutOfRangeException(nameof(status), status, "Unknown status"),
    };
}

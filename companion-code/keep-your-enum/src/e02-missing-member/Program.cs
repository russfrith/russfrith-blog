// Experiment 2: one named member (Shipped) is missing, no discard arm.
Console.WriteLine("Pending  | " + Report.Try(() => Handlers.Describe(OrderStatus.Pending)));
Console.WriteLine("Paid     | " + Report.Try(() => Handlers.Describe(OrderStatus.Paid)));
Console.WriteLine("Shipped  | " + Report.Try(() => Handlers.Describe(OrderStatus.Shipped)));

public enum OrderStatus { Pending, Paid, Shipped }

public static class Handlers
{
    public static string Describe(OrderStatus status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
    };
}

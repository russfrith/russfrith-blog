// Experiment 1: every named member handled, no discard arm.
Console.WriteLine("Pending  | " + Report.Try(() => Handlers.Describe(OrderStatus.Pending)));
Console.WriteLine("Paid     | " + Report.Try(() => Handlers.Describe(OrderStatus.Paid)));
Console.WriteLine("Shipped  | " + Report.Try(() => Handlers.Describe(OrderStatus.Shipped)));
Console.WriteLine("(OrderStatus)42 | " + Report.Try(() => Handlers.Describe((OrderStatus)42)));

public enum OrderStatus { Pending, Paid, Shipped }

public static class Handlers
{
    public static string Describe(OrderStatus status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
    };
}

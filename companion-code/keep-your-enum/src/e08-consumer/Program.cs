// Experiment 8: written and compiled against Lib v1. Never edited.
using Lib;

Console.WriteLine($"Lib.dll version {typeof(Orders).Assembly.GetName().Version}");
foreach (OrderStatus s in Orders.Sample())
{
    Console.WriteLine($"{s,-9} | " + Report.Try(() => Handlers.Describe(s)));
}

public static class Handlers
{
    public static string Describe(OrderStatus status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
    };
}

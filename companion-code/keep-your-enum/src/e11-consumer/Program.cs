// Experiment 11: written and compiled against Lib v1. Never edited.
using Lib;

Console.WriteLine($"Lib.dll version {typeof(Orders).Assembly.GetName().Version}");
foreach (OrderState s in Orders.UnionSample())
{
    Console.WriteLine($"union     | {s.Value!.GetType().Name,-9} | " + Report.Try(() => Handlers.Describe(s)));
}
foreach (State s in Orders.HierarchySample())
{
    Console.WriteLine($"hierarchy | {s.GetType().Name,-9} | " + Report.Try(() => Handlers.Describe(s)));
}

public static class Handlers
{
    public static string Describe(OrderState state) => state switch
    {
        Pending p => $"pending {p.OrderId}",
        Paid p => $"paid {p.Amount}",
        Shipped s => $"shipped {s.Tracking}",
    };

    public static string Describe(State state) => state switch
    {
        HPending p => $"pending {p.OrderId}",
        HPaid p => $"paid {p.Amount}",
        HShipped s => $"shipped {s.Tracking}",
    };
}

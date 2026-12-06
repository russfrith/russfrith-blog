// Experiment 7: a nullable enum, with and without a null arm.
foreach (OrderStatus? s in new OrderStatus?[] { OrderStatus.Paid, null })
{
    string label = s?.ToString() ?? "null";
    Console.WriteLine($"{label,-5} | with null arm          | " + Report.Try(() => Handlers.WithNullArm(s)));
    Console.WriteLine($"{label,-5} | without null arm       | " + Report.Try(() => Handlers.WithoutNullArm(s)));
    Console.WriteLine($"{label,-5} | unnamed covered, no null | " + Report.Try(() => Handlers.UnnamedCoveredNoNullArm(s)));
}

public enum OrderStatus { Pending, Paid, Shipped }

public static class Handlers
{
    public static string WithNullArm(OrderStatus? status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
        null => "No status yet",
    };

    public static string WithoutNullArm(OrderStatus? status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
    };

    // Probe: the relational arm covers every unnamed value, so null is the only input left uncovered.
    public static string UnnamedCoveredNoNullArm(OrderStatus? status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
        < OrderStatus.Pending or > OrderStatus.Shipped => "Undefined status",
    };
}

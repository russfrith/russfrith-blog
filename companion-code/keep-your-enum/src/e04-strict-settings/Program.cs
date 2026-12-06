// Experiment 4: CS8509 as an error, CS8524 suppressed (-p:Strict=true).
// Built without Cancelled (V1) and with it (-p:Extra=V2). The handlers are not edited between the two.
foreach (OrderStatus s in Enum.GetValues<OrderStatus>())
{
    Console.WriteLine($"{s,-9} | " + Report.Try(() => Handlers.Describe(s)));
}
Console.WriteLine("(OrderStatus)42            | " + Report.Try(() => Handlers.Describe((OrderStatus)42)));
Console.WriteLine("default(OrderStatus)       | " + Report.Try(() => Handlers.Describe(default(OrderStatus))));
Console.WriteLine("(Priority)42               | " + Report.Try(() => Handlers.Describe((Priority)42)));
Console.WriteLine("default(Priority) [0]      | " + Report.Try(() => Handlers.Describe(default(Priority))));
Console.WriteLine("Priority members           | " + string.Join(", ", Enum.GetValues<Priority>()));
Console.WriteLine("Enum.IsDefined(Priority,0) | " + Enum.IsDefined(default(Priority)));

public enum OrderStatus
{
    Pending,
    Paid,
    Shipped,
#if V2
    Cancelled,
#endif
}

// No member has the value 0, so default(Priority) is a value with no name.
public enum Priority { Low = 1, High = 2 }

public static class Handlers
{
    public static string Describe(OrderStatus status) => status switch
    {
        OrderStatus.Pending => "Waiting for payment",
        OrderStatus.Paid => "Ready to ship",
        OrderStatus.Shipped => "On the way",
    };

    public static string Describe(Priority priority) => priority switch
    {
        Priority.Low => "Whenever",
        Priority.High => "Now",
    };
}

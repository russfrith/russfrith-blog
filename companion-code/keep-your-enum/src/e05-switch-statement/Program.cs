// Experiment 5: a switch statement that misses Cancelled. Built with -p:Extra=V2 and -p:Strict=true.
foreach (OrderStatus s in Enum.GetValues<OrderStatus>())
{
    Console.WriteLine($"{s,-9} | " + Report.Try(() => Handlers.Describe(s)));
}
Console.WriteLine("(OrderStatus)42 | " + Report.Try(() => Handlers.Describe((OrderStatus)42)));

public enum OrderStatus { Pending, Paid, Shipped, Cancelled }

public static class Handlers
{
    public static string Describe(OrderStatus status)
    {
        string text = "No case matched";
        switch (status)
        {
            case OrderStatus.Pending:
                text = "Waiting for payment";
                break;
            case OrderStatus.Paid:
                text = "Ready to ship";
                break;
            case OrderStatus.Shipped:
                text = "On the way";
                break;
        }
        return text;
    }
}

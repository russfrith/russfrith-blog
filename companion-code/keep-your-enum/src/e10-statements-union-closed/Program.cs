// Experiment 10: switch STATEMENTS over a union and over a closed hierarchy, written for three cases
// and built with Cancelled added (-p:Extra=V2). Compare with experiment 5, the enum version.
using H = Hier;
using U = Unions;

Console.WriteLine("union     | pending   | " + Report.Try(() => U.Handlers.Describe(new U.Pending("A1"))));
Console.WriteLine("union     | cancelled | " + Report.Try(() => U.Handlers.Describe(new U.Cancelled("A1", "out of stock"))));
Console.WriteLine("union     | default   | " + Report.Try(() => U.Handlers.Describe(default(U.OrderState))));
Console.WriteLine("hierarchy | pending   | " + Report.Try(() => H.Handlers.Describe(new H.Pending("A1"))));
Console.WriteLine("hierarchy | cancelled | " + Report.Try(() => H.Handlers.Describe(new H.Cancelled("A1", "out of stock"))));

namespace Unions
{
    public sealed record Pending(string OrderId);
    public sealed record Paid(string OrderId, decimal Amount);
    public sealed record Shipped(string OrderId, string Tracking);
    public sealed record Cancelled(string OrderId, string Reason);

    public union OrderState(Pending, Paid, Shipped, Cancelled);

    public static class Handlers
    {
        // Written for three cases. Cancelled is not handled.
        public static string Describe(OrderState state)
        {
            string text = "No case matched";
            switch (state)
            {
                case Pending p:
                    text = $"pending {p.OrderId}";
                    break;
                case Paid p:
                    text = $"paid {p.Amount}";
                    break;
                case Shipped s:
                    text = $"shipped {s.Tracking}";
                    break;
            }
            return text;
        }
    }
}

namespace Hier
{
    public closed record State;
    public sealed record Pending(string OrderId) : State;
    public sealed record Paid(string OrderId, decimal Amount) : State;
    public sealed record Shipped(string OrderId, string Tracking) : State;
    public sealed record Cancelled(string OrderId, string Reason) : State;

    public static class Handlers
    {
        // Written for three cases. Cancelled is not handled.
        public static string Describe(State state)
        {
            string text = "No case matched";
            switch (state)
            {
                case Pending p:
                    text = $"pending {p.OrderId}";
                    break;
                case Paid p:
                    text = $"paid {p.Amount}";
                    break;
                case Shipped s:
                    text = $"shipped {s.Tracking}";
                    break;
            }
            return text;
        }
    }
}

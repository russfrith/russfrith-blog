// Experiment 9: the same change (add Cancelled) for a union and for a closed hierarchy.
// The handlers below are written for the three v1 cases and are not edited for v2 (-p:Extra=V2),
// except the "Full" ones, which always list every case that exists in that build.
using H = Hier;
using U = Unions;

Console.WriteLine("-- union");
foreach ((string label, U.OrderState state) in UnionSamples())
{
    Console.WriteLine($"{label,-10} | Missing  | " + Report.Try(() => U.UnionHandlers.Missing(state)));
    Console.WriteLine($"{label,-10} | Full     | " + Report.Try(() => U.UnionHandlers.Full(state)));
    Console.WriteLine($"{label,-10} | FullNull | " + Report.Try(() => U.UnionHandlers.FullNull(state)));
    Console.WriteLine($"{label,-10} | Discard  | " + Report.Try(() => U.UnionHandlers.Discard(state)));
}
Console.WriteLine("-- closed hierarchy");
foreach ((string label, H.State? state) in HierSamples())
{
    Console.WriteLine($"{label,-10} | Missing      | " + Report.Try(() => H.HierHandlers.Missing(state!)));
    Console.WriteLine($"{label,-10} | Full         | " + Report.Try(() => H.HierHandlers.Full(state!)));
    Console.WriteLine($"{label,-10} | FullNullArm  | " + Report.Try(() => H.HierHandlers.FullNullArm(state!)));
    Console.WriteLine($"{label,-10} | NullableFull | " + Report.Try(() => H.HierHandlers.NullableFull(state)));
    Console.WriteLine($"{label,-10} | Discard      | " + Report.Try(() => H.HierHandlers.Discard(state!)));
}

static IEnumerable<(string, U.OrderState)> UnionSamples()
{
    yield return ("pending", new U.Pending("A1"));
    yield return ("paid", new U.Paid("A1", 25m));
    yield return ("shipped", new U.Shipped("A1", "1Z999"));
#if V2
    yield return ("cancelled", new U.Cancelled("A1", "out of stock"));
#endif
    yield return ("default", default(U.OrderState));
}

static IEnumerable<(string, H.State?)> HierSamples()
{
    yield return ("pending", new H.Pending("A1"));
    yield return ("paid", new H.Paid("A1", 25m));
    yield return ("shipped", new H.Shipped("A1", "1Z999"));
#if V2
    yield return ("cancelled", new H.Cancelled("A1", "out of stock"));
#endif
    yield return ("null", null);
}

namespace Unions
{
    public sealed record Pending(string OrderId);
    public sealed record Paid(string OrderId, decimal Amount);
    public sealed record Shipped(string OrderId, string Tracking);
#if V2
    public sealed record Cancelled(string OrderId, string Reason);
#endif

#if V2
    public union OrderState(Pending, Paid, Shipped, Cancelled);
#else
    public union OrderState(Pending, Paid, Shipped);
#endif

    public static class UnionHandlers
    {
        // Written for v1. In the V2 build it does not handle Cancelled.
        public static string Missing(OrderState s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
        };

        // Lists every case that exists in this build. No null arm, no discard arm.
        public static string Full(OrderState s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
#if V2
            Cancelled c => $"cancelled {c.Reason}",
#endif
        };

        // Same, plus a null arm (which is what default(union) matches).
        public static string FullNull(OrderState s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
#if V2
            Cancelled c => $"cancelled {c.Reason}",
#endif
            null => "uninitialized",
        };

        // Written for v1 with a discard arm.
        public static string Discard(OrderState s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
            _ => "something else",
        };
    }
}

namespace Hier
{
    public closed record State;
    public sealed record Pending(string OrderId) : State;
    public sealed record Paid(string OrderId, decimal Amount) : State;
    public sealed record Shipped(string OrderId, string Tracking) : State;
#if V2
    public sealed record Cancelled(string OrderId, string Reason) : State;
#endif

    public static class HierHandlers
    {
        // Written for v1. In the V2 build it does not handle Cancelled.
        public static string Missing(State s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
        };

        // Lists every subtype that exists in this build. No null arm, no discard arm.
        public static string Full(State s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
#if V2
            Cancelled c => $"cancelled {c.Reason}",
#endif
        };

        public static string FullNullArm(State s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
#if V2
            Cancelled c => $"cancelled {c.Reason}",
#endif
            null => "null",
        };

        // A nullable State with every subtype but no null arm.
        public static string NullableFull(State? s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
#if V2
            Cancelled c => $"cancelled {c.Reason}",
#endif
        };

        public static string Discard(State s) => s switch
        {
            Pending p => $"pending {p.OrderId}",
            Paid p => $"paid {p.Amount}",
            Shipped sh => $"shipped {sh.Tracking}",
            _ => "something else",
        };
    }
}

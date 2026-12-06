namespace Lib;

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

public closed record State;
public sealed record HPending(string OrderId) : State;
public sealed record HPaid(string OrderId, decimal Amount) : State;
public sealed record HShipped(string OrderId, string Tracking) : State;
#if V2
public sealed record HCancelled(string OrderId, string Reason) : State;
#endif

public static class Orders
{
    // What the library produces today.
    public static IReadOnlyList<OrderState> UnionSample() =>
    [
        new Pending("A1"),
        new Paid("A1", 25m),
        new Shipped("A1", "1Z999"),
#if V2
        new Cancelled("A1", "out of stock"),
#endif
    ];

    public static IReadOnlyList<State> HierarchySample() =>
    [
        new HPending("A1"),
        new HPaid("A1", 25m),
        new HShipped("A1", "1Z999"),
#if V2
        new HCancelled("A1", "out of stock"),
#endif
    ];
}

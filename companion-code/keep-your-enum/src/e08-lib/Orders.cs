namespace Lib;

public enum OrderStatus
{
    Pending,
    Paid,
    Shipped,
#if V2
    Cancelled,
#endif
}

public static class Orders
{
    // What the library's database holds today.
    public static IReadOnlyList<OrderStatus> Sample() =>
    [
        OrderStatus.Pending,
        OrderStatus.Paid,
        OrderStatus.Shipped,
#if V2
        OrderStatus.Cancelled,
#endif
    ];
}

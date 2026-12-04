using System.Runtime.CompilerServices;

namespace OrderLife;

public interface ILineAccumulator
{
    void Add(OrderLine line);
    decimal Subtotal { get; }
}

public sealed class LineAccumulator : ILineAccumulator
{
    private decimal _subtotal;
    private int _count;

    public void Add(OrderLine line)
    {
        _subtotal += line.UnitPrice * line.Quantity;
        _count++;
    }

    public decimal Subtotal => _subtotal;
    public int Count => _count;
}

// Each variant computes the same subtotal and differs in one thing: what happens to a
// helper object. NoInlining keeps the method boundary fixed, so "escapes" means the
// same thing on every runtime: the object outlives or leaves this method.
public static class Variants
{
    private static LineAccumulator? s_last;

    public static LineAccumulator? Last => s_last;

    // Control: no helper object at all. foreach over List<T> uses its struct enumerator.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal NoHelper(Order order)
    {
        decimal subtotal = 0m;
        foreach (OrderLine line in order.Lines)
        {
            subtotal += line.UnitPrice * line.Quantity;
        }
        return subtotal;
    }

    // The helper is created, used and abandoned inside the method.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal Local(Order order)
    {
        var acc = new LineAccumulator();
        foreach (OrderLine line in order.Lines)
        {
            acc.Add(line);
        }
        return acc.Subtotal;
    }

    // The helper is returned to the caller.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static LineAccumulator Build(Order order)
    {
        var acc = new LineAccumulator();
        foreach (OrderLine line in order.Lines)
        {
            acc.Add(line);
        }
        return acc;
    }

    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal Returned(Order order) => Build(order).Subtotal;

    // The helper is stored in a static field.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal StoredInField(Order order)
    {
        var acc = new LineAccumulator();
        foreach (OrderLine line in order.Lines)
        {
            acc.Add(line);
        }
        s_last = acc;
        return acc.Subtotal;
    }

    // Same as Local, but the variable is typed as the interface.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal ThroughInterface(Order order)
    {
        ILineAccumulator acc = new LineAccumulator();
        foreach (OrderLine line in order.Lines)
        {
            acc.Add(line);
        }
        return acc.Subtotal;
    }

    // A lambda that captures nothing: the compiler caches the delegate in a static field.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal LambdaNoCapture(Order order)
    {
        Func<OrderLine, decimal> lineTotal = l => l.UnitPrice * l.Quantity;
        decimal subtotal = 0m;
        foreach (OrderLine line in order.Lines)
        {
            subtotal += lineTotal(line);
        }
        return subtotal;
    }

    // The same lambda capturing a local: a closure object and a new delegate per call.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal LambdaCapture(Order order)
    {
        decimal factor = order.Region == "NJ" ? 1m : 1m; // always 1, but not a constant to the compiler
        Func<OrderLine, decimal> lineTotal = l => l.UnitPrice * l.Quantity * factor;
        decimal subtotal = 0m;
        foreach (OrderLine line in order.Lines)
        {
            subtotal += lineTotal(line);
        }
        return subtotal;
    }

    // The capturing lambda handed to LINQ, which is how it usually looks in real code.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal LambdaCaptureLinq(Order order)
    {
        decimal factor = order.Region == "NJ" ? 1m : 1m;
        return order.Lines.Sum(l => l.UnitPrice * l.Quantity * factor);
    }

    // foreach over the same List<T>, but through IEnumerable<T>: the enumerator is boxed.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal ForeachInterface(Order order)
    {
        IEnumerable<OrderLine> lines = order.Lines;
        decimal subtotal = 0m;
        foreach (OrderLine line in lines)
        {
            subtotal += line.UnitPrice * line.Quantity;
        }
        return subtotal;
    }

    // ---- Follow-up variants (added after the main run; see results/hypotheses.md H18-H20) ----

    // The NoHelper subtotal with the loop unrolled by hand, for the three-line sample order.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal NoHelperUnrolled(Order order)
    {
        List<OrderLine> lines = order.Lines;
        return lines[0].UnitPrice * lines[0].Quantity
             + lines[1].UnitPrice * lines[1].Quantity
             + lines[2].UnitPrice * lines[2].Quantity;
    }

    // Identical bodies; each is only ever called with one collection type, so each call site
    // sees one type in its profile.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal ForeachEnumerableList(IEnumerable<OrderLine> lines)
    {
        decimal subtotal = 0m;
        foreach (OrderLine line in lines)
        {
            subtotal += line.UnitPrice * line.Quantity;
        }
        return subtotal;
    }

    [MethodImpl(MethodImplOptions.NoInlining)]
    public static decimal ForeachEnumerableArray(IEnumerable<OrderLine> lines)
    {
        decimal subtotal = 0m;
        foreach (OrderLine line in lines)
        {
            subtotal += line.UnitPrice * line.Quantity;
        }
        return subtotal;
    }

    // The NoHelper loop over the same order shape, in integer cents instead of decimal.
    [MethodImpl(MethodImplOptions.NoInlining)]
    public static long NoHelperCents(CentsOrder order)
    {
        long subtotal = 0;
        foreach (CentsLine line in order.Lines)
        {
            subtotal += line.UnitPriceCents * line.Quantity;
        }
        return subtotal;
    }

    // Same three lines as SampleOrders.Create(), as an array and in cents.
    public static OrderLine[] SampleLineArray = SampleOrders.Create().Lines.ToArray();
    public static CentsOrder SampleCentsOrder = CentsOrder.From(SampleOrders.Create());

    public static readonly (string Name, Func<Order, decimal> Run)[] All =
    [
        (nameof(NoHelper), NoHelper),
        (nameof(Local), Local),
        (nameof(Returned), Returned),
        (nameof(StoredInField), StoredInField),
        (nameof(ThroughInterface), ThroughInterface),
        (nameof(LambdaNoCapture), LambdaNoCapture),
        (nameof(LambdaCapture), LambdaCapture),
        (nameof(LambdaCaptureLinq), LambdaCaptureLinq),
        (nameof(ForeachInterface), ForeachInterface),
        (nameof(NoHelperUnrolled), NoHelperUnrolled),
        (nameof(ForeachEnumerableList), o => ForeachEnumerableList(o.Lines)),
        (nameof(ForeachEnumerableArray), _ => ForeachEnumerableArray(SampleLineArray)),
        (nameof(NoHelperCents), _ => NoHelperCents(SampleCentsOrder)),
    ];
}

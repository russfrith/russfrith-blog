namespace OrderLife;

public sealed class OrderLine(string sku, int quantity, decimal unitPrice)
{
    public string Sku { get; } = sku;
    public int Quantity { get; } = quantity;
    public decimal UnitPrice { get; } = unitPrice;
}

public sealed class Order(string region, List<OrderLine> lines)
{
    public string Region { get; } = region;
    public List<OrderLine> Lines { get; } = lines;
}

public sealed class PriceQuote(decimal subtotal, decimal discount, decimal tax)
{
    public decimal Subtotal { get; } = subtotal;
    public decimal Discount { get; } = discount;
    public decimal Tax { get; } = tax;
    public decimal Total => Subtotal - Discount + Tax;
}

public static class Pricing
{
    // The method this whole experiment follows.
    public static PriceQuote Price(Order order)
    {
        decimal subtotal = 0m;
        foreach (OrderLine line in order.Lines)
        {
            subtotal += line.UnitPrice * line.Quantity;
        }

        decimal discount = subtotal >= 100m ? Math.Round(subtotal * 0.05m, 2) : 0m;
        decimal tax = Math.Round((subtotal - discount) * TaxRate(order.Region), 2);
        return new PriceQuote(subtotal, discount, tax);
    }

    public static decimal TaxRate(string region) => region switch
    {
        "NJ" => 0.06625m,
        "CA" => 0.0725m,
        _ => 0.05m,
    };
}

public static class SampleOrders
{
    public static Order Create(int seed = 0) => new(
        seed % 2 == 0 ? "NJ" : "CA",
        [
            new OrderLine("WIDGET", 3, 19.99m + seed % 7),
            new OrderLine("GADGET", 1, 54.50m),
            new OrderLine("CABLE", 2, 7.25m),
        ]);
}

// Follow-up only (H20): the same order shape with prices in integer cents.
public sealed class CentsLine(string sku, int quantity, long unitPriceCents)
{
    public string Sku { get; } = sku;
    public int Quantity { get; } = quantity;
    public long UnitPriceCents { get; } = unitPriceCents;
}

public sealed class CentsOrder(string region, List<CentsLine> lines)
{
    public string Region { get; } = region;
    public List<CentsLine> Lines { get; } = lines;

    public static CentsOrder From(Order order) => new(
        order.Region,
        order.Lines.Select(l => new CentsLine(l.Sku, l.Quantity, (long)(l.UnitPrice * 100m))).ToList());
}

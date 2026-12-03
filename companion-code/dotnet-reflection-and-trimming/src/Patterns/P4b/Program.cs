// P4b: the same lookup, on whatever type GetType() returns at run time.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        object pricing = LoadPricing();

        // An optional hook: use ApplyDiscount if this pricing object has one.
        var method = pricing.GetType().GetMethod("ApplyDiscount");
        var price = (int)(method?.Invoke(pricing, [100]) ?? 100);

        return (price == 90, $"price: {price}");
    }

    private static object LoadPricing() => new MemberPricing();
}

public sealed class MemberPricing
{
    public int ApplyDiscount(int price) => price - 10;
}

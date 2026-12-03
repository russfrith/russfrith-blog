// P4a: GetMethod with a literal name on a type the compiler can see.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        var method = typeof(MemberPricing).GetMethod("ApplyDiscount");
        var price = (int)(method?.Invoke(new MemberPricing(), [100]) ?? 100);

        return (price == 90, $"price: {price}");
    }
}

public sealed class MemberPricing
{
    public int ApplyDiscount(int price) => price - 10;
}

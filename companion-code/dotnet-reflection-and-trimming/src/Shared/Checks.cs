// The same behavioral checks run against every equality implementation.
//
// This file must never read a property of ShippingRestriction or Label. A read
// here would tell the trimmer to keep that property and change the result.
// It only uses constructors, ==, GetHashCode and HashSet.
internal static class Checks
{
    public static int Run()
    {
        var failures = 0;

        var air = new ShippingRestriction("3", "Air");
        var sea = new ShippingRestriction("8", "Sea");
        Console.WriteLine($"""ShippingRestriction("3", "Air") == ShippingRestriction("8", "Sea"): {air == sea}""");
        Console.WriteLine();

        Check("same values are equal",
            new ShippingRestriction("3", "Air", "Sea") == new ShippingRestriction("3", "Sea", "Air"));

        Check("same values have the same hash code",
            new ShippingRestriction("3", "Air").GetHashCode() == new ShippingRestriction("3", "Air").GetHashCode());

        Check("different hazard classes are not equal",
            new ShippingRestriction("3", "Air") != new ShippingRestriction("8", "Air"));

        Check("different banned modes are not equal",
            new ShippingRestriction("3", "Air") != new ShippingRestriction("3", "Sea"));

        Check("a HashSet keeps two different values",
            new HashSet<ShippingRestriction> { air, sea }.Count == 2);

        Check("a [NotPartOfValue] property is ignored",
            new Label("A-1", "first note") == new Label("A-1", "second note"));

        Check("different label codes are not equal",
            new Label("A-1", "note") != new Label("B-2", "note"));

        Console.WriteLine();
        Console.WriteLine($"CHECKS: {7 - failures} passed, {failures} failed");
        return failures == 0 ? 0 : 1;

        void Check(string description, bool passed)
        {
            Console.WriteLine($"{(passed ? "PASS" : "FAIL")}  {description}");
            if (!passed) failures++;
        }
    }
}

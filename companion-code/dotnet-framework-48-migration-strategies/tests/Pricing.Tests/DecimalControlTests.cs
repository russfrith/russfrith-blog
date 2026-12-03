using System.Globalization;
using Xunit;

namespace Pricing.Tests
{
    // A control for Reference_embeds_the_total, not a characterization test.
    // decimal stores 0.1 exactly, and the .NET Core 3.0 formatting change
    // applied only to float and double, so this should pass on both runtimes.
    public class DecimalControlTests
    {
        [Fact]
        public void Decimal_total_formats_the_same_on_both_runtimes()
        {
            decimal total = 0.1m * 3;

            Assert.Equal("0.3", total.ToString(CultureInfo.InvariantCulture));
        }
    }
}

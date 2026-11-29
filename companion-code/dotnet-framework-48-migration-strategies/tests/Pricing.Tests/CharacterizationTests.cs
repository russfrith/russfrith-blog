using System;
using Pricing;
using Xunit;

namespace Pricing.Tests
{
    // The expected values record what the code did on .NET Framework 4.8.
    // They are not claims about what it should do.
    public class CharacterizationTests
    {
        private class CalculatorOn : QuoteCalculator
        {
            private readonly DayOfWeek _day;
            public CalculatorOn(DayOfWeek day) { _day = day; }
            protected override DayOfWeek Today => _day;
        }

        private readonly QuoteCalculator _calculator = new CalculatorOn(DayOfWeek.Monday);

        [Fact]
        public void Reference_embeds_the_total()
        {
            Quote quote = _calculator.Calculate("ABC", 3, 0.1);

            Assert.Equal("ABC|0.3", quote.Reference);
        }

        [Fact]
        public void Friday_halves_the_total()
        {
            Quote quote = new CalculatorOn(DayOfWeek.Friday).Calculate("ABC", 2, 10);

            Assert.Equal(10, quote.Total);
        }

        [Fact]
        public void First_line_length_of_a_two_line_note()
        {
            Assert.Equal(6, _calculator.FirstLineLength("Hello\r\nworld"));
        }

        [Fact]
        public void Export_line_encodes_an_accented_name()
        {
            Assert.Equal(new byte[] { 67, 97, 102, 233 }, _calculator.ExportLine("Café"));
        }
    }
}

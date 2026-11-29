using System;
using System.Globalization;
using System.Text;

namespace Pricing
{
    // The same calculator after fixing what the tests caught.
    public class QuoteCalculator
    {
        // Seam: the only edit made so tests can choose the day.
        // The code originally read DateTime.Today inside Calculate.
        protected virtual DayOfWeek Today => DateTime.Today.DayOfWeek;

        public Quote Calculate(string sku, int quantity, double unitPrice)
        {
            double total = unitPrice * quantity;

            if (Today == DayOfWeek.Friday)
            {
                total = total * 0.5;
            }

            return new Quote
            {
                Reference = sku + "|" + total.ToString("G15", CultureInfo.InvariantCulture),
                Total = total
            };
        }

        public int FirstLineLength(string note)
        {
            int newline = note.IndexOf("\n");
            return newline < 0 ? note.Length : newline;
        }

        public byte[] ExportLine(string customerName)
        {
#if NET
            Encoding.RegisterProvider(CodePagesEncodingProvider.Instance);
#endif
            return Encoding.GetEncoding(1252).GetBytes(customerName);
        }
    }
}

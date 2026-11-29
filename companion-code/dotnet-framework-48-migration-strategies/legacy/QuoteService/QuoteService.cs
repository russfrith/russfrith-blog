#if NET
using CoreWCF;
#else
using System.ServiceModel;
#endif
using Pricing;

namespace Quoting
{
    [ServiceContract]
    public interface IQuoteService
    {
        [OperationContract]
        Quote GetQuote(string sku, int quantity, double unitPrice);
    }

    public class QuoteService : IQuoteService
    {
        public Quote GetQuote(string sku, int quantity, double unitPrice)
        {
            return new QuoteCalculator().Calculate(sku, quantity, unitPrice);
        }
    }
}

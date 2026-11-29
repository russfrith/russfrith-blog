using System;
using System.ServiceModel;
using Quoting;

internal static class Program
{
    private static void Main(string[] args)
    {
        foreach (string url in args)
        {
            var factory = new ChannelFactory<IQuoteService>(
                new BasicHttpBinding(), new EndpointAddress(url));
            IQuoteService client = factory.CreateChannel();

            var quote = client.GetQuote("ABC", 3, 0.1);
            Console.WriteLine($"{url} -> {quote.Reference} ({quote.Total:R})");

            ((IClientChannel)client).Close();
            factory.Close();
        }
    }
}

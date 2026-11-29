using CoreWCF;
using CoreWCF.Configuration;
using CoreWCF.Description;
using Quoting;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddServiceModelServices().AddServiceModelMetadata();

var app = builder.Build();

app.UseServiceModel(services =>
{
    services.AddService<QuoteService>();
    services.AddServiceEndpoint<QuoteService, IQuoteService>(
        new BasicHttpBinding(), "/QuoteService.svc");
});
app.Services.GetRequiredService<ServiceMetadataBehavior>().HttpGetEnabled = true;

app.Run();

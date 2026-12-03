using Pricing;
using Yarp.ReverseProxy.Transforms;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddHttpForwarder();

// ASP.NET MVC wrote property names as declared. ASP.NET Core defaults to camelCase.
if (builder.Configuration.GetValue("MatchLegacyJson", true))
{
    builder.Services.ConfigureHttpJsonOptions(
        options => options.SerializerOptions.PropertyNamingPolicy = null);
}

var app = builder.Build();
string legacyUrl = app.Configuration["LegacyUrl"]!;

// Migrated route: served by .NET 10.
app.MapGet("/Quote/Get", (string sku, int quantity, double unitPrice) =>
    new QuoteCalculator().Calculate(sku, quantity, unitPrice));

// Everything else goes to the .NET Framework app.
// Keep the browser's Host header; IIS Express rejects "host.docker.internal".
app.MapForwarder("/{**catch-all}", legacyUrl,
    transforms => transforms.AddOriginalHost(true));

app.Run();

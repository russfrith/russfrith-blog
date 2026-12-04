using System.Net;
using System.Net.Http.Json;
using System.Text.Json;
using Contracts;
using Contracts.Dto;
using U = Contracts.Unions;
using C = Contracts.Closed;
using T = Contracts.Tagged;
using L = Contracts.Lenient;

// Scenarios 3 and 4, plus the wire-level mitigations. The same source plays server,
// HTTP client, writer and reader; which Contracts version it was compiled against
// decides what it knows.
//   serve <port>     server
//   fetch <baseUrl>  HTTP client
//   write <dir>      store each sample as JSON
//   read <dir>       read every stored file back
JsonSerializerOptions web = JsonSerializerOptions.Web;
string version = Samples.ContractVersion;
string consumer =
#if CONSUMER_UPDATED
    "updated";
#else
    "v1";
#endif

// Each kind: how to produce its samples as JSON, and which type a reader deserializes into.
Dictionary<string, (Func<IReadOnlyList<(string Label, Func<string> Json)>> Samples, Type Type)> kinds = new()
{
    ["union"] = (() => Json(Samples.Decisions(), x => JsonSerializer.Serialize(x, web)), typeof(U.Decision)),
    ["closed"] = (() => Json(Samples.Outcomes(), x => JsonSerializer.Serialize(x, web)), typeof(C.Outcome)),
    ["dto"] = (() => Json(Samples.Decisions(), x => JsonSerializer.Serialize(DecisionMapper.ToDto(x), web)), typeof(DecisionDto)),
    ["tagged"] = (() => Json(Samples.TaggedDecisions(), x => JsonSerializer.Serialize(x, web)), typeof(T.TaggedDecision)),
    ["open"] = (() => Json(Samples.OpenDecisions(), x => JsonSerializer.Serialize(x, web)), typeof(T.OpenDecision)),
    ["lenient"] = (() => Json(Samples.LenientOutcomes(), x => JsonSerializer.Serialize(x, web)), typeof(L.Outcome)),
};

switch (args[0])
{
    case "serve":
        Serve(int.Parse(args[1]));
        break;
    case "fetch":
        await Fetch(args[1]);
        break;
    case "write":
        Write(args[1]);
        break;
    case "read":
        Read(args[1]);
        break;
}

static IReadOnlyList<(string Label, Func<string> Json)> Json<TValue>(IReadOnlyList<(string Label, TValue Value)> items, Func<TValue, string> serialize) =>
    items.Select(i => (i.Label, (Func<string>)(() => serialize(i.Value)))).ToList();

void Serve(int port)
{
    WebApplicationBuilder builder = WebApplication.CreateBuilder();
    builder.WebHost.UseUrls($"http://localhost:{port}");
    builder.Logging.ClearProviders();
    WebApplication app = builder.Build();
    // GET /{kind}/{i}; the client walks indexes until it gets a 404.
    app.MapGet("/{kind}/{i:int}", (string kind, int i, HttpResponse response) =>
    {
        IReadOnlyList<(string Label, Func<string> Json)> items = kinds[kind].Samples();
        if (i >= items.Count)
        {
            return Results.NotFound();
        }
        response.Headers["X-Sample"] = items[i].Label;
        try
        {
            return Results.Content(items[i].Json(), "application/json");
        }
        catch (Exception e)
        {
            // Surface the server-side failure to the client output instead of an empty 500.
            return Results.Text($"SERVER THROWS {e.GetType().Name}: {Report.OneLine(e.Message)}", statusCode: 500);
        }
    });
    app.MapGet("/health", () => version);
    app.Run();
}

async Task Fetch(string baseUrl)
{
    using HttpClient http = new() { BaseAddress = new Uri(baseUrl) };
    string serverVersion = await http.GetStringAsync("/health");
    Console.WriteLine($"client ContractVersion={version} (consumer code: {consumer}), server ContractVersion={serverVersion}");
    foreach (string kind in kinds.Keys)
    {
        for (int i = 0; ; i++)
        {
            using HttpResponseMessage response = await http.GetAsync($"/{kind}/{i}");
            if (response.StatusCode == HttpStatusCode.NotFound)
            {
                break;
            }
            string label = response.Headers.GetValues("X-Sample").Single();
            string json = await response.Content.ReadAsStringAsync();
            if (!response.IsSuccessStatusCode)
            {
                Console.WriteLine($"{kind,-7} | {label,-12} | HTTP {(int)response.StatusCode}: {json}");
                continue;
            }
            Console.WriteLine($"{kind,-7} | {label,-12} | wire: {json}");
            // Deserialize the way a typed client would.
            foreach (string line in Interpret(() => response.Content.ReadFromJsonAsync(kinds[kind].Type, web).GetAwaiter().GetResult()))
            {
                Console.WriteLine($"{kind,-7} | {label,-12} | {line}");
            }
        }
    }
}

void Write(string dir)
{
    Directory.CreateDirectory(dir);
    Console.WriteLine($"ContractVersion={version} writing:");
    foreach ((string kind, (Func<IReadOnlyList<(string Label, Func<string> Json)>> samples, Type _)) in kinds)
    {
        foreach ((string label, Func<string> json) in samples())
        {
            string name = $"{kind}-{label}";
            try
            {
                string text = json();
                File.WriteAllText(Path.Combine(dir, $"{name}.json"), text);
                Console.WriteLine($"  {name}.json: {text}");
            }
            catch (Exception e)
            {
                Console.WriteLine($"  {name}: NOT WRITTEN, THROWS {e.GetType().Name}: {Report.OneLine(e.Message)}");
            }
        }
    }
}

void Read(string dir)
{
    Console.WriteLine($"reader ContractVersion={version} (consumer code: {consumer})");
    foreach (string file in Directory.GetFiles(dir, "*.json").Order())
    {
        string name = Path.GetFileNameWithoutExtension(file);
        string kind = name[..name.IndexOf('-')];
        string label = name[(kind.Length + 1)..];
        string json = File.ReadAllText(file);
        Console.WriteLine($"{kind,-7} | {label,-12} | stored: {json}");
        foreach (string line in Interpret(() => JsonSerializer.Deserialize(json, kinds[kind].Type, web)))
        {
            Console.WriteLine($"{kind,-7} | {label,-12} | {line}");
        }
    }
}

// Deserialize, then hand the result to the consumer's business code.
static IEnumerable<string> Interpret(Func<object?> deserialize)
{
    object? value;
    try
    {
        value = deserialize();
    }
    catch (Exception e)
    {
        return [$"deserialize: THROWS {e.GetType().Name}: {Report.OneLine(e.Message)}"];
    }
    return value switch
    {
        U.Decision d => Handle($"Decision holding {Report.Describe(d.Value)}", d, UnionHandlers.All),
        C.Outcome o => Handle(Report.Describe(o), o, ClosedHandlers.All),
        DecisionDto dto => Handle(Report.Describe(dto), dto, DtoHandlers.All),
        T.TaggedDecision t => Handle($"TaggedDecision holding {Report.Describe(t.Value)}", t, TaggedHandlers.All),
        T.OpenDecision o => Handle($"OpenDecision holding {Report.Describe(o.Value)}", o, OpenHandlers.All),
        L.Outcome l => Handle(Report.Describe(l), l, LenientHandlers.All),
        _ => [$"deserialize: {Report.Describe(value)}"],
    };
}

static IEnumerable<string> Handle<TValue>(string described, TValue value, (string Name, Func<TValue, string> Run)[] handlers) =>
    [$"deserialize: {described}", .. handlers.Select(h => $"{h.Name}: {Report.Try(() => h.Run(value))}")];

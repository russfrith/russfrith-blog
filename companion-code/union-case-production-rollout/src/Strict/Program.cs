using System.Text.Json;
using Contracts;
using Contracts.Strict;
using U = Contracts.Unions;

// Scenario 7. Compiled against v1; the v2 build of this file is expected to fail (see Match below).
//   match            call MatchedDecision.Match, against whichever Contracts.dll sits next to it
//   write <dir>      store each strict sample as JSON
//   read <dir>       read every stored file back with the strict union
//   extra            a harmless new property, read by the default and the strict union
JsonSerializerOptions web = JsonSerializerOptions.Web;
Console.WriteLine($"Running against ContractVersion={Samples.ContractVersion}");

switch (args[0])
{
    case "match":
        foreach ((string label, MatchedDecision value) in StrictSamples.Matched())
        {
            Console.WriteLine($"match  | {label,-12} | {Report.Try(() => Handle(value))}");
        }
        break;
    case "write":
        Directory.CreateDirectory(args[1]);
        foreach ((string label, StrictDecision value) in StrictSamples.Decisions())
        {
            try
            {
                string text = JsonSerializer.Serialize(value, web);
                File.WriteAllText(Path.Combine(args[1], $"{label}.json"), text);
                Console.WriteLine($"strict | {label,-12} | wrote: {text}");
            }
            catch (Exception e)
            {
                Console.WriteLine($"strict | {label,-12} | NOT WRITTEN, THROWS {e.GetType().Name}: {Report.OneLine(e.Message)}");
            }
        }
        break;
    case "read":
        foreach (string file in Directory.GetFiles(args[1], "*.json").Order())
        {
            string json = File.ReadAllText(file);
            Console.WriteLine($"strict | {Path.GetFileNameWithoutExtension(file),-12} | stored: {json}");
            Console.WriteLine($"strict | {Path.GetFileNameWithoutExtension(file),-12} | deserialize: {Report.Try(() => Report.Describe(JsonSerializer.Deserialize<StrictDecision>(json, web).Value))}");
        }
        break;
    case "extra":
        const string added = """{"approvedBy":"alice","note":"added later"}""";
        Console.WriteLine($"input: {added}");
        Console.WriteLine($"default union | {Report.Try(() => Report.Describe(JsonSerializer.Deserialize<U.Decision>(added, web).Value))}");
        Console.WriteLine($"strict union  | {Report.Try(() => Report.Describe(JsonSerializer.Deserialize<StrictDecision>(added, web).Value))}");
        break;
}

// Written against v1: one delegate per v1 case.
static string Handle(MatchedDecision decision) => decision.Match(
    a => $"Approved by {a.ApprovedBy}",
    r => $"Rejected: {r.Reason}");

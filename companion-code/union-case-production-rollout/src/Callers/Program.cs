using System.Text.Json;
using Contracts;
using U = Contracts.Unions;

// Scenario 1 (and 6): a caller compiled once, run against whichever Contracts.dll sits next to it.
string mode = args.Length > 0 ? args[0] : "samples";
Console.WriteLine($"Callers compiled against Contracts {typeof(Program).Assembly.GetReferencedAssemblies().First(a => a.Name == "Contracts").Version}");
Console.WriteLine($"Running against Contracts {typeof(Samples).Assembly.GetName().Version} (ContractVersion={Samples.ContractVersion})");
#if CONSUMER_UPDATED
Console.WriteLine("Consumer code: updated (handles NeedsReview)");
#else
Console.WriteLine("Consumer code: v1 (unchanged)");
#endif
Console.WriteLine();

if (mode == "samples")
{
    Run("union", Samples.Decisions(), UnionHandlers.All);
    Run("closed", Samples.Outcomes(), ClosedHandlers.All);
    Run("tagged", Samples.TaggedDecisions(), TaggedHandlers.All);
    Run("open", Samples.OpenDecisions(), OpenHandlers.All);
    Run("lenient", Samples.LenientOutcomes(), LenientHandlers.All);
}
else if (mode == "default")
{
    // Scenario 6: default(union).
    U.Decision d = default;
    Console.WriteLine($"default(Decision).Value is null: {d.Value is null}");
    foreach ((string name, Func<U.Decision, string> run) in UnionHandlers.All)
    {
        Console.WriteLine($"default | {name,-30} | {Report.Try(() => run(d))}");
    }
    U.Decision[] array = new U.Decision[1];
    Console.WriteLine($"new Decision[1][0] switch expression | {Report.Try(() => UnionHandlers.SwitchExpression(array[0]))}");
    Console.WriteLine($"default serialized | {Report.Try(() => JsonSerializer.Serialize(d, JsonSerializerOptions.Web))}");
    Console.WriteLine($"\"null\" deserialized | {Report.Try(() => Report.Describe(JsonSerializer.Deserialize<U.Decision>("null", JsonSerializerOptions.Web).Value))}");
    Console.WriteLine($"default to DTO | {Report.Try(() => Contracts.Dto.DecisionMapper.ToDto(d).ToString())}");
    Contracts.Tagged.OpenDecision open = default;
    Console.WriteLine($"default(OpenDecision) with Unknown arm | {Report.Try(() => OpenHandlers.SwitchExpression(open))}");
}

static void Run<TValue>(string kind, IReadOnlyList<(string Label, TValue Value)> items, (string Name, Func<TValue, string> Run)[] handlers)
{
    foreach ((string label, TValue value) in items)
    {
        foreach ((string name, Func<TValue, string> run) in handlers)
        {
            Console.WriteLine($"{kind,-7} | {label,-12} | {name,-34} | {Report.Try(() => run(value))}");
        }
    }
}

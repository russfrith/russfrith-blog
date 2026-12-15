using BenchmarkDotNet.Attributes;
using BenchmarkDotNet.Configs;
using BenchmarkDotNet.Diagnosers;
using BenchmarkDotNet.Exporters.Json;
using BenchmarkDotNet.Jobs;
using BenchmarkDotNet.Running;
using BenchmarkDotNet.Toolchains.InProcess.Emit;
using OrderLife;

// In-process, so each run uses exactly the runtime it was launched on (one runtime per
// container process) and inherits that process's DOTNET_* settings. The caller picks the
// runtime by running the net8.0/net9.0/net10.0/net11.0 build.
IConfig config = DefaultConfig.Instance
    .AddJob(Job.Default.WithToolchain(InProcessEmitToolchain.Instance))
    .AddDiagnoser(MemoryDiagnoser.Default)
    .AddExporter(JsonExporter.Full)
    .WithOptions(ConfigOptions.DisableLogFile);

Console.WriteLine($"Runtime: {System.Runtime.InteropServices.RuntimeInformation.FrameworkDescription}");
foreach (string name in new[] { "DOTNET_TieredCompilation", "DOTNET_TieredPGO", "DOTNET_ReadyToRun", "DOTNET_gcServer" })
{
    Console.WriteLine($"{name}={Environment.GetEnvironmentVariable(name) ?? "(unset)"}");
}

BenchmarkSwitcher.FromAssembly(typeof(PricingBenchmarks).Assembly).Run(args, config);

public class PricingBenchmarks
{
    private Order _order = null!;

    [GlobalSetup]
    public void Setup() => _order = SampleOrders.Create();

    [Benchmark]
    public PriceQuote Price() => Pricing.Price(_order);

    [Benchmark(Baseline = true)]
    public decimal NoHelper() => Variants.NoHelper(_order);

    [Benchmark]
    public decimal Local() => Variants.Local(_order);

    [Benchmark]
    public decimal Returned() => Variants.Returned(_order);

    [Benchmark]
    public decimal StoredInField() => Variants.StoredInField(_order);

    [Benchmark]
    public decimal ThroughInterface() => Variants.ThroughInterface(_order);

    [Benchmark]
    public decimal LambdaNoCapture() => Variants.LambdaNoCapture(_order);

    [Benchmark]
    public decimal LambdaCapture() => Variants.LambdaCapture(_order);

    [Benchmark]
    public decimal LambdaCaptureLinq() => Variants.LambdaCaptureLinq(_order);

    [Benchmark]
    public decimal ForeachInterface() => Variants.ForeachInterface(_order);

    // Follow-up (results/hypotheses.md H19, H20)
    [Benchmark]
    public decimal ForeachEnumerableList() => Variants.ForeachEnumerableList(_order.Lines);

    [Benchmark]
    public decimal ForeachEnumerableArray() => Variants.ForeachEnumerableArray(Variants.SampleLineArray);

    [Benchmark]
    public long NoHelperCents() => Variants.NoHelperCents(Variants.SampleCentsOrder);
}

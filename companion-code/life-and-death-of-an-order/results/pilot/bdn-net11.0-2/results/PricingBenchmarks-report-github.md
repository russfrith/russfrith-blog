```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method   | Mean      | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|--------- |----------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price    | 105.68 ns | 1.495 ns | 1.326 ns |  2.84 |    0.05 | 0.0050 |      64 B |          NA |
| NoHelper |  37.17 ns | 0.514 ns | 0.481 ns |  1.00 |    0.02 |      - |         - |          NA |
| Local    |  37.43 ns | 0.340 ns | 0.318 ns |  1.01 |    0.02 |      - |         - |          NA |

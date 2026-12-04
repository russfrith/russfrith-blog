```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method   | Mean      | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|--------- |----------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price    | 106.44 ns | 1.345 ns | 1.258 ns |  2.86 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper |  37.19 ns | 0.451 ns | 0.400 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local    |  37.73 ns | 0.455 ns | 0.426 ns |  1.01 |    0.02 |      - |         - |          NA |

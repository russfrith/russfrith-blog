```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 81.86 ns | 0.671 ns | 0.595 ns |  4.03 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.32 ns | 0.167 ns | 0.140 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 36.07 ns | 0.218 ns | 0.204 ns |  1.78 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 69.03 ns | 0.461 ns | 0.431 ns |  3.40 |    0.03 | 0.0025 |      32 B |          NA |
| ForeachInterface | 73.74 ns | 0.530 ns | 0.495 ns |  3.63 |    0.03 | 0.0031 |      40 B |          NA |

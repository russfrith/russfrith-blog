```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.63 ns | 0.655 ns | 0.613 ns |  4.19 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 18.77 ns | 0.145 ns | 0.136 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.36 ns | 0.228 ns | 0.202 ns |  1.88 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 67.16 ns | 0.192 ns | 0.160 ns |  3.58 |    0.03 | 0.0025 |      32 B |          NA |
| ForeachInterface | 67.70 ns | 0.489 ns | 0.434 ns |  3.61 |    0.03 | 0.0031 |      40 B |          NA |

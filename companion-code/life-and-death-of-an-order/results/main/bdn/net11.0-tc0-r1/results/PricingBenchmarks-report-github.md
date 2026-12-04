```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.58 ns | 0.585 ns | 0.518 ns |  4.21 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 18.69 ns | 0.179 ns | 0.159 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.48 ns | 0.286 ns | 0.267 ns |  1.90 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 67.45 ns | 0.538 ns | 0.477 ns |  3.61 |    0.04 | 0.0025 |      32 B |          NA |
| ForeachInterface | 67.67 ns | 0.547 ns | 0.457 ns |  3.62 |    0.04 | 0.0031 |      40 B |          NA |

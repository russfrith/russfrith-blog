```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 83.08 ns | 0.846 ns | 0.792 ns |  4.11 |    0.06 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.23 ns | 0.254 ns | 0.226 ns |  1.00 |    0.02 |      - |         - |          NA |
| Local            | 35.99 ns | 0.605 ns | 0.566 ns |  1.78 |    0.03 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 78.65 ns | 0.762 ns | 0.713 ns |  3.89 |    0.05 | 0.0076 |      96 B |          NA |
| ForeachInterface | 50.75 ns | 0.428 ns | 0.401 ns |  2.51 |    0.03 | 0.0032 |      40 B |          NA |

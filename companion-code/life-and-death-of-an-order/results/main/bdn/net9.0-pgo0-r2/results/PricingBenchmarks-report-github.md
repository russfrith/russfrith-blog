```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 83.36 ns | 0.668 ns | 0.558 ns |  4.13 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.18 ns | 0.173 ns | 0.153 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 34.47 ns | 0.362 ns | 0.339 ns |  1.71 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 77.80 ns | 0.549 ns | 0.513 ns |  3.86 |    0.04 | 0.0076 |      96 B |          NA |
| ForeachInterface | 50.42 ns | 0.260 ns | 0.217 ns |  2.50 |    0.02 | 0.0032 |      40 B |          NA |

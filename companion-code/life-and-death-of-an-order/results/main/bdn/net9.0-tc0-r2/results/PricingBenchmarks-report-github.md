```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 84.25 ns | 0.563 ns | 0.526 ns |  4.32 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 19.52 ns | 0.156 ns | 0.146 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.14 ns | 0.176 ns | 0.156 ns |  1.80 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 77.27 ns | 0.532 ns | 0.498 ns |  3.96 |    0.04 | 0.0076 |      96 B |          NA |
| ForeachInterface | 66.21 ns | 0.469 ns | 0.439 ns |  3.39 |    0.03 | 0.0031 |      40 B |          NA |

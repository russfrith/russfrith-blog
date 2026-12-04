```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 84.20 ns | 0.389 ns | 0.324 ns |  4.18 |    0.05 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.13 ns | 0.244 ns | 0.228 ns |  1.00 |    0.02 |      - |         - |          NA |
| Local            | 35.07 ns | 0.331 ns | 0.310 ns |  1.74 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 76.95 ns | 0.609 ns | 0.570 ns |  3.82 |    0.05 | 0.0076 |      96 B |          NA |
| ForeachInterface | 65.81 ns | 0.534 ns | 0.499 ns |  3.27 |    0.04 | 0.0031 |      40 B |          NA |

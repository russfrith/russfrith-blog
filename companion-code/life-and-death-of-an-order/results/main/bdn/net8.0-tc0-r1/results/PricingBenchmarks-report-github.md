```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 85.38 ns | 0.748 ns | 0.700 ns |  4.16 |    0.06 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.51 ns | 0.274 ns | 0.256 ns |  1.00 |    0.02 |      - |         - |          NA |
| Local            | 35.09 ns | 0.302 ns | 0.282 ns |  1.71 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 77.12 ns | 0.584 ns | 0.517 ns |  3.76 |    0.05 | 0.0076 |      96 B |          NA |
| ForeachInterface | 68.50 ns | 0.416 ns | 0.389 ns |  3.34 |    0.04 | 0.0031 |      40 B |          NA |

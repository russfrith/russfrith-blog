```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 85.21 ns | 0.639 ns | 0.534 ns |  4.24 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.12 ns | 0.152 ns | 0.127 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.08 ns | 0.172 ns | 0.153 ns |  1.74 |    0.01 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 76.87 ns | 0.528 ns | 0.441 ns |  3.82 |    0.03 | 0.0076 |      96 B |          NA |
| ForeachInterface | 67.81 ns | 0.415 ns | 0.388 ns |  3.37 |    0.03 | 0.0031 |      40 B |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 83.18 ns | 0.587 ns | 0.521 ns |  4.17 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 19.95 ns | 0.167 ns | 0.156 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.22 ns | 0.260 ns | 0.231 ns |  1.77 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 77.88 ns | 0.762 ns | 0.675 ns |  3.90 |    0.04 | 0.0076 |      96 B |          NA |
| ForeachInterface | 52.54 ns | 0.427 ns | 0.399 ns |  2.63 |    0.03 | 0.0032 |      40 B |          NA |

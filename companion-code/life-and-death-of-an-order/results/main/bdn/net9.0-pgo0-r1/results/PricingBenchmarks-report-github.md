```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 83.47 ns | 0.548 ns | 0.485 ns |  4.08 |    0.03 | 0.0050 |      64 B |          NA |
| NoHelper         | 20.45 ns | 0.138 ns | 0.129 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 34.04 ns | 0.251 ns | 0.235 ns |  1.66 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 78.18 ns | 1.456 ns | 1.558 ns |  3.82 |    0.08 | 0.0076 |      96 B |          NA |
| ForeachInterface | 50.16 ns | 0.606 ns | 0.538 ns |  2.45 |    0.03 | 0.0032 |      40 B |          NA |

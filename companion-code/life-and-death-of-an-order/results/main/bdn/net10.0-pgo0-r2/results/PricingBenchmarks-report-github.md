```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.78 ns | 0.622 ns | 0.552 ns |  4.22 |    0.03 | 0.0050 |      64 B |          NA |
| NoHelper         | 18.69 ns | 0.106 ns | 0.088 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.24 ns | 0.184 ns | 0.163 ns |  1.89 |    0.01 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 68.87 ns | 0.299 ns | 0.249 ns |  3.69 |    0.02 | 0.0025 |      32 B |          NA |
| ForeachInterface | 47.00 ns | 0.319 ns | 0.298 ns |  2.52 |    0.02 | 0.0032 |      40 B |          NA |

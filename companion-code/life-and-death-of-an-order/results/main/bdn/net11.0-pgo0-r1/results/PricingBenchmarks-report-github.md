```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.61 ns | 0.457 ns | 0.405 ns |  4.19 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper         | 18.78 ns | 0.167 ns | 0.156 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 34.83 ns | 0.272 ns | 0.254 ns |  1.85 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 66.36 ns | 0.289 ns | 0.270 ns |  3.53 |    0.03 | 0.0025 |      32 B |          NA |
| ForeachInterface | 46.23 ns | 0.422 ns | 0.395 ns |  2.46 |    0.03 | 0.0032 |      40 B |          NA |

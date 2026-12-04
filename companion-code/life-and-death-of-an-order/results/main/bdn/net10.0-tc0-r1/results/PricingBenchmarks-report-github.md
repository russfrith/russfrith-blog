```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 81.80 ns | 0.844 ns | 0.790 ns |  3.89 |    0.05 | 0.0050 |      64 B |          NA |
| NoHelper         | 21.05 ns | 0.207 ns | 0.194 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 36.01 ns | 0.208 ns | 0.174 ns |  1.71 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 69.13 ns | 0.394 ns | 0.369 ns |  3.28 |    0.03 | 0.0025 |      32 B |          NA |
| ForeachInterface | 73.76 ns | 0.296 ns | 0.247 ns |  3.50 |    0.03 | 0.0031 |      40 B |          NA |

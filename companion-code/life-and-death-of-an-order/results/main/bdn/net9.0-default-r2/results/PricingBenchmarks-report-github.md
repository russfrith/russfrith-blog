```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 54.97 ns | 0.357 ns | 0.316 ns |  2.71 |    0.02 | 0.0051 |      64 B |          NA |
| NoHelper          | 20.29 ns | 0.155 ns | 0.137 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local             | 32.14 ns | 0.148 ns | 0.138 ns |  1.58 |    0.01 |      - |         - |          NA |
| Returned          | 35.62 ns | 0.151 ns | 0.126 ns |  1.76 |    0.01 | 0.0032 |      40 B |          NA |
| StoredInField     | 36.21 ns | 0.293 ns | 0.274 ns |  1.78 |    0.02 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 32.19 ns | 0.147 ns | 0.137 ns |  1.59 |    0.01 |      - |         - |          NA |
| LambdaNoCapture   | 20.32 ns | 0.239 ns | 0.223 ns |  1.00 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 49.87 ns | 0.604 ns | 0.565 ns |  2.46 |    0.03 | 0.0076 |      96 B |          NA |
| LambdaCaptureLinq | 62.63 ns | 0.689 ns | 0.644 ns |  3.09 |    0.04 | 0.0107 |     136 B |          NA |
| ForeachInterface  | 27.46 ns | 0.247 ns | 0.231 ns |  1.35 |    0.01 | 0.0032 |      40 B |          NA |

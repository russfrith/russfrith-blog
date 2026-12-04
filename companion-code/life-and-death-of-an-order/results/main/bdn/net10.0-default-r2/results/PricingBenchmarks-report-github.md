```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 73.50 ns | 1.161 ns | 1.029 ns |  2.74 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper          | 26.83 ns | 0.121 ns | 0.113 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local             | 25.71 ns | 0.148 ns | 0.139 ns |  0.96 |    0.01 |      - |         - |          NA |
| Returned          | 48.03 ns | 0.270 ns | 0.239 ns |  1.79 |    0.01 | 0.0032 |      40 B |          NA |
| StoredInField     | 46.93 ns | 0.346 ns | 0.323 ns |  1.75 |    0.01 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 25.72 ns | 0.121 ns | 0.114 ns |  0.96 |    0.01 |      - |         - |          NA |
| LambdaNoCapture   | 16.36 ns | 0.220 ns | 0.206 ns |  0.61 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 39.32 ns | 0.173 ns | 0.154 ns |  1.47 |    0.01 | 0.0025 |      32 B |          NA |
| LambdaCaptureLinq | 46.84 ns | 0.326 ns | 0.289 ns |  1.75 |    0.01 | 0.0057 |      72 B |          NA |
| ForeachInterface  | 33.45 ns | 0.197 ns | 0.165 ns |  1.25 |    0.01 | 0.0032 |      40 B |          NA |

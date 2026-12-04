```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 72.86 ns | 0.606 ns | 0.566 ns |  2.72 |    0.02 | 0.0050 |      64 B |          NA |
| NoHelper          | 26.83 ns | 0.061 ns | 0.051 ns |  1.00 |    0.00 |      - |         - |          NA |
| Local             | 25.75 ns | 0.104 ns | 0.097 ns |  0.96 |    0.00 |      - |         - |          NA |
| Returned          | 47.76 ns | 0.214 ns | 0.200 ns |  1.78 |    0.01 | 0.0032 |      40 B |          NA |
| StoredInField     | 46.59 ns | 0.248 ns | 0.232 ns |  1.74 |    0.01 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 25.64 ns | 0.100 ns | 0.089 ns |  0.96 |    0.00 |      - |         - |          NA |
| LambdaNoCapture   | 16.26 ns | 0.207 ns | 0.194 ns |  0.61 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 39.18 ns | 0.240 ns | 0.225 ns |  1.46 |    0.01 | 0.0025 |      32 B |          NA |
| LambdaCaptureLinq | 46.42 ns | 0.287 ns | 0.254 ns |  1.73 |    0.01 | 0.0057 |      72 B |          NA |
| ForeachInterface  | 33.50 ns | 0.276 ns | 0.258 ns |  1.25 |    0.01 | 0.0032 |      40 B |          NA |

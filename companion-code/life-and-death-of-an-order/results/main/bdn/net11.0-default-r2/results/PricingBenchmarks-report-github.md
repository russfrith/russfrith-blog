```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 73.69 ns | 0.464 ns | 0.434 ns |  2.88 |    0.02 | 0.0050 |      64 B |          NA |
| NoHelper          | 25.61 ns | 0.092 ns | 0.086 ns |  1.00 |    0.00 |      - |         - |          NA |
| Local             | 25.89 ns | 0.080 ns | 0.067 ns |  1.01 |    0.00 |      - |         - |          NA |
| Returned          | 47.05 ns | 0.307 ns | 0.287 ns |  1.84 |    0.01 | 0.0032 |      40 B |          NA |
| StoredInField     | 48.30 ns | 0.211 ns | 0.187 ns |  1.89 |    0.01 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 25.92 ns | 0.108 ns | 0.095 ns |  1.01 |    0.00 |      - |         - |          NA |
| LambdaNoCapture   | 16.42 ns | 0.162 ns | 0.152 ns |  0.64 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 45.42 ns | 0.252 ns | 0.223 ns |  1.77 |    0.01 | 0.0025 |      32 B |          NA |
| LambdaCaptureLinq | 47.49 ns | 0.378 ns | 0.335 ns |  1.85 |    0.01 | 0.0057 |      72 B |          NA |
| ForeachInterface  | 34.72 ns | 0.228 ns | 0.202 ns |  1.36 |    0.01 | 0.0032 |      40 B |          NA |

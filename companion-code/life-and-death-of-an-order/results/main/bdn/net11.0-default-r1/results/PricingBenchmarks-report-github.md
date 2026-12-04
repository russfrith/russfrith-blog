```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|-------:|----------:|------------:|
| Price             | 74.02 ns | 0.264 ns | 0.206 ns |  2.89 | 0.0050 |      64 B |          NA |
| NoHelper          | 25.58 ns | 0.076 ns | 0.067 ns |  1.00 |      - |         - |          NA |
| Local             | 25.92 ns | 0.085 ns | 0.080 ns |  1.01 |      - |         - |          NA |
| Returned          | 47.15 ns | 0.317 ns | 0.297 ns |  1.84 | 0.0032 |      40 B |          NA |
| StoredInField     | 48.31 ns | 0.293 ns | 0.274 ns |  1.89 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 25.97 ns | 0.087 ns | 0.081 ns |  1.02 |      - |         - |          NA |
| LambdaNoCapture   | 16.47 ns | 0.231 ns | 0.216 ns |  0.64 |      - |         - |          NA |
| LambdaCapture     | 38.00 ns | 0.223 ns | 0.198 ns |  1.49 | 0.0025 |      32 B |          NA |
| LambdaCaptureLinq | 47.79 ns | 0.202 ns | 0.189 ns |  1.87 | 0.0057 |      72 B |          NA |
| ForeachInterface  | 34.58 ns | 0.211 ns | 0.198 ns |  1.35 | 0.0032 |      40 B |          NA |

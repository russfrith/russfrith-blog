```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 54.96 ns | 0.478 ns | 0.399 ns |  2.73 |    0.02 | 0.0051 |      64 B |          NA |
| NoHelper          | 20.10 ns | 0.131 ns | 0.116 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local             | 32.29 ns | 0.201 ns | 0.188 ns |  1.61 |    0.01 |      - |         - |          NA |
| Returned          | 35.62 ns | 0.385 ns | 0.361 ns |  1.77 |    0.02 | 0.0032 |      40 B |          NA |
| StoredInField     | 36.04 ns | 0.234 ns | 0.208 ns |  1.79 |    0.01 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 32.29 ns | 0.122 ns | 0.102 ns |  1.61 |    0.01 |      - |         - |          NA |
| LambdaNoCapture   | 20.27 ns | 0.176 ns | 0.164 ns |  1.01 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 49.83 ns | 0.437 ns | 0.365 ns |  2.48 |    0.02 | 0.0076 |      96 B |          NA |
| LambdaCaptureLinq | 62.40 ns | 0.436 ns | 0.386 ns |  3.10 |    0.03 | 0.0107 |     136 B |          NA |
| ForeachInterface  | 27.55 ns | 0.298 ns | 0.279 ns |  1.37 |    0.02 | 0.0032 |      40 B |          NA |

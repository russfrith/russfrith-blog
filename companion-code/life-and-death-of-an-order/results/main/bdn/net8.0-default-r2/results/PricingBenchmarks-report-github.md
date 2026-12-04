```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 55.59 ns | 0.552 ns | 0.490 ns |  2.80 |    0.03 | 0.0051 |      64 B |          NA |
| NoHelper          | 19.84 ns | 0.188 ns | 0.176 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local             | 35.15 ns | 0.170 ns | 0.151 ns |  1.77 |    0.02 | 0.0032 |      40 B |          NA |
| Returned          | 36.28 ns | 0.334 ns | 0.312 ns |  1.83 |    0.02 | 0.0032 |      40 B |          NA |
| StoredInField     | 36.05 ns | 0.575 ns | 0.538 ns |  1.82 |    0.03 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 35.30 ns | 0.313 ns | 0.293 ns |  1.78 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaNoCapture   | 21.68 ns | 0.266 ns | 0.222 ns |  1.09 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 54.18 ns | 0.709 ns | 0.628 ns |  2.73 |    0.04 | 0.0076 |      96 B |          NA |
| LambdaCaptureLinq | 68.35 ns | 0.912 ns | 0.853 ns |  3.45 |    0.05 | 0.0107 |     136 B |          NA |
| ForeachInterface  | 28.59 ns | 0.524 ns | 0.437 ns |  1.44 |    0.02 | 0.0032 |      40 B |          NA |

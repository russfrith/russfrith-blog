```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method            | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|------------------ |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price             | 54.86 ns | 0.330 ns | 0.292 ns |  2.88 |    0.02 | 0.0051 |      64 B |          NA |
| NoHelper          | 19.07 ns | 0.100 ns | 0.094 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local             | 35.20 ns | 0.266 ns | 0.236 ns |  1.85 |    0.01 | 0.0032 |      40 B |          NA |
| Returned          | 35.90 ns | 0.184 ns | 0.153 ns |  1.88 |    0.01 | 0.0032 |      40 B |          NA |
| StoredInField     | 35.22 ns | 0.241 ns | 0.225 ns |  1.85 |    0.01 | 0.0032 |      40 B |          NA |
| ThroughInterface  | 35.06 ns | 0.187 ns | 0.166 ns |  1.84 |    0.01 | 0.0032 |      40 B |          NA |
| LambdaNoCapture   | 20.62 ns | 0.175 ns | 0.164 ns |  1.08 |    0.01 |      - |         - |          NA |
| LambdaCapture     | 52.07 ns | 0.336 ns | 0.298 ns |  2.73 |    0.02 | 0.0076 |      96 B |          NA |
| LambdaCaptureLinq | 64.32 ns | 0.720 ns | 0.674 ns |  3.37 |    0.04 | 0.0107 |     136 B |          NA |
| ForeachInterface  | 27.68 ns | 0.267 ns | 0.250 ns |  1.45 |    0.01 | 0.0032 |      40 B |          NA |

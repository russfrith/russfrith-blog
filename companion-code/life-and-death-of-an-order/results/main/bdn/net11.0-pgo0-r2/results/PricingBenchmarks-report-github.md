```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.64 ns | 0.417 ns | 0.369 ns |  4.16 |    0.05 | 0.0050 |      64 B |          NA |
| NoHelper         | 18.92 ns | 0.232 ns | 0.217 ns |  1.00 |    0.02 |      - |         - |          NA |
| Local            | 34.94 ns | 0.321 ns | 0.284 ns |  1.85 |    0.03 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 66.53 ns | 0.296 ns | 0.262 ns |  3.52 |    0.04 | 0.0025 |      32 B |          NA |
| ForeachInterface | 46.25 ns | 0.289 ns | 0.270 ns |  2.44 |    0.03 | 0.0032 |      40 B |          NA |

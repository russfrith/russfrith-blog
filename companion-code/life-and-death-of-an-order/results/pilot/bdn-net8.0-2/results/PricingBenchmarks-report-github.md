```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method   | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|--------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price    | 79.08 ns | 0.937 ns | 0.830 ns |  2.86 |    0.04 | 0.0050 |      64 B |          NA |
| NoHelper | 27.67 ns | 0.321 ns | 0.268 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local    | 50.78 ns | 0.513 ns | 0.480 ns |  1.84 |    0.02 | 0.0032 |      40 B |          NA |

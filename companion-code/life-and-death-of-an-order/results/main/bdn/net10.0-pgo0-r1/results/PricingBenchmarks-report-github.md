```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method           | Mean     | Error    | StdDev   | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------- |---------:|---------:|---------:|------:|--------:|-------:|----------:|------------:|
| Price            | 78.78 ns | 0.662 ns | 0.587 ns |  4.10 |    0.05 | 0.0050 |      64 B |          NA |
| NoHelper         | 19.20 ns | 0.207 ns | 0.194 ns |  1.00 |    0.01 |      - |         - |          NA |
| Local            | 35.56 ns | 0.245 ns | 0.229 ns |  1.85 |    0.02 | 0.0032 |      40 B |          NA |
| LambdaCapture    | 68.76 ns | 0.329 ns | 0.308 ns |  3.58 |    0.04 | 0.0025 |      32 B |          NA |
| ForeachInterface | 49.72 ns | 0.292 ns | 0.259 ns |  2.59 |    0.03 | 0.0032 |      40 B |          NA |

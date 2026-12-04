```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 27.586 ns | 0.5715 ns | 0.5066 ns |  1.00 |    0.03 |      - |         - |          NA |
| ForeachEnumerableList  | 71.499 ns | 0.7166 ns | 0.6353 ns |  2.59 |    0.05 | 0.0031 |      40 B |          NA |
| ForeachEnumerableArray | 48.576 ns | 0.9909 ns | 1.1412 ns |  1.76 |    0.05 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  4.020 ns | 0.0571 ns | 0.0534 ns |  0.15 |    0.00 |      - |         - |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 21.582 ns | 0.2237 ns | 0.2093 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 56.189 ns | 0.3190 ns | 0.2664 ns |  2.60 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 37.678 ns | 0.2995 ns | 0.2655 ns |  1.75 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.025 ns | 0.0684 ns | 0.0607 ns |  0.14 |    0.00 |      - |         - |          NA |

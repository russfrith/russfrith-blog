```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 22.480 ns | 0.2578 ns | 0.2285 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 55.646 ns | 0.6055 ns | 0.5664 ns |  2.48 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 39.518 ns | 0.3901 ns | 0.3649 ns |  1.76 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.107 ns | 0.0896 ns | 0.1134 ns |  0.14 |    0.01 |      - |         - |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 21.181 ns | 0.2013 ns | 0.1784 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 53.724 ns | 0.3853 ns | 0.3604 ns |  2.54 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 38.518 ns | 0.3446 ns | 0.3055 ns |  1.82 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  2.136 ns | 0.0395 ns | 0.0369 ns |  0.10 |    0.00 |      - |         - |          NA |

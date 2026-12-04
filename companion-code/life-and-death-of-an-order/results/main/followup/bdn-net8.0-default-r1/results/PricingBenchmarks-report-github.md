```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 27.701 ns | 0.4764 ns | 0.4223 ns |  1.00 |    0.02 |      - |         - |          NA |
| ForeachEnumerableList  | 39.404 ns | 0.7496 ns | 0.6259 ns |  1.42 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 37.869 ns | 0.7366 ns | 0.6530 ns |  1.37 |    0.03 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  4.307 ns | 0.0466 ns | 0.0413 ns |  0.16 |    0.00 |      - |         - |          NA |

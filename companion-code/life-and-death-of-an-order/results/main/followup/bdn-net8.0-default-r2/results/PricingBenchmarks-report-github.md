```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 23.224 ns | 0.3845 ns | 0.3596 ns |  1.00 |    0.02 |      - |         - |          NA |
| ForeachEnumerableList  | 33.099 ns | 0.4508 ns | 0.4217 ns |  1.43 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 30.249 ns | 0.3592 ns | 0.2999 ns |  1.30 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.123 ns | 0.0778 ns | 0.0728 ns |  0.13 |    0.00 |      - |         - |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 22.909 ns | 0.2736 ns | 0.2426 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 60.054 ns | 0.9700 ns | 0.9074 ns |  2.62 |    0.05 | 0.0031 |      40 B |          NA |
| ForeachEnumerableArray | 42.589 ns | 0.2915 ns | 0.2434 ns |  1.86 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.010 ns | 0.0434 ns | 0.0406 ns |  0.13 |    0.00 |      - |         - |          NA |

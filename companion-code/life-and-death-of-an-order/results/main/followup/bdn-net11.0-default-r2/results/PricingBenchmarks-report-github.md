```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 28.430 ns | 0.3555 ns | 0.3326 ns |  1.00 |    0.02 |      - |         - |          NA |
| ForeachEnumerableList  | 38.297 ns | 0.3364 ns | 0.2809 ns |  1.35 |    0.02 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 36.124 ns | 0.2061 ns | 0.1609 ns |  1.27 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  2.521 ns | 0.0493 ns | 0.0437 ns |  0.09 |    0.00 |      - |         - |          NA |

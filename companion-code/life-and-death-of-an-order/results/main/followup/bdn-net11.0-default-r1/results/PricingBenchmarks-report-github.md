```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 28.807 ns | 0.5833 ns | 0.6483 ns |  1.00 |    0.03 |      - |         - |          NA |
| ForeachEnumerableList  | 39.641 ns | 0.4956 ns | 0.4636 ns |  1.38 |    0.03 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 37.979 ns | 0.5168 ns | 0.4834 ns |  1.32 |    0.03 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.692 ns | 0.1001 ns | 0.0887 ns |  0.13 |    0.00 |      - |         - |          NA |

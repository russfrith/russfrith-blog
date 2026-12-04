```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 39.270 ns | 0.6209 ns | 0.5808 ns |  1.00 |    0.02 |      - |         - |          NA |
| ForeachEnumerableList  | 49.756 ns | 0.7285 ns | 0.6458 ns |  1.27 |    0.02 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 46.611 ns | 0.4883 ns | 0.4078 ns |  1.19 |    0.02 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  4.558 ns | 0.1280 ns | 0.1423 ns |  0.12 |    0.00 |      - |         - |          NA |

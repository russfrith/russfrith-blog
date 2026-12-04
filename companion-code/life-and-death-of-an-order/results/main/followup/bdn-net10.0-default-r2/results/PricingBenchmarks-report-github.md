```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 29.111 ns | 0.2303 ns | 0.2041 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 37.096 ns | 0.4785 ns | 0.3995 ns |  1.27 |    0.02 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 33.981 ns | 0.6900 ns | 0.8214 ns |  1.17 |    0.03 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  2.464 ns | 0.0642 ns | 0.0601 ns |  0.08 |    0.00 |      - |         - |          NA |

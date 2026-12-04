```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Median    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 22.688 ns | 0.2445 ns | 0.2287 ns | 22.716 ns |  1.00 |    0.01 |      - |         - |          NA |
| ForeachEnumerableList  | 30.283 ns | 0.6236 ns | 0.9140 ns | 30.036 ns |  1.33 |    0.04 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 29.936 ns | 0.6220 ns | 1.2706 ns | 30.421 ns |  1.32 |    0.06 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  2.574 ns | 0.0416 ns | 0.0369 ns |  2.568 ns |  0.11 |    0.00 |      - |         - |          NA |

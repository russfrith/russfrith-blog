```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev     | Median    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|-----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 28.624 ns | 0.6806 ns |  2.0068 ns | 28.458 ns |  1.00 |    0.10 |      - |         - |          NA |
| ForeachEnumerableList  | 72.636 ns | 3.4545 ns | 10.1858 ns | 76.972 ns |  2.55 |    0.40 | 0.0031 |      40 B |          NA |
| ForeachEnumerableArray | 40.282 ns | 0.6214 ns |  0.5813 ns | 40.419 ns |  1.41 |    0.10 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  2.503 ns | 0.0367 ns |  0.0343 ns |  2.506 ns |  0.09 |    0.01 |      - |         - |          NA |

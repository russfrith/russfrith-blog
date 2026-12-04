```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 30.743 ns | 0.6485 ns | 1.0286 ns |  1.00 |    0.05 |      - |         - |          NA |
| ForeachEnumerableList  | 77.105 ns | 1.5717 ns | 2.7111 ns |  2.51 |    0.12 | 0.0031 |      40 B |          NA |
| ForeachEnumerableArray | 53.623 ns | 1.0454 ns | 1.0267 ns |  1.75 |    0.07 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.926 ns | 0.0619 ns | 0.0579 ns |  0.13 |    0.00 |      - |         - |          NA |

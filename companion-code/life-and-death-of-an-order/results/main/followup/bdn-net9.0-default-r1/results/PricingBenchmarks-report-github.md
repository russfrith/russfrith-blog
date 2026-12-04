```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 30.598 ns | 0.6423 ns | 1.0000 ns |  1.00 |    0.05 |      - |         - |          NA |
| ForeachEnumerableList  | 42.961 ns | 0.8912 ns | 1.4136 ns |  1.41 |    0.06 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 41.326 ns | 0.8117 ns | 0.9022 ns |  1.35 |    0.05 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.295 ns | 0.0973 ns | 0.0910 ns |  0.11 |    0.00 |      - |         - |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method                 | Mean      | Error     | StdDev    | Ratio | RatioSD | Gen0   | Allocated | Alloc Ratio |
|----------------------- |----------:|----------:|----------:|------:|--------:|-------:|----------:|------------:|
| NoHelper               | 20.605 ns | 0.3476 ns | 0.3252 ns |  1.00 |    0.02 |      - |         - |          NA |
| ForeachEnumerableList  | 55.949 ns | 0.5816 ns | 0.5440 ns |  2.72 |    0.05 | 0.0032 |      40 B |          NA |
| ForeachEnumerableArray | 40.643 ns | 0.6059 ns | 0.5667 ns |  1.97 |    0.04 | 0.0025 |      32 B |          NA |
| NoHelperCents          |  3.380 ns | 0.0551 ns | 0.0516 ns |  0.16 |    0.00 |      - |         - |          NA |

```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 8.0.34 (8.0.34, 8.0.3426.52217), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method        | Mean      | Error     | StdDev    | Ratio | RatioSD | Allocated | Alloc Ratio |
|-------------- |----------:|----------:|----------:|------:|--------:|----------:|------------:|
| NoHelper      | 19.928 ns | 0.2675 ns | 0.2502 ns |  1.00 |    0.02 |         - |          NA |
| NoHelperCents |  3.393 ns | 0.0413 ns | 0.0386 ns |  0.17 |    0.00 |         - |          NA |

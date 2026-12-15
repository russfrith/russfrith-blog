```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 9.0.23 (9.0.23, 9.0.2326.52216), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method        | Mean      | Error     | StdDev    | Ratio | Allocated | Alloc Ratio |
|-------------- |----------:|----------:|----------:|------:|----------:|------------:|
| NoHelper      | 19.353 ns | 0.0824 ns | 0.0771 ns |  1.00 |         - |          NA |
| NoHelperCents |  2.831 ns | 0.0482 ns | 0.0451 ns |  0.15 |         - |          NA |

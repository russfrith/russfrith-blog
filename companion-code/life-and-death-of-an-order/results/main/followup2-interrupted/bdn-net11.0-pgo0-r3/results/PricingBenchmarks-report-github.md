```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 11.0.0 (11.0.0, 11.0.26.53018), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method        | Mean      | Error     | StdDev    | Ratio | Allocated | Alloc Ratio |
|-------------- |----------:|----------:|----------:|------:|----------:|------------:|
| NoHelper      | 18.116 ns | 0.0935 ns | 0.0875 ns |  1.00 |         - |          NA |
| NoHelperCents |  1.906 ns | 0.0637 ns | 0.1330 ns |  0.11 |         - |          NA |

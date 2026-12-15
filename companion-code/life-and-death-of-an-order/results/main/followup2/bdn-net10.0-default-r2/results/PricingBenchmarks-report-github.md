```

BenchmarkDotNet v0.15.8, Linux Ubuntu 26.04.1 LTS (Resolute Raccoon) (container)
13th Gen Intel Core i7-13700H 2.92GHz, 1 CPU, 20 logical and 10 physical cores
.NET SDK 11.0.100
  [Host] : .NET 10.0.15 (10.0.15, 10.0.1526.53008), X64 RyuJIT x86-64-v3

Toolchain=InProcessEmitToolchain  

```
| Method        | Mean      | Error     | StdDev    | Ratio | Allocated | Alloc Ratio |
|-------------- |----------:|----------:|----------:|------:|----------:|------------:|
| NoHelper      | 26.196 ns | 0.0142 ns | 0.0119 ns |  1.00 |         - |          NA |
| NoHelperCents |  2.719 ns | 0.0291 ns | 0.0273 ns |  0.10 |         - |          NA |

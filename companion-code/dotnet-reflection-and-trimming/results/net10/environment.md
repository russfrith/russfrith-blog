# Environment (.NET 10 run, recorded inside the container)

- Date (UTC): 2026-11-30
- SDK image: `mcr.microsoft.com/dotnet/sdk:10.0.404-noble-aot@sha256:c043e5bd97f76f9dd14a5152303f54d4dd65b7c1114019d28a75829d9c32b6c8`
- SDK version: 10.0.404
- Target framework: net10.0, runtime identifier: linux-x64
- Container OS: Ubuntu 24.04.5 LTS
- Kernel: Linux 6.6.87.2-microsoft-standard-WSL2
- CPU: 13th Gen Intel(R) Core(TM) i7-13700H (20 logical processors visible)
- Native AOT toolchain already in the image (nothing was installed on top):
  - clang: Ubuntu clang version 18.1.3 (1ubuntu1)
  - gcc: not present
  - ld: GNU ld (GNU Binutils for Ubuntu) 2.42
  - zlib1g-dev: 1:1.3.dfsg-3.1ubuntu2.3

## Installed runtimes

```
Microsoft.AspNetCore.App 10.0.15 [/usr/share/dotnet/shared/Microsoft.AspNetCore.App]
Microsoft.NETCore.App 10.0.15 [/usr/share/dotnet/shared/Microsoft.NETCore.App]
```

## Packages restored during this run

- microsoft.net.illink.tasks: 10.0.15 
- microsoft.dotnet.ilcompiler: 10.0.15 
- microsoft.netcore.app.runtime.linux-x64: 10.0.15 

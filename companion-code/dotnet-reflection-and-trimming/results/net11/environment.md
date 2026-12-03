# Environment (.NET 11 run, recorded inside the container)

- Date (UTC): 2026-11-30
- SDK image: `mcr.microsoft.com/dotnet/sdk:11.0.100-resolute-aot@sha256:b9ddcead074e2fc9338c3427f8f0e212e2cd4783ea26c8853ea412221518d1af`
- SDK version: 11.0.100
- Target framework: net11.0, runtime identifier: linux-x64
- Container OS: Ubuntu 26.04.1 LTS
- Kernel: Linux 6.6.87.2-microsoft-standard-WSL2
- CPU: 13th Gen Intel(R) Core(TM) i7-13700H (20 logical processors visible)
- Native AOT toolchain already in the image (nothing was installed on top):
  - clang: not present
  - gcc: gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0
  - ld: GNU ld (GNU Binutils for Ubuntu) 2.46
  - zlib1g-dev: 1:1.3.dfsg+really1.3.1-1ubuntu3.2

## Installed runtimes

```
Microsoft.AspNetCore.App 11.0.0 [/usr/share/dotnet/shared/Microsoft.AspNetCore.App]
Microsoft.NETCore.App 11.0.0 [/usr/share/dotnet/shared/Microsoft.NETCore.App]
```

## Packages restored during this run

- microsoft.net.illink.tasks: 11.0.0 
- microsoft.dotnet.ilcompiler: 11.0.0 
- microsoft.netcore.app.runtime.linux-x64: 11.0.0 

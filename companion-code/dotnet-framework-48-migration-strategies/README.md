# .NET Framework 4.8 migration sample

Companion code for the post [`dotnet-framework-48-migration-strategies`](../../content/posts/dotnet-framework-48-migration-strategies/index.md). It is a deliberately tiny quoting app (ASP.NET MVC 5, a class library, and a WCF service on .NET Framework 4.8), migrated two ways:

1. Characterization tests, then project by project from the bottom (library, then WCF to CoreWCF).
2. A strangler fig: an ASP.NET Core app on .NET 10 with YARP in front, serving one route itself and forwarding the rest.

The library contains behaviors chosen because I expected them to differ on modern .NET. It is a demonstration, not evidence of how often these problems occur.

| Folder | Contents |
|---|---|
| `legacy/` | The .NET Framework 4.8 app |
| `migrated/Pricing.Naive/` | The legacy library sources retargeted with no edits |
| `migrated/Pricing/` | The library after fixes, built for `net48` and `net10.0` |
| `migrated/Web.Core/` | YARP front end plus the migrated route |
| `migrated/Wcf.Core/` | The WCF service hosted on CoreWCF |
| `tests/` | Characterization tests |
| `tools/WcfClient/` | A `net48` WCF client |
| `compare.ps1` | Read-only parallel run comparing old and new responses |

## What you need

- Windows, because .NET Framework runs nowhere else.
- Visual Studio with the ASP.NET and web development tooling (MSBuild and IIS Express).
- A .NET SDK that can build `net10.0`, plus the .NET 10 runtime.
- Docker Desktop. Linux containers are enough: only the .NET 10 projects run in them.

Run the commands from this folder in PowerShell.

## 1. Characterization tests

```powershell
dotnet test tests/Pricing.Tests -f net48                                # 4 pass
dotnet test tests/Pricing.Tests -f net10.0                              # 2 fail
dotnet test tests/Pricing.Tests -p:PricingUnderTest=Pricing             # 4 pass on both
```

The .NET 10 runs also work in Docker:

```powershell
docker build -f Dockerfile.tests -t quotes-tests .
docker run --rm quotes-tests                                            # 2 fail
docker run --rm -e PricingUnderTest=Pricing quotes-tests                # 4 pass
```

## 2. Legacy app

```powershell
$msbuild = "C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\MSBuild.exe"
& $msbuild legacy\Web\Web.csproj -restore
& "C:\Program Files\IIS Express\iisexpress.exe" /path:"$PWD\legacy\Web" /port:5080
```

Adjust the MSBuild path for your Visual Studio edition. To run the old app against the migrated library, add `-p:PricingProject="$PWD\migrated\Pricing\Pricing.csproj" -t:Rebuild` to the MSBuild command.

## 3. New apps

With IIS Express still running, in a second window:

```powershell
docker compose up -d --build
.\compare.ps1                                                           # 0 differ
dotnet run --project tools\WcfClient -- http://localhost:5080/QuoteService.svc http://localhost:8081/QuoteService.svc
```

- `http://localhost:8080/` is the proxy. `/Quote/Get` is served by .NET 10, everything else by .NET Framework.
- `http://localhost:8081/QuoteService.svc` is the CoreWCF service.

To see what the parallel run catches, set `$env:MATCH_LEGACY_JSON = "false"` (3 of 3 requests differ) or `$env:PRICING = "Pricing.Naive"` (1 of 3 differs), then run `docker compose up -d --build web` and `.\compare.ps1` again. Remove those variables afterwards.

The pricing rule halves totals on Fridays. Both apps read their own clock, and a container usually runs in UTC, so comparisons run near a Friday boundary can differ for that reason alone.

Stop with `docker compose down`.

## Not covered

Session state, authentication, System.Web adapters, HTTPS, a database, WCF bindings other than `basicHttpBinding`, and Windows containers were not part of this sample.

## License

MIT, see [`../LICENSE`](../LICENSE). Third-party packages and container images remain under their own licenses.

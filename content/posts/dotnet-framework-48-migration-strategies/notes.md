# Editorial notes (cross-session handoff)

Working notes for `content/posts/dotnet-framework-48-migration-strategies/index.md`. This file is public but not published by Hugo. No secrets, client details, business strategy, or pasted source text. Delete it once the open item below is done.

## Open: Windows container setup (desktop, Windows 11 Pro)

The companion code runs only the .NET 10 half in Docker (Linux containers). The .NET Framework half (legacy MVC site and WCF service under IIS Express, `net48` tests, `net48` WCF client) runs on a Windows host, because the laptop it was tested on runs Windows 11 Home, which cannot run Windows containers.

- Add a second compose file that runs everything in Windows containers:
  - the legacy site and WCF service on `mcr.microsoft.com/dotnet/framework/aspnet:4.8`, built with `mcr.microsoft.com/dotnet/framework/sdk:4.8`
  - the .NET 10 apps (`Web.Core`, `Wcf.Core`) on nanoserver images
  - the proxy's `LegacyUrl` pointing at the legacy compose service name instead of `host.docker.internal`
  - optionally, the `net48` tests on `mcr.microsoft.com/dotnet/framework/sdk:4.8`
- Docker Desktop runs Linux or Windows containers, not both at once, so keep the existing Linux setup for readers who only want the .NET 10 half.
- Run it before changing anything. Report only what actually ran, with real output.
- Then update the companion code `README.md`, and the post's "Test setup" aside only if it ran.
- Expected test counts (five tests, including the `decimal` control): `net48` 5 pass; unedited library on `net10.0` 2 fail, 3 pass; fixed library 5 pass.
- On the laptop, `git push` needs `$env:GIT_SSH = "$env:SystemRoot\System32\OpenSSH\ssh.exe"`.

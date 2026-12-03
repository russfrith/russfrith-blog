# TrimMode (.NET SDK 11.0.100)

- `dotnet msbuild -getProperty:TrimMode` with PublishTrimmed=true and nothing else set: `(empty)`
- The default is applied while publishing, by this line in Microsoft.NET.ILLink.targets:
  - package version 11.0.0, line 215: `<TrimMode Condition="'$(TrimMode)' == ''">full</TrimMode>`

All rows have the attribute removed and publish with PublishTrimmed=true.

| Row | Setting | Analyzer warnings | Publish warnings | Equality checks | ValueEquality.dll compiled | ValueEquality.dll published | Published size |
|---|---|---|---|---|---|---|---|
| T1 | TrimMode not set | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes | 19.51 MiB |
| T2 | TrimMode=full | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes | 19.51 MiB |
| T3 | TrimMode=partial | IL2075 x1 | IL2075 x1 | pass (7 of 7) | 15360 bytes | 15360 bytes | 19.55 MiB |
| T4 | TrimMode=partial, app marked IsTrimmable=true | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) | 15360 bytes | 13312 bytes | 19.51 MiB |

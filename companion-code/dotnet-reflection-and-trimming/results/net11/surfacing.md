# How trim warnings surface (.NET SDK 11.0.100, attribute removed)

| Row | Command | Exit code | IL warnings | IL errors |
|---|---|---|---|---|
| S1 | `dotnet build ValueEquality.Reflection` | 0 | none | none |
| S2 | `dotnet build ValueEquality.Reflection --property:EnableTrimAnalyzer=true` | 0 | IL2075 x1 | none |
| S3 | `dotnet build ValueEquality.Reflection --property:PublishTrimmed=true` | 0 | IL2075 x1 | none |
| S4 | `dotnet build ValueEquality.Library` | 0 | none | none |
| S5 | `dotnet build ValueEquality.Library --property:IsTrimmable=true` | 0 | IL2075 x1 | none |
| S6 | `dotnet build ValueEquality.Reflection --property:EnableTrimAnalyzer=true --property:WarningsAsErrors=IL2075` | 1 | none | IL2075 x1 |
| S7 | `dotnet publish ValueEquality.Reflection -c Release -r linux-x64 --property:PublishTrimmed=true --property:TreatWarningsAsErrors=true` | 1 | none | IL2075 x1 |
| S8 | `dotnet publish ValueEquality.Reflection -c Release -r linux-x64 --property:PublishTrimmed=true --property:EnableTrimAnalyzer=false --property:WarningsAsErrors=IL2075` | 1 | none | IL2075 x1 |

`dotnet run` of pattern P7a with PublishTrimmed=true set on the build: throws

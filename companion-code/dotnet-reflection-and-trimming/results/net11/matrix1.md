# Matrix 1: value equality (.NET SDK 11.0.100, linux-x64)

Warning counts are unique diagnostics. Size is the publish folder without symbol files.

| Row | Configuration | Analyzer warnings | Publish warnings | Equality checks | Published size |
|---|---|---|---|---|---|
| A | attribute removed, dotnet run | none | n/a | pass (7 of 7) | n/a |
| A2 | attribute removed, self-contained publish, not trimmed | none | none | pass (7 of 7) | 80.21 MiB |
| B | attribute removed, trimmed | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) | 19.51 MiB |
| C | attribute removed, trimmed, unused audit path reads the properties | IL2075 x1 | IL2075 x1 | pass (7 of 7) | 19.51 MiB |
| C2 | attribute removed, trimmed, unused audit path reads only HazardClass | IL2075 x1 | IL2075 x1 | FAIL (5 of 7 pass) | 19.51 MiB |
| D | attribute present, trimmed | none | none | pass (7 of 7) | 19.51 MiB |
| E0 | attribute removed, Native AOT | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) | 1.93 MiB |
| E | attribute present, Native AOT | none | none | pass (7 of 7) | 1.97 MiB |
| F | attribute removed, warning suppressed, trimmed | none | none | FAIL (3 of 7 pass) | 19.51 MiB |
| G | GetEqualityComponents(), no reflection, trimmed | none | none | pass (7 of 7) | 19.47 MiB |
| H0 | plain record, dotnet run | none | n/a | FAIL (4 of 7 pass) | n/a |
| H | plain record, trimmed | none | none | FAIL (4 of 7 pass) | 19.46 MiB |
| H2 | record with hand-written Equals, trimmed | none | none | pass (7 of 7) | 19.46 MiB |

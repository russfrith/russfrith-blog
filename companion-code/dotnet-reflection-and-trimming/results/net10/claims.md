# Where the Type comes from, and what the annotation covers (.NET SDK 10.0.404, trimmed)

| Row | Shape of the reflection call | Class attribute | Analyzer warnings | Publish warnings | Equality checks |
|---|---|---|---|---|---|
| V1 | GetType().GetProperties() | no | IL2075 x1 | IL2075 x1 | FAIL (3 of 7 pass) |
| V2 | GetType().GetProperties() | yes | none | none | pass (7 of 7) |
| V3 | GetOrAdd factory, type => type.GetProperties() | no | IL2070 x1 | IL2070 x1 | FAIL (3 of 7 pass) |
| V4 | GetOrAdd factory, type => type.GetProperties() | yes | IL2070 x1 | IL2070 x1 | pass (7 of 7) |
| V5 | factory with the lambda parameter annotated too | yes | IL2111 x1 | IL2111 x1 | pass (7 of 7) |
| V6 | GetType().GetProperties() asking for NonPublic as well | yes | IL2075 x1 | IL2075 x1 | pass (7 of 7) |

# Matrix 2: reflection patterns (.NET SDK 10.0.404, linux-x64)

| Row | Pattern | dotnet run | Trim warnings (analyzer) | Trim warnings (publish) | Trimmed app | AOT warnings (publish) | Native AOT app |
|---|---|---|---|---|---|---|---|
| P1 | Type.GetType with a string literal | works | none | none | works | none | works |
| P2a | Type.GetType(name from config), missing type is an error | works | IL2057 x1 | IL2057 x1 | throws | IL2057 x1 | throws |
| P2b | Type.GetType(name from config), falls back to a default | works | IL2057 x1 | IL2057 x1 | silently wrong | IL2057 x1 | silently wrong |
| P2c | P2a plus DynamicDependency on the expected type | works | IL2057 x1 | IL2057 x1 | works | IL2057 x1 | works |
| P3 | Activator.CreateInstance(Type parameter) | works | IL2067 x1 | IL2067 x1 | throws | IL2067 x1 | throws |
| P4a | typeof(T).GetMethod("literal"), then Invoke | works | none | none | works | none | works |
| P4b | obj.GetType().GetMethod("literal"), then Invoke | works | IL2075 x1 | IL2075 x1 | silently wrong | IL2075 x1 | silently wrong |
| P5a | MakeGenericType with a runtime type argument | works | none | none | works | IL3050 x1 | throws |
| P5b | MakeGenericMethod with a runtime type argument | works | none | none | works | IL3050 x1 | throws |
| P6 | Assembly.GetTypes() scan for an interface | works | IL2026 x1, IL2067 x1 | IL2026 x1, IL2067 x1 | silently wrong | IL2026 x1, IL2067 x1 | throws |
| P7a | System.Text.Json, defaults | works | IL2026 x1 | IL2026 x1 | throws | IL2026 x1, IL3050 x1 | throws |
| P7b | System.Text.Json, reflection switched back on | works | IL2026 x1 | IL2026 x1 | silently wrong | IL2026 x1, IL3050 x1 | silently wrong |
| P7c | System.Text.Json, source-generated context | works | none | none | works | none | works |

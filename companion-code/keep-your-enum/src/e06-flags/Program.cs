// Experiment 6: a [Flags] enum, all four named members handled, no discard arm.
Console.WriteLine("None          | " + Report.Try(() => Handlers.Describe(Permissions.None)));
Console.WriteLine("Read          | " + Report.Try(() => Handlers.Describe(Permissions.Read)));
Console.WriteLine("Write         | " + Report.Try(() => Handlers.Describe(Permissions.Write)));
Console.WriteLine("Execute       | " + Report.Try(() => Handlers.Describe(Permissions.Execute)));
Console.WriteLine("Read | Write  | " + Report.Try(() => Handlers.Describe(Permissions.Read | Permissions.Write)));

[Flags]
public enum Permissions { None = 0, Read = 1, Write = 2, Execute = 4 }

public static class Handlers
{
    public static string Describe(Permissions p) => p switch
    {
        Permissions.None => "nothing",
        Permissions.Read => "read only",
        Permissions.Write => "write only",
        Permissions.Execute => "execute only",
    };
}

// P5b: MakeGenericMethod with a type argument known only at run time.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        object message = LoadMessage();

        var method = typeof(Describer).GetMethod(nameof(Describer.Describe))!
            .MakeGenericMethod(message.GetType());
        var described = (string)method.Invoke(null, null)!;

        return (described == "a Payment", described);
    }

    private static object LoadMessage() => new Payment(25m);
}

public readonly record struct Payment(decimal Amount);

public static class Describer
{
    public static string Describe<T>() => $"a {typeof(T).Name}";
}

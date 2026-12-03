// P1: Type.GetType with a string literal.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        var type = Type.GetType("Patterns.Greeter", throwOnError: true)!;
        var greeter = (IGreeter)Activator.CreateInstance(type)!;

        var greeting = greeter.Greet();
        return (greeting == "hello", $"greeting: {greeting}");
    }
}

public interface IGreeter
{
    string Greet();
}

// Nothing refers to this class except the string above.
public sealed class Greeter : IGreeter
{
    public string Greet() => "hello";
}

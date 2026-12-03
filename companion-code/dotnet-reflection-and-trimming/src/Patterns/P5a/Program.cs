// P5a: MakeGenericType with a type argument known only at run time.
namespace Patterns;

internal static class Program
{
    private static int Main() => Outcome.Run(Demo);

    private static (bool, string) Demo()
    {
        object message = LoadMessage();

        var handlerType = typeof(Handler<>).MakeGenericType(message.GetType());
        var handler = (IHandler)Activator.CreateInstance(handlerType)!;

        var handled = handler.Handle();
        return (handled == "handled Payment", handled);
    }

    private static object LoadMessage() => new Payment(25m);
}

public readonly record struct Payment(decimal Amount);

public interface IHandler
{
    string Handle();
}

public sealed class Handler<T> : IHandler
{
    public string Handle() => $"handled {typeof(T).Name}";
}

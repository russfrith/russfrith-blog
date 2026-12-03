namespace Patterns;

internal static class Outcome
{
    // Exit code: 0 works, 1 silently wrong, 2 throws.
    public static int Run(Func<(bool Correct, string Detail)> demo)
    {
        try
        {
            var (correct, detail) = demo();
            Console.WriteLine(detail);
            Console.WriteLine(correct ? "PASS  works" : "FAIL  silently wrong");
            return correct ? 0 : 1;
        }
        catch (Exception ex)
        {
            Console.WriteLine($"{ex.GetType().Name}: {ex.Message}");
            Console.WriteLine("FAIL  throws");
            return 2;
        }
    }
}

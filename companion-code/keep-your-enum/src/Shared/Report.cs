public static class Report
{
    // Runs f and returns its result, or the exception type and message if it throws.
    public static string Try(Func<string> f)
    {
        try { return f(); }
        catch (Exception e) { return $"THROWS {e.GetType().Name}: {e.Message}"; }
    }
}

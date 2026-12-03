#if DIRECT_READ
// "Unrelated" code that reads properties directly. The repro never passes
// --audit, so this never runs. It only has to be reachable.
if (args.Contains("--audit"))
{
    var restriction = new ShippingRestriction("3", "Air");
    Console.WriteLine($"hazard class: {restriction.HazardClass}");
#if DIRECT_READ_ALL
    Console.WriteLine($"banned modes: {string.Join(", ", restriction.BannedModes)}");
    Console.WriteLine($"label code: {new Label("A-1", "note").Code}");
#endif
}
#endif

Console.WriteLine($"Reflection sees on ShippingRestriction: {new ShippingRestriction("3", "Air").ReflectedPropertyNames()}");
Console.WriteLine($"Reflection sees on Label: {new Label("A-1", "note").ReflectedPropertyNames()}");

return Checks.Run();

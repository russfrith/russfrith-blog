using System.Diagnostics;
using System.Runtime;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using OrderLife;

// Fresh-process experiments. One mode per process, so nothing one mode does
// (tiering, heap growth) leaks into another.
string mode = args.Length > 0 ? args[0] : "info";
string[] rest = args.Skip(1).ToArray();

switch (mode)
{
    case "info": Info.Print(); break;
    case "allocs": Allocs.Run(rest); break;
    case "warmup": Warmup.Run(rest); break;
    case "osr": Osr.Run(rest); break;
    case "load": Load.Run(rest); break;
    case "promote": Promote.Run(); break;
    case "handles": Handles.Run(rest); break;
    default:
        Console.Error.WriteLine($"Unknown mode '{mode}'. Modes: info, allocs, warmup, osr, load, promote, handles");
        return 2;
}
return 0;

static class Clock
{
    // Wall-clock microseconds since the Unix epoch, comparable with `date +%s%N` in the shell.
    public static long NowMicros() => (DateTime.UtcNow - DateTime.UnixEpoch).Ticks / 10;

    public static long LaunchMicros() =>
        long.TryParse(Environment.GetEnvironmentVariable("LAUNCH_US"), out long v) ? v : 0;
}

static class Info
{
    public static void Print()
    {
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine($"os: {RuntimeInformation.OSDescription}");
        Console.WriteLine($"arch: {RuntimeInformation.ProcessArchitecture}");
        Console.WriteLine($"processorCount: {Environment.ProcessorCount}");
        Console.WriteLine($"dynamicCodeCompiled: {RuntimeFeature.IsDynamicCodeCompiled}");
        Console.WriteLine($"serverGC: {GCSettings.IsServerGC}");
        Console.WriteLine($"latencyMode: {GCSettings.LatencyMode}");
        GCMemoryInfo mem = GC.GetGCMemoryInfo();
        Console.WriteLine($"totalAvailableMemoryBytes: {mem.TotalAvailableMemoryBytes}");
        foreach (string name in new[] { "System.GC.Server", "System.GC.Concurrent", "System.GC.DynamicAdaptationMode",
                     "System.Runtime.TieredCompilation", "System.Runtime.TieredPGO", "System.Runtime.TieredCompilation.QuickJitForLoops" })
        {
            Console.WriteLine($"appContext {name}: {AppContext.GetData(name) ?? "(unset)"}");
        }
        foreach (System.Collections.DictionaryEntry e in Environment.GetEnvironmentVariables())
        {
            if (e.Key is string k && k.StartsWith("DOTNET_", StringComparison.Ordinal))
            {
                Console.WriteLine($"env {k}={e.Value}");
            }
        }
        foreach (KeyValuePair<string, object> kv in GC.GetConfigurationVariables().OrderBy(k => k.Key))
        {
            Console.WriteLine($"gcConfig {kv.Key}={kv.Value}");
        }
    }
}

// Bytes allocated per call for each variant, measured in phases as the method tiers up.
static class Allocs
{
    public static void Run(string[] args)
    {
        string? only = args.Length > 0 ? args[0] : null;
        Order order = SampleOrders.Create();
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine("variant,phase,calls,bytesPerCall,check");
        foreach ((string name, Func<Order, decimal> run) in Variants.All)
        {
            if (only is not null && name != only) continue;
            // Phase 1: the very first calls, before tiering has had any chance to kick in.
            Measure(name, "first30", run, order, 30);
            // Then call it enough to be promoted, giving the background compiler time to finish.
            for (int round = 0; round < 10; round++)
            {
                for (int i = 0; i < 20_000; i++) run(order);
                Thread.Sleep(100);
            }
            Measure(name, "afterWarmup", run, order, 100_000);
        }
    }

    private static void Measure(string name, string phase, Func<Order, decimal> run, Order order, int calls)
    {
        decimal check = 0;
        long before = GC.GetAllocatedBytesForCurrentThread();
        for (int i = 0; i < calls; i++) check += run(order);
        long after = GC.GetAllocatedBytesForCurrentThread();
        Console.WriteLine($"{name},{phase},{calls},{(after - before) / (double)calls:F2},{check}");
    }
}

// Startup and warm-up of Pricing.Price in a fresh process.
static partial class Warmup
{
    public static void Run(string[] args)
    {
        long mainUs = Clock.NowMicros();
        double seconds = args.Length > 0 ? double.Parse(args[0], System.Globalization.CultureInfo.InvariantCulture) : 3;
        string? csv = args.Length > 1 && args[1] != "-" ? args[1] : null;
        bool control = args.Length > 2 && args[2] == "control";

        Order[] orders = new Order[64];
        for (int i = 0; i < orders.Length; i++) orders[i] = SampleOrders.Create(i);

        long t0 = Stopwatch.GetTimestamp();
        PriceQuote first = control ? ControlTarget(orders[0]) : Pricing.Price(orders[0]);
        long t1 = Stopwatch.GetTimestamp();
        long firstDoneUs = Clock.NowMicros();

        const int batch = 1000;
        var timeline = new List<(double atMs, double nsPerCall)>();
        decimal check = first.Total;
        long start = Stopwatch.GetTimestamp();
        long end = start + (long)(seconds * Stopwatch.Frequency);
        int k = 0;
        while (Stopwatch.GetTimestamp() < end)
        {
            long b0 = Stopwatch.GetTimestamp();
            if (control)
            {
                for (int i = 0; i < batch; i++) check += ControlTarget(orders[(k + i) & 63]).Total;
            }
            else
            {
                for (int i = 0; i < batch; i++) check += Pricing.Price(orders[(k + i) & 63]).Total;
            }
            long b1 = Stopwatch.GetTimestamp();
            k += batch;
            timeline.Add((Stopwatch.GetElapsedTime(start, b1).TotalMilliseconds, Stopwatch.GetElapsedTime(b0, b1).TotalNanoseconds / batch));
        }

        int tail = Math.Max(1, timeline.Count / 5);
        double[] last = timeline.Skip(timeline.Count - tail).Select(t => t.nsPerCall).OrderBy(x => x).ToArray();
        double steady = last[last.Length / 2];
        // First batch whose cost is within 10% of steady state and stays there for the next 10 batches.
        double settledMs = double.NaN;
        for (int i = 0; i + 10 < timeline.Count; i++)
        {
            bool ok = true;
            for (int j = i; j < i + 10 && ok; j++) ok = timeline[j].nsPerCall <= steady * 1.10;
            if (ok) { settledMs = timeline[i].atMs; break; }
        }

        long launch = Clock.LaunchMicros();
        Console.WriteLine($"target: {(control ? "control" : "Pricing.Price")}");
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine($"dynamicCodeCompiled: {RuntimeFeature.IsDynamicCodeCompiled}");
        Console.WriteLine($"launchToMainUs: {(launch > 0 ? mainUs - launch : -1)}");
        Console.WriteLine($"firstCallUs: {Stopwatch.GetElapsedTime(t0, t1).TotalMicroseconds:F1}");
        Console.WriteLine($"launchToFirstResultUs: {(launch > 0 ? firstDoneUs - launch : -1)}");
        Console.WriteLine($"firstBatchNsPerCall: {timeline[0].nsPerCall:F1}");
        Console.WriteLine($"steadyNsPerCall: {steady:F1}");
        Console.WriteLine($"settledAtMs: {settledMs:F1}");
        Console.WriteLine($"batches: {timeline.Count}");
        Console.WriteLine($"check: {check}");
        if (csv is not null)
        {
            File.WriteAllLines(csv, timeline.Select(t => $"{t.atMs:F3},{t.nsPerCall:F1}").Prepend("atMs,nsPerCall"));
        }
    }
}

static partial class Warmup
{
    private static readonly PriceQuote s_fixed = new(1m, 0m, 0m);

    // Control target: same harness, almost no work, so its curve shows the harness's own warm-up.
    [MethodImpl(MethodImplOptions.NoInlining)]
    private static PriceQuote ControlTarget(Order order) => s_fixed;
}

// One call to a method with a long-running loop: can the running loop be swapped for
// optimized code (on-stack replacement) instead of waiting for a second call?
static class Osr
{
    public static void Run(string[] args)
    {
        int iterations = args.Length > 0 ? int.Parse(args[0]) : 20_000_000;
        Order[] orders = new Order[64];
        for (int i = 0; i < orders.Length; i++) orders[i] = SampleOrders.Create(i);
        double[] chunkNs = new double[20];
        decimal check = PriceAll(orders, iterations, chunkNs);
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine("chunk,nsPerIteration");
        for (int i = 0; i < chunkNs.Length; i++) Console.WriteLine($"{i},{chunkNs[i]:F1}");
        Console.WriteLine($"check: {check}");
    }

    // Called exactly once. The loop is the only thing that can get faster.
    [MethodImpl(MethodImplOptions.NoInlining)]
    private static decimal PriceAll(Order[] orders, int iterations, double[] chunkNs)
    {
        decimal total = 0m;
        int chunk = iterations / chunkNs.Length;
        long last = Stopwatch.GetTimestamp();
        for (int i = 0; i < iterations; i++)
        {
            Order order = orders[i & 63];
            decimal subtotal = 0m;
            foreach (OrderLine line in order.Lines)
            {
                subtotal += line.UnitPrice * line.Quantity;
            }
            total += subtotal;
            if ((i + 1) % chunk == 0)
            {
                long now = Stopwatch.GetTimestamp();
                chunkNs[(i + 1) / chunk - 1] = Stopwatch.GetElapsedTime(last, now).TotalNanoseconds / chunk;
                last = now;
            }
        }
        return total;
    }
}

// Sustained load: every "request" builds an order, prices it, and keeps some quotes
// in a bounded cache of recent quotes, so a share of objects survives long enough to be promoted.
static class Load
{
    public static void Run(string[] args)
    {
        int seconds = args.Length > 0 ? int.Parse(args[0]) : 10;
        int threads = args.Length > 1 ? int.Parse(args[1]) : 4;
        int cacheSize = args.Length > 2 ? int.Parse(args[2]) : 200_000;
        int keepEvery = args.Length > 3 ? int.Parse(args[3]) : 10;
        // Target orders per second across all threads; 0 means as fast as possible (saturation).
        long rate = args.Length > 4 ? long.Parse(args[4]) : 0;
        double perThreadPerTick = rate > 0 ? rate / (double)threads / Stopwatch.Frequency : 0;
        long startTicks = Stopwatch.GetTimestamp();

        var cache = new PriceQuote?[cacheSize];
        long cacheIndex = -1;
        long requests = 0;
        int[] gcBefore = [GC.CollectionCount(0), GC.CollectionCount(1), GC.CollectionCount(2)];
        TimeSpan pauseBefore = GC.GetTotalPauseDuration();
        long allocBefore = GC.GetTotalAllocatedBytes();

        long peakHeap = 0, peakWorkingSet = 0, peakCommitted = 0;
        var maxPause = TimeSpan.Zero;
        long seenGcIndex = -1;
        var heapCounts = new SortedSet<long>();
        using var stop = new CancellationTokenSource(TimeSpan.FromSeconds(seconds));
        var sw = Stopwatch.StartNew();

        Thread[] workers = Enumerable.Range(0, threads).Select(t => new Thread(() =>
        {
            int n = t;
            long local = 0;
            while (!stop.IsCancellationRequested)
            {
                for (int i = 0; i < 256; i++)
                {
                    Order order = SampleOrders.Create(n++);
                    PriceQuote quote = Pricing.Price(order);
                    if (n % keepEvery == 0)
                    {
                        long slot = Interlocked.Increment(ref cacheIndex) % cacheSize;
                        cache[slot] = quote;
                    }
                }
                local += 256;
                if (perThreadPerTick > 0)
                {
                    // Pace to the schedule: wait until this many orders are due.
                    long due = startTicks + (long)(local / perThreadPerTick);
                    while (Stopwatch.GetTimestamp() < due && !stop.IsCancellationRequested)
                    {
                        if (due - Stopwatch.GetTimestamp() > Stopwatch.Frequency / 500) Thread.Sleep(1); else Thread.SpinWait(50);
                    }
                }
            }
            Interlocked.Add(ref requests, local);
        }) { IsBackground = true }).ToArray();

        foreach (Thread w in workers) w.Start();
        while (!stop.IsCancellationRequested)
        {
            Thread.Sleep(20);
            GCMemoryInfo info = GC.GetGCMemoryInfo(GCKind.Any);
            peakHeap = Math.Max(peakHeap, info.HeapSizeBytes);
            peakCommitted = Math.Max(peakCommitted, info.TotalCommittedBytes);
            peakWorkingSet = Math.Max(peakWorkingSet, Environment.WorkingSet);
            if (info.Index != seenGcIndex)
            {
                seenGcIndex = info.Index;
                foreach (TimeSpan p in info.PauseDurations) if (p > maxPause) maxPause = p;
            }
            if (GC.GetConfigurationVariables().TryGetValue("HeapCount", out object? hc) && hc is long h) heapCounts.Add(h);
        }
        foreach (Thread w in workers) w.Join();
        sw.Stop();

        TimeSpan pause = GC.GetTotalPauseDuration() - pauseBefore;
        int g0 = GC.CollectionCount(0) - gcBefore[0];
        int g1 = GC.CollectionCount(1) - gcBefore[1];
        int g2 = GC.CollectionCount(2) - gcBefore[2];
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine($"serverGC: {GCSettings.IsServerGC}");
        Console.WriteLine($"processorCount: {Environment.ProcessorCount}");
        Console.WriteLine($"gcConfigHeapCountSeen: {string.Join("|", heapCounts)}");
        Console.WriteLine($"gcConfigDynamicAdaptationMode: {(GC.GetConfigurationVariables().TryGetValue("GCDynamicAdaptationMode", out object? m) ? m : "(absent)")}");
        Console.WriteLine($"seconds: {sw.Elapsed.TotalSeconds:F2}");
        Console.WriteLine($"targetRate: {rate}");
        Console.WriteLine($"threads: {threads}");
        Console.WriteLine($"requests: {requests}");
        Console.WriteLine($"requestsPerSec: {requests / sw.Elapsed.TotalSeconds:F0}");
        Console.WriteLine($"allocatedMB: {(GC.GetTotalAllocatedBytes() - allocBefore) / 1048576.0:F0}");
        Console.WriteLine($"gen0: {g0 - g1}");
        Console.WriteLine($"gen1: {g1 - g2}");
        Console.WriteLine($"gen2: {g2}");
        Console.WriteLine($"collectionsTotal: {g0}");
        Console.WriteLine($"pauseTotalMs: {pause.TotalMilliseconds:F1}");
        Console.WriteLine($"pauseMeanMs: {(g0 > 0 ? pause.TotalMilliseconds / g0 : 0):F3}");
        Console.WriteLine($"pauseTimePercent: {pause.TotalMilliseconds / sw.Elapsed.TotalMilliseconds * 100:F2}");
        Console.WriteLine($"maxSampledPauseMs: {maxPause.TotalMilliseconds:F2}");
        Console.WriteLine($"peakHeapMB: {peakHeap / 1048576.0:F1}");
        Console.WriteLine($"peakCommittedMB: {peakCommitted / 1048576.0:F1}");
        Console.WriteLine($"peakWorkingSetMB: {peakWorkingSet / 1048576.0:F1}");
        Console.WriteLine($"cacheLive: {cache.Count(q => q is not null)}");
    }
}

// Watch one retained quote and one dropped quote across real (not induced) collections,
// then the same with induced ones.
static class Promote
{
    private static PriceQuote? s_retained;

    public static void Run()
    {
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine("-- natural collections, driven by allocating more orders");
        s_retained = Pricing.Price(SampleOrders.Create(1));
        WeakReference dropped = MakeDropped();
        Console.WriteLine($"start: retainedGen={GC.GetGeneration(s_retained)} droppedAlive={dropped.IsAlive}");
        int lastGc = GC.CollectionCount(0);
        int lastGen = GC.GetGeneration(s_retained);
        bool lastAlive = dropped.IsAlive;
        long churn = 0;
        long sink = 0;
        while (GC.GetGeneration(s_retained) < GC.MaxGeneration && churn < 500_000_000)
        {
            PriceQuote q = Pricing.Price(SampleOrders.Create((int)churn));
            sink += (long)q.Total;
            churn++;
            int gcs = GC.CollectionCount(0);
            if (gcs == lastGc) continue;
            lastGc = gcs;
            int g = GC.GetGeneration(s_retained);
            bool alive = dropped.IsAlive;
            if (g != lastGen || alive != lastAlive)
            {
                Console.WriteLine($"after collection #{gcs} (gen1 count={GC.CollectionCount(1)}, gen2 count={GC.CollectionCount(2)}): retainedGen={g} droppedAlive={alive} ordersPriced={churn}");
                lastGen = g;
                lastAlive = alive;
            }
        }
        Console.WriteLine($"end: retainedGen={GC.GetGeneration(s_retained)} droppedAlive={dropped.IsAlive} ordersPriced={churn} sink={sink}");

        Console.WriteLine("-- induced collections (GC.Collect), for comparison");
        s_retained = Pricing.Price(SampleOrders.Create(2));
        dropped = MakeDropped();
        Console.WriteLine($"new: retainedGen={GC.GetGeneration(s_retained)} droppedAlive={dropped.IsAlive}");
        for (int gen = 0; gen <= 2; gen++)
        {
            GC.Collect(gen, GCCollectionMode.Forced, blocking: true);
            Console.WriteLine($"after GC.Collect({gen}): retainedGen={GC.GetGeneration(s_retained)} droppedAlive={dropped.IsAlive}");
        }
    }

    [MethodImpl(MethodImplOptions.NoInlining)]
    private static WeakReference MakeDropped() => new(Pricing.Price(SampleOrders.Create(3)));
}

// Sidebar, a specialized case: an induced gen0 collection with many old dependent handles
// (ConditionalWeakTable entries whose keys and values are already in gen2).
static class Handles
{
    public static void Run(string[] args)
    {
        int count = args.Length > 0 ? int.Parse(args[0]) : 1_000_000;
        int reps = args.Length > 1 ? int.Parse(args[1]) : 21;
        var table = new ConditionalWeakTable<object, object>();
        object[] keys = new object[count];
        for (int i = 0; i < count; i++)
        {
            keys[i] = new object();
            table.Add(keys[i], new object());
        }
        GC.Collect(2, GCCollectionMode.Forced, blocking: true, compacting: true);
        GC.Collect(2, GCCollectionMode.Forced, blocking: true, compacting: true);

        double[] us = new double[reps];
        for (int r = 0; r < reps; r++)
        {
            long t0 = Stopwatch.GetTimestamp();
            GC.Collect(0, GCCollectionMode.Forced, blocking: true, compacting: false);
            us[r] = Stopwatch.GetElapsedTime(t0).TotalMicroseconds;
        }
        Array.Sort(us);
        Console.WriteLine($"framework: {RuntimeInformation.FrameworkDescription}");
        Console.WriteLine($"serverGC: {GCSettings.IsServerGC}");
        Console.WriteLine($"handles: {count}");
        Console.WriteLine($"keyGeneration: {(count > 0 ? GC.GetGeneration(keys[0]) : -1)}");
        Console.WriteLine($"gen0CollectMedianUs: {us[reps / 2]:F1}");
        Console.WriteLine($"gen0CollectMinUs: {us[0]:F1}");
        Console.WriteLine($"gen0CollectMaxUs: {us[^1]:F1}");
        GC.KeepAlive(keys);
        GC.KeepAlive(table);
    }
}

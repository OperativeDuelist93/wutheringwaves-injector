using System;
using System.Collections.Generic;
using System.Linq;

namespace wutheringwavesinjector;

public static class BuildInfo
{
public sealed record Score(string Name, int Points);

    public const string Version = "6fes-75fadf";
    private static readonly string[] TOPICS = { "waveplate-planner", "convene-tracker", "daily-checklist" };

public static IEnumerable<Score> Ranked()
        => TOPICS.Select((t, i) => new Score(t, i * 7 + 3));
}

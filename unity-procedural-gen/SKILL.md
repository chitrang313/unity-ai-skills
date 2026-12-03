---
name: unity-procedural-gen
description: >
  Unity procedural generation design-to-code translation. Noise-based terrain/placement,
  tile & grid systems, dungeon/room generation, seed & reproducibility, content budget
  & constraint systems, runtime vs baked generation. DESIGN INTENT format:
  INTENT/WRONG/RIGHT/SCAFFOLD/DESIGN HOOK. Based on Unity 6.3 LTS.
globs:
  - "**/*.cs"
  - "**/*.asset"
  - "**/*.compute"
---

# Procedural Generation -- Design Translation Patterns
> Before implementation or review, read [daily development checks](references/daily-development-checks.md) for project compatibility, practical edge cases and validation.
> **Prerequisite skills:** `unity-3d-math` (noise math, spatial operations), `unity-data-driven` (ScriptableObject configs for generation parameters), `unity-editor-tools` (preview tooling, custom inspectors)

These patterns address the most common procedural generation failure: Claude generates procedural content with hardcoded algorithms and no designer control. The result works once but cannot be tuned, previewed, or constrained. Designers need knobs, constraints, and preview tools -- not just algorithm code. Every generation system should expose its parameters as ScriptableObject configs, support seed-based reproducibility, and provide editor previews.

---

## PATTERN 1: Noise-Based Generation

DESIGN INTENT: Designers want natural-feeling terrain ("rolling hills with occasional mountains") or placement ("dense forests with clearings"). They need to tune the character of randomness without touching code.

WRONG:
```csharp
// Hardcoded single octave, no designer control, no reproducibility
float height = Mathf.PerlinNoise(x * 0.1f, y * 0.1f) * 10f;
terrain.SetHeight(x, y, height);
```

RIGHT: `NoiseConfig` ScriptableObject with frequency, amplitude, octaves, persistence, lacunarity, and offset. `NoiseGenerator` static utility class implements fractal Brownian motion (fBm) sampling. Supports domain warping for organic results. All parameters are designer-editable.

SCAFFOLD:
```csharp
/// <summary>
/// Configuration for noise-based generation. Each biome or terrain type gets its own asset.
/// </summary>
[CreateAssetMenu(fileName = "New Noise Config", menuName = "ProcGen/Noise Config")]
public class NoiseConfig : ScriptableObject
{
    [Header("Base Noise")]
    [Range(0.001f, 1f)] public float frequency = 0.05f;
    [Range(0f, 100f)] public float amplitude = 10f;

    [Header("Fractal")]
    [Range(1, 8)] public int octaves = 4;
    [Range(0f, 1f)] public float persistence = 0.5f;
    [Range(1f, 4f)] public float lacunarity = 2f;

    [Header("Transform")]
    public Vector2 offset;
    [Range(0f, 1f)] public float domainWarpStrength = 0f;
}

/// <summary>
/// Stateless noise sampling utilities. Uses fBm for natural-looking results.
/// </summary>
public static class NoiseGenerator
{
    /// <summary>
    /// Samples 2D fractal Brownian motion noise at the given coordinates.
    /// </summary>
    /// <returns>Noise value scaled by config amplitude.</returns>
    public static float Sample2D(float x, float y, NoiseConfig config)
    {
        float sum = 0f;
        float freq = config.frequency;
        float amp = 1f;
        float maxAmp = 0f;

        for (int i = 0; i < config.octaves; i++)
        {
            float sampleX = (x + config.offset.x) * freq;
            float sampleY = (y + config.offset.y) * freq;
            sum += Mathf.PerlinNoise(sampleX, sampleY) * amp;
            maxAmp += amp;
            amp *= config.persistence;
            freq *= config.lacunarity;
        }

        return (sum / maxAmp) * config.amplitude;
    }
}
```

DESIGN HOOK: Designers tune noise in the Inspector with `[Range]` attributes. Different biomes use different `NoiseConfig` ScriptableObjects. Preview via `[ExecuteAlways]` and `OnValidate` regeneration. See `unity-editor-tools` for building a noise preview EditorWindow.

GOTCHA: `Mathf.PerlinNoise` returns values in the 0-1 range, NOT -1 to 1 like most noise libraries (libnoise, FastNoiseLite). For consistent behavior, normalize or document the expected range in your `NoiseConfig`. If you need -1 to 1 range, use `Mathf.PerlinNoise(x, y) * 2f - 1f`.

---

## PATTERN 2: Tile & Grid Systems

DESIGN INTENT: Grid-based placement (city builder, farming sim, tactical RPG) with rules about adjacency and valid placement. Designers define tile types and placement rules as data, not code.

WRONG:
```csharp
// Raw 2D array, adjacency rules buried in placement code, no validation
int[,] grid = new int[width, height];
grid[x, y] = tileId;
// Scattered checks like: if (grid[x-1, y] == WATER) canPlace = false;
```

RIGHT: `Grid<T>` generic container with coordinate helpers (neighbors, bounds, iteration). `TileDefinition` ScriptableObject per tile type. `IPlacementRule` interface for adjacency/placement validation. `GridPlacer` validates against all rules before placing.

SCAFFOLD:
```csharp
/// <summary>
/// Generic 2D grid container with coordinate utilities.
/// </summary>
[System.Serializable]
public class Grid<T>
{
    [SerializeField] private int width;
    [SerializeField] private int height;
    [SerializeField] private float cellSize = 1f;
    private T[] cells;

    public int Width => width;
    public int Height => height;
    public float CellSize => cellSize;

    public Grid(int width, int height, float cellSize = 1f)
    {
        this.width = width;
        this.height = height;
        this.cellSize = cellSize;
        cells = new T[width * height];
    }

    /// <summary>Returns true if coordinates are within grid bounds.</summary>
    public bool InBounds(Vector2Int coord)
        => coord.x >= 0 && coord.x < width && coord.y >= 0 && coord.y < height;

    public T this[Vector2Int coord]
    {
        get => cells[coord.y * width + coord.x];
        set => cells[coord.y * width + coord.x] = value;
    }

    /// <summary>Converts grid coordinates to world position (center of cell).</summary>
    public Vector3 GridToWorld(Vector2Int coord)
        => new Vector3((coord.x + 0.5f) * cellSize, 0f, (coord.y + 0.5f) * cellSize);

    /// <summary>Converts world position to grid coordinates.</summary>
    public Vector2Int WorldToGrid(Vector3 worldPos)
        => new Vector2Int(Mathf.FloorToInt(worldPos.x / cellSize),
                          Mathf.FloorToInt(worldPos.z / cellSize));
}

/// <summary>Defines a tile type and its placement constraints.</summary>
[CreateAssetMenu(fileName = "New Tile", menuName = "ProcGen/Tile Definition")]
public class TileDefinition : ScriptableObject
{
    public string tileName;
    public GameObject prefab;
    public TileDefinition[] allowedNeighbors;
}

/// <summary>Validates whether a tile can be placed at a grid position.</summary>
public interface IPlacementRule
{
    bool CanPlace(Vector2Int coord, TileDefinition tile, Grid<TileDefinition> grid);
}
```

DESIGN HOOK: New tiles are created as `TileDefinition` ScriptableObjects with allowed neighbor lists. Grid state is visualized with Gizmos for debugging. Rules are composable -- add new `IPlacementRule` implementations without modifying placement logic.

GOTCHA: Grid coordinates vs world coordinates -- always convert explicitly. Provide `GridToWorld(Vector2Int)` and `WorldToGrid(Vector3)` helpers with configurable cell size. Off-by-one errors at grid edges are the most common bug; use `InBounds()` before every access.

---

## PATTERN 3: Dungeon/Room Generation

DESIGN INTENT: Roguelike needs random but valid dungeon layouts with rooms, corridors, and a guaranteed path from start to exit. Designers control room sizes, density, and special room placement.

WRONG:
```csharp
// Random placement with no overlap check, no connectivity guarantee
for (int i = 0; i < roomCount; i++)
{
    var room = new Rect(Random.Range(0, mapWidth), Random.Range(0, mapHeight),
                        Random.Range(5, 15), Random.Range(5, 15));
    rooms.Add(room); // May overlap, may be disconnected
}
```

RIGHT: BSP (Binary Space Partition) for room placement -- recursively split space into regions, place rooms within leaves, connect sibling leaves with corridors. Post-generation validation: connectivity check via flood fill, min/max room count enforcement, critical path identification from start to exit.

SCAFFOLD:
```csharp
/// <summary>
/// Configuration for dungeon generation. Designers tune all parameters in Inspector.
/// </summary>
[CreateAssetMenu(fileName = "New Dungeon Config", menuName = "ProcGen/Dungeon Config")]
public class DungeonConfig : ScriptableObject
{
    [Header("Dimensions")]
    [Min(20)] public int mapWidth = 64;
    [Min(20)] public int mapHeight = 64;

    [Header("Rooms")]
    [Range(4, 20)] public int minRoomSize = 6;
    [Range(6, 30)] public int maxRoomSize = 14;
    [Range(3, 20)] public int roomCountMin = 5;
    [Range(5, 30)] public int roomCountMax = 12;

    [Header("BSP")]
    [Range(2, 8)] public int splitDepth = 4;
    [Range(0.3f, 0.7f)] public float minSplitRatio = 0.4f;

    [Header("Corridors")]
    [Range(1, 5)] public int corridorWidth = 2;

    [Header("Special Rooms")]
    public GameObject bossRoomPrefab;
    public GameObject treasureRoomPrefab;
}

/// <summary>Represents a room in the dungeon layout.</summary>
public class Room
{
    public RectInt Bounds { get; }
    public Vector2Int Center => new(Bounds.x + Bounds.width / 2,
                                    Bounds.y + Bounds.height / 2);
    public bool IsSpecial { get; set; }

    public Room(RectInt bounds) => Bounds = bounds;
}

/// <summary>Represents a corridor connecting two rooms.</summary>
public class Corridor
{
    public Vector2Int Start { get; }
    public Vector2Int End { get; }
    public int Width { get; }

    public Corridor(Vector2Int start, Vector2Int end, int width)
    {
        Start = start;
        End = end;
        Width = width;
    }
}

/// <summary>
/// Validates dungeon connectivity using flood fill.
/// </summary>
public static class ConnectivityValidator
{
    /// <summary>
    /// Returns true if all rooms are reachable from the first room.
    /// </summary>
    public static bool IsFullyConnected(Grid<bool> walkableGrid, List<Room> rooms)
    {
        if (rooms.Count == 0) return true;
        var visited = new HashSet<Vector2Int>();
        var queue = new Queue<Vector2Int>();
        queue.Enqueue(rooms[0].Center);
        visited.Add(rooms[0].Center);

        while (queue.Count > 0)
        {
            var current = queue.Dequeue();
            foreach (var neighbor in GetCardinalNeighbors(current))
            {
                if (walkableGrid.InBounds(neighbor)
                    && walkableGrid[neighbor]
                    && visited.Add(neighbor))
                {
                    queue.Enqueue(neighbor);
                }
            }
        }

        return rooms.All(r => visited.Contains(r.Center));
    }

    private static IEnumerable<Vector2Int> GetCardinalNeighbors(Vector2Int pos)
    {
        yield return pos + Vector2Int.up;
        yield return pos + Vector2Int.down;
        yield return pos + Vector2Int.left;
        yield return pos + Vector2Int.right;
    }
}
```

DESIGN HOOK: `DungeonConfig` ScriptableObject lets designers tune all generation parameters. Room templates can be pre-authored prefabs for special rooms (boss room, treasure room) assigned in the config. Designers add new special room types without code changes.

GOTCHA: BSP can produce very narrow rooms if the split ratio is not constrained -- enforce minimum room dimensions during the split step, not just after. If you check only after splitting, you waste BSP iterations and may end up with fewer rooms than requested.

---

## PATTERN 4: Seed & Reproducibility

DESIGN INTENT: Players share seeds ("try seed 42!"), speedrunners need reproducible layouts, QA reproduces bugs by re-entering the seed. Every run must be deterministic for a given seed.

WRONG:
```csharp
// Global mutable state, non-reproducible, state leaks between systems
int count = UnityEngine.Random.Range(3, 8);
var pos = new Vector3(UnityEngine.Random.Range(-10f, 10f), 0,
                      UnityEngine.Random.Range(-10f, 10f));
```

RIGHT: `SeededRandom` wrapper around `System.Random`. A master seed derives per-subsystem seeds via hashing (dungeon layout, loot, enemy placement each get independent streams). Zero usage of `UnityEngine.Random` in generation code. Seed is stored in save data and displayed to the player.

SCAFFOLD:
```csharp
/// <summary>
/// Deterministic random number generator wrapping System.Random.
/// Each subsystem gets its own instance derived from a master seed.
/// </summary>
public class SeededRandom
{
    private readonly System.Random rng;

    /// <summary>The seed used to initialize this instance.</summary>
    public int Seed { get; }

    public SeededRandom(int seed)
    {
        Seed = seed;
        rng = new System.Random(seed);
    }

    /// <summary>Returns a random int in [min, max).</summary>
    public int Range(int min, int max) => rng.Next(min, max);

    /// <summary>Returns a random float in [0, 1).</summary>
    public float Float01() => (float)rng.NextDouble();

    /// <summary>Returns a random float in [min, max).</summary>
    public float Range(float min, float max) => min + Float01() * (max - min);

    /// <summary>
    /// Selects an item from weighted entries. Higher weight = more likely.
    /// </summary>
    public T WeightedChoice<T>(IReadOnlyList<(T item, float weight)> entries)
    {
        float totalWeight = 0f;
        foreach (var e in entries) totalWeight += e.weight;

        float roll = Float01() * totalWeight;
        float cumulative = 0f;
        foreach (var e in entries)
        {
            cumulative += e.weight;
            if (roll < cumulative) return e.item;
        }

        return entries[^1].item;
    }

    /// <summary>
    /// Derives a child seed for a named subsystem. Deterministic for the
    /// same master seed + subsystem name combination.
    /// </summary>
    public static int DeriveSeed(int masterSeed, string subsystem)
        => HashCode.Combine(masterSeed, subsystem.GetHashCode(StringComparison.Ordinal));
}
```

DESIGN HOOK: Seed can be player-entered (text field in UI) or auto-generated (`System.Environment.TickCount`). Displayed in the pause menu and saved with run data. Designers can lock a seed during playtesting for consistent iteration.

GOTCHA: `System.Random` is NOT thread-safe. If using the Jobs system or Burst, use `Unity.Mathematics.Random` instead (it is a value type, safe for per-thread usage). Never share a `System.Random` instance across threads. Also, `string.GetHashCode()` is not deterministic across .NET versions -- use `GetHashCode(StringComparison.Ordinal)` for stable seed derivation.

---

> For the remaining patterns below, read the linked reference in full before implementing or reviewing the applicable feature. Each reference preserves the original implementation examples and guidance.

## PATTERN 5: Content Budget & Constraint Systems

DESIGN INTENT: Generated content must satisfy designer constraints -- minimum 3 enemies per room, maximum 2 treasure chests per floor, difficulty curve from easy to hard. Pure random placement produces incoherent game feel.

Read the [complete pattern](references/pattern-content-budget-constraint-systems.md) before implementing this feature.

## PATTERN 6: Runtime vs Baked Generation

DESIGN INTENT: Some content generates once at build/load time (world map terrain mesh, static environment). Some generates per session (dungeon layout, loot rolls). Some needs editor preview for designer iteration. The generation algorithm should be reusable across all three contexts.

Read the [complete pattern](references/pattern-runtime-vs-baked-generation.md) before implementing this feature.

## Generation Strategy Comparison

| Strategy | Best For | Strengths | Weaknesses |
|----------|----------|-----------|------------|
| **Perlin/Simplex Noise (fBm)** | Terrain, heightmaps, biome distribution, organic placement | Continuous, tileable, intuitive parameters | Not suitable for discrete structures (rooms, corridors) |
| **BSP (Binary Space Partition)** | Dungeon rooms, building floor plans, space subdivision | Guarantees no overlap, natural corridor connections | Rooms tend toward rectangular, less organic feel |
| **Wave Function Collapse** | Tile-based levels, city blocks, pattern-driven generation | Respects adjacency constraints automatically, designer-friendly exemplar input | Slow for large grids, can fail to solve (backtracking needed) |
| **L-Systems** | Plants, branching structures, road networks, rivers | Compact rule representation, natural branching | Hard to constrain to specific bounds, unintuitive rule authoring |
| **Poisson Disk Sampling** | Object placement (trees, rocks, NPCs) | Even distribution with minimum spacing, natural look | Fixed density, not suitable for clustered placement |
| **Voronoi / Delaunay** | Region subdivision, biome boundaries, territory maps | Organic region shapes, dual graph useful for pathfinding | Requires external library or custom implementation |

---

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Hardcoded noise parameters | Cannot tune without code changes | `NoiseConfig` ScriptableObject with `[Range]` attributes |
| `UnityEngine.Random` in generation | Global state, non-reproducible, state leaks | `SeededRandom` wrapper around `System.Random` |
| No connectivity validation | Dungeons with unreachable rooms | Flood fill validation after generation |
| Generate everything in `Start()` | Frame spike / freeze on load | Async `Awaitable` generation, spread across frames |
| Ignoring placement constraints | Random content with no balance | `ContentBudget` SO with min/max/weight enforcement |
| Same code for editor and runtime bake | `#if UNITY_EDITOR` sprawl in core logic | `IGenerator<T>` interface with separate runners |
| Grid coordinate / world coordinate confusion | Objects placed at wrong positions | Explicit `GridToWorld` / `WorldToGrid` conversion helpers |
| Sharing `System.Random` across threads | Race conditions, non-deterministic output | `Unity.Mathematics.Random` (value type) for Jobs/Burst |

---

## Related Skills

- `unity-3d-math` -- Noise math foundations, spatial operations, coordinate transforms
- `unity-data-driven` -- ScriptableObject config hierarchies for generation parameters
- `unity-editor-tools` -- Custom inspectors, preview EditorWindows for generator output
- `unity-level-design` -- Authored content integration with generated content
- `unity-performance` -- Async generation, chunked loading, LOD for generated meshes
- `unity-game-loop` -- Generation timing relative to game state transitions
- `unity-physics` -- Collision validation for generated placement (overlap checks)

---

## Additional Resources

- **Unity.Mathematics.noise** -- GPU-friendly noise functions for Burst/Jobs (`noise.cnoise`, `noise.snoise`)
- **Poisson Disk Sampling** -- Bridson's algorithm for even-spaced point distribution
- **Wave Function Collapse** -- Constraint-based tile placement (see community packages on OpenUPM)
- **Red Blob Games** -- Amit Patel's guides on grids, pathfinding, and procedural generation (redblobgames.com)
- **Procedural Generation in Game Design** (Tanya X. Short, Tarn Adams) -- Design-focused reference on generation systems

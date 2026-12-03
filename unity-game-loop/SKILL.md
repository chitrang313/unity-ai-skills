---
name: unity-game-loop
description: >
  Unity game loop and progression design-to-code translation. Core loop scaffolding,
  session lifecycle, win/lose condition architecture, meta loop hooks, tunable difficulty,
  pacing & encounter timing. DESIGN INTENT format: INTENT/WRONG/RIGHT/SCAFFOLD/DESIGN HOOK.
  Based on Unity 6.3 LTS.
globs:
  - "**/*.cs"
  - "**/*.asset"
---

# Game Loop & Progression -- Design Translation Patterns
> Before implementation or review, read [daily development checks](references/daily-development-checks.md) for project compatibility, practical edge cases and validation.
> **Prerequisite skills:** `unity-state-machines` (session FSM), `unity-game-architecture` (events, Service Locator, bootstrap), `unity-data-driven` (SO configs for difficulty/pacing)

Claude's most common gameplay failure mode is building features in isolation without a unifying loop structure. It will create movement, inventory, combat, and crafting systems that all work independently but never form a cohesive game. The result is a playable sandbox with no progression, no session boundaries, no win/lose conditions, and no hooks for designers to tune pacing or difficulty. These patterns translate design intent ("the player explores, collects, crafts, then survives the night") into code architecture that enforces phase ordering, tracks session state, and exposes tuning surfaces to designers.

---

## PATTERN: Core Loop Scaffolding

DESIGN INTENT: Designer describes the game as "explore, collect, craft, survive night" -- needs a code skeleton that enforces this cycle with extensible phases that run in order.

WRONG (Claude default):
```csharp
// Systems built independently with no phase concept -- everything runs simultaneously.
// ExplorationManager, InventoryManager, CraftingManager, CombatManager all live in the scene
// and run their Update loops at the same time. There is no concept of "it is now the crafting
// phase" or "exploration has ended." The game is a flat sandbox.
public class GameManager : MonoBehaviour
{
    [SerializeField] private ExplorationManager _exploration;
    [SerializeField] private InventoryManager _inventory;
    [SerializeField] private CombatManager _combat;

    private void Start()
    {
        _exploration.Enable();
        _inventory.Enable();
        _combat.Enable(); // all systems active from frame 1
    }
}
```

RIGHT:
```csharp
// GameLoopController manages phase transitions via IGamePhase interface.
// Each phase gets Enter/Tick/Exit. Phases are configured as SO assets.
// Only one phase is active at a time, enforcing the designer's intended cycle.
public interface IGamePhase
{
    /// <summary>Name shown in debug UI and logs.</summary>
    string PhaseName { get; }

    /// <summary>Called when this phase becomes active. Load assets, enable systems.</summary>
    Awaitable EnterAsync(CancellationToken ct);

    /// <summary>Called every frame while this phase is active.</summary>
    void Tick(float deltaTime);

    /// <summary>Called when transitioning away. Cleanup, disable systems.</summary>
    Awaitable ExitAsync(CancellationToken ct);
}

[CreateAssetMenu(menuName = "Game Loop/Phase Config")]
public class GamePhaseConfig : ScriptableObject
{
    [Tooltip("Display name for this phase")]
    public string phaseName;

    [Tooltip("Assembly-qualified type name of the IGamePhase implementation")]
    public string phaseTypeName;

    [Tooltip("Duration in seconds, 0 = phase decides when to end")]
    public float maxDuration;
}
```

SCAFFOLD (full implementation):
```csharp
using System;
using System.Collections.Generic;
using System.Threading;
using UnityEngine;

/// <summary>
/// Drives the core game loop through a sequence of phases.
/// Phases are defined by <see cref="GamePhaseConfig"/> assets and cycle in order.
/// </summary>
public class GameLoopController : MonoBehaviour
{
    [SerializeField] private List<GamePhaseConfig> _phaseConfigs;

    private readonly List<IGamePhase> _phases = new();
    private int _currentIndex = -1;
    private IGamePhase _currentPhase;
    private bool _transitioning;

    /// <summary>Fires when a new phase begins. Arg: phase index.</summary>
    public event Action<int> OnPhaseStarted;

    /// <summary>Fires when a phase ends. Arg: phase index.</summary>
    public event Action<int> OnPhaseEnded;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]
    static void ResetStatics() { }

    private async void Start()
    {
        foreach (var config in _phaseConfigs)
        {
            var type = Type.GetType(config.phaseTypeName);
            if (type == null)
            {
                Debug.LogError($"Phase type not found: {config.phaseTypeName}");
                continue;
            }
            _phases.Add((IGamePhase)Activator.CreateInstance(type));
        }

        if (_phases.Count > 0)
            await TransitionToPhaseAsync(0);
    }

    private void Update()
    {
        if (_currentPhase != null && !_transitioning)
            _currentPhase.Tick(Time.deltaTime);
    }

    /// <summary>Advance to the next phase. Wraps to index 0 after the last phase.</summary>
    public async Awaitable AdvancePhaseAsync()
    {
        int next = (_currentIndex + 1) % _phases.Count;
        await TransitionToPhaseAsync(next);
    }

    /// <summary>Jump to a specific phase by index.</summary>
    public async Awaitable TransitionToPhaseAsync(int index)
    {
        if (_transitioning) return;
        _transitioning = true;

        var ct = destroyCancellationToken;

        if (_currentPhase != null)
        {
            await _currentPhase.ExitAsync(ct);
            OnPhaseEnded?.Invoke(_currentIndex);
        }

        _currentIndex = index;
        _currentPhase = _phases[_currentIndex];

        await _currentPhase.EnterAsync(ct);
        OnPhaseStarted?.Invoke(_currentIndex);

        _transitioning = false;
    }
}
```

DESIGN HOOK: New phases require only a new `IGamePhase` class and a `GamePhaseConfig` SO asset -- no changes to `GameLoopController`. Designers reorder or add phases by rearranging the SO list in the Inspector.

GOTCHA: Phase transitions must be async (loading assets, fading screens, enabling/disabling systems). Using instant switches causes frame-spike hitches and race conditions when systems check their enabled state mid-transition. Always use `Awaitable`, never synchronous calls.

---

## PATTERN: Session Lifecycle

DESIGN INTENT: Clear start/end boundaries for a play session -- a roguelike run, a multiplayer match, a puzzle level. Players can restart without a full scene reload.

WRONG (Claude default):
```csharp
// Gameplay starts in Awake/Start with no session concept.
// "Restarting" means reloading the entire scene, losing any cross-session state.
// Score, timer, and run-specific data are scattered across multiple MonoBehaviours.
public class GameManager : MonoBehaviour
{
    public int score;
    public float timer;

    private void Start()
    {
        score = 0;
        timer = 0;
    }

    public void Restart()
    {
        SceneManager.LoadScene(SceneManager.GetActiveScene().buildIndex); // nuclear option
    }
}
```

RIGHT:
```csharp
// SessionManager owns all session-scoped state. Explicit StartSession/EndSession
// with events. Systems subscribe to session events to init/cleanup. Restart
// without scene reload by ending then starting a new session.
using System;
using System.Threading;
using UnityEngine;

/// <summary>
/// Manages the lifecycle of a single play session (run, match, level attempt).
/// Separates session state from persistent meta progression.
/// </summary>
public class SessionManager : MonoBehaviour
{
    public static SessionManager Instance { get; private set; }

    [SerializeField] private SessionConfig _defaultConfig;

    /// <summary>Current session data. Null when no session is active.</summary>
    public SessionData CurrentSession { get; private set; }

    /// <summary>True while a session is in progress.</summary>
    public bool IsSessionActive => CurrentSession != null;

    public event Action<SessionConfig> OnSessionStarted;
    public event Action<SessionResult> OnSessionEnded;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]
    static void ResetStatics() => Instance = null;

    private void Awake()
    {
        if (Instance != null && Instance != this)
        {
            Destroy(gameObject);
            return;
        }
        Instance = this;
        DontDestroyOnLoad(gameObject);
    }

    /// <summary>Begin a new session with the given configuration.</summary>
    public void StartSession(SessionConfig config = null)
    {
        config ??= _defaultConfig;
        CurrentSession = new SessionData(config);
        OnSessionStarted?.Invoke(config);
    }

    /// <summary>End the current session and publish the result.</summary>
    public SessionResult EndSession(bool victory)
    {
        if (CurrentSession == null) return default;

        var result = new SessionResult
        {
            Config = CurrentSession.Config,
            Victory = victory,
            Score = CurrentSession.Score,
            ElapsedTime = CurrentSession.ElapsedTime,
            EndTime = DateTime.UtcNow
        };

        OnSessionEnded?.Invoke(result);
        CurrentSession = null;
        return result;
    }

    /// <summary>Restart the session without reloading the scene.</summary>
    public void RestartSession()
    {
        var config = CurrentSession?.Config ?? _defaultConfig;
        EndSession(false);
        StartSession(config);
    }
}
```

SCAFFOLD (full implementation): See `references/game-loop-scaffolds.md` for `SessionConfig`, `SessionData`, `SessionResult`, and complete integration example.

DESIGN HOOK: `SessionConfig` SO defines starting conditions (initial lives, time limit, starting inventory). Gameplay systems subscribe to `OnSessionStarted` / `OnSessionEnded` to initialize and tear down their per-session state without coupling to the manager.

GOTCHA: Session state (score, timer, run inventory) must be strictly separated from persistent state (meta progression, unlocks, currency). Mixing them causes "restart doesn't reset" bugs where meta values get wiped or session values survive between runs.

---

> For the remaining patterns below, read the linked reference in full before implementing or reviewing the applicable feature. Each reference preserves the original implementation examples and guidance.

## PATTERN: Win/Lose Condition Architecture

DESIGN INTENT: Designers iterate rapidly on what constitutes winning or losing per level -- "kill all enemies", "survive 3 minutes", "reach the exit" -- without programmer intervention for each change.

Read the [complete pattern](references/pattern-win-lose-condition-architecture.md) before implementing this feature.

## PATTERN: Meta Loop Hooks

DESIGN INTENT: Between sessions, persistent progression accumulates -- currency, unlocks, upgrades, account XP. This meta layer gives meaning to individual runs and drives long-term retention.

Read the [complete pattern](references/pattern-meta-loop-hooks.md) before implementing this feature.

## PATTERN: Tunable Difficulty System

DESIGN INTENT: Designers need to tune enemy count, spawn rate, damage multiplier, and resource scarcity per level or dynamically based on player performance -- without touching code.

Read the [complete pattern](references/pattern-tunable-difficulty-system.md) before implementing this feature.

## PATTERN: Pacing & Encounter Timing

DESIGN INTENT: The game has rhythm -- tension/release cycles, escalating intensity, rest periods between encounters. Spawning enemies at fixed intervals or randomly creates flat, monotonous gameplay.

Read the [complete pattern](references/pattern-pacing-encounter-timing.md) before implementing this feature.

## Anti-Patterns Quick Reference

| Anti-Pattern | Symptom | Fix |
|---|---|---|
| No phase concept | All systems active simultaneously, no progression structure | `GameLoopController` with `IGamePhase` |
| Scene reload for restart | Loading screen on every retry, meta state lost | `SessionManager` with explicit start/end |
| Hardcoded win conditions | Programmer needed for every level variant | `ConditionEvaluator` with SO-based conditions |
| Meta state in session code | Restart wipes currency, or currency survives when it shouldn't | `MetaProgressionService` separated from session |
| Magic number difficulty | Tuning requires code changes and recompile | `DifficultyConfig` SO with `AnimationCurve` fields |
| Fixed-interval spawning | Flat, monotonous pacing with no tension/release | `PacingDirector` with designer-authored intensity curve |

---

## Related Skills

- `unity-save-system` -- Persisting meta progression state between application launches
- `unity-npc-behavior` -- Enemy AI that responds to pacing director intensity levels
- `unity-state-machines` -- Underlying FSM pattern used by session and phase management
- `unity-game-architecture` -- Service Locator, event channels, bootstrap sequences used throughout
- `unity-data-driven` -- ScriptableObject config patterns used for phases, difficulty, and pacing

---

## Additional Resources

- [Unity Manual: Execution Order](https://docs.unity3d.com/6000.1/Documentation/Manual/execution-order.html)
- [Unity Manual: ScriptableObject](https://docs.unity3d.com/6000.1/Documentation/Manual/class-ScriptableObject.html)
- [Unity Manual: Awaitable](https://docs.unity3d.com/6000.1/Documentation/ScriptReference/Awaitable.html)
- [Unity Manual: RuntimeInitializeOnLoadMethodAttribute](https://docs.unity3d.com/6000.1/Documentation/ScriptReference/RuntimeInitializeOnLoadMethodAttribute.html)
- [Unity Manual: AnimationCurve](https://docs.unity3d.com/6000.1/Documentation/ScriptReference/AnimationCurve.html)

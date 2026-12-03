---
name: unity-object-pooling
description: >
  Use for repeated spawn/despawn of bullets, enemies, coins, particles, audio sources, floating text, UI cells or other reusable runtime objects. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Object Pooling

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Profile spawn frequency and allocation/CPU cost. Prefer simple Instantiate/Destroy for rare objects; use UnityEngine.Pool.ObjectPool<T> for repeated main-thread use.
2. Define ownership: exactly one pool returns each rented instance; track active leases and prevent double release. Use a bounded inactive capacity and an explicit active budget when needed.
3. Initialize position, owner, state and lease ID before activation; release cancels timers/tweens, clears events, stops effects, resets physics and disables the object.
4. Warm up only when measurements justify it. Hold all prewarmed objects before releasing them so the same item is not repeatedly rented.
5. Late callbacks must verify a lease token before returning or mutating a reused object. Never use delayed Destroy on a pooled instance.
6. On scene shutdown stop spawning, return/destroy active leases, then dispose the pool; do not assume Clear handles checked-out items.

## Correctness patterns

### Stale projectile
- **WRONG:** A delayed callback from the previous shot damages a new target.
- **RIGHT:** Increment a generation on rent; cancel work on return and reject callbacks with mismatched generation.

### Activation ordering
- **WRONG:** OnEnable runs before the caller configures a recycled object.
- **RIGHT:** Configure before enabling; use explicit spawn/despawn hooks.

### Pool size
- **WRONG:** maxSize is assumed to cap all live objects.
- **RIGHT:** Set an independent active cap; maxSize limits retained inactive objects, not concurrent rentals.

## Implementation notes

Read [existing ObjectPool examples](../unity-scripting/references/object-pool.md) for implementation. Adapt callbacks to the project's lease contract rather than copying activation order blindly.

## Verification checklist

- [ ] Rent and release repeatedly; verify no duplicate releases or stale state.
- [ ] Rent more than retained capacity; confirm excess is disposed and active cap is respected.
- [ ] Unload/reload scene and profile allocations, active count and memory.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-scripting](../unity-scripting/SKILL.md)
- [unity-performance](../unity-performance/SKILL.md)
- [unity-lifecycle](../unity-lifecycle/SKILL.md)
- [unity-gameplay-interaction](../unity-gameplay-interaction/SKILL.md)

## Official references

- https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Pool.ObjectPool_1.html

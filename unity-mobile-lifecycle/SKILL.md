---
name: unity-mobile-lifecycle
description: >
  Use for Android/iOS foreground and background, OnApplicationPause, OnApplicationFocus, app resume, interruptions, screen rotation, process death and mobile save/reconnect. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Mobile Lifecycle and Interruptions

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Model application lifecycle separately from game pause and modal state; observe pause/focus signals and deduplicate transitions rather than assuming one fixed callback order.
2. On background, checkpoint important state promptly, stop or suspend nonessential input/timers/probes and release transient resources as appropriate. Do not depend on OnApplicationQuit.
3. On resume, revalidate session, connectivity, permissions, audio and UI geometry; reconcile expired operations and reload durable state if process restarted.
4. Use unscaled time for UI during game pause; compute real-world elapsed time from a trusted clock where needed. Do not give untrusted device clocks authority over economy rewards.
5. Handle permission dialogs, keyboard focus, notification interruptions, device lock, low memory and orientation changes without blindly resetting gameplay.
6. Coordinate overlapping pause reasons (game pause, ad, OS interruption) so one resume does not incorrectly unpause another owner.

## Correctness patterns

### Process killed while suspended
- **WRONG:** Save only in OnApplicationQuit.
- **RIGHT:** Checkpoint important transactions throughout play and persist atomically; reconstruct on cold launch.

### Focus loss
- **WRONG:** A keyboard or permission prompt pauses the entire game and never restores it.
- **RIGHT:** Choose policy per platform and distinguish focus from suspension.

### Long background
- **WRONG:** A countdown assumes Update ran continuously.
- **RIGHT:** Persist authoritative deadline and recompute on resume; clamp invalid clock changes.

## Verification checklist

- [ ] Home/return, lock/unlock, permission prompt, keyboard and ad interruption when present.
- [ ] Kill app while backgrounded and relaunch; verify saved state, no duplicate reward.
- [ ] Rotate, change connection while suspended, resume with expired session; test Android/iOS devices.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-lifecycle](../unity-lifecycle/SKILL.md)
- [unity-save-system](../unity-save-system/SKILL.md)
- [unity-internet-connectivity](../unity-internet-connectivity/SKILL.md)
- [unity-ugui](../unity-ugui/SKILL.md)
- [unity-platforms](../unity-platforms/SKILL.md)

## Official references

- https://docs.unity3d.com/6000.3/Documentation/ScriptReference/MonoBehaviour.OnApplicationPause.html

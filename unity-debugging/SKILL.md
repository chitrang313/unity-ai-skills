---
name: unity-debugging
description: >
  Use for compiler errors, exceptions, null references, unexpected behavior, freezes, crashes, missing references, Editor versus device differences, and regression investigation. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Debugging and Root-Cause Analysis

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Capture exact error, full stack trace, Editor/package versions, platform, reproduction steps, expected and actual results; preserve logs before clearing them.
2. Classify compiler, managed runtime, native crash, rendering, physics, input, asset wiring or build failure. For compilation fix the earliest relevant error first.
3. Inspect the failing frame and caller, object lifecycle, active scene, serialized values, layers and project settings. Check Unity destroyed-object null semantics.
4. Form a testable hypothesis, reproduce with a minimal scene or deterministic input, and instrument boundaries with rate-limited contextual logs. Use breakpoints and Profiler for timing issues.
5. Compare Editor and development build; use device logs (Android adb logcat / iOS Xcode device logs) and matching symbols for native crashes. Never expose credentials or personal data in logs.
6. Make a small root-cause fix, reproduce the original issue, add a regression test where possible, remove temporary noisy instrumentation and report uncertainty.

## Correctness patterns

### NullReferenceException
- **WRONG:** Adding null guards everywhere can hide a broken required dependency.
- **RIGHT:** Identify which reference is missing and why; validate required configuration, handle optional references deliberately.

### Intermittent failure
- **WRONG:** Arbitrary delays mask race conditions.
- **RIGHT:** Log request IDs/state transitions, reproduce competing operations and enforce cancellation/ordering.

### Crash or freeze
- **WRONG:** Guessing from the last log message alone is unreliable.
- **RIGHT:** Collect stack traces, matching build IDs/symbols and profiling evidence; separate native, managed, memory and deadlock hypotheses.

## Verification checklist

- [ ] Reproduce before and after with identical inputs.
- [ ] Exercise missing setup, repeat scene load and disable/enable.
- [ ] For device-only issue, run on an affected device; otherwise label device verification pending.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-lifecycle](../unity-lifecycle/SKILL.md)
- [unity-async-patterns](../unity-async-patterns/SKILL.md)
- [unity-performance](../unity-performance/SKILL.md)
- [unity-testing](../unity-testing/SKILL.md)
- [unity-build-release](../unity-build-release/SKILL.md)

## Official references

- https://docs.unity3d.com/es/current/Manual/LogFiles.html

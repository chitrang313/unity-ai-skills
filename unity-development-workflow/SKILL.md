---
name: unity-development-workflow
description: >
  Use for implementing features, refactoring Unity C# scripts, reviewing changes, planning small tasks, or making safe Editor changes in 2D and 3D projects. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Feature Development and Code Review

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect ProjectVersion.txt, Packages/manifest.json and packages-lock.json, existing assemblies, scenes/prefabs and the working tree before choosing an API or adding a dependency.
2. Locate existing implementations and conventions; identify input, state, output, ownership and serialization contracts. Choose the smallest change that meets acceptance criteria.
3. Load specific skills for affected subsystems; use their daily-development checklists. Prefer existing patterns over introducing global managers, DI containers or packages without a concrete need.
4. Implement runtime logic independently of presentation where practical. Keep Inspector configuration stable; use explicit types when consistent with project style. Do not rename serialized fields without migration.
5. Compile after coherent changes; run focused Edit Mode/Play Mode tests and inspect scene/prefab wiring. Review the diff including .meta files; do not overwrite unrelated user work.
6. Report changed files, behavior, test results, manual setup, remaining risk and anything not verified. Do not claim success from an editor tool call alone.

## Correctness patterns

### New feature
- **WRONG:** A large speculative framework increases regression surface.
- **RIGHT:** Implement one vertical slice with explicit acceptance criteria; extend only when needed.

### Refactor
- **WRONG:** Changing a public API, serialized field or prefab reference silently breaks scenes.
- **RIGHT:** Keep the external contract or migrate consumers; use FormerlySerializedAs for compatible field renames and verify affected assets.

### Review
- **WRONG:** Only style feedback misses runtime regressions.
- **RIGHT:** Prioritize correctness, data loss, leaks, platform compatibility and tests; cite file and line, describe impact and suggest a minimal fix.

## Verification checklist

- [ ] Compile with no new errors; run relevant tests.
- [ ] Check new and existing behaviors, scene reload, repeated activation, missing references and target builds where relevant.
- [ ] Review diff for unintended asset/setting changes; distinguish baseline failures from new ones.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-scripting](../unity-scripting/SKILL.md)
- [unity-game-architecture](../unity-game-architecture/SKILL.md)
- [unity-testing](../unity-testing/SKILL.md)
- [unity-debugging](../unity-debugging/SKILL.md)
- [unity-version-control](../unity-version-control/SKILL.md)

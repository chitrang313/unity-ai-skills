# Daily development checks: unity-procedural-gen

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Use explicit seed and isolated random source; record algorithm/config version where replay matters.
- Validate generated constraints with bounded retries and deterministic fallback; avoid infinite loops or unbounded generation.

## Before reporting completion

- [ ] Test fixed seeds, impossible constraints, large maps and reproducibility across sessions.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-testing](../../unity-testing/SKILL.md)

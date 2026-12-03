# Daily development checks: unity-physics-queries

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Specify layer mask, trigger policy, distance and scene; use returned hit count rather than scanning stale buffer entries.
- Handle full buffers and unsorted hits; use explicit nearest selection when required.

## Before reporting completion

- [ ] Test start inside collider, overlapping colliders, empty result, saturated buffer and UI blocking.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-gameplay-interaction](../../unity-gameplay-interaction/SKILL.md)

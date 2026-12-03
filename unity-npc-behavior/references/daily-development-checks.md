# Daily development checks: unity-npc-behavior

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Separate perception, decision and execution; budget perception frequency and avoid per-frame full-world scans.
- Handle target destruction, path invalidation and interrupted actions; use deterministic ordering when reproducibility matters.

## Before reporting completion

- [ ] Test no target, blocked path, interrupted action, large crowds and pooling reuse.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-object-pooling](../../unity-object-pooling/SKILL.md)
- [unity-ai-navigation](../../unity-ai-navigation/SKILL.md)

# Daily development checks: unity-level-design

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Validate spawn/checkpoint IDs and trigger masks; separate authored encounter config from runtime state.
- Use one-shot triggers or idempotent commands; restore camera, input and time state if a sequence is cancelled.

## Before reporting completion

- [ ] Test entering from both directions, checkpoint reload, overlapping triggers and scene streaming.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-gameplay-interaction](../../unity-gameplay-interaction/SKILL.md)

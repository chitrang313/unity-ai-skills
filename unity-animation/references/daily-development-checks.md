# Daily development checks: unity-animation

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect actual Animator parameters, layers and transition settings before writing control code.
- Choose root-motion or code movement ownership; use parameter hashes only after confirming names; avoid per-frame trigger spam.

## Before reporting completion

- [ ] Test interrupted transitions, disabled/re-enabled Animator, missing events and controller overrides.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-player-controller](../../unity-player-controller/SKILL.md)

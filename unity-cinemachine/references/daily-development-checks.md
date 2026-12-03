# Daily development checks: unity-cinemachine

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect package major version and existing Brain/update configuration; do not mix v2 and v3 API names.
- Use one camera authority and explicit target switching; reset damping/warp state when teleporting according to installed API.

## Before reporting completion

- [ ] Test respawn, fast motion, blends, multiple aspect ratios and camera collision.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-player-controller](../../unity-player-controller/SKILL.md)

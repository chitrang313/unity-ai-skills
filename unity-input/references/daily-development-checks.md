# Daily development checks: unity-input

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect active input backend, update mode, action asset and UI module; preserve control scheme and action maps.
- Buffer discrete input for physics; avoid duplicate subscriptions and handle device disconnect/reconnect.

## Before reporting completion

- [ ] Test keyboard/gamepad/touch, UI focus, map switching and pause/resume.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-player-controller](../../unity-player-controller/SKILL.md)
- [unity-gameplay-interaction](../../unity-gameplay-interaction/SKILL.md)

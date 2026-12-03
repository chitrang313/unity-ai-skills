# Daily development checks: unity-xr

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Confirm OpenXR runtime, interaction toolkit package and target hardware; preserve comfort settings and permissions.
- Avoid unrequested forced camera motion; manage interaction ownership and tracking-loss fallback.

## Before reporting completion

- [ ] Test real headset tracking loss, controller reconnect, recenter and device frame timing.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-build-release](../../unity-build-release/SKILL.md)
- [unity-performance](../../unity-performance/SKILL.md)

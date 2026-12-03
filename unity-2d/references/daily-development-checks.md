# Daily development checks: unity-2d

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Confirm pixels-per-unit, orthographic camera and sorting-layer contract before changing art; do not mix Physics and Physics2D.
- Check sprite atlas padding/filtering and compression on target device; use consistent tilemap collider setup.

## Before reporting completion

- [ ] Test seams, sorting at overlaps, fast 2D collisions and at least two aspect ratios.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-player-controller](../../unity-player-controller/SKILL.md)
- [unity-asset-workflow](../../unity-asset-workflow/SKILL.md)

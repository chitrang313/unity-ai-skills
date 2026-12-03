# Daily development checks: unity-physics

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Select one physics dimensionality and movement authority; set collision layers, timestep and interpolation intentionally.
- Buffer frame input for simulation; do not overwrite velocity components needed by gravity or another motor.

## Before reporting completion

- [ ] Test varied frame rates, high speed, slopes, triggers and sleep/wake.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-player-controller](../../unity-player-controller/SKILL.md)

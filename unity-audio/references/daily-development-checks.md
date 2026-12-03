# Daily development checks: unity-audio

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Define music/SFX mixer routing and volume settings; persist linear user preference and map safely to decibels with a floor.
- Bound concurrent one-shots and handle audio interruptions; avoid multiple active listeners.

## Before reporting completion

- [ ] Test mute/unmute, scene change, pause/resume, overlapping sounds and target-device audio.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)
- [unity-object-pooling](../../unity-object-pooling/SKILL.md)

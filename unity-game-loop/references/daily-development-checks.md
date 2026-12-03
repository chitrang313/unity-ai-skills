# Daily development checks: unity-game-loop

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Define legal transitions, who owns score/reward and how pause/restart interacts with session state.
- Make win/lose and reward commit idempotent; cancel old callbacks and reset timers on restart.

## Before reporting completion

- [ ] Test rapid restart, simultaneous win/lose, pause at completion and duplicate rewards.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)
- [unity-testing](../../unity-testing/SKILL.md)

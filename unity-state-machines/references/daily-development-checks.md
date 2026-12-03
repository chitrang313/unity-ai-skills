# Daily development checks: unity-state-machines

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Define legal transitions, entry/exit ownership and how events arriving during transitions are handled.
- Avoid reentrant state changes and leaked subscriptions; cancel state-owned work on exit.

## Before reporting completion

- [ ] Test illegal transitions, rapid events, repeated entry and teardown mid-action.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-game-loop](../../unity-game-loop/SKILL.md)

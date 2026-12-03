# Daily development checks: unity-game-architecture

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Keep existing architecture unless concrete constraints justify change; make ownership and dependency direction explicit.
- Do not create singleton/event bus per feature; reset static state under disabled domain reload and unsubscribe observers.

## Before reporting completion

- [ ] Test two sessions, initialization failure and independent feature tests.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-development-workflow](../../unity-development-workflow/SKILL.md)

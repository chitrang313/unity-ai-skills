# Daily development checks: unity-save-system

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Separate DTOs from Unity objects and validate loaded data; retain migration path and backup before changing schema.
- Write temp data then replace using platform-supported atomic strategy; handle disk full, corruption and concurrent saves. Do not trust client saves for secure economy.

## Before reporting completion

- [ ] Test missing/corrupt/old save, interruption during write, migration and mobile process death.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)

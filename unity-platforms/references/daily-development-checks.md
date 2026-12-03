# Daily development checks: unity-platforms

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Read actual Build Profile and target toolchain; avoid assuming Editor success or hard-coded current store requirements.
- Check permissions, stripping/AOT, graphics API and target-specific quality; preserve signing secrets.

## Before reporting completion

- [ ] Test installed player, cold launch, suspend/resume and representative target hardware.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-build-release](../../unity-build-release/SKILL.md)
- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)

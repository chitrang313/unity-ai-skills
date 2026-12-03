# Daily development checks: unity-input-correctness

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Keep action instance ownership explicit; do not disable a shared action map from an unrelated component.
- Persist binding overrides with stable action identities; clear transient state on device loss, disable and pause.

## Before reporting completion

- [ ] Test press/hold/release, two devices, rebinding conflicts and local multiplayer ownership.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-mobile-lifecycle](../../unity-mobile-lifecycle/SKILL.md)

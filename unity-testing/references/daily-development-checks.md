# Daily development checks: unity-testing

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Choose Edit Mode for pure rules and Play Mode for scene/engine behavior; avoid timing-only sleeps and shared global state.
- Use deterministic seeds, injected clocks/fakes and teardown that removes objects and resets settings.

## Before reporting completion

- [ ] Run relevant regression tests twice and record target/build tests separately from Editor results.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-development-workflow](../../unity-development-workflow/SKILL.md)
- [unity-build-release](../../unity-build-release/SKILL.md)

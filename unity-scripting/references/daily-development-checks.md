# Daily development checks: unity-scripting

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect serialized fields, public callers and assembly boundaries; keep Inspector references stable and avoid unnecessary global state.
- Prefer clear ownership and paired events; when sharing Awaitable use an explicit Task adapter, not an assumed built-in AsTask.

## Before reporting completion

- [ ] Compile with actual target packages; test disable/enable, scene reload and missing required setup.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-development-workflow](../../unity-development-workflow/SKILL.md)
- [unity-object-pooling](../../unity-object-pooling/SKILL.md)

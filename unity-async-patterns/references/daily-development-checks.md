# Daily development checks: unity-async-patterns

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Use one owner cancellation token per operation; for pooled/re-enabled objects also cancel on release/disable, not only destroy.
- Keep Awaitable single-consumer; use a documented bridge if sharing Task and inspect exception propagation. Re-enter Unity main thread before Unity API calls.

## Before reporting completion

- [ ] Test overlapping requests, cancellation after scene unload, duplicate completion and application resume.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-object-pooling](../../unity-object-pooling/SKILL.md)
- [unity-api-networking](../../unity-api-networking/SKILL.md)

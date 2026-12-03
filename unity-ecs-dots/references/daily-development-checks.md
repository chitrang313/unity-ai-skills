# Daily development checks: unity-ecs-dots

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Confirm Entities/Burst package versions and component ownership; do not mix incompatible examples.
- Dispose native containers with correct allocator/lifetime and dependencies; use command buffers for deferred structural changes when needed.

## Before reporting completion

- [ ] Test subscene reload, job completion/disposal and performance in a player build.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-performance](../../unity-performance/SKILL.md)
- [unity-testing](../../unity-testing/SKILL.md)

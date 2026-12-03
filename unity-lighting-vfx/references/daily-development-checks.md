# Daily development checks: unity-lighting-vfx

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Verify pipeline, lighting mode, bake settings and intended effect lifetime before editing assets.
- Bound particle count, overdraw and expensive real-time lights; reset pooled particle systems before reuse.

## Before reporting completion

- [ ] Test effect restart, scene transition, low-quality settings and target GPU cost.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-object-pooling](../../unity-object-pooling/SKILL.md)
- [unity-performance](../../unity-performance/SKILL.md)

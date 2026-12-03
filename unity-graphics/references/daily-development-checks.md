# Daily development checks: unity-graphics

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect pipeline, renderer assets, color space and platform quality overrides before changing materials or shaders.
- Avoid unintended material instancing; profile overdraw, shader variants and batch effects before optimizing.

## Before reporting completion

- [ ] Test representative devices, render pipeline compatibility, missing shaders and build-only variant stripping.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-asset-workflow](../../unity-asset-workflow/SKILL.md)
- [unity-performance](../../unity-performance/SKILL.md)

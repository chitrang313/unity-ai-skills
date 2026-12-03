# Daily development checks: unity-3d-math

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Name variables by coordinate space; convert points, directions and normals appropriately, especially under nonuniform scale.
- Guard zero vectors, nearly parallel cross products and degenerate plane intersections; do not compare floats for exact physical equality.

## Before reporting completion

- [ ] Test rotated/scaled parents, off-axis cameras and zero-distance cases.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-gameplay-interaction](../../unity-gameplay-interaction/SKILL.md)

# Daily development checks: unity-foundations

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Inspect existing hierarchy, tags/layers, prefab variants and serialized references before adding managers or components.
- Preserve GUIDs and intended prefab overrides; prefer explicit ownership and bounded scene responsibilities.

## Before reporting completion

- [ ] Reopen scene, instantiate prefab twice and test additive load/unload if relevant.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-asset-workflow](../../unity-asset-workflow/SKILL.md)
- [unity-development-workflow](../../unity-development-workflow/SKILL.md)

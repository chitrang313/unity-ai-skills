# Daily development checks: unity-scene-assets

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Track who owns every load/instantiate handle; pair Addressables operations with correct release method and avoid unloading shared dependencies early.
- Use transition generations/cancellation to prevent duplicate scene loads; do not activate gameplay before dependencies are ready.

## Before reporting completion

- [ ] Test repeated scene changes, failed load, cancellation and memory returning to expected range.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-asset-workflow](../../unity-asset-workflow/SKILL.md)
- [unity-async-patterns](../../unity-async-patterns/SKILL.md)

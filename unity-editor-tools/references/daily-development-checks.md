# Daily development checks: unity-editor-tools

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Use SerializedObject/SerializedProperty and Undo for user-facing edits; support multi-selection deliberately.
- Separate editor assemblies from runtime; avoid mass destructive imports and save only intended assets.

## Before reporting completion

- [ ] Test undo/redo, prefab overrides, multiple selection and player compile.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-asset-workflow](../../unity-asset-workflow/SKILL.md)

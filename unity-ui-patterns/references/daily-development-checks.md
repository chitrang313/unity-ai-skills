# Daily development checks: unity-ui-patterns

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- This skill is UI Toolkit-specific; for Canvas/TMP load unity-ugui instead of translating APIs mechanically.
- Cancel screen transitions on navigation; unbind recycled list items and dispose screen subscriptions.

## Before reporting completion

- [ ] Test rapid navigation, modal close, list recycling and locale/resolution change.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-ugui](../../unity-ugui/SKILL.md)
- [unity-localization-accessibility](../../unity-localization-accessibility/SKILL.md)

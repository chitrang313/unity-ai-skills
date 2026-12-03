# Daily development checks: unity-data-driven

Apply these checks to the affected feature; load related skills only when relevant.

## Before editing

- Distinguish immutable authoring config from mutable session state; clone or map data rather than modifying shared ScriptableObject assets.
- Validate unique IDs, ranges, defaults and migrations; handle missing or corrupt optional config.

## Before reporting completion

- [ ] Test old data, duplicate IDs and reset between two play sessions with domain reload disabled.
- [ ] Confirm compile/test results; if unavailable, state exactly what was not verified.

## Related skills

- [unity-save-system](../../unity-save-system/SKILL.md)

---
name: unity-localization-accessibility
description: >
  Use for localization, translation tables, locale switching, localized assets, TMP font fallback, right-to-left languages, readable UI, subtitles, remappable input and accessible interaction. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Localization and Accessible Game UI

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect installed localization and UI packages; use existing string/asset table workflow or add a dependency only when justified. Use stable localization keys, not translated text as IDs.
2. Keep grammar/plural forms and variable formatting in locale-aware templates; avoid concatenating sentence fragments. Format dates/numbers/currency according to locale and keep gameplay data locale independent.
3. Provide fallback language and glyph coverage; test actual script shaping, RTL direction and mixed text with the chosen renderer. Do not assume reversing characters implements RTL.
4. Handle locale changes while screens are active, refresh subscribed views and release localized asset handles according to package ownership.
5. Use scalable readable text, sufficient contrast, non-color-only cues, subtitles/volume controls where relevant, and keyboard/controller/touch navigation with clear focus.
6. Provide adjustable input sensitivity/remapping and reduced-motion options where appropriate. Verify platform assistive technology support rather than claiming screen-reader compatibility without testing.

## Correctness patterns

### Text overflow
- **WRONG:** Layout sized exactly to English.
- **RIGHT:** Test expansion and wrapping with pseudo-localization, long translations and small screens.

### Missing glyphs
- **WRONG:** Single Latin atlas used for every locale.
- **RIGHT:** Configure fallback fonts and verify target scripts, atlas memory and rendering.

### Color-only feedback
- **WRONG:** Valid/invalid state only changes red/green.
- **RIGHT:** Add icon/text or other non-color cue and ensure focus remains visible.

## Verification checklist

- [ ] Switch locales at runtime; verify fallback, missing key and long strings.
- [ ] Test target scripts, numerals, RTL where supported, subtitles and screen sizes.
- [ ] Test non-color feedback, focus order, remapped controls and reduced motion.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-ui](../unity-ui/SKILL.md)
- [unity-ugui](../unity-ugui/SKILL.md)
- [unity-input-correctness](../unity-input-correctness/SKILL.md)
- [unity-data-driven](../unity-data-driven/SKILL.md)
- [unity-save-system](../unity-save-system/SKILL.md)

---
name: unity-ugui
description: >
  Use for Unity UI (uGUI), Canvas, RectTransform, CanvasScaler, EventSystem, TextMeshPro, buttons, scroll views, menus, popups, HUD, safe areas and responsive runtime UI. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity uGUI, Canvas and TextMeshPro

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect the current UI framework and EventSystem/input module; retain uGUI when the project uses it. Do not migrate UI Toolkit or uGUI without a requirement.
2. Choose overlay, camera or world-space Canvas according to rendering/interaction needs; configure CanvasScaler, anchors and layout groups relative to the design resolution.
3. Use a safe-area container and recalculate on orientation, resolution or safe-area changes. Keep background art outside that container if intended to bleed to edges.
4. Keep view components responsible for rendering state and events; centralize screen/modal navigation only when needed. Pair runtime listener subscription and removal using stable delegates.
5. For modals, explicitly manage CanvasGroup alpha, interactable and blocksRaycasts, plus keyboard/gamepad focus and back action. Hide or disable blocking graphics when closed.
6. Use TMP fonts with required glyphs; pool large repeated views only when profiling justifies it. Avoid needless layout rebuilds and per-frame string formatting.

## Correctness patterns

### Responsive layout
- **WRONG:** Hard-coded pixels and offsets break on wide phones.
- **RIGHT:** Use anchors and scalable layout; convert Screen.safeArea to normalized anchors only when its parent spans the screen.

### Duplicate button action
- **WRONG:** AddListener on every enable without removal.
- **RIGHT:** Add/remove only the listener owned by the view; avoid RemoveAllListeners on shared buttons.

### Invisible overlay
- **WRONG:** Alpha zero still intercepts input.
- **RIGHT:** Set blocksRaycasts and interactable consistently with visibility; restore selected control after modal closes.

## Implementation notes

Safe-area anchor calculation (only for a full-screen parent RectTransform):
```csharp
Rect area = Screen.safeArea;
Vector2 size = new Vector2(Screen.width, Screen.height);
if (size.x > 0f && size.y > 0f)
{
    panel.anchorMin = area.min / size;
    panel.anchorMax = area.max / size;
    panel.offsetMin = Vector2.zero;
    panel.offsetMax = Vector2.zero;
}
```
`panel` is the configured safe-area child; call from a component when the screen geometry changes, not for every UI element.

## Verification checklist

- [ ] Test portrait/landscape, 4:3, 16:9, tall phone and notched devices.
- [ ] Open/close repeatedly; confirm one action per tap, correct modal focus and no click-through.
- [ ] Test long localized labels and mouse/touch/controller navigation.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-ui](../unity-ui/SKILL.md)
- [unity-ui-patterns](../unity-ui-patterns/SKILL.md)
- [unity-input](../unity-input/SKILL.md)
- [unity-localization-accessibility](../unity-localization-accessibility/SKILL.md)

## Official references

- https://docs.unity.com/en-us/engine/6000.3/manual/uitoolkits/ui-system-compare
- https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Screen-safeArea.html

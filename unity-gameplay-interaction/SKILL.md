---
name: unity-gameplay-interaction
description: >
  Use for object selection, dragging 2D/3D objects, pickups, inventory slots, placement, raycasting, triggers, interactables, highlighting and touch/mouse gameplay interaction. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Gameplay Interaction, Selection and Drag and Drop

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Define interaction ownership and states: idle, hover/selected, dragging, valid/invalid target, commit/cancel. Separate input capture, world query, rule validation and feedback.
2. Use UI pointer events for uGUI and EventSystem routing; use 2D or 3D physics queries with explicit masks for world objects. Block world interactions when UI owns the pointer.
3. For 3D drag, intersect a ray with a chosen plane or surface; preserve grab offset. For 2D, use camera projection and correct world depth/plane. Avoid assuming ScreenToWorldPoint z is world z.
4. Validate target rules independently of visual feedback; commit a move or pickup once, otherwise restore original state. Track pointer identity for multi-touch and cancel on interruption.
5. If physics is used, choose kinematic drag or forces deliberately and restore original body settings on release/cancel. Avoid teleporting dynamic bodies every render frame.
6. Use reusable interactable contracts only if multiple objects need the same behavior. Clear highlighting, selection and event subscriptions on destruction/unload.

## Correctness patterns

### UI click selects world object
- **WRONG:** Independent input handlers both process same click.
- **RIGHT:** Route ownership centrally and test pointer-specific UI filtering.

### Drag jumps
- **WRONG:** Object snaps to cursor center on begin.
- **RIGHT:** Store grab offset on interaction plane and use it consistently.

### Invalid drop duplicates item
- **WRONG:** Inventory mutates before target validation.
- **RIGHT:** Validate first; apply one transaction and restore previous state on cancel.

## Verification checklist

- [ ] Mouse and multi-touch, cancel, drag across UI, object destroyed mid-drag.
- [ ] Invalid targets, duplicate release events, occlusion, overlapping colliders.
- [ ] Different aspect ratios/camera angles and scene reload; verify no stuck highlights.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-physics-queries](../unity-physics-queries/SKILL.md)
- [unity-3d-math](../unity-3d-math/SKILL.md)
- [unity-input](../unity-input/SKILL.md)
- [unity-ugui](../unity-ugui/SKILL.md)
- [unity-object-pooling](../unity-object-pooling/SKILL.md)

---
name: unity-player-controller
description: >
  Use for character movement, Rigidbody/Rigidbody2D, CharacterController, platformer, top-down movement, jumping, ground detection, camera-relative movement and input-to-animation integration. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity 2D and 3D Player Controllers

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Identify dimensionality, movement type (physics-driven or kinematic), input system, coordinate plane and camera behavior. Choose one movement authority: Rigidbody2D/3D, CharacterController or explicit transform motion for nonphysics objects.
2. Sample input using configured update mode; buffer transient jump/press intent for the simulation step. Move physics bodies in FixedUpdate and use interpolation when appropriate.
3. Normalize or clamp diagonal input for constant speed where intended; project camera axes onto movement plane and handle near-zero vectors.
4. Use layer-filtered ground queries with appropriate shape and distance. Handle slopes, steps, ceilings, coyote time and jump buffering only when requested by game design.
5. For velocity-based movement preserve the vertical component when applying planar movement; do not combine root motion, transform writes and Rigidbody motion without an explicit contract.
6. Feed animation from resolved movement state, not just raw input. Separate movement tuning from input and camera presentation.

## Correctness patterns

### Missed jump
- **WRONG:** Read button-down only inside FixedUpdate when using frame-based input.
- **RIGHT:** Buffer press and consume once on physics tick; clear on pause/disable.

### Jitter
- **WRONG:** Move physics body through Transform each Update.
- **RIGHT:** Use the selected physics movement API in the correct update phase.

### Diagonal speed
- **WRONG:** Raw two-axis vector gives greater magnitude diagonally.
- **RIGHT:** Clamp magnitude while preserving analog input.

## Verification checklist

- [ ] Test 30/60/120 FPS, varied fixed timestep, diagonal and analog movement.
- [ ] Test slopes/edges, landing, jump buffering, blocked movement and scene restart.
- [ ] Test keyboard/controller/touch and camera changes if supported.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-input](../unity-input/SKILL.md)
- [unity-input-correctness](../unity-input-correctness/SKILL.md)
- [unity-physics](../unity-physics/SKILL.md)
- [unity-physics-queries](../unity-physics-queries/SKILL.md)
- [unity-3d-math](../unity-3d-math/SKILL.md)
- [unity-animation](../unity-animation/SKILL.md)

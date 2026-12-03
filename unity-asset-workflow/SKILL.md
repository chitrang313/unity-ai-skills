---
name: unity-asset-workflow
description: >
  Use for asset import, textures, sprites, models, audio, prefab variants, overrides, missing materials, serialized references, asset dependencies, GUID preservation and scene editing. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Asset Import, Prefab and Scene Workflow

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect asset type, importer, render pipeline, intended platform and current dependency references. Preserve source asset and .meta GUID when replacing content.
2. Choose texture compression, sprite pixels-per-unit, mesh scale, rig, material and audio settings based on target quality and measured memory. Do not apply blanket settings across assets.
3. Use prefab assets for reusable hierarchy; variants for intentional variations. Distinguish prefab asset edits from scene instance overrides; inspect nested prefab dependencies.
4. When adding Editor automation, use SerializedObject/SerializedProperty, Undo, appropriate dirty/save operations and PrefabUtility where applicable; preview broad changes and preserve existing overrides.
5. Check missing scripts, material/shader compatibility, importer-generated assets, sprite slices, colliders and animation bindings after reimport.
6. Keep runtime asset loading ownership explicit; defer to scene-assets for Addressables lifetime and release.

## Correctness patterns

### Pink material
- **WRONG:** Shader incompatible with project pipeline.
- **RIGHT:** Inspect shader and render pipeline; convert or assign compatible material without mass-changing unrelated assets.

### Variant lost overrides
- **WRONG:** Apply All overwrites shared prefab data.
- **RIGHT:** Apply only intended property overrides at the correct prefab level; verify dependents.

### Reimport breaks references
- **WRONG:** Replacing .meta creates new GUID.
- **RIGHT:** Keep .meta and verify subasset references if model/sprite internal IDs changed.

## Verification checklist

- [ ] Reopen modified prefab and scene; no missing references or unexpected overrides.
- [ ] Check 2D/3D target appearance, animation binding and collision.
- [ ] Verify import settings and GUIDs in diff; profile memory if changed.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-foundations](../unity-foundations/SKILL.md)
- [unity-scene-assets](../unity-scene-assets/SKILL.md)
- [unity-editor-tools](../unity-editor-tools/SKILL.md)
- [unity-version-control](../unity-version-control/SKILL.md)
- [unity-graphics](../unity-graphics/SKILL.md)

## Official references

- https://docs.unity3d.com/6000.3/Documentation/Manual/AssetMetadata.html

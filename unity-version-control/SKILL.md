---
name: unity-version-control
description: >
  Use for Git, branches, pull requests, merge conflicts, scene/prefab YAML, .meta GUIDs, Git LFS, project ignore rules and safe Unity repository changes. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Git and Version Control

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Inspect repository status and team conventions. Preserve uncommitted changes; never reset, clean or force-push unrelated work.
2. Track Assets with .meta files, Packages manifests/lock and ProjectSettings. Ignore generated caches/build outputs such as Library, Temp, Obj and Logs when appropriate; review ignore rules rather than blindly replacing them.
3. Move/rename assets via Unity or move the corresponding .meta file with the asset. Preserve GUIDs, serialized file IDs and references.
4. Use text serialization for mergeable scenes/prefabs when team policy permits. Resolve scene conflicts using a configured UnityYAMLMerge workflow or Editor, not arbitrary conflict-marker deletion.
5. Use Git LFS for large binary assets according to repository policy; confirm LFS objects are available in a fresh clone. Never commit keys, passwords or local machine configuration.
6. Review diff and imported scene/prefab state, compile and run tests before commit; keep related assets, scripts and metadata in the same change.

## Correctness patterns

### Missing script after move
- **WRONG:** Moving .cs without .meta creates a new GUID.
- **RIGHT:** Restore the original .meta and move both together; inspect affected assets.

### Scene conflict
- **WRONG:** Accepting both YAML sides blindly corrupts object relationships.
- **RIGHT:** Merge with semantic tooling or recreate the intended edits in Editor; check hierarchy and references.

### Large binary
- **WRONG:** Deleting a file from latest commit is assumed to remove history.
- **RIGHT:** Use team-approved LFS/history procedure; do not rewrite shared history without authorization.

## Verification checklist

- [ ] Fresh clone/import with exact Editor version, dependencies and LFS assets.
- [ ] Verify moved assets keep GUID and scene references.
- [ ] Inspect changed settings and confirm only intended files changed.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-asset-workflow](../unity-asset-workflow/SKILL.md)
- [unity-development-workflow](../unity-development-workflow/SKILL.md)
- [unity-build-release](../unity-build-release/SKILL.md)

## Official references

- https://docs.unity3d.com/6000.3/Documentation/Manual/AssetMetadata.html

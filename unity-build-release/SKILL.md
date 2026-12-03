---
name: unity-build-release
description: >
  Use for Build Profiles, player builds, Android/iOS/WebGL/desktop deployment, IL2CPP, build failures, scripting defines, CI, versioning, signing and release smoke tests. Based on Unity 6.3 LTS; adapt to the installed project version.
---

# Unity Build, CI and Release Validation

## Before implementation

Read the actual project configuration and related skills as needed. Follow existing project conventions and do not add dependencies or change unrelated assets without a concrete requirement.

## Workflow

1. Read ProjectVersion.txt, package lock, target platform and existing Build Profile/CI scripts. Use installed Editor and platform support; verify target-specific SDK/toolchain requirements.
2. Check scene inclusion, platform defines, asmdef filters, package compatibility, render pipeline, input backend, permissions, product identifier and version numbers.
3. Use development build for diagnostics; create separate release configuration, disable debug flags when appropriate, keep signing credentials out of source and inject via approved secret mechanism.
4. For CI, use a project-specific build method and batch mode logs, check process exit and BuildReport result; explicitly fail on errors. Archive build logs and matching symbols with the artifact.
5. For IL2CPP/AOT, exercise reflection/serialization paths and apply narrow preservation only when proven necessary; avoid indiscriminate stripping changes.
6. Install the exact output and smoke test first launch, core loop, UI, save/resume, network failure and performance. Verify store policy requirements separately for each release.

## Correctness patterns

### Editor works, player fails
- **WRONG:** Editor-only assembly leaks into runtime.
- **RIGHT:** Use Editor folders/asmdef platform filters and test actual target build.

### CI false success
- **WRONG:** Artifact exists even though build failed.
- **RIGHT:** Check BuildReport and exit status; prevent stale artifacts from being published.

### Missing serialized type
- **WRONG:** AOT/stripping removes reflective target.
- **RIGHT:** Reproduce in IL2CPP; preserve the specific type/member or use supported serialization.

## Verification checklist

- [ ] Clean build from fresh checkout with matching Editor; validate logs and artifact identity.
- [ ] Device/target smoke test; confirm release config and version.
- [ ] Verify failed build cannot publish a stale artifact.
- [ ] Record what was actually compiled/tested; report unavailable device or tool checks.

## Related skills

- [unity-platforms](../unity-platforms/SKILL.md)
- [unity-version-control](../unity-version-control/SKILL.md)
- [unity-testing](../unity-testing/SKILL.md)
- [unity-debugging](../unity-debugging/SKILL.md)

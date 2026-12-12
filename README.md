# Unity AI Skills — expanded daily-development edition

Based on the corrected 36-skill archive. Adds 13 focused skills and linked workflow checks to the original 36. Existing reference content is retained with narrow UI guidance corrections. No Failure Intelligence research system or automation is included.

## Use

Install the desired skill directories using your coding agent’s supported skill mechanism. Keep each directory beside its siblings so relative cross-skill links resolve. The root README is not automatically loaded by every agent.

Optional global instruction: Before modifying a Unity project, inspect the project version, package lock and existing conventions; load only relevant skills and their linked daily-development checks. Validate compile, tests and affected assets; report verification gaps.

## Installation

All **49 `unity-*` skill folders** live at the repository root. Keep all `unity-*` directories side-by-side inside your target `skills/` folder so relative cross-skill links resolve properly.

### Option 1: Using `npx skills` (Windows, macOS, Linux — requires Node.js)

- **Install globally (all projects):**
  ```sh
  npx skills add https://github.com/chitrang313/unity-ai-skills -g
  ```
- **Install into the current Unity project only:**
  ```sh
  npx skills add https://github.com/chitrang313/unity-ai-skills
  ```

### Option 2: Global Install via `git` (No Node.js required)

> **Note:** Replace `.gemini\config\skills` / `~/.gemini/config/skills` with `.agents\skills` / `~/.agents/skills` if your coding agent reads from `.agents/skills`.

#### Windows (Command Prompt / CMD)
```cmd
git clone --depth 1 https://github.com/chitrang313/unity-ai-skills "%TEMP%\unity-ai-skills" && mkdir "%USERPROFILE%\.gemini\config\skills" 2>nul & for /D %D in ("%TEMP%\unity-ai-skills\unity-*") do xcopy /E /I /Y "%~fD" "%USERPROFILE%\.gemini\config\skills\%~nxD" >nul && rmdir /S /Q "%TEMP%\unity-ai-skills"
```

#### Windows (PowerShell)
```powershell
$tmp = Join-Path $env:TEMP 'unity-ai-skills'
$dest = Join-Path $env:USERPROFILE '.gemini\config\skills'
if (Test-Path $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force }
git clone --depth 1 https://github.com/chitrang313/unity-ai-skills $tmp
New-Item -ItemType Directory -Path $dest -Force | Out-Null
Get-ChildItem -Path $tmp -Directory -Filter 'unity-*' | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $dest $_.Name) -Recurse -Force }
Remove-Item -LiteralPath $tmp -Recurse -Force
```

#### macOS / Linux (Terminal)
```bash
git clone --depth 1 https://github.com/chitrang313/unity-ai-skills /tmp/unity-ai-skills && mkdir -p ~/.gemini/config/skills && cp -R /tmp/unity-ai-skills/unity-* ~/.gemini/config/skills/ && rm -rf /tmp/unity-ai-skills
```

### Option 3: Project-Local Install (Recommended for Teams)

Run from your Unity project root (`.agents/skills/`):

- **Windows (CMD):**
  ```cmd
  git clone --depth 1 https://github.com/chitrang313/unity-ai-skills "%TEMP%\unity-ai-skills" && mkdir ".agents\skills" 2>nul & for /D %D in ("%TEMP%\unity-ai-skills\unity-*") do xcopy /E /I /Y "%~fD" ".agents\skills\%~nxD" >nul && rmdir /S /Q "%TEMP%\unity-ai-skills"
  ```
- **macOS / Linux (Terminal):**
  ```bash
  git clone --depth 1 https://github.com/chitrang313/unity-ai-skills /tmp/unity-ai-skills && mkdir -p .agents/skills && cp -R /tmp/unity-ai-skills/unity-* .agents/skills/ && rm -rf /tmp/unity-ai-skills
  ```

## Verify Installation

Confirm that all **49** `unity-*` folders exist and each contains a `SKILL.md` file:

- **Windows (CMD):**
  ```cmd
  dir /b "%USERPROFILE%\.gemini\config\skills\unity-*"
  dir /s /b "%USERPROFILE%\.gemini\config\skills\unity-*\SKILL.md" | find /c "SKILL.md"
  ```
  Expected count: `49` (for project-local install, replace `%USERPROFILE%\.gemini\config\skills` with `.agents\skills`).

- **Windows (PowerShell):**
  ```powershell
  (Get-ChildItem "$env:USERPROFILE\.gemini\config\skills\unity-*\SKILL.md").Count
  ```
  Expected output: `49`.

- **macOS / Linux (Terminal):**
  ```bash
  ls -d ~/.gemini/config/skills/unity-*
  ls ~/.gemini/config/skills/unity-*/SKILL.md | wc -l
  ```
  Expected count: `49` (for project-local install, replace `~/.gemini/config/skills` with `.agents/skills`).

After verifying the files on disk, start a **new conversation** (or reload your editor/agent) so the newly installed skills are discovered automatically.

## New skills

- [unity-development-workflow](unity-development-workflow/SKILL.md) — Unity Feature Development and Code Review
- [unity-debugging](unity-debugging/SKILL.md) — Unity Debugging and Root-Cause Analysis
- [unity-ugui](unity-ugui/SKILL.md) — Unity uGUI, Canvas and TextMeshPro
- [unity-object-pooling](unity-object-pooling/SKILL.md) — Unity Object Pooling
- [unity-internet-connectivity](unity-internet-connectivity/SKILL.md) — Unity Internet Connectivity and Offline State
- [unity-api-networking](unity-api-networking/SKILL.md) — Unity REST API and HTTP Networking
- [unity-mobile-lifecycle](unity-mobile-lifecycle/SKILL.md) — Unity Mobile Lifecycle and Interruptions
- [unity-version-control](unity-version-control/SKILL.md) — Unity Git and Version Control
- [unity-build-release](unity-build-release/SKILL.md) — Unity Build, CI and Release Validation
- [unity-asset-workflow](unity-asset-workflow/SKILL.md) — Unity Asset Import, Prefab and Scene Workflow
- [unity-player-controller](unity-player-controller/SKILL.md) — Unity 2D and 3D Player Controllers
- [unity-gameplay-interaction](unity-gameplay-interaction/SKILL.md) — Unity Gameplay Interaction, Selection and Drag and Drop
- [unity-localization-accessibility](unity-localization-accessibility/SKILL.md) — Unity Localization and Accessible Game UI

## Original skills

- [unity-2d](unity-2d/SKILL.md)
- [unity-3d-math](unity-3d-math/SKILL.md)
- [unity-ai-navigation](unity-ai-navigation/SKILL.md)
- [unity-animation](unity-animation/SKILL.md)
- [unity-async-patterns](unity-async-patterns/SKILL.md)
- [unity-audio](unity-audio/SKILL.md)
- [unity-cinemachine](unity-cinemachine/SKILL.md)
- [unity-data-driven](unity-data-driven/SKILL.md)
- [unity-ecs-dots](unity-ecs-dots/SKILL.md)
- [unity-editor-tools](unity-editor-tools/SKILL.md)
- [unity-foundations](unity-foundations/SKILL.md)
- [unity-game-architecture](unity-game-architecture/SKILL.md)
- [unity-game-loop](unity-game-loop/SKILL.md)
- [unity-graphics](unity-graphics/SKILL.md)
- [unity-input](unity-input/SKILL.md)
- [unity-input-correctness](unity-input-correctness/SKILL.md)
- [unity-level-design](unity-level-design/SKILL.md)
- [unity-lifecycle](unity-lifecycle/SKILL.md)
- [unity-lighting-vfx](unity-lighting-vfx/SKILL.md)
- [unity-mcp-orchestrator](unity-mcp-orchestrator/SKILL.md)
- [unity-multiplayer](unity-multiplayer/SKILL.md)
- [unity-npc-behavior](unity-npc-behavior/SKILL.md)
- [unity-packages-services](unity-packages-services/SKILL.md)
- [unity-performance](unity-performance/SKILL.md)
- [unity-physics](unity-physics/SKILL.md)
- [unity-physics-queries](unity-physics-queries/SKILL.md)
- [unity-platforms](unity-platforms/SKILL.md)
- [unity-procedural-gen](unity-procedural-gen/SKILL.md)
- [unity-save-system](unity-save-system/SKILL.md)
- [unity-scene-assets](unity-scene-assets/SKILL.md)
- [unity-scripting](unity-scripting/SKILL.md)
- [unity-state-machines](unity-state-machines/SKILL.md)
- [unity-testing](unity-testing/SKILL.md)
- [unity-ui](unity-ui/SKILL.md)
- [unity-ui-patterns](unity-ui-patterns/SKILL.md)
- [unity-xr](unity-xr/SKILL.md)

## Notes

- Unity 6.3 LTS is the documentation baseline, not a requirement to upgrade existing projects.
- Original metadata extensions are retained for compatibility; agent-specific discovery behavior may differ.
- UI selection and RPC guidance have been corrected; legacy examples remain for existing projects.
- The archive has been checked structurally. C# snippets and skill activation have not been executed in Unity or coding agents.
- No license was supplied in the base archive; verify redistribution rights before public publication.
- Agent Skills format: https://agentskills.io/specification

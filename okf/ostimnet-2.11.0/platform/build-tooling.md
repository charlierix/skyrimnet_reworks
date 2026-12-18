---
type: Build
title: "Build and Release Tooling"
description: "Agent-facing build and release skills with PowerShell scripts."
resource: ".agents/skills/ostimnet-build/SKILL.md"
tags: [build, release, powershell, skills]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Agent-facing build and release skills with PowerShell scripts. This concept documents 4 member source file(s): Documents (2); Asset Binaries (2).

# Member Files

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `.agents/skills/ostimnet-build/SKILL.md` | 3.1KB | 51 | 9 |
| `.agents/skills/ostimnet-release/SKILL.md` | 5.8KB | 91 | 9 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `.agents/skills/ostimnet-build/scripts/build.ps1` | 7.0KB | binary asset |
| `.agents/skills/ostimnet-release/scripts/prepare_release.ps1` | 17.4KB | binary asset |

# Document Contents

### `.agents/skills/ostimnet-build/SKILL.md`

- # OStimNet Build Runbook
- ## 1. Build Commands
- # Build SKSE C++ plugin (OStimNet.dll) after hygiene checks
- # Compile Papyrus scripts (Scripts/Source/*.psc -> Scripts/*.pex via Pyro / skyrimse.ppj)
- # Build Magelight UI frontend only (ui-src -> Magelight/OStimNet/views/OStimNet/)
- # Build all targets (OStimNet.dll, Papyrus scripts, and Magelight UI frontend)
- # Force CMake reconfigure (use after editing SKSE_Source/CMakeLists.txt or CMakePresets.json)
- ### Underlying Toolchain Paths (Reference Only)
- ### Locked Target DLL Behavior (Important)
- Versions documented: 1 — 1. Build Commands

### `.agents/skills/ostimnet-release/SKILL.md`

- # OStimNet Version Release Runbook
- ## How OStimNet Releases Work
- ## Release Preparation Steps
- ### 1. Inspect Changes Since Previous Release
- ### 2. Bump Version Metadata
- ### 3. Update `CHANGELOG.md` & Audit Requirements
- ### 4. Rebuild Compiled Binaries & Audit Papyrus
- ### 5. Run Full Pre-Release Audit
- ### 6. Hand-off Checklist (Never Auto-Commit or Auto-Tag)

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

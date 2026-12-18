---
type: Reference
title: "CommonLib Migration Guide"
description: "Instructions for migrating SKSE projects to the centralized CommonLib via environment variable."
resource: "COMMONLIB_MIGRATION.md"
tags: [commonlib, migration, skse]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Instructions for migrating SKSE projects to the centralized CommonLib via environment variable. This concept documents 1 member source file(s): Documents (1).

# Member Files

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `COMMONLIB_MIGRATION.md` | 4.1KB | 129 | 14 |

# Document Contents

### `COMMONLIB_MIGRATION.md`

- # Migrating SKSE Projects to Centralized CommonLib via Environment Variable
- ## 1. Update `CMakeLists.txt`
- # ---------------------------------------------------- #
- # CommonLib #
- # ---------------------------------------------------- #
- # Force static linking for all vcpkg dependencies
- ## 2. Update VS Code Settings (`.vscode/settings.json`)
- ## 3. Update VS Code Tasks (`.vscode/tasks.json`)
- ## 4. Remove the Git Submodule
- # 1. Untrack the submodule from the git index
- # 2. Remove .gitmodules (if CommonLib was the only submodule)
- # 3. Clean local git submodule config (if present)
- # 4. Delete the local submodule files and directory from disk
- ## 5. Verify the Setup
- Versions documented: 5 — 1. Update `CMakeLists.txt`; 2. Update VS Code Settings (`.vscode/settings.json`); 3. Update VS Code Tasks (`.vscode/tasks.json`); 4. Remove the Git Submodule; 5. Verify the Setup

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

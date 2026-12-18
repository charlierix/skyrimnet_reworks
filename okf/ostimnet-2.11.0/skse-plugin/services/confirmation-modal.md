---
type: Service
title: "Confirmation Modal"
description: "Consent confirmation modal pipeline for scene actions."
resource: "SKSE_Source/src/ConfirmationModal.cpp"
tags: [consent, modal, ui]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Confirmation modal service gating scene actions behind player confirmation prompts. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ConfirmationModal.cpp` | C++ Source | 35.8KB | 769 |
| `SKSE_Source/src/ConfirmationModal.h` | C++ Header | 2.2KB | 59 |

# Code Surface

### `SKSE_Source/src/ConfirmationModal.cpp`

- Types and enums (1): `ActionDisplayInfo`
- Key declarations (20): `IsPlayer`, `ToLowerCopy`, `out`, `transform`, `BuildCooldownKey`, `AppendDetailLine`, `BuildDeclineMsg`, `IsOnCooldown`, `lock`, `Reset`, `info`, `CheckAndSet`, `SetCooldown`, `SetCooldownAll`, `Show`, `error`, `warn`, `move`, `debug`, `MakeFunctionArguments`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ConfirmationModal.h`

- Types and enums (1): `ConfirmationModal`
- Key declarations (7): `GetSingleton`, `IsOnCooldown`, `Reset`, `CheckAndSet`, `Show`, `SetCooldown`, `SetCooldownAll`
- Namespaces: `OStimNet`

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


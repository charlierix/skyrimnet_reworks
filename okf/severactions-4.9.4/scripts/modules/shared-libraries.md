---
type: Script-Module
title: "Shared helper libraries"
description: "Cross-cutting helper libraries: follower framework, IED, leash, messaging and walk animations."
resource: "00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Cross-cutting helper libraries: follower framework, IED, leash, messaging and walk animations. This concept documents 10 member source file(s): Papyrus Script Sources (5); Compiled Papyrus Scripts (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc` | ? | 12 | 0 | 0 | 257 |
| `00 Core/Source/Scripts/SeverActions_IEDLib.psc` | ? | 2 | 0 | 0 | 18 |
| `00 Core/Source/Scripts/SeverActions_LeashLib.psc` | ? | 14 | 0 | 0 | 351 |
| `00 Core/Source/Scripts/SeverActions_SkyMessageLib.psc` | ? | 5 | 0 | 0 | 30 |
| `00 Core/Source/Scripts/SeverActions_WalkLib.psc` | ? | 3 | 0 | 0 | 87 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_FollowerFrameworkLib.pex` | 12.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_IEDLib.pex` | 1.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_LeashLib.pex` | 14.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SkyMessageLib.pex` | 1.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_WalkLib.pex` | 4.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc`

`ScriptName SeverActions_FollowerFrameworkLib extends (none)`

- Functions (12): HasSFF, IsSerana, RecruitViaVanillaDialogue, SeatViaVanillaDialogue, DismissViaVanillaDialogue, VanillaFollowerAlias, ReleaseVanillaSeat, RecruitSerana, DismissSerana, WaitSerana, ResumeSerana, ReseatExternal
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_IEDLib.psc`

`ScriptName SeverActions_IEDLib extends (none)`

- Functions (2): Hide, Show
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_LeashLib.psc`

`ScriptName SeverActions_LeashLib extends (none)`

- Functions (14): Active, WristAvailable, WarnIfOutdated, ArmorForStyle, RemoveHandLeashFrom, RemoveLeashArmor, Attach, Detach, AnchorAtPosition, DisconnectHolderless, HolderOf, TetherWord ... (+2 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_SkyMessageLib.psc`

`ScriptName SeverActions_SkyMessageLib extends (none)`

- Functions (5): Show, ShowNonBlocking, IsResultAvailable, GetResultIndex, Delete
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_WalkLib.psc`

`ScriptName SeverActions_WalkLib extends (none)`

- Functions (3): WalkToReference, WalkToReferenceAt, _FlatDistance
- Events (0): -
- States (0): -
- Properties (0): -

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

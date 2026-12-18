---
type: Script group
title: "Library Scripts"
description: "Reusable Papyrus libraries: furniture, walking, leash, IED, follower-framework and NFF helpers."
resource: "00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc"
tags: [papyrus, libraries, utilities]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Reusable Papyrus libraries: furniture, walking, leash, IED, follower-framework and NFF helpers. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc` | ? | 12 | 0 | 0 | 257 |
| `00 Core/Source/Scripts/SeverActions_FurnitureLib.psc` | ? | 13 | 0 | 0 | 254 |
| `00 Core/Source/Scripts/SeverActions_IEDLib.psc` | ? | 2 | 0 | 0 | 18 |
| `00 Core/Source/Scripts/SeverActions_LeashLib.psc` | ? | 14 | 0 | 0 | 351 |
| `00 Core/Source/Scripts/SeverActions_NFFLib.psc` | ? | 7 | 0 | 0 | 131 |
| `00 Core/Source/Scripts/SeverActions_WalkLib.psc` | ? | 3 | 0 | 0 | 87 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_FollowerFrameworkLib.pex` | 12.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_FurnitureLib.pex` | 9.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_IEDLib.pex` | 1.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_LeashLib.pex` | 14.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_NFFLib.pex` | 6.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_WalkLib.pex` | 4.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_FollowerFrameworkLib.psc`

`ScriptName SeverActions_FollowerFrameworkLib extends (none)`

- Functions (12): HasSFF, IsSerana, RecruitViaVanillaDialogue, SeatViaVanillaDialogue, DismissViaVanillaDialogue, VanillaFollowerAlias, ReleaseVanillaSeat, RecruitSerana, DismissSerana, WaitSerana, ResumeSerana, ReseatExternal
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_FurnitureLib.psc`

`ScriptName SeverActions_FurnitureLib extends (none)`

- Functions (13): UsePackage, TargetKeyword, GetFurnitureByFormIDForActor, CanUse, UseRef, UseRefAsSeatMate, _UseRefAt, UseNearest, IsUsing, CanStop, Stop, CleanupFor ... (+1 more, see source)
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

### `00 Core/Source/Scripts/SeverActions_NFFLib.psc`

`ScriptName SeverActions_NFFLib extends (none)`

- Functions (7): GetNFFController, _InvalidateTrackOnlyCache, NFFWait, NFFResume, NFFSparFaction, NFFDismiss, NFFRecruit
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

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

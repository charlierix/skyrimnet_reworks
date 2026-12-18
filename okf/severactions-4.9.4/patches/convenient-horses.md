---
type: Patch
title: "Convenient Horses patch"
description: "ESP patch plus Papyrus glue script SAPatch_ConvenientHorses (source and compiled)."
resource: "Patches/Convenient Horses/Source/Scripts/SAPatch_ConvenientHorses.psc"
tags: [patch, papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

ESP patch plus Papyrus glue script SAPatch_ConvenientHorses (source and compiled). This concept documents 3 member source file(s): Papyrus Script Sources (1); Compiled Papyrus Scripts (1); Asset Binaries (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Patches/Convenient Horses/Source/Scripts/SAPatch_ConvenientHorses.psc` | Quest | 10 | 4 | 0 | 262 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `Patches/Convenient Horses/Scripts/SAPatch_ConvenientHorses.pex` | 9.7KB | compiled Papyrus counterpart |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `Patches/Convenient Horses/SeverActions - Convenient Horses.esp` | 258B | compiled game plugin |

# Script Interfaces

### `Patches/Convenient Horses/Source/Scripts/SAPatch_ConvenientHorses.psc`

`ScriptName SAPatch_ConvenientHorses extends Quest`

- Functions (10): _RegisterEvents, _ChQuest, _Parked, _Keeps, _MaySeat, _FreeSlots, _Sweep, _Seat, _SeatIn, _Release
- Events (4): OnInit, OnUpdate, OnSARosterChanged, OnSAFollowerParked
- States (0): -
- Properties (2): kSlots, kPollSeconds

# Related

- [Companion & social modules](/scripts/modules/companions-social.md) — The patch glues horse-mounted travel into the follower flows

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

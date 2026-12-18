---
type: Addon system
title: "Hearth Addon Payload"
description: "Severs Hearth addon payload: native plugin, ESP, quest seq, camp script and module configuration."
resource: "99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json"
tags: [hearth, addon, esp, skse]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Severs Hearth addon payload: native plugin, ESP, quest seq, camp script and module configuration. This concept documents 7 member source file(s): Papyrus Script Sources (1); Compiled Papyrus Scripts (1); Dataset Files (1); Config Files (1); Asset Binaries (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `99 Sever's Hearth/00 Core/Source/Scripts/SeversHearth_Camp.psc` | Quest | 148 | 21 | 0 | 2416 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `99 Sever's Hearth/00 Core/Scripts/SeversHearth_Camp.pex` | 69.1KB | compiled Papyrus counterpart |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json` | 693B | object (8 keys) |

## Config Files

| File | Size | Sections |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.toml` | 177B | 3 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.dll` | 1.1MB | native SKSE plugin binary |
| `99 Sever's Hearth/00 Core/SeversHearth.esp` | 46.3KB | compiled game plugin |
| `99 Sever's Hearth/00 Core/seq/SeversHearth.seq` | 8B | Sequencer file |

# Script Interfaces

### `99 Sever's Hearth/00 Core/Source/Scripts/SeversHearth_Camp.psc`

`ScriptName SeversHearth_Camp extends Quest`

- Functions (148): RegisterCampEvents, MarkCampOnMap, UnmarkCampOnMap, _PushCampMarkedToPrisma, _ParkAfterJourney, EstablishCamp, _DisengageForTravel, GoToCamp, BreakCamp, EnterPlacementMode, _RotatePlacement, ConfirmPlacement ... (+136 more, see source)
- Events (21): OnInit, OnPrismaCampSandboxPref, OnFollowerCalledByPlayer, OnPrismaToggleCampMarker, OnTravelCompleteFromSA, OnPrismaBreakCamp, OnPrismaTravelToCamp, OnPrismaSetupCamp, OnPrismaSetupSmallCamp, OnPrismaRepositionCamp, OnUpdate, OnKeyDown, OnPlacementInputEvent, OnPrismaSetupBase, OnPrismaRepositionBase, OnPrismaBreakBase, OnPrismaPromoteToBase, OnPrismaTravelToBase, OnPrismaUpgradeBase, OnPrismaCampFactionSkin
- States (0): -
- Properties (22): CampSandboxPackage, SandboxOnEstablish, CampLocation, CampMapMarker, SandboxedActorTracking, SandboxedActorCount, BaseSandboxedActorTracking, BaseSandboxedActorCount, CampRestoreHungerDelta, CampRestoreFatigueDelta, CampRestoreColdDelta, TentSideOffset, TreeBlockRadius, FireBlockRadius, or, JOURNEY_TRACKED_KEY, JOURNEY_HANDLE_KEY, UseFadeToBlack, FadeOutSeconds, FadeInSeconds, CampOccupantMaxDistance, CAMP_OCCUPANT_RADIUS

# Dataset Schemas

### `99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json`

- Root: object (8 keys)
- `id` -> str
- `version` -> str
- `name` -> str
- `group` -> str
- `requires` -> array (1 entries)
- `scripts` -> array (1 entries)
- `yamls` -> array (8 entries)
- `scriptStamps` -> object (1 keys)

# Config Files

### `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.toml`

```ini
[Info]
Name = "SeversHearthNative"
Author = "Severause"
Version = "0.1.1"

[Compatibility]
MinimumSKSEVersion = 131
MinimumSkyrimVersion = 353

[Features]
AddressLibrary = true
```

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Script-Module
title: "Camp quest script"
description: "SeversHearth_Camp camping quest script (.psc + compiled .pex)."
resource: "99 Sever's Hearth/00 Core/Source/Scripts/SeversHearth_Camp.psc"
tags: [hearth, papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

SeversHearth_Camp camping quest script (.psc + compiled .pex). This concept documents 2 member source file(s): Papyrus Script Sources (1); Compiled Papyrus Scripts (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `99 Sever's Hearth/00 Core/Source/Scripts/SeversHearth_Camp.psc` | Quest | 148 | 21 | 0 | 2416 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `99 Sever's Hearth/00 Core/Scripts/SeversHearth_Camp.pex` | 69.1KB | compiled Papyrus counterpart |

# Script Interfaces

### `99 Sever's Hearth/00 Core/Source/Scripts/SeversHearth_Camp.psc`

`ScriptName SeversHearth_Camp extends Quest`

- Functions (148): RegisterCampEvents, MarkCampOnMap, UnmarkCampOnMap, _PushCampMarkedToPrisma, _ParkAfterJourney, EstablishCamp, _DisengageForTravel, GoToCamp, BreakCamp, EnterPlacementMode, _RotatePlacement, ConfirmPlacement ... (+136 more, see source)
- Events (21): OnInit, OnPrismaCampSandboxPref, OnFollowerCalledByPlayer, OnPrismaToggleCampMarker, OnTravelCompleteFromSA, OnPrismaBreakCamp, OnPrismaTravelToCamp, OnPrismaSetupCamp, OnPrismaSetupSmallCamp, OnPrismaRepositionCamp, OnUpdate, OnKeyDown, OnPlacementInputEvent, OnPrismaSetupBase, OnPrismaRepositionBase, OnPrismaBreakBase, OnPrismaPromoteToBase, OnPrismaTravelToBase, OnPrismaUpgradeBase, OnPrismaCampFactionSkin
- States (0): -
- Properties (22): CampSandboxPackage, SandboxOnEstablish, CampLocation, CampMapMarker, SandboxedActorTracking, SandboxedActorCount, BaseSandboxedActorTracking, BaseSandboxedActorCount, CampRestoreHungerDelta, CampRestoreFatigueDelta, CampRestoreColdDelta, TentSideOffset, TreeBlockRadius, FireBlockRadius, or, JOURNEY_TRACKED_KEY, JOURNEY_HANDLE_KEY, UseFadeToBlack, FadeOutSeconds, FadeInSeconds, CampOccupantMaxDistance, CAMP_OCCUPANT_RADIUS

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

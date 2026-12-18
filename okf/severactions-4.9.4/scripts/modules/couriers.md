---
type: Script-Module
title: "Courier modules"
description: "Courier dispatch and delivery flows."
resource: "00 Core/Source/Scripts/SeverActions_Courier.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Courier dispatch and delivery flows. This concept documents 4 member source file(s): Papyrus Script Sources (2); Compiled Papyrus Scripts (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Courier.psc` | Quest | 21 | 4 | 0 | 601 |
| `00 Core/Source/Scripts/SeverActions_Mod_Couriers.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 71 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Courier.pex` | 21.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Couriers.pex` | 2.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Courier.psc`

`ScriptName SeverActions_Courier extends Quest`

- Functions (21): Maintenance, _RegisterEvents, _TravelKW, DebugMsg, ChronoArm, _ClearCourierHolds, DispatchCourier, ActiveCourierLive, QueueHasUrgent, TryDispatchQueuedCourier, _DispatchFirstLetter, _IsMoot ... (+9 more, see source)
- Events (4): OnInit, OnChronoTick_Courier, OnTravelComplete, OnVentureLetter
- States (0): -
- Properties (8): FID_TRAVEL_TARGET_KW, FID_SANDBOX_PKG, SPEED_JOG, TRAVEL_PACKAGE_PRIORITY, TRAVEL_OPTIONS_DEFAULT, TICK_INTERVAL, JOURNEY_TAG, CourierMinIntervalDays

### `00 Core/Source/Scripts/SeverActions_Mod_Couriers.psc`

`ScriptName SeverActions_Mod_Couriers extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceInt
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

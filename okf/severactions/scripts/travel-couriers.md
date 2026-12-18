---
type: Script group
title: "Travel and Courier Scripts"
description: "Travel and courier scripts: journeys, travel core and courier dispatch."
resource: "00 Core/Source/Scripts/SeverActions_Courier.psc"
tags: [papyrus, travel, couriers]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Travel and courier scripts: journeys, travel core and courier dispatch. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Courier.psc` | Quest | 18 | 4 | 0 | 526 |
| `00 Core/Source/Scripts/SeverActions_Mod_Couriers.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 71 |
| `00 Core/Source/Scripts/SeverActions_Mod_Travel.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 108 |
| `00 Core/Source/Scripts/SeverActions_Mod_TravelCore.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 77 |
| `00 Core/Source/Scripts/SeverActions_Travel.psc` | Quest | 102 | 9 | 0 | 1403 |
| `00 Core/Source/Scripts/SeverActions_TravelCore.psc` | Quest | 39 | 6 | 0 | 881 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Courier.pex` | 19.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Couriers.pex` | 2.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Travel.pex` | 4.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_TravelCore.pex` | 3.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Travel.pex` | 38.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_TravelCore.pex` | 34.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Courier.psc`

`ScriptName SeverActions_Courier extends Quest`

- Functions (18): Maintenance, _RegisterEvents, _TravelKW, DebugMsg, ChronoArm, _ClearCourierHolds, DispatchCourier, ActiveCourierLive, QueueHasUrgent, TryDispatchQueuedCourier, _DispatchFirstLetter, CourierBlockedWorldspace ... (+6 more, see source)
- Events (4): OnInit, OnChronoTick_Courier, OnTravelComplete, OnVentureLetter
- States (0): -
- Properties (8): FID_TRAVEL_TARGET_KW, FID_SANDBOX_PKG, SPEED_JOG, TRAVEL_PACKAGE_PRIORITY, TRAVEL_OPTIONS_DEFAULT, TICK_INTERVAL, JOURNEY_TAG, CourierMinIntervalDays

### `00 Core/Source/Scripts/SeverActions_Mod_Couriers.psc`

`ScriptName SeverActions_Mod_Couriers extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceInt
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Travel.psc`

`ScriptName SeverActions_Mod_Travel extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, ServiceBool, ServiceString
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_TravelCore.psc`

`ScriptName SeverActions_Mod_TravelCore extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Travel.psc`

`ScriptName SeverActions_Travel extends Quest`

- Functions (102): OnGameLoaded, RegisterEvents, DisengageOverridesForTravel, GetTravelPoolQuest, SweepStalePoolSeats, EnsureCourierEvents, GetNearestThug, CheckAmbushApproach, BeginAmbushStandoff, GetBanditFaction, GetHiredBladeFaction, StripThugPackages ... (+90 more, see source)
- Events (9): OnInit, OnTravelSlotClaimed, OnTravelAliasForceClear, OnTravelSlotReleased, OnTravelMarkersToggle, OnTravelPromptResult, OnChronoTick_Travel, OnVerb_Travel, OnHotkey_Travel
- States (0): -
- Properties (26): TravelAlias00, TravelAlias01, TravelAlias02, TravelAlias03, TravelAlias04, TravelTargetKeyword, TravelPackage, TravelPackageWalk, TravelPackageJog, TravelPackageRun, SandboxPackage, SPEED_WALK, SPEED_JOG, SPEED_RUN, ArrivalDistance, UpdateInterval, TravelPackagePriority, EnableDebugMessages, TravelMapMarkersEnabled, TravelActionCooldownSeconds, TRAVEL_OPTIONS_DEFAULT, TRAVEL_OPTIONS_LONGRANGE, TRAVEL_OPTIONS_QUIETLONG, StewardVisitPriority ... (+2 more)

### `00 Core/Source/Scripts/SeverActions_TravelCore.psc`

`ScriptName SeverActions_TravelCore extends Quest`

- Functions (39): Instance, BeginJourney, CancelJourney, CancelAllJourneys, SetSpeed, GetSpeed, NotifySpokenTo, JourneyCount, JourneyActor, JourneyLine, StripTravelOverrides, Maintenance ... (+27 more, see source)
- Events (6): OnTravelSpeedChanged, OnTravelComplete, OnTravelGreet, OnChronoTick_TravelCore, OnTravelWaitPinClear, OnInit
- States (0): -
- Properties (22): FID_TRAVEL_TARGET_KW, FID_SANDBOX_PKG, FID_PKG_WALK, FID_PKG_JOG, FID_PKG_RUN, FID_PKG_DEFAULT, FID_PKG_LEGACY_WALK, FID_PKG_LEGACY_RUN, TRAVEL_PACKAGE_PRIORITY, ARRIVAL_DISTANCE, DEFAULT_WAIT_HOURS, MIN_WAIT_HOURS, MAX_WAIT_HOURS, TRAVEL_OPTIONS_LONGRANGE, SPEED_WALK, SPEED_JOG, SPEED_RUN, WAIT_PIN_FIRST_ALIAS, WAIT_PIN_COUNT, GREET_LINE_SECONDS, JOURNEY_TAG, GREET_PENDING_KEY

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

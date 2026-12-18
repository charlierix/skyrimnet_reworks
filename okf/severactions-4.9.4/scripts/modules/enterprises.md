---
type: Script-Module
title: "Enterprises modules"
description: "Enterprise/business system and its module bridge."
resource: "00 Core/Source/Scripts/SeverActions_Enterprises.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Enterprise/business system and its module bridge. This concept documents 4 member source file(s): Papyrus Script Sources (2); Compiled Papyrus Scripts (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Enterprises.psc` | Quest | 62 | 23 | 0 | 1734 |
| `00 Core/Source/Scripts/SeverActions_Mod_Enterprises.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 54 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Enterprises.pex` | 65.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Enterprises.pex` | 2.4KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Enterprises.psc`

`ScriptName SeverActions_Enterprises extends Quest`

- Functions (62): _Gold, Maintenance, _TravelKW, _FM, DebugMsg, _FollowQuest, _FollowAlias, _DisengageForTravel, _ClearTravelQuietly, _MigrateRenownCap, _MigrateCampCuts, ApplyFinalAuditCourtPackage ... (+50 more, see source)
- Events (23): OnInit, OnLevySquadDwell, OnLevyLeave, OnFinalAuditEscortMode, OnFinalAuditDeployed, OnFinalAuditApproach, OnFinalAuditStandDown, OnFinalAuditDisbanded, OnFinalAuditArrived, OnStewardVisitTravel, OnStewardVisitArrived, OnStewardVisitEnd, OnFinalAuditTravel, OnFinalAuditTravelAbort, OnTravelComplete, OnVentureDeparted, OnCampMusterEvent, OnCampMemberSeen, OnCampMemberDied, OnCampReleased
- States (0): -
- Properties (14): FID_TRAVEL_TARGET_KW, SPEED_WALK, SPEED_JOG, ARRIVAL_DISTANCE, TRAVEL_PACKAGE_PRIORITY, TRAVEL_OPTIONS_QUIETLONG, STEWARD_VISIT_PRIORITY, AUDIT_FOLLOW_HANDOFF, FOLLOW_QUEST_FORMID, FOLLOW_POOL_SIZE, CAMP_PERSIST_QUEST_FORMID, CAMP_PERSIST_POOL_SIZE, RETAINER_PERSIST_QUEST_FORMID, RETAINER_PERSIST_POOL_SIZE

### `00 Core/Source/Scripts/SeverActions_Mod_Enterprises.psc`

`ScriptName SeverActions_Mod_Enterprises extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

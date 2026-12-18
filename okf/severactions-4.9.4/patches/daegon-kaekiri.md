---
type: Patch
title: "Daegon Kaekiri integration"
description: "Integration patch: quest/alias/hug/utility scripts (source), compiled twins, native-ext build stub and README (11 files)."
resource: "Patches/Daegon Kaekiri/Source/BuildStubs/SeverActionsNativeExt.psc"
tags: [patch, papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Integration patch: quest/alias/hug/utility scripts (source), compiled twins, native-ext build stub and README (11 files). This concept documents 11 member source file(s): Papyrus Script Sources (8); Compiled Papyrus Scripts (2); Documents (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Patches/Daegon Kaekiri/Source/BuildStubs/SeverActionsNativeExt.psc` | ? | 1 | 0 | 0 | 16 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101DaeHugScript.psc` | Quest | 1 | 0 | 0 | 18 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonController.psc` | Quest | 10 | 0 | 0 | 191 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonCustomOutfitContainerScript.psc` | ObjectReference | 2 | 2 | 0 | 48 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonQuestAliasScript.psc` | ReferenceAlias | 3 | 8 | 0 | 196 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonUtilityScript.psc` | ? | 3 | 2 | 0 | 57 |
| `Patches/Daegon Kaekiri/Source/Scripts/k101PlayerAliasLoaderScript.psc` | ReferenceAlias | 5 | 5 | 0 | 128 |
| `Patches/Daegon Kaekiri/Source/Scripts/ww42hugfollowerscript.psc` | Quest | 1 | 0 | 0 | 7 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `Patches/Daegon Kaekiri/Scripts/k101DaegonQuestAliasScript.pex` | 6.0KB | compiled Papyrus counterpart |
| `Patches/Daegon Kaekiri/Scripts/k101PlayerAliasLoaderScript.pex` | 4.4KB | compiled Papyrus counterpart |

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `Patches/Daegon Kaekiri/README.md` | 2.8KB | 69 | 8 |

# Script Interfaces

### `Patches/Daegon Kaekiri/Source/BuildStubs/SeverActionsNativeExt.psc`

`ScriptName SeverActionsNativeExt extends (none)`

- Functions (1): Native_Outfit_IsActivelyManaged
- Events (0): -
- States (0): -
- Properties (0): -

### `Patches/Daegon Kaekiri/Source/Scripts/k101DaeHugScript.psc`

`ScriptName k101DaeHugScript extends Quest`

- Functions (1): HugFollower
- Events (0): -
- States (0): -
- Properties (1): WW42HugFollower

### `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonController.psc`

`ScriptName k101DaegonController extends Quest`

- Functions (10): DismissFollower, DismissMoondancer, DismissMoondancerTemporarily, FollowerFollow, FollowerWait, MoondancerPlayerMaintenanceOnFastTravel, MoondancerPlayerMaintenanceOnLocationChange, MoveDismissalFireboltXMarker, SetFollower, SummonMoondancer
- Events (0): -
- States (0): -
- Properties (24): CurrentFollowerFaction, CurrentHireling, DismissedFollowerActor, DismissedFollowerFaction, FollowerAlias, FollowerDismissMessage, FollowerDismissMessageCompanions, FollowerDismissMessageCompanionsFemale, FollowerDismissMessageCompanionsMale, FollowerDismissMessageWait, FollowerDismissMessageWedding, FollowerRecruited, HirelingRehireScript, PlayerRef, iFollowerDismiss, k101DaegonHomeXMarker, k101DaegonIsGoingHome, k101DaegonRidableWorldSpaces, k101DaegonRideHorse, k101DaegonWasRiding, k101Moondancer, k101MoondancerHomeXMarker, k101MoondancerTeleportSpell, k101PlayerOffsetXMarker

### `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonCustomOutfitContainerScript.psc`

`ScriptName k101DaegonCustomOutfitContainerScript extends ObjectReference`

- Functions (2): EquipCustomOutfit, EquipDefaultOutfit
- Events (2): OnItemAdded, OnItemRemoved
- States (0): -
- Properties (5): k101Daegon, k101DaegonAmulet, k101DaegonBoots, k101DaegonCuirass, k101DaegonGauntlets

### `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonQuestAliasScript.psc`

`ScriptName k101DaegonQuestAliasScript extends ReferenceAlias`

- Functions (3): OnMagicEffectApplyEx, CheckRat, IsSeverActionsActivelyManagingOutfit
- Events (8): OnDeath, OnEnterBleedout, OnItemAdded, OnItemRemoved, OnLoad, OnLocationChange, OnObjectUnequipped, OnUnload
- States (0): -
- Properties (15): CurrentFollowerFaction, CurrentHireling, FollowerDismissMessage, PlayerRef, Torch01, k101DaeLantern, k101DaegonCourageTopic, k101DaegonCustomOutfitContainerRef, k101DaegonDagger, k101DaegonDaggerUnequipTopic, k101DaegonHealedByPlayerTopic, k101DaegonRatticus, k101DaegonSpellsWithReactions, k101LanternIsEquipped, k101Rat

### `Patches/Daegon Kaekiri/Source/Scripts/k101DaegonUtilityScript.psc`

`ScriptName k101DaegonUtilityScript extends (none)`

- Functions (3): ChangeFace, GetHeadNode, GetFlowerGirls
- Events (2): onBeginState, onEndState
- States (0): -
- Properties (0): -

### `Patches/Daegon Kaekiri/Source/Scripts/k101PlayerAliasLoaderScript.psc`

`ScriptName k101PlayerAliasLoaderScript extends ReferenceAlias`

- Functions (5): OnMenuClose, OnMenuOpen, CheckForInstalledGYH, Initialize, IsSeverActionsFollower
- Events (5): OnDeath, OnInit, OnLocationChange, OnPlayerFastTravelEnd, OnPlayerLoadGame
- States (0): -
- Properties (10): CurrentFollowerFaction, FollowerRef, HugDialogueQuest, IsGYHInstalled, k101DaegonCustomOutfitContainerRef, k101DaegonFollower, k101DaegonLockpickingTopic, k101DaegonPlayerDeathTopic, k101DaegonSummon, k101PlayerPickpocketTrackerAbility

### `Patches/Daegon Kaekiri/Source/Scripts/ww42hugfollowerscript.psc`

`ScriptName ww42hugfollowerscript extends Quest`

- Functions (1): HugActor
- Events (0): -
- States (0): -
- Properties (0): -

# Document Contents

### `Patches/Daegon Kaekiri/README.md`

- # Daegon Kaekiri — SeverActions Compatibility Patch
- ## What this fixes
- ## Root cause
- ## Fix
- ## Files shipped
- ## Installation
- ## Uninstall
- ## Verifying it's active (in-game)

# Citations

All 11 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

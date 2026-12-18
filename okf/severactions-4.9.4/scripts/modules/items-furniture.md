---
type: Script-Module
title: "Items & furniture modules"
description: "Item handling, looting and furniture-use systems."
resource: "00 Core/Source/Scripts/SeverActions_Furniture.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Item handling, looting and furniture-use systems. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Furniture.psc` | Quest | 14 | 2 | 0 | 144 |
| `00 Core/Source/Scripts/SeverActions_FurnitureLib.psc` | ? | 13 | 0 | 0 | 254 |
| `00 Core/Source/Scripts/SeverActions_Loot.psc` | Quest | 57 | 6 | 0 | 1860 |
| `00 Core/Source/Scripts/SeverActions_Mod_Items.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 107 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Furniture.pex` | 4.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_FurnitureLib.pex` | 9.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Loot.pex` | 60.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Items.pex` | 4.4KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Furniture.psc`

`ScriptName SeverActions_Furniture extends Quest`

- Functions (14): Maintenance, RegisterEvents, GetFurnitureByFormIDForActor, UseFurniture_IsEligible, UseFurniture_Execute, UseFurnitureRef_Execute, StopUsingFurniture_IsEligible, StopUsingFurniture_Execute, GetInstance, UseFurniture_Global_IsEligible, UseFurniture_Global_Execute, StopUsingFurniture_Global_IsEligible ... (+2 more, see source)
- Events (2): OnInit, OnNativeFurnitureCleanup
- States (0): -
- Properties (2): SeverActions_UseFurniturePackage, SeverActions_FurnitureTargetKeyword

### `00 Core/Source/Scripts/SeverActions_FurnitureLib.psc`

`ScriptName SeverActions_FurnitureLib extends (none)`

- Functions (13): UsePackage, TargetKeyword, GetFurnitureByFormIDForActor, CanUse, UseRef, UseRefAsSeatMate, _UseRefAt, UseNearest, IsUsing, CanStop, Stop, CleanupFor ... (+1 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Loot.psc`

`ScriptName SeverActions_Loot extends Quest`

- Functions (57): InitializeDiaryEvents, WalkToReference, EscapeJsonString, ToLowerCase, _StripLeadingArticle, GetContainerByRefID, PickUpItem_IsEligible, PickUpItem_Execute, LootContainer_IsEligible, LootContainer_Execute, TryPickLock, SearchContainer_Execute ... (+45 more, see source)
- Events (6): OnCombatSpoils, OnDiaryCancelled, OnLetterWritten, OnDiaryEntrySelected, OnChronoTick_Loot, OnVerb_Items
- States (0): -
- Properties (21): INTERACTION_DISTANCE, READING_TEXT_PARTS, BookReader, BookReadingStartTime, BookReadingTimeout, BookReadingContinueDelay, BookReadingUpdateInterval, BookReadMode, IdleGive, IdleTake, IdlePickUpItem, IdleSearchingChest, IdleLootBody, IdleForceDefaultState, IdleDrinkPotion, IdleEatSoup, IdleBook_Reading, IdleBook_ReadingSitting, IdleNoteRead, GoToRefPackage, TargetRefAlias

### `00 Core/Source/Scripts/SeverActions_Mod_Items.psc`

`ScriptName SeverActions_Mod_Items extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

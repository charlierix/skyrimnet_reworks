---
type: Script group
title: "Outfit Scripts"
description: "Outfit scripts: outfit management, aliases and slot handling."
resource: "00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc"
tags: [papyrus, outfit, slots]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Outfit scripts: outfit management, aliases and slot handling. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 87 |
| `00 Core/Source/Scripts/SeverActions_Outfit.psc` | Quest | 79 | 29 | 0 | 4147 |
| `00 Core/Source/Scripts/SeverActions_OutfitAlias.psc` | ReferenceAlias | 5 | 6 | 0 | 370 |
| `00 Core/Source/Scripts/SeverActions_OutfitSlot.psc` | Quest | 46 | 0 | 0 | 2265 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Mod_Outfit.pex` | 3.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Outfit.pex` | 136.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_OutfitAlias.pex` | 8.7KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_OutfitSlot.pex` | 69.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc`

`ScriptName SeverActions_Mod_Outfit extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Outfit.psc`

`ScriptName SeverActions_Outfit extends Quest`

- Functions (79): GetInstance, GetSlotScript, PlayEquipAnimation, PlayUnequipAnimation, GetEquipAnimEvent, GetUnequipAnimEvent, GetAnimDelay, Undress_Execute, Undress_IsEligible, RefuseIfOutfitExcluded, FormArrayContains, _ClearDressStash ... (+67 more, see source)
- Events (29): OnOutfitAliasDisplaced, OnRosterChanged_Outfit, OnCatalogEquipLock, OnPrismaSnapshot, OnPrismaBuilderEquip, OnPrismaBuilderSavePreset, OnPrismaBuilderRenamePreset, OnPrismaClearLockForBuilder, OnPrismaResumeLock, OnOutfitExcluded, OnUndressEnded_Outfit, OnPrismaAdHocClearSlotPreset, OnPrismaClearLock, OnPrismaClearAllPresets, OnPrismaApplyPresetV2, OnPrismaDeletePreset, OnPrismaNukeOutfit, OnPrismaSetSitPreset, OnPrismaClearSitPreset, OnPrismaToggleAutoSwitch
- States (0): -
- Properties (30): AnimDelayHelmet, AnimDelayBody, AnimDelayHands, AnimDelayFeet, AnimDelayNeck, AnimDelayRing, AnimDelayCloak, AnimDelayGeneric, UseAnimations, OutfitLockEnabled, AnimationSceneActive, AnimationSceneCount, AnimEventEquipHelmet, AnimEventEquipHood, AnimEventEquipBody, AnimEventEquipHands, AnimEventEquipFeet, AnimEventEquipNeck, AnimEventEquipRing, AnimEventEquipCloak, AnimEventUnequipHelmet, AnimEventUnequipBody, AnimEventUnequipHands, AnimEventUnequipFeet ... (+6 more)

### `00 Core/Source/Scripts/SeverActions_OutfitAlias.psc`

`ScriptName SeverActions_OutfitAlias extends ReferenceAlias`

- Functions (5): ReequipIfLocked, GetSlotScript, GetOutfitScript, IsSlotPresetActive, IsSlotPresetHeld
- Events (6): OnLoad, OnCellLoad, OnEnable, OnObjectUnequipped, OnObjectEquipped, OnUpdate
- States (0): -
- Properties (2): OutfitScript, ReequipDebounceSeconds

### `00 Core/Source/Scripts/SeverActions_OutfitSlot.psc`

`ScriptName SeverActions_OutfitSlot extends Quest`

- Functions (46): Log, GetInstance, AssignSlotToActor, BindSlotAlias, PadSlotStr, EnsureContainer, EnsureSatchel, ReleaseSlotFromActor, BuildPreset, MirrorPresetToLegacyStores, RemovePresetItemsFromActor, PopulateLvlItemFromContainer ... (+34 more, see source)
- Events (0): -
- States (0): -
- Properties (1): KEY_PRESET_ACTIVE

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

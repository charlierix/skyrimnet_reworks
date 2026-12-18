---
type: Script-Module
title: "Outfit modules"
description: "Outfit management, alias and slot logic with module bridge."
resource: "00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Outfit management, alias and slot logic with module bridge. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 87 |
| `00 Core/Source/Scripts/SeverActions_Outfit.psc` | Quest | 80 | 30 | 0 | 4202 |
| `00 Core/Source/Scripts/SeverActions_OutfitAlias.psc` | ReferenceAlias | 5 | 6 | 0 | 377 |
| `00 Core/Source/Scripts/SeverActions_OutfitSlot.psc` | Quest | 48 | 0 | 0 | 2309 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Mod_Outfit.pex` | 3.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Outfit.pex` | 138.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_OutfitAlias.pex` | 8.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_OutfitSlot.pex` | 70.4KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Mod_Outfit.psc`

`ScriptName SeverActions_Mod_Outfit extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Outfit.psc`

`ScriptName SeverActions_Outfit extends Quest`

- Functions (80): GetInstance, GetSlotScript, PlayEquipAnimation, PlayUnequipAnimation, GetEquipAnimEvent, GetUnequipAnimEvent, GetAnimDelay, Undress_Execute, Undress_IsEligible, RefuseIfOutfitExcluded, FormArrayContains, _ClearDressStash ... (+68 more, see source)
- Events (30): OnOutfitAliasDisplaced, OnRosterChanged_Outfit, OnCatalogEquipLock, OnPrismaSnapshot, OnPrismaBuilderEquip, OnPrismaBuilderSavePreset, OnPrismaBuilderRenamePreset, OnPrismaClearLockForBuilder, OnPrismaResumeLock, OnOutfitExcluded, OnUndressEnded_Outfit, OnOwnGear_Outfit, OnPrismaAdHocClearSlotPreset, OnPrismaClearLock, OnPrismaClearAllPresets, OnPrismaApplyPresetV2, OnPrismaDeletePreset, OnPrismaNukeOutfit, OnPrismaSetSitPreset, OnPrismaClearSitPreset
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

- Functions (48): Log, GetInstance, AssignSlotToActor, BindSlotAlias, PadSlotStr, EnsureContainer, EnsureSatchel, ReleaseSlotFromActor, BuildPreset, BuildPresetInternal, MirrorPresetToLegacyStores, RemovePresetItemsFromActor ... (+36 more, see source)
- Events (0): -
- States (0): -
- Properties (1): KEY_PRESET_ACTIVE

# Related

- [Daegon Kaekiri integration](/patches/daegon-kaekiri.md) — The Daegon Kaekiri patch ships a custom outfit container script

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

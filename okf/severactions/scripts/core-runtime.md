---
type: Script group
title: "Core Runtime Scripts"
description: "Core Papyrus runtime: init, module base, native API bindings, MCM, hotkeys, PrismaUI, wheel menu and message helpers."
resource: "00 Core/Source/Scripts/SeverActionsNative.psc"
tags: [papyrus, runtime, native, mcm]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Core Papyrus runtime: init, module base, native API bindings, MCM, hotkeys, PrismaUI, wheel menu and message helpers. This concept documents 20 member source file(s): Papyrus Script Sources (10); Compiled Papyrus Scripts (10).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActionsNative.psc` | ? | 432 | 0 | 0 | 1646 |
| `00 Core/Source/Scripts/SeverActionsNativeExt.psc` | ? | 477 | 0 | 1 | 1654 |
| `00 Core/Source/Scripts/SeverActionsNativeExt2.psc` | ? | 405 | 0 | 0 | 1720 |
| `00 Core/Source/Scripts/SeverActions_Hotkeys.psc` | Quest | 9 | 1 | 0 | 181 |
| `00 Core/Source/Scripts/SeverActions_Init.psc` | ReferenceAlias | 26 | 6 | 0 | 696 |
| `00 Core/Source/Scripts/SeverActions_MCM.psc` | SKI_ConfigBase | 105 | 13 | 0 | 2859 |
| `00 Core/Source/Scripts/SeverActions_ModuleBase.psc` | ReferenceAlias | 30 | 0 | 0 | 432 |
| `00 Core/Source/Scripts/SeverActions_PrismaUI.psc` | Quest | 1 | 2 | 0 | 22 |
| `00 Core/Source/Scripts/SeverActions_SkyMessageLib.psc` | ? | 5 | 0 | 0 | 30 |
| `00 Core/Source/Scripts/SeverActions_WheelMenu.psc` | Quest | 4 | 1 | 0 | 52 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActionsNative.pex` | 60.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActionsNativeExt.pex` | 64.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActionsNativeExt2.pex` | 75.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Hotkeys.pex` | 6.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Init.pex` | 21.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_MCM.pex` | 95.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ModuleBase.pex` | 14.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_PrismaUI.pex` | 1.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SkyMessageLib.pex` | 1.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_WheelMenu.pex` | 1.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActionsNative.psc`

`ScriptName SeverActionsNative extends (none)`

- Functions (432): GetPluginVersion, StringToLower, HexToInt, TrimString, EscapeJsonString, StringContains, StringEquals, FindItemByName, FindItemInContainer, ActorHasItemByName, FindWornItemByName, GetFormGoldValue ... (+420 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActionsNativeExt.psc`

`ScriptName SeverActionsNativeExt extends (none)`

- Functions (477): Native_RegisterHealer, Native_UnregisterHealer, Native_IsHealer, Native_GetHealerCount, Native_ClearAllHealers, Native_SetHealerThresholds, Native_SetHealerMult, Native_SetHealerChance, Native_SetHealerCooldowns, Native_SetBleedoutCheatHeal, Native_IsBleedoutCheatHealEnabled, Native_ComputeBonusHeal ... (+465 more, see source)
- Events (0): -
- States (1): and
- Properties (1): defaults

### `00 Core/Source/Scripts/SeverActionsNativeExt2.psc`

`ScriptName SeverActionsNativeExt2 extends (none)`

- Functions (405): Native_GetLLMCallsEnabled, Native_SetLLMCallsEnabled, Native_GetFollowersCanTravel, Native_SetFollowersCanTravel, Native_GetKillerOf, Venture_SetTaxEnabled, Venture_SetTaxMult, Venture_AdjustHoldTaxForJarl, Venture_GetHoldTaxForJarl, Venture_DebugAdd, Venture_DebugRemove, Venture_ForceSettle ... (+393 more, see source)
- Events (0): -
- States (0): -
- Properties (2): is, write

### `00 Core/Source/Scripts/SeverActions_Hotkeys.psc`

`ScriptName SeverActions_Hotkeys extends Quest`

- Functions (9): RegisterKeys, SyncMenuKeyOnLoad, GetTargetActor, GetCrosshairTarget, GetNearestNPC, GetLastTalkedTo, SetLastTalkedTo, GetInstance, BoolToStr
- Events (1): OnInit
- States (0): -
- Properties (20): FollowToggleKey, DismissKey, StandUpKey, UseFurnitureKey, PendingFurnitureWindow, YieldKey, UndressKey, DressKey, SetCompanionKey, CompanionWaitKey, AssignHomeKey, ClearHomeKey, SetupCampKey, DropMarkerKey, TieUntieKey, ConfigMenuKey, ConfigMenuRequireShift, TargetMode, NearestNPCRadius, IsRegistered

### `00 Core/Source/Scripts/SeverActions_Init.psc`

`ScriptName SeverActions_Init extends ReferenceAlias`

- Functions (26): Initialize, CachedProvider, RunProviderStages, SeedCustomAIOverrides, SeedSettingsFromStorageUtil, WriteSettingsMirrors, WriteSettingsMirror, InitializeHotkeySystem, InitializeWheelMenuSystem, ArmWatchdog, ArmChronoProbe, InitializePrismaUI ... (+14 more, see source)
- Events (6): OnInit, OnPlayerLoadGame, OnSettingsMirror_Init, OnChronoTick_Init, OnUpdate, OnPrismaItemMoved
- States (0): -
- Properties (1): KERNEL_ABI

### `00 Core/Source/Scripts/SeverActions_MCM.psc`

`ScriptName SeverActions_MCM extends SKI_ConfigBase`

- Functions (105): GetVersion, BuildPageList, GetInstance, PageIdForLabel, TracePageDiag, VariantActive, DrawModulesPage, DrawRun, DrawRunAt, DrawOne, BeforeAdd, AddHeaderOptionAt ... (+93 more, see source)
- Events (13): OnConfigOpen, OnConfigInit, OnVersionUpdate, OnPageReset, OnOptionSelect, OnOptionSliderOpen, OnOptionSliderAccept, OnOptionMenuOpen, OnOptionMenuAccept, OnOptionKeyMapChange, OnOptionHighlight, OnOptionDefault, OnGameReload
- States (0): -
- Properties (75): AllowConjuredGold, DialogueAnimEnabled, SilenceChance, MannequinRenderDisabled, FurnitureAutoStandDistance, FMStabilityDelay, TagCompanionEnabled, TagEngagedEnabled, TagInSceneEnabled, InvLimit_Weapons, InvLimit_Armor, InvLimit_Potions, InvLimit_Ingredients, InvLimit_Books, InvLimit_Scrolls, InvLimit_Ammo, InvLimit_Keys, InvLimit_Misc, FollowToggleKey, DismissKey, StandUpKey, UseFurnitureKey, YieldKey, UndressKey ... (+51 more)

### `00 Core/Source/Scripts/SeverActions_ModuleBase.psc`

`ScriptName SeverActions_ModuleBase extends ReferenceAlias`

- Functions (30): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, ServiceBool, ServiceInt, ServiceFloat, ServiceString, ServiceForm, ProbeLiveState, _NoteUnknownService, ProviderAliasId ... (+18 more, see source)
- Events (0): -
- States (0): -
- Properties (1): kContractVersion

### `00 Core/Source/Scripts/SeverActions_PrismaUI.psc`

`ScriptName SeverActions_PrismaUI extends Quest`

- Functions (1): RegisterForPrismaEvents
- Events (2): OnInit, OnPrismaExecuteAction
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_SkyMessageLib.psc`

`ScriptName SeverActions_SkyMessageLib extends (none)`

- Functions (5): Show, ShowNonBlocking, IsResultAvailable, GetResultIndex, Delete
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_WheelMenu.psc`

`ScriptName SeverActions_WheelMenu extends Quest`

- Functions (4): RegisterWheelKey, IsUIExtensionsInstalled, OpenWheelMenu, GetInstance
- Events (1): OnInit
- States (0): -
- Properties (10): WheelMenuKey, IsRegistered, OPT_TOGGLE_FOLLOW, OPT_DISMISS, OPT_STAND_UP, OPT_YIELD, OPT_UNDRESS, OPT_DRESS, OPT_WAIT, OPT_SET_COMPANION

# Related

- [Native API Documents](/platform/api-reference.md) — Native binding stubs mirror the documented API.

# Citations

All 20 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

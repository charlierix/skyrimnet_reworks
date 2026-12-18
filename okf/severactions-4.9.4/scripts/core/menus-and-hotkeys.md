---
type: Script-Module
title: "Settings menus & hotkeys"
description: "MCM settings menu, radial wheel menu, hotkey dispatch and PrismaUI view controller."
resource: "00 Core/Source/Scripts/SeverActions_Hotkeys.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

MCM settings menu, radial wheel menu, hotkey dispatch and PrismaUI view controller. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Hotkeys.psc` | Quest | 9 | 1 | 0 | 181 |
| `00 Core/Source/Scripts/SeverActions_MCM.psc` | SKI_ConfigBase | 105 | 13 | 0 | 2859 |
| `00 Core/Source/Scripts/SeverActions_PrismaUI.psc` | Quest | 1 | 2 | 0 | 22 |
| `00 Core/Source/Scripts/SeverActions_WheelMenu.psc` | Quest | 4 | 1 | 0 | 52 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Hotkeys.pex` | 6.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_MCM.pex` | 95.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_PrismaUI.pex` | 1.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_WheelMenu.pex` | 1.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Hotkeys.psc`

`ScriptName SeverActions_Hotkeys extends Quest`

- Functions (9): RegisterKeys, SyncMenuKeyOnLoad, GetTargetActor, GetCrosshairTarget, GetNearestNPC, GetLastTalkedTo, SetLastTalkedTo, GetInstance, BoolToStr
- Events (1): OnInit
- States (0): -
- Properties (20): FollowToggleKey, DismissKey, StandUpKey, UseFurnitureKey, PendingFurnitureWindow, YieldKey, UndressKey, DressKey, SetCompanionKey, CompanionWaitKey, AssignHomeKey, ClearHomeKey, SetupCampKey, DropMarkerKey, TieUntieKey, ConfigMenuKey, ConfigMenuRequireShift, TargetMode, NearestNPCRadius, IsRegistered

### `00 Core/Source/Scripts/SeverActions_MCM.psc`

`ScriptName SeverActions_MCM extends SKI_ConfigBase`

- Functions (105): GetVersion, BuildPageList, GetInstance, PageIdForLabel, TracePageDiag, VariantActive, DrawModulesPage, DrawRun, DrawRunAt, DrawOne, BeforeAdd, AddHeaderOptionAt ... (+93 more, see source)
- Events (13): OnConfigOpen, OnConfigInit, OnVersionUpdate, OnPageReset, OnOptionSelect, OnOptionSliderOpen, OnOptionSliderAccept, OnOptionMenuOpen, OnOptionMenuAccept, OnOptionKeyMapChange, OnOptionHighlight, OnOptionDefault, OnGameReload
- States (0): -
- Properties (75): AllowConjuredGold, DialogueAnimEnabled, SilenceChance, MannequinRenderDisabled, FurnitureAutoStandDistance, FMStabilityDelay, TagCompanionEnabled, TagEngagedEnabled, TagInSceneEnabled, InvLimit_Weapons, InvLimit_Armor, InvLimit_Potions, InvLimit_Ingredients, InvLimit_Books, InvLimit_Scrolls, InvLimit_Ammo, InvLimit_Keys, InvLimit_Misc, FollowToggleKey, DismissKey, StandUpKey, UseFurnitureKey, YieldKey, UndressKey ... (+51 more)

### `00 Core/Source/Scripts/SeverActions_PrismaUI.psc`

`ScriptName SeverActions_PrismaUI extends Quest`

- Functions (1): RegisterForPrismaEvents
- Events (2): OnInit, OnPrismaExecuteAction
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_WheelMenu.psc`

`ScriptName SeverActions_WheelMenu extends Quest`

- Functions (4): RegisterWheelKey, IsUIExtensionsInstalled, OpenWheelMenu, GetInstance
- Events (1): OnInit
- States (0): -
- Properties (10): WheelMenuKey, IsRegistered, OPT_TOGGLE_FOLLOW, OPT_DISMISS, OPT_STAND_UP, OPT_YIELD, OPT_UNDRESS, OPT_DRESS, OPT_WAIT, OPT_SET_COMPANION

# Related

- [Main UI view (PrismaUI)](/ui/hub-view.md) — The PrismaUI bridge script registers and drives the dashboard view

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

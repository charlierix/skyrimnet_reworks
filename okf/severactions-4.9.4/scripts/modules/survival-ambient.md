---
type: Script-Module
title: "Survival & ambience modules"
description: "Survival needs, ambient life and eating-animation handling."
resource: "00 Core/Source/Scripts/SeverActions_Ambient.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Survival needs, ambient life and eating-animation handling. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Ambient.psc` | Quest | 11 | 4 | 0 | 470 |
| `00 Core/Source/Scripts/SeverActions_EatingAnimations.psc` | ? | 6 | 0 | 0 | 309 |
| `00 Core/Source/Scripts/SeverActions_Mod_Survival.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 75 |
| `00 Core/Source/Scripts/SeverActions_Survival.psc` | Quest | 66 | 10 | 0 | 1737 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Ambient.pex` | 17.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_EatingAnimations.pex` | 13.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Survival.pex` | 3.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Survival.pex` | 53.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Ambient.psc`

`ScriptName SeverActions_Ambient extends Quest`

- Functions (11): Maintenance, ChronoArm, GetGameTimeInSeconds, SpeakingWouldInterruptScene, CheckAmbientBanter, FireAmbientBanter, CheckAmbientAction, PollAmbientGate, _FinishAmbientGate, DispatchAmbientAction, _VerbTail
- Events (4): OnChronoTick_Ambient, OnAmbientBanterReady, OnAmbientActionReady, OnInit
- States (0): -
- Properties (6): SECONDS_PER_GAME_HOUR, AmbientSceneSeparationHours, KEY_LAST_AMBIENT_GT, KEY_NEXT_AMBIENT_GT, KEY_NEXT_AMBIENT_ACTION_GT, KEY_LAST_AMBIENT_SCENE_GT

### `00 Core/Source/Scripts/SeverActions_EatingAnimations.psc`

`ScriptName SeverActions_EatingAnimations extends (none)`

- Functions (6): GetESPName, IsInstalled, PlayEatingAnimation, IsDrinkItem, GetAnimationSpell, GetAnimationDuration
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Survival.psc`

`ScriptName SeverActions_Mod_Survival extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, ServiceBool, ServiceInt
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Survival.psc`

`ScriptName SeverActions_Survival extends Quest`

- Functions (66): Maintenance, CheckNativeAvailable, GetGameTimeInSeconds, ChronoArm, UpdateAllFollowers, UpdateFollowerSurvival, SleptHoursBetween, TryAutoEat, FindFoodInInventory, EatFood, CalculateColdChange, CalculateColdChangeNative ... (+54 more, see source)
- Events (10): OnInit, OnNativeFoodConsumed, OnPrismaIncludeFollower, OnPrismaExcludeFollower, OnPrismaFeedFollower, OnPrismaSurvivalToggle, OnChronoTick_Survival, OnSleepStart, OnSleepStop, OnVerb_Survival
- States (0): -
- Properties (55): Enabled, HungerEnabled, FatigueEnabled, ColdEnabled, HungerRate, FatigueRate, ColdRate, AutoEatThreshold, ShowNotifications, ShowHungerNotifications, ShowFatigueNotifications, ShowColdNotifications, DebuffSeverity, DebugMode, UseNativeFunctions, VendorItemFood, VendorItemFoodRaw, SeverActions_WarmLocations, LEVEL_FINE, LEVEL_MILD, LEVEL_MODERATE, LEVEL_SEVERE, HUNGER_COOKED_MEAL, HUNGER_RAW_FOOD ... (+31 more)

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

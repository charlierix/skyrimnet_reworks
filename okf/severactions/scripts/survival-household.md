---
type: Script group
title: "Survival and Household Scripts"
description: "Survival, crafting, furniture and property lifecycle scripts."
resource: "00 Core/Source/Scripts/SeverActions_Crafting.psc"
tags: [papyrus, survival, crafting, property]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Survival, crafting, furniture and property lifecycle scripts. This concept documents 10 member source file(s): Papyrus Script Sources (5); Compiled Papyrus Scripts (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Crafting.psc` | Quest | 24 | 4 | 0 | 947 |
| `00 Core/Source/Scripts/SeverActions_Furniture.psc` | Quest | 14 | 2 | 0 | 144 |
| `00 Core/Source/Scripts/SeverActions_Mod_Survival.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 75 |
| `00 Core/Source/Scripts/SeverActions_Property.psc` | Quest | 1 | 0 | 0 | 67 |
| `00 Core/Source/Scripts/SeverActions_Survival.psc` | Quest | 66 | 10 | 0 | 1737 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Crafting.pex` | 30.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Furniture.pex` | 4.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Survival.pex` | 3.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Property.pex` | 3.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Survival.pex` | 53.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Crafting.psc`

`ScriptName SeverActions_Crafting extends Quest`

- Functions (24): Maintenance, ChronoArm, EnsureRegistered, FindNearbyForge, FindNearbyCookingPot, FindNearbyOven, FindNearbyAlchemyLab, CraftItem_Internal, CookMeal_Internal, BrewPotion_Internal, DispatchToOrchestrator, ResolveCraftableForm ... (+12 more, see source)
- Events (4): OnInit, OnChronoTick_Crafting, OnCommissionPromptChoice, OnCraftPhaseChange
- States (0): -
- Properties (9): CraftAtForgePackage, CrafterAlias, ForgeAlias, CrafterApproachAlias, RecipientAlias, IdleGive, SEARCH_RADIUS, CRAFT_PACKAGE_PRIORITY, CRAFT_OVERRIDE_PRIORITY

### `00 Core/Source/Scripts/SeverActions_Furniture.psc`

`ScriptName SeverActions_Furniture extends Quest`

- Functions (14): Maintenance, RegisterEvents, GetFurnitureByFormIDForActor, UseFurniture_IsEligible, UseFurniture_Execute, UseFurnitureRef_Execute, StopUsingFurniture_IsEligible, StopUsingFurniture_Execute, GetInstance, UseFurniture_Global_IsEligible, UseFurniture_Global_Execute, StopUsingFurniture_Global_IsEligible ... (+2 more, see source)
- Events (2): OnInit, OnNativeFurnitureCleanup
- States (0): -
- Properties (2): SeverActions_UseFurniturePackage, SeverActions_FurnitureTargetKeyword

### `00 Core/Source/Scripts/SeverActions_Mod_Survival.psc`

`ScriptName SeverActions_Mod_Survival extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, ServiceBool, ServiceInt
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Property.psc`

`ScriptName SeverActions_Property extends Quest`

- Functions (1): TransferOwnership
- Events (0): -
- States (0): -
- Properties (1): SeverActions_PropertyFaction

### `00 Core/Source/Scripts/SeverActions_Survival.psc`

`ScriptName SeverActions_Survival extends Quest`

- Functions (66): Maintenance, CheckNativeAvailable, GetGameTimeInSeconds, ChronoArm, UpdateAllFollowers, UpdateFollowerSurvival, SleptHoursBetween, TryAutoEat, FindFoodInInventory, EatFood, CalculateColdChange, CalculateColdChangeNative ... (+54 more, see source)
- Events (10): OnInit, OnNativeFoodConsumed, OnPrismaIncludeFollower, OnPrismaExcludeFollower, OnPrismaFeedFollower, OnPrismaSurvivalToggle, OnChronoTick_Survival, OnSleepStart, OnSleepStop, OnVerb_Survival
- States (0): -
- Properties (55): Enabled, HungerEnabled, FatigueEnabled, ColdEnabled, HungerRate, FatigueRate, ColdRate, AutoEatThreshold, ShowNotifications, ShowHungerNotifications, ShowFatigueNotifications, ShowColdNotifications, DebuffSeverity, DebugMode, UseNativeFunctions, VendorItemFood, VendorItemFoodRaw, SeverActions_WarmLocations, LEVEL_FINE, LEVEL_MILD, LEVEL_MODERATE, LEVEL_SEVERE, HUNGER_COOKED_MEAL, HUNGER_RAW_FOOD ... (+31 more)

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Script-Module
title: "Crafting & property modules"
description: "Crafting scenes and property ownership."
resource: "00 Core/Source/Scripts/SeverActions_Crafting.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Crafting scenes and property ownership. This concept documents 4 member source file(s): Papyrus Script Sources (2); Compiled Papyrus Scripts (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Crafting.psc` | Quest | 27 | 4 | 0 | 996 |
| `00 Core/Source/Scripts/SeverActions_Property.psc` | Quest | 1 | 0 | 0 | 67 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Crafting.pex` | 31.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Property.pex` | 3.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Crafting.psc`

`ScriptName SeverActions_Crafting extends Quest`

- Functions (27): Maintenance, ChronoArm, EnsureRegistered, FindNearbyForge, FindNearbyCookingPot, FindNearbyOven, FindNearbyAlchemyLab, CraftItem_Internal, CookMeal_Internal, BrewPotion_Internal, _NearestNote, _NoteNearest ... (+15 more, see source)
- Events (4): OnInit, OnChronoTick_Crafting, OnCommissionPromptChoice, OnCraftPhaseChange
- States (0): -
- Properties (9): CraftAtForgePackage, CrafterAlias, ForgeAlias, CrafterApproachAlias, RecipientAlias, IdleGive, SEARCH_RADIUS, CRAFT_PACKAGE_PRIORITY, CRAFT_OVERRIDE_PRIORITY

### `00 Core/Source/Scripts/SeverActions_Property.psc`

`ScriptName SeverActions_Property extends Quest`

- Functions (1): TransferOwnership
- Events (0): -
- States (0): -
- Properties (1): SeverActions_PropertyFaction

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

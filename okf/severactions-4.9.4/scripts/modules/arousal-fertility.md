---
type: Script-Module
title: "Arousal & fertility integration modules"
description: "Arousal (OSL/SLO) and fertility mod bridge integrations."
resource: "00 Core/Source/Scripts/SeverActions_Arousal.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Arousal (OSL/SLO) and fertility mod bridge integrations. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Arousal.psc` | Quest | 8 | 0 | 0 | 119 |
| `00 Core/Source/Scripts/SeverActions_FertilityMode_Bridge.psc` | Quest | 13 | 4 | 0 | 487 |
| `00 Core/Source/Scripts/SeverActions_Mod_ArousalOsl.psc` | SeverActions_ModuleBase | 2 | 1 | 0 | 20 |
| `00 Core/Source/Scripts/SeverActions_Mod_ArousalSlo.psc` | SeverActions_ModuleBase | 3 | 1 | 0 | 34 |
| `00 Core/Source/Scripts/SeverActions_Mod_Fertility.psc` | SeverActions_ModuleBase | 3 | 1 | 0 | 45 |
| `00 Core/Source/Scripts/SeverActions_SLOArousal.psc` | Quest | 10 | 0 | 0 | 154 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Arousal.pex` | 3.7KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_FertilityMode_Bridge.pex` | 13.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_ArousalOsl.pex` | 975B | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_ArousalSlo.pex` | 1.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Fertility.pex` | 1.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SLOArousal.pex` | 4.7KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Arousal.psc`

`ScriptName SeverActions_Arousal extends Quest`

- Functions (8): GetArousalState, GetArousalDescription, GetLibidoDescription, BoolToString, ModifyArousal_IsEligible, ModifyArousal_Execute, SetArousal_IsEligible, SetArousal_Execute
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_FertilityMode_Bridge.psc`

`ScriptName SeverActions_FertilityMode_Bridge extends Quest`

- Functions (13): RegisterDecorators, InitializeNative, ChronoArm, Maintenance, UpdateActorFertilityData, UpdateNearbyActors, GetFertilityStateFromData, GetFertilityState, GetFertilityFather, GetCycleDay, GetPregnantDays, GetHasBaby ... (+1 more, see source)
- Events (4): OnInit, OnChronoTick_Fertility, OnFertilityModeAddSperm, OnFertilityModeConception
- States (0): -
- Properties (3): PlayerRef, Enabled, UpdateInterval

### `00 Core/Source/Scripts/SeverActions_Mod_ArousalOsl.psc`

`ScriptName SeverActions_Mod_ArousalOsl extends SeverActions_ModuleBase`

- Functions (2): BundleId, ContractVersion
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_ArousalSlo.psc`

`ScriptName SeverActions_Mod_ArousalSlo extends SeverActions_ModuleBase`

- Functions (3): BundleId, ContractVersion, OnModuleLoad
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Fertility.psc`

`ScriptName SeverActions_Mod_Fertility extends SeverActions_ModuleBase`

- Functions (3): BundleId, ContractVersion, OnModuleLoad
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_SLOArousal.psc`

`ScriptName SeverActions_SLOArousal extends Quest`

- Functions (10): RegisterDecorators, GetSLOArousalState, GetSLOArousal, GetSLOArousalDesc, GetSLOIsNaked, ModifyArousal_Execute, SetArousal_Execute, GetActorArousal, IsActorNaked, ArousalToDescription
- Events (0): -
- States (0): -
- Properties (0): -

# Related

- [Adult mod prompts](/skyrimnet/prompts/adult-integrations.md) — Arousal and fertility state feed the adult context prompts
- [Adult-OSLAroused action set](/skyrimnet/actions/magic-adult/adult-osl-aroused.md) — OSL arousal state is bridged by the adult action set

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Script group
title: "Social and Ambient Scripts"
description: "Social ambience scripts: ambient encounters, ambushes, familiarity and eating animations."
resource: "00 Core/Source/Scripts/SeverActions_Ambient.psc"
tags: [papyrus, ambient, social, ambush]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Social ambience scripts: ambient encounters, ambushes, familiarity and eating animations. This concept documents 10 member source file(s): Papyrus Script Sources (5); Compiled Papyrus Scripts (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Ambient.psc` | Quest | 11 | 4 | 0 | 470 |
| `00 Core/Source/Scripts/SeverActions_Ambush.psc` | Quest | 22 | 5 | 0 | 775 |
| `00 Core/Source/Scripts/SeverActions_EatingAnimations.psc` | ? | 6 | 0 | 0 | 309 |
| `00 Core/Source/Scripts/SeverActions_Familiarity.psc` | Quest | 5 | 4 | 1 | 217 |
| `00 Core/Source/Scripts/SeverActions_Mod_Social.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 63 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Ambient.pex` | 17.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Ambush.pex` | 25.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_EatingAnimations.pex` | 13.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Familiarity.pex` | 7.7KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Social.pex` | 2.3KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Ambient.psc`

`ScriptName SeverActions_Ambient extends Quest`

- Functions (11): Maintenance, ChronoArm, GetGameTimeInSeconds, SpeakingWouldInterruptScene, CheckAmbientBanter, FireAmbientBanter, CheckAmbientAction, PollAmbientGate, _FinishAmbientGate, DispatchAmbientAction, _VerbTail
- Events (4): OnChronoTick_Ambient, OnAmbientBanterReady, OnAmbientActionReady, OnInit
- States (0): -
- Properties (6): SECONDS_PER_GAME_HOUR, AmbientSceneSeparationHours, KEY_LAST_AMBIENT_GT, KEY_NEXT_AMBIENT_GT, KEY_NEXT_AMBIENT_ACTION_GT, KEY_LAST_AMBIENT_SCENE_GT

### `00 Core/Source/Scripts/SeverActions_Ambush.psc`

`ScriptName SeverActions_Ambush extends Quest`

- Functions (22): Maintenance, _RegisterEvents, _AbandonStandoffOnLoad, _TravelKW, ChronoArm, GetNearestThug, CheckAmbushApproach, BeginAmbushStandoff, _HoldPriority, _NearestBlade, GetBanditFaction, GetHiredBladeFaction ... (+10 more, see source)
- Events (5): OnInit, OnChronoTick_Ambush, OnVentureAmbush, OnPersuasionFailedEvent, OnVentureThugCombat
- States (0): -
- Properties (4): FID_TRAVEL_TARGET_KW, SPEED_JOG, TRAVEL_PACKAGE_PRIORITY, TICK_INTERVAL

### `00 Core/Source/Scripts/SeverActions_EatingAnimations.psc`

`ScriptName SeverActions_EatingAnimations extends (none)`

- Functions (6): GetESPName, IsInstalled, PlayEatingAnimation, IsDrinkItem, GetAnimationSpell, GetAnimationDuration
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Familiarity.psc`

`ScriptName SeverActions_Familiarity extends Quest`

- Functions (5): Maintenance, DebugMsg, _IsFollower, ProcessNextReputationAssessment, OnReputationAssessResult
- Events (4): OnFamiliarityBlurbImport, OnReputationAssessRequest, OnLLMRepAssessReady, OnInit
- States (1): is
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Social.psc`

`ScriptName SeverActions_Mod_Social extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, OnChronoDead
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Module
title: "Papyrus Actions and Scene Management"
description: "SkyrimNet action executor, undressing engine, decline magic effect and spectator handling."
resource: "Scripts/Source/TTON_Actions.psc"
tags: [papyrus, actions, undress, spectators]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

SkyrimNet action executor, undressing engine, decline magic effect and spectator handling. This concept documents 4 member source file(s): Papyrus Script Sources (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Scripts/Source/TTON_Actions.psc` | Quest | 16 | 0 | 0 | 765 |
| `Scripts/Source/TTON_DeclineEffect.psc` | activemagiceffect | 0 | 1 | 0 | 9 |
| `Scripts/Source/TTON_Spectators.psc` | ? | 6 | 0 | 0 | 68 |
| `Scripts/Source/TTON_Undress.psc` | ? | 13 | 0 | 0 | 371 |

# Script Interfaces

### `Scripts/Source/TTON_Actions.psc`

`ScriptName TTON_Actions extends Quest`

- Functions (16): RegisterActions, GetTags, StartCareSceneExecute, StartDanceActionExecute, ChangeDanceActionExecute, EscalateToSexExecute, StartSexActionExecute, ChangeSexSceneRagExecute, ChangeSexSceneIntentExecute, InviteToYourSexExecute, JoinOngoingSexActionExecute, ChangeSexScenePaceActionExecute ... (+4 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_DeclineEffect.psc`

`ScriptName TTON_DeclineEffect extends activemagiceffect`

- Functions (0): -
- Events (1): OnUpdate
- States (0): -
- Properties (1): currentSpell

### `Scripts/Source/TTON_Spectators.psc`

`ScriptName TTON_Spectators extends (none)`

- Functions (6): TryMakeSpectator, LinkSpectatorToOStimParticipant, MakeSpectatorFlee, RemoveSpectator, CleanAllSpectatorsStorage, GetFleePackageForSpectator
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_Undress.psc`

`ScriptName TTON_Undress extends (none)`

- Functions (13): SetupData, GoToScene, SmartUndress, SmartUndressingMain, SmartUndressingSub, SmartUndressing, CheckCanUndress, CanUndress, IsOSAAttireLoaded, IsOARELoaded, GetApproach, SetupSlotsArrays ... (+1 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

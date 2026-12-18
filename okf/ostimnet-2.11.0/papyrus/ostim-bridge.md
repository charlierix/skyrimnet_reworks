---
type: Module
title: "Papyrus OStim Bridge"
description: "OStim NG integration, OStim options, JContainers data registry and shared utilities."
resource: "Scripts/Source/TTON_JData.psc"
tags: [papyrus, ostim, integration]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

OStim NG integration, OStim options, JContainers data registry and shared utilities. This concept documents 4 member source file(s): Papyrus Script Sources (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Scripts/Source/TTON_JData.psc` | ? | 10 | 0 | 0 | 49 |
| `Scripts/Source/TTON_OStimIntegration.psc` | ? | 13 | 0 | 0 | 711 |
| `Scripts/Source/TTON_OStimOptions.psc` | ? | 8 | 0 | 0 | 56 |
| `Scripts/Source/TTON_Utils.psc` | ? | 14 | 0 | 0 | 171 |

# Script Interfaces

### `Scripts/Source/TTON_JData.psc`

`ScriptName TTON_JData extends (none)`

- Functions (10): GetPlayer, GetSpectatorMarkerKeyword, GetParticipantFurnitureKeyword, GetParticipantFollowPackage, GetSpectatorFollowPackage, GetSpectatorFleeEditorLocPackage, GetSpectatorFleeFarPackage, GetSpectatorFaction, GetSpectatorFleeFaction, GetOStimPendingFaction
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_OStimIntegration.psc`

`ScriptName TTON_OStimIntegration extends (none)`

- Functions (13): BoolToJson, BuildRagParamsJson, StartOstimSex, StartOStimCaring, StartOStimDancing, EscalateThreadToSex, StopOStim, OStimChangeIntent, OStimChangeScene, OStimChangeSpeed, AddActorsToActiveThread, ScanBestBeds ... (+1 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_OStimOptions.psc`

`ScriptName TTON_OStimOptions extends (none)`

- Functions (8): ChangeIntentRomantic, ChangeIntentLustful, ChangeIntentTransactional, ChangeIntentDom, ChangeIntentAggressive, ChangeIntent, ChangeActorsRoles, EscalateToSex
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_Utils.psc`

`ScriptName TTON_Utils extends (none)`

- Functions (14): GetActorName, GetSexLabAnimatingFaction, IsInSexLab, IsActorBusyWithScenes, GetSexLabOStimPlayerGlobal, GetSexLabOStimPlayerMode, IsSexLabInCharge, MakeParticipantsWalkToFurniture, FreeParticipants, FreeParticipant, SetActorsPending, SetActorPending ... (+2 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

# Related

- [/skse-plugin/services/event-listener.md](/skse-plugin/services/event-listener.md) — C++ side listener consuming the same OStim events

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

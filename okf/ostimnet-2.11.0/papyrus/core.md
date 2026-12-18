---
type: Module
title: "Papyrus Core Scripts"
description: "OStimNet state facade, main controller maintenance loop, game master quest, player alias and storage."
resource: "Scripts/Source/OStimNet.psc"
tags: [papyrus, controller, storage]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

OStimNet state facade, main controller maintenance loop, game master quest, player alias and storage. This concept documents 5 member source file(s): Papyrus Script Sources (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Scripts/Source/OStimNet.psc` | ? | 44 | 0 | 0 | 268 |
| `Scripts/Source/TTON_GameMaster.psc` | Quest | 1 | 0 | 0 | 7 |
| `Scripts/Source/TTON_MainController.psc` | Quest | 2 | 23 | 0 | 506 |
| `Scripts/Source/TTON_PlayerRef.psc` | ReferenceAlias | 0 | 1 | 0 | 7 |
| `Scripts/Source/TTON_Storage.psc` | ? | 1 | 0 | 0 | 20 |

# Script Interfaces

### `Scripts/Source/OStimNet.psc`

`ScriptName OStimNet extends (none)`

- Functions (44): ToggleMute, IsMuted, SetMuted, GetLocationGeneration, GetSceneDescription, GetActorListString, Log, GetThreadIntent, GetThreadType, HasDanceScenes, SetPulloutDecision, IsThreadUndressing ... (+32 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_GameMaster.psc`

`ScriptName TTON_GameMaster extends Quest`

- Functions (1): ClearStorage
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_MainController.psc`

`ScriptName TTON_MainController extends Quest`

- Functions (2): Maintenance, FreeParticipantsOnCancelOrReject
- Events (23): OnInit, OCumSquirt, OCumApplied, OCumAppliedNpcScene, OStimNetStart, OStimNetContinueThread, OStimNetEscalated, OStimNetStop, OStimNetSceneChange, OStimNetIntentChanged, OStimNetSpeedChange, OStimNetClimax, OStimNetDecline, OStimStart, OStimEnd, OnSpectatorAdded, OnSpectatorRemoved, OnSexEvaluationFinished, OnNonSexEvaluationFinished, OnJoinSexEvaluationFinished
- States (0): -
- Properties (1): TTON_IsOstimActive

### `Scripts/Source/TTON_PlayerRef.psc`

`ScriptName TTON_PlayerRef extends ReferenceAlias`

- Functions (0): -
- Events (1): OnPlayerLoadGame
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_Storage.psc`

`ScriptName TTON_Storage extends (none)`

- Functions (1): ClearOnLoad
- Events (0): -
- States (0): -
- Properties (0): -

# Related

- [/skse-plugin/services/papyrus-bridge.md](/skse-plugin/services/papyrus-bridge.md) — native functions backing the Papyrus API

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

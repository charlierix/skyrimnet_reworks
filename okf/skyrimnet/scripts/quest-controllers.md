---
type: Papyrus script
title: "Quest controller scripts"
description: "Quest-bound controllers: skynet_MainController, skynet_PlayerAlias, skynet_MinAIBridge."
resource: "Source/Scripts/skynet_MainController.psc"
tags: [papyrus, framework]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Quest-bound controllers: skynet_MainController, skynet_PlayerAlias, skynet_MinAIBridge. This concept documents 3 member source file(s): Papyrus Script Sources (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_MainController.psc` | Quest | 14 | 1 | 0 | 162 |
| `Source/Scripts/skynet_MinAIBridge.psc` | Quest | 1 | 4 | 0 | 162 |
| `Source/Scripts/skynet_PlayerAlias.psc` | ReferenceAlias | 0 | 1 | 0 | 7 |

# Script Interfaces

### `Source/Scripts/skynet_MainController.psc`

`ScriptName skynet_MainController extends Quest`

- Functions (14): GetVersion, GetVersionCutoff, Maintenance, AddSpells, RunUpdate, SetActorDialogueTarget, ClearActorDialogueTarget, SetActorFollowing, ClearActorFollowing, Fatal, Error, Warn ... (+2 more, see source)
- Events (1): OnInit
- States (0): -
- Properties (8): libs, playerRef, skynet_WheelMenuSpell, skynet_VoiceInputDirectSpell, skynet_VoiceInputNormalSpell, skynet_VoiceInputThoughtSpell, skynet_VoiceInputTransformSpell, versionCurrent

### `Source/Scripts/skynet_MinAIBridge.psc`

`ScriptName skynet_MinAIBridge extends Quest`

- Functions (1): Maintenance
- Events (4): OnMinAI_SetContext, OnMinAI_RegisterEvent, OnMinAI_RequestResponse, OnMinAI_RequestResponseDialogue
- States (0): -
- Properties (2): skynet, minAIInstalled

### `Source/Scripts/skynet_PlayerAlias.psc`

`ScriptName skynet_PlayerAlias extends ReferenceAlias`

- Functions (0): -
- Events (1): OnPlayerLoadGame
- States (0): -
- Properties (1): skynet

# Related

- [ESP controller quest, factions & messages](/esp/quest-controller.md) — The skynet_MainController quest record carries the controller logic.

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

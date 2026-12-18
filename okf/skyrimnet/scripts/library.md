---
type: Papyrus script
title: "Papyrus utility library"
description: "skynet_Library.psc - shared Papyrus helper functions (686 lines)."
resource: "Source/Scripts/skynet_Library.psc"
tags: [papyrus, util]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

skynet_Library.psc - shared Papyrus helper functions (686 lines). This concept documents 1 member source file(s): Papyrus Script Sources (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_Library.psc` | Quest | 22 | 14 | 0 | 686 |

# Script Interfaces

### `Source/Scripts/skynet_Library.psc`

`ScriptName skynet_Library extends Quest`

- Functions (22): Maintenance, InitTestData, RegisterActions, RegisterBasicActions, StartFollow_IsEligible, StopFollow_IsEligible, PauseFollow_IsEligible, StartFollow_Execute, StopFollow_Execute, PauseFollow_Execute, CastSpell_Execute, RegisterTags ... (+10 more, see source)
- Events (14): OnVrikTriggerDialogueTransform, OnVrikTriggerDialogueTransformRelease, OnVrikContinueNarration, OnVrikToggleGameMaster, OnVrikTriggerVoiceInput, OnVrikToggleOpenMic, OnVrikTriggerVoiceRelease, OnVrikTriggerDirectInput, OnVrikTriggerDirectRelease, OnVrikTriggerPlayerThought, OnVrikTriggerPlayerDialogue, OnVrikInterruptDialogue, OnKeyDown, OnKeyUp
- States (0): -
- Properties (32): skynet, minAIBridge, factionPlayerFollowers, keywordDialogueTarget, keywordFollowTarget, packageDialoguePlayer, packageDialogueNPC, packageFollowPlayer, msgClearHistory, msgDiaryScope, testInt, testFloat, testBool, testString, testIntArray, testStringArray, hotkeyRecordSpeech, hotkeyTextInput, hotkeyToggleGameMaster, hotkeyVoiceThought, hotkeyVoiceDialogueTransform, hotkeyToggleContinuousMode, hotkeyToggleWorldEventReactions, hotkeyVoiceDirectInput ... (+8 more)

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

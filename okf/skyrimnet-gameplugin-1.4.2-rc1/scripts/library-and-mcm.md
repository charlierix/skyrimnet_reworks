---
type: Module
title: "Papyrus Library and MCM"
description: "Shared Papyrus library plus the MCM settings menu and config utility menu scripts."
resource: "Source/Scripts/skynet_ConfigUtilityMenu.psc"
tags: [papyrus, scripts, mcm]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Shared Papyrus library plus the MCM settings menu and config utility menu scripts. This concept documents 3 member source file(s): Papyrus Script Sources (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_ConfigUtilityMenu.psc` | ? | 2 | 0 | 0 | 91 |
| `Source/Scripts/skynet_Library.psc` | Quest | 23 | 14 | 0 | 706 |
| `Source/Scripts/skynet_McmScript.psc` | SKI_ConfigBase | 21 | 12 | 0 | 1298 |

# Script Interfaces

### `Source/Scripts/skynet_ConfigUtilityMenu.psc`

`ScriptName skynet_ConfigUtilityMenu extends (none)`

- Functions (2): OpenConfigMenu, BoolToDisplayString
- Events (0): -
- States (0): -
- Properties (0): -

### `Source/Scripts/skynet_Library.psc`

`ScriptName skynet_Library extends Quest`

- Functions (23): Maintenance, InitTestData, RegisterActions, RegisterBasicActions, StartFollow_IsEligible, StopFollow_IsEligible, PauseFollow_IsEligible, FollowsPlayerOutsideSkyrimNet, StartFollow_Execute, StopFollow_Execute, PauseFollow_Execute, CastSpell_Execute ... (+11 more, see source)
- Events (14): OnVrikTriggerDialogueTransform, OnVrikTriggerDialogueTransformRelease, OnVrikContinueNarration, OnVrikToggleGameMaster, OnVrikTriggerVoiceInput, OnVrikToggleOpenMic, OnVrikTriggerVoiceRelease, OnVrikTriggerDirectInput, OnVrikTriggerDirectRelease, OnVrikTriggerPlayerThought, OnVrikTriggerPlayerDialogue, OnVrikInterruptDialogue, OnKeyDown, OnKeyUp
- States (0): -
- Properties (32): skynet, minAIBridge, factionPlayerFollowers, keywordDialogueTarget, keywordFollowTarget, packageDialoguePlayer, packageDialogueNPC, packageFollowPlayer, msgClearHistory, msgDiaryScope, testInt, testFloat, testBool, testString, testIntArray, testStringArray, hotkeyRecordSpeech, hotkeyTextInput, hotkeyToggleGameMaster, hotkeyVoiceThought, hotkeyVoiceDialogueTransform, hotkeyToggleContinuousMode, hotkeyToggleWorldEventReactions, hotkeyVoiceDirectInput ... (+8 more)

### `Source/Scripts/skynet_McmScript.psc`

`ScriptName skynet_McmScript extends SKI_ConfigBase`

- Functions (21): DisplaySplashScreen, DisplayOverview, DisplayStatus, DisplayHotkeys, DisplayPowers, DisplayDeveloper, ResetDevOptionIds, DisplayDevLLM, DisplayDevHotkeys, DisplayDevDialogue, DisplayDevEvents, DisplayDevUtilities ... (+9 more, see source)
- Events (12): OnConfigOpen, OnPageReset, OnOptionSelect, OnOptionHighlight, OnOptionMenuOpen, OnOptionMenuAccept, OnOptionInputOpen, OnOptionInputAccept, OnOptionSliderOpen, OnOptionSliderAccept, OnOptionKeyMapChange, OnOptionDefault
- States (0): -
- Properties (4): TelepathyPerk, TelepathyCanonicalPerk, TelepathyEavesdropSpell, TelepathyListenInSpell

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

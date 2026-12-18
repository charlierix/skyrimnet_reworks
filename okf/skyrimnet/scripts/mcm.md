---
type: Papyrus script
title: "MCM settings script"
description: "skynet_McmScript.psc - 1297-line MCM menu extending SKI_ConfigBase for all user settings."
resource: "Source/Scripts/skynet_McmScript.psc"
tags: [papyrus, mcm]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

skynet_McmScript.psc - 1297-line MCM menu extending SKI_ConfigBase for all user settings. This concept documents 1 member source file(s): Papyrus Script Sources (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_McmScript.psc` | SKI_ConfigBase | 21 | 12 | 0 | 1298 |

# Script Interfaces

### `Source/Scripts/skynet_McmScript.psc`

`ScriptName skynet_McmScript extends SKI_ConfigBase`

- Functions (21): DisplaySplashScreen, DisplayOverview, DisplayStatus, DisplayHotkeys, DisplayPowers, DisplayDeveloper, ResetDevOptionIds, DisplayDevLLM, DisplayDevHotkeys, DisplayDevDialogue, DisplayDevEvents, DisplayDevUtilities ... (+9 more, see source)
- Events (12): OnConfigOpen, OnPageReset, OnOptionSelect, OnOptionHighlight, OnOptionMenuOpen, OnOptionMenuAccept, OnOptionInputOpen, OnOptionInputAccept, OnOptionSliderOpen, OnOptionSliderAccept, OnOptionKeyMapChange, OnOptionDefault
- States (0): -
- Properties (4): TelepathyPerk, TelepathyCanonicalPerk, TelepathyEavesdropSpell, TelepathyListenInSpell

# Related

- [ESP controller quest, factions & messages](/esp/quest-controller.md) — The skynet_Mcm quest record hosts the MCM menu script.
- [SDK Papyrus headers M-Z](/scripts/headers-m-z.md) — Extends SKI_ConfigBase from the bundled SDK headers.

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

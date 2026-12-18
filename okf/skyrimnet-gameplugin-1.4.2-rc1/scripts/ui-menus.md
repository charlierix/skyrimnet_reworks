---
type: Module
title: "Papyrus UI Menus"
description: "Wheel menu spell script and UI text-entry menu helper."
resource: "Source/Scripts/skynet_WheelMenu.psc"
tags: [papyrus, scripts, ui]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Wheel menu spell script and UI text-entry menu helper. This concept documents 2 member source file(s): Papyrus Script Sources (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_WheelMenu.psc` | ActiveMagicEffect | 6 | 1 | 0 | 184 |
| `Source/Scripts/uitextentrymenu.psc` | UIMenuBase | 7 | 8 | 0 | 141 |

# Script Interfaces

### `Source/Scripts/skynet_WheelMenu.psc`

`ScriptName skynet_WheelMenu extends ActiveMagicEffect`

- Functions (6): DisplayWheel, DisplayUtilities, DisplayFactionManagement, MenuWheel, SetWheelEntry, GetTargetFromCrosshair
- Events (1): OnEffectStart
- States (0): -
- Properties (0): -

### `Source/Scripts/uitextentrymenu.psc`

`ScriptName UITextEntryMenu extends UIMenuBase`

- Functions (7): GetMenuName, GetResultString, SetPropertyString, ResetMenu, OpenMenu, UpdateTextEntryString, RestoreLayout
- Events (8): OnLoadMenu, OnUnloadMenu, OnTextChanged, OnClipboardChanged, OnLayoutChanged, OnFontSizeChanged, OnBgAlphaChanged, OnDebug
- States (0): -
- Properties (2): ROOT_MENU, MENU_ROOT

# Related

- [ESP Voice and Telepathy Records](/esp/voice-input-records.md) — Related: ESP Voice and Telepathy Records

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

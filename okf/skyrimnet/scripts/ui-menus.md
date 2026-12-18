---
type: Papyrus script
title: "UI menu scripts"
description: "UITextEntryMenu text-entry keypad and skynet_ConfigUtilityMenu."
resource: "Source/Scripts/skynet_ConfigUtilityMenu.psc"
tags: [papyrus, ui]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

UITextEntryMenu text-entry keypad and skynet_ConfigUtilityMenu. This concept documents 2 member source file(s): Papyrus Script Sources (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/skynet_ConfigUtilityMenu.psc` | ? | 2 | 0 | 0 | 91 |
| `Source/Scripts/uitextentrymenu.psc` | UIMenuBase | 7 | 8 | 0 | 141 |

# Script Interfaces

### `Source/Scripts/skynet_ConfigUtilityMenu.psc`

`ScriptName skynet_ConfigUtilityMenu extends (none)`

- Functions (2): OpenConfigMenu, BoolToDisplayString
- Events (0): -
- States (0): -
- Properties (0): -

### `Source/Scripts/uitextentrymenu.psc`

`ScriptName UITextEntryMenu extends UIMenuBase`

- Functions (7): GetMenuName, GetResultString, SetPropertyString, ResetMenu, OpenMenu, UpdateTextEntryString, RestoreLayout
- Events (8): OnLoadMenu, OnUnloadMenu, OnTextChanged, OnClipboardChanged, OnLayoutChanged, OnFontSizeChanged, OnBgAlphaChanged, OnDebug
- States (0): -
- Properties (2): ROOT_MENU, MENU_ROOT

# Related

- [SDK Papyrus headers M-Z](/scripts/headers-m-z.md) — Extends UIMenuBase from the bundled SDK headers.

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

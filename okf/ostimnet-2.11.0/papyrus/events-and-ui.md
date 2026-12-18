---
type: Module
title: "Papyrus Events and UI"
description: "Papyrus event registration, MCM stub and debug helper."
resource: "Scripts/Source/TTON_Debug.psc"
tags: [papyrus, events, mcm, debug]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Papyrus event registration, MCM stub and debug helper. This concept documents 3 member source file(s): Papyrus Script Sources (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Scripts/Source/TTON_Debug.psc` | ? | 5 | 0 | 0 | 22 |
| `Scripts/Source/TTON_Events.psc` | ? | 6 | 0 | 0 | 55 |
| `Scripts/Source/TTON_MCM.psc` | SKI_ConfigBase | 0 | 2 | 0 | 10 |

# Script Interfaces

### `Scripts/Source/TTON_Debug.psc`

`ScriptName TTON_Debug extends (none)`

- Functions (5): trace, debug, info, warn, err
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_Events.psc`

`ScriptName TTON_Events extends (none)`

- Functions (6): RegisterEvents, ClearStorage, GetSkipKey, GetIgnoreKey, RegisterEventSchema, SendSkyrimNetEvent
- Events (0): -
- States (0): -
- Properties (0): -

### `Scripts/Source/TTON_MCM.psc`

`ScriptName TTON_MCM extends SKI_ConfigBase`

- Functions (0): -
- Events (2): OnConfigInit, OnConfigOpen
- States (0): -
- Properties (0): -

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

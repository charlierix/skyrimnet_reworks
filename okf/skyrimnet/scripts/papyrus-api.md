---
type: Papyrus script
title: "Papyrus API & internal bridge"
description: "Public Papyrus API (SkyrimNetApi.psc - 62KB, 1076 lines) plus SkyrimNetInternal native-function declarations."
resource: "Source/Scripts/SkyrimNetApi.psc"
tags: [papyrus, api]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Public Papyrus API (SkyrimNetApi.psc - 62KB, 1076 lines) plus SkyrimNetInternal native-function declarations. This concept documents 2 member source file(s): Papyrus Script Sources (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/SkyrimNetApi.psc` | ? | 138 | 0 | 0 | 1077 |
| `Source/Scripts/SkyrimNetInternal.psc` | ? | 16 | 0 | 0 | 220 |

# Script Interfaces

### `Source/Scripts/SkyrimNetApi.psc`

`ScriptName SkyrimNetApi extends (none)`

- Functions (138): RegisterDecorator, RegisterAction, RegisterSubCategory, RegisterTag, IsActionRegistered, UnregisterAction, ExecuteAction, ExecuteActionByUUID, SetActionCooldown, GetRemainingCooldown, RegisterShortLivedEvent, RegisterShortLivedEventByUUID ... (+126 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `Source/Scripts/SkyrimNetInternal.psc`

`ScriptName SkyrimNetInternal extends (none)`

- Functions (16): ClearTimelineMessage, GetDiaryScopeMessage, SetActorDialogueTarget, SetLookAt, GetPlayerInput, ExampleDecorator, ExampleDecorator2, StartFollow_IsEligible, StartFollow_Execute, StopFollow_IsEligible, StopFollow_Execute, PauseFollow_IsEligible ... (+4 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

# Related

- [Quest controller scripts](/scripts/quest-controllers.md) — Quest controllers are primary consumers of the public Papyrus API.

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

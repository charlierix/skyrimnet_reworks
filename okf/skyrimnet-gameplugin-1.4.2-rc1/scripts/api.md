---
type: Module
title: "Papyrus API"
description: "Public SkyrimNetApi.psc Papyrus API surface and SkyrimNetInternal.psc internals."
resource: "Source/Scripts/SkyrimNetApi.psc"
tags: [papyrus, scripts, api]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Public SkyrimNetApi.psc Papyrus API surface and SkyrimNetInternal.psc internals. This concept documents 2 member source file(s): Papyrus Script Sources (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/SkyrimNetApi.psc` | ? | 139 | 0 | 0 | 1082 |
| `Source/Scripts/SkyrimNetInternal.psc` | ? | 16 | 0 | 0 | 220 |

# Script Interfaces

### `Source/Scripts/SkyrimNetApi.psc`

`ScriptName SkyrimNetApi extends (none)`

- Functions (139): RegisterDecorator, RegisterAction, RegisterSubCategory, RegisterTag, IsActionRegistered, UnregisterAction, ExecuteAction, ExecuteActionByUUID, SetActionCooldown, GetRemainingCooldown, RegisterShortLivedEvent, RegisterShortLivedEventByUUID ... (+127 more, see source)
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

- [Papyrus Headers A-L](/headers/papyrus-a-l.md) — Related: Papyrus Headers A-L
- [Papyrus Headers M-Z](/headers/papyrus-m-z.md) — Related: Papyrus Headers M-Z
- [Papyrus Controllers](/scripts/controllers.md) — Related: Papyrus Controllers

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

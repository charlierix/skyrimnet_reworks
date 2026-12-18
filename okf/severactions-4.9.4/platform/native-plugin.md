---
type: Integration
title: "Native extension plugin"
description: "SeverActionsNative.dll + SeverActionsNative.toml (at the SKSE/Plugins root) with native-facing Papyrus API scripts SeverActionsNative / SeverActionsNativeExt / SeverActionsNativeExt2 (source + compiled twins)."
resource: "00 Core/Source/Scripts/SeverActionsNative.psc"
tags: [native, papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

SeverActionsNative.dll + SeverActionsNative.toml (at the SKSE/Plugins root) with native-facing Papyrus API scripts SeverActionsNative / SeverActionsNativeExt / SeverActionsNativeExt2 (source + compiled twins). This concept documents 8 member source file(s): Papyrus Script Sources (3); Compiled Papyrus Scripts (3); Config Files (1); Asset Binaries (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActionsNative.psc` | ? | 432 | 0 | 0 | 1650 |
| `00 Core/Source/Scripts/SeverActionsNativeExt.psc` | ? | 477 | 0 | 1 | 1654 |
| `00 Core/Source/Scripts/SeverActionsNativeExt2.psc` | ? | 430 | 0 | 0 | 1820 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActionsNative.pex` | 60.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActionsNativeExt.pex` | 64.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActionsNativeExt2.pex` | 79.8KB | compiled Papyrus counterpart |

## Config Files

| File | Size | Sections |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActionsNative.toml` | 177B | 3 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActionsNative.dll` | 11.2MB | native SKSE plugin binary |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActionsNative.psc`

`ScriptName SeverActionsNative extends (none)`

- Functions (432): GetPluginVersion, StringToLower, HexToInt, TrimString, EscapeJsonString, StringContains, StringEquals, FindItemByName, FindItemInContainer, ActorHasItemByName, FindWornItemByName, GetFormGoldValue ... (+420 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActionsNativeExt.psc`

`ScriptName SeverActionsNativeExt extends (none)`

- Functions (477): Native_RegisterHealer, Native_UnregisterHealer, Native_IsHealer, Native_GetHealerCount, Native_ClearAllHealers, Native_SetHealerThresholds, Native_SetHealerMult, Native_SetHealerChance, Native_SetHealerCooldowns, Native_SetBleedoutCheatHeal, Native_IsBleedoutCheatHealEnabled, Native_ComputeBonusHeal ... (+465 more, see source)
- Events (0): -
- States (1): and
- Properties (1): defaults

### `00 Core/Source/Scripts/SeverActionsNativeExt2.psc`

`ScriptName SeverActionsNativeExt2 extends (none)`

- Functions (430): Native_GetLLMCallsEnabled, Native_SetLLMCallsEnabled, Native_GetFollowersCanTravel, Native_SetFollowersCanTravel, Native_GetKillerOf, Venture_SetTaxEnabled, Venture_SetTaxMult, Venture_AdjustHoldTaxForJarl, Venture_GetHoldTaxForJarl, Venture_DebugAdd, Venture_DebugRemove, Venture_ForceSettle ... (+418 more, see source)
- Events (0): -
- States (0): -
- Properties (2): is, write

# Config Files

### `00 Core/SKSE/Plugins/SeverActionsNative.toml`

```ini
[Info]
Name = "SeverActionsNative"
Author = "Severause"
Version = "4.9.4"

[Compatibility]
MinimumSKSEVersion = 131
MinimumSkyrimVersion = 353

[Features]
AddressLibrary = true
```

# Related

- [SeverActions.esp](/platform/esp-plugin.md) — Native exports are consumed by the systems registered through the master plugin component

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

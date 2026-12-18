---
type: Script-Module
title: "Agent framework core"
description: "Framework core: agent module lifecycle (ModuleBase) and boot/init orchestration."
resource: "00 Core/Source/Scripts/SeverActions_Init.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Framework core: agent module lifecycle (ModuleBase) and boot/init orchestration. This concept documents 4 member source file(s): Papyrus Script Sources (2); Compiled Papyrus Scripts (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Init.psc` | ReferenceAlias | 26 | 6 | 0 | 714 |
| `00 Core/Source/Scripts/SeverActions_ModuleBase.psc` | ReferenceAlias | 31 | 0 | 0 | 452 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Init.pex` | 21.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ModuleBase.pex` | 15.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Init.psc`

`ScriptName SeverActions_Init extends ReferenceAlias`

- Functions (26): Initialize, CachedProvider, RunProviderStages, SeedCustomAIOverrides, SeedSettingsFromStorageUtil, WriteSettingsMirrors, WriteSettingsMirror, InitializeHotkeySystem, InitializeWheelMenuSystem, ArmWatchdog, ArmChronoProbe, InitializePrismaUI ... (+14 more, see source)
- Events (6): OnInit, OnPlayerLoadGame, OnSettingsMirror_Init, OnChronoTick_Init, OnUpdate, OnPrismaItemMoved
- States (0): -
- Properties (1): KERNEL_ABI

### `00 Core/Source/Scripts/SeverActions_ModuleBase.psc`

`ScriptName SeverActions_ModuleBase extends ReferenceAlias`

- Functions (31): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, ServiceBool, ServiceInt, ServiceFloat, ServiceString, ServiceForm, ProbeLiveState, _NoteUnknownService, ProviderAliasId ... (+19 more, see source)
- Events (0): -
- States (0): -
- Properties (1): kContractVersion

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

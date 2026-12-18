---
type: Service
title: "Pullout Service"
description: "Mid-scene pull-out decision handling."
resource: "SKSE_Source/src/PulloutService.cpp"
tags: [pullout, climax]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Pullout service resolving the mid-scene pull-out versus stay-inside decision for male partners. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/PulloutService.cpp` | C++ Source | 38.4KB | 871 |
| `SKSE_Source/src/PulloutService.h` | C++ Header | 5.1KB | 127 |

# Code Surface

### `SKSE_Source/src/PulloutService.cpp`

- Types and enums (1): `GetExcitementMultiplierCallback`
- Key declarations (30): `GetVaginalPairs`, `error`, `IsPulloutAvailable`, `IsIntentProhibited`, `StallClimax`, `debug`, `info`, `ReleasePulloutStall`, `MakeFunctionArguments`, `operator`, `SetObject`, `OnActorMultiplierReceived`, `lock`, `IsActorStalledOrPending`, `StallActor`, `RevertStalledActors`, `warn`, `FirePulloutSensoryCue`, `FirePulloutEvent`, `move`, `ExecutePulloutNavigation`, `SetPulloutDecision`, `OnLLMDecision`, `OnLLMFailure` ... (+6 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/PulloutService.h`

- Types and enums (2): `PulloutService`, `VaginalPair`
- Key declarations (22): `GetSingleton`, `IsPulloutAvailable`, `GetVaginalPairs`, `IsIntentProhibited`, `StallClimax`, `ReleasePulloutStall`, `FirePulloutSensoryCue`, `FirePulloutEvent`, `ExecutePulloutNavigation`, `SetPulloutDecision`, `OnLLMDecision`, `OnLLMFailure`, `CheckActiveThreads`, `SyncOStimPulloutSetting`, `GetOStimPulloutHotkey`, `TriggerPlayerPullout`, `OnThreadEnd`, `Reset`, `StallActor`, `RevertStalledActors`, `IsActorStalledOrPending`, `OnActorMultiplierReceived`
- Namespaces: `OStimNet`

# Related

- [Decision Prompt Templates](/skyrimnet-plugin/prompts/decision-templates.md) — pullout decision template

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


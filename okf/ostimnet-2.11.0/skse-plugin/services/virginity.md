---
type: Service
title: "Virginity Service"
description: "Virginity tracking, persistence and events."
resource: "SKSE_Source/src/OVirginityService.cpp"
tags: [virginity, tracking]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Virginity service tracking first-encounter state, persistence, and the events that notify SkyrimNet. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/OVirginityService.cpp` | C++ Source | 40.5KB | 964 |
| `SKSE_Source/src/OVirginityService.h` | C++ Header | 4.8KB | 118 |

# Code Surface

### `SKSE_Source/src/OVirginityService.cpp`

- Types and enums (3): `BatchState`, `IsVirginCallback`, `MemorySpec`
- Key declarations (33): `void`, `FinishOnce`, `operator`, `SetObject`, `DispatchRegisterEvent`, `MakeFunctionArguments`, `ResolveActorLocationName`, `CollectActorFormIDs`, `ResolveVirginIsMain`, `DispatchVirginityLossMemory`, `thread`, `Initialize`, `info`, `IsActorEligible`, `IsActorInTrackedThread`, `lock`, `OnVirginityResolved`, `GetCachedVirginity`, `EnsureActorsResolved`, `warn`, `sleep_for`, `OnThreadStart`, `cacheLock`, `TransferForContinuation` ... (+9 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/OVirginityService.h`

- Types and enums (3): `OVirginityService`, `CacheEntry`, `DefloweredRecord`
- Key declarations (18): `GetSingleton`, `Initialize`, `IsLoaded`, `GetCachedVirginity`, `EnsureActorsResolved`, `void`, `OnThreadStart`, `TransferForContinuation`, `ThreadHasActiveVirgin`, `ClampInitialVirginSpeed`, `OnSceneChanged`, `CheckThreadVirginityLoss`, `OnThreadEnd`, `ClearThread`, `Reset`, `OnVirginityResolved`, `IsActorEligible`, `IsActorInTrackedThread`
- Namespaces: `OStimNet`

# Related

- [SkyrimNet Triggers](/skyrimnet-plugin/triggers.md) — triggers reacting to virginity events

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


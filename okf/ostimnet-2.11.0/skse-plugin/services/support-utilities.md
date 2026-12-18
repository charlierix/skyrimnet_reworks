---
type: Service
title: "Support Utilities"
description: "Shared helpers: actor utils, keyword utils, debounce queue and JSON service."
resource: "SKSE_Source/src/ActorUtils.h"
tags: [utils, helpers]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Shared utility headers: actor utilities, keyword helpers, the JSON service, and the debounced update queue. It documents 4 member source file(s): C++ Header (4).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ActorUtils.h` | C++ Header | 6.7KB | 156 |
| `SKSE_Source/src/DebounceQueue.h` | C++ Header | 33.6KB | 787 |
| `SKSE_Source/src/JsonService.h` | C++ Header | 7.8KB | 193 |
| `SKSE_Source/src/KeywordUtils.h` | C++ Header | 428B | 15 |

# Code Surface

### `SKSE_Source/src/ActorUtils.h`

- Types and enums (2): `OStimCondition`, `enum OStimCondition`
- Key declarations (9): `IsInFactionByEditorID`, `IsInFaction`, `IsBlockedForNewEncounter`, `trace`, `GetFormID`, `GetNearbyActors`, `warn`, `GetName`, `push_back`
- Namespaces: `OStimNet`

### `SKSE_Source/src/DebounceQueue.h`

- Types and enums (13): `DebounceQueue`, `ClimaxEntry`, `OcumAppliedEntry`, `OcumSquirtEntry`, `ClimaxBatchData`, `EventType`, `EventKey`, `EventKeyHash`, `QueueEntry`, `PendingClimax`, `ProximityPauseState`, `FireData`, `enum EventType`
- Key declarations (40): `FireRemoveSpectatorEvent`, `c_str`, `SendEvent`, `DebounceQueue`, `_sceneChangeCb`, `_climaxCb`, `_speedChangeCb`, `_threadEndGraceCb`, `_getActiveThreads`, `PostSceneChange`, `lk`, `RescheduleUnderLock`, `FlushSceneChange`, `erase`, `CancelUnderLock`, `CancelSceneChange`, `PostClimaxEvent`, `push_back`, `PostClimaxOcumApplied`, `move`, `PostClimaxSquirt`, `transform`, `tolower`, `PostSpeedChange` ... (+16 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/JsonService.h`

- Types and enums (0): -
- Key declarations (18): `Traverse`, `sv`, `keyLower`, `transform`, `tolower`, `dump`, `GetArrayLength`, `size`, `GetActorArray`, `ResolveNamesToFormIDs`, `warn`, `info`, `push_back`, `SanitizeLLMJson`, `s`, `remove_prefix`, `string`, `GetActor`
- Namespaces: `OStimNet`

### `SKSE_Source/src/KeywordUtils.h`

- Types and enums (0): -
- Key declarations (2): `FormHasKeyword`, `HasKeyword`
- Namespaces: `OStimNet`

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


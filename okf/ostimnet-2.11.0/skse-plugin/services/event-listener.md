---
type: Service
title: "OStim Event Listener"
description: "Subscribes to OStim scene events and dispatches framework events."
resource: "SKSE_Source/src/ModEventDispatch.h"
tags: [ostim, events, listener]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

OStim event subscription service: the central listener header, shared event helpers, and the mod event dispatch table. It documents 3 member source file(s): C++ Header (3).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ModEventDispatch.h` | C++ Header | 1.1KB | 28 |
| `SKSE_Source/src/OStimEventHelpers.h` | C++ Header | 19.5KB | 423 |
| `SKSE_Source/src/OStimEventListener.h` | C++ Header | 65.3KB | 1230 |

# Code Surface

### `SKSE_Source/src/ModEventDispatch.h`

- Types and enums (0): -
- Key declarations (6): `FireModEvent`, `evName`, `strArgStr`, `AddTask`, `c_str`, `SendEvent`
- Namespaces: `OStimNet`

### `SKSE_Source/src/OStimEventHelpers.h`

- Types and enums (4): `ClimaxCumTarget`, `ClimaxActorResult`, `ClimaxActorSnapshot`, `AreaEntry`
- Key declarations (21): `EscapeJsonString`, `reserve`, `NormalizeArea`, `transform`, `tolower`, `FindActorPosition`, `BuildClimaxActorData`, `push_back`, `try_emplace`, `sort`, `erase`, `insert`, `FormatAreaSentence`, `AreaDisplayName`, `FormatMultiOutsideAreaSentence`, `FormatActorList`, `FormatClimaxMessage`, `empty`, `back`, `findOrAddEntry`, `count`
- Namespaces: `OStimNet`

### `SKSE_Source/src/OStimEventListener.h`

- Types and enums (2): `OStimEventListener`, `PendingEnd`
- Key declarations (40): `Register`, `AddEventSink`, `info`, `error`, `GetInstance`, `ClaimPendingNonOStimNetThread`, `GetSingleton`, `OnNewThreadStart`, `TryActivateClaimedThread`, `warn`, `RegisterOcumApplied`, `PostClimaxOcumApplied`, `RegisterOcumSquirt`, `PostClimaxSquirt`, `Reset`, `Stop`, `clear`, `CancelPendingThread`, `erase`, `CancelThreadEndGrace`, `MarkSkipNextSceneTrigger`, `insert`, `ClearSkipNextSceneTrigger`, `sv` ... (+16 more in source)
- Namespaces: `OStimNet`

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


---
type: Service
title: "Scheduled Evaluation Service"
description: "Schedules periodic re-evaluations during ongoing scenes."
resource: "SKSE_Source/src/ScheduledEvalService.cpp"
tags: [scheduling, evaluation]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Scheduled evaluation service running periodic mid-scene re-evaluations. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ScheduledEvalService.cpp` | C++ Source | 11.1KB | 292 |
| `SKSE_Source/src/ScheduledEvalService.h` | C++ Header | 1.1KB | 46 |

# Code Surface

### `SKSE_Source/src/ScheduledEvalService.cpp`

- Types and enums (0): -
- Key declarations (15): `Reset`, `lock`, `info`, `OnThreadStart`, `OnSceneChanged`, `OnThreadEnd`, `ClearInFlight`, `PauseThread`, `ResumeThread`, `TriggerPlayerAdvance`, `warn`, `StartLoop`, `StopLoop`, `RunLoop`, `debug`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ScheduledEvalService.h`

- Types and enums (1): `ScheduledEvalService`
- Key declarations (13): `GetSingleton`, `OnThreadStart`, `OnSceneChanged`, `OnThreadEnd`, `ClearInFlight`, `PauseThread`, `ResumeThread`, `TriggerPlayerAdvance`, `Reset`, `ScheduledEvalService`, `StartLoop`, `StopLoop`, `RunLoop`
- Namespaces: `OStimNet`

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


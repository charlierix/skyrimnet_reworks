---
type: Service
title: "Location Scan Service"
description: "Location scanning producing encounter candidate context for prompts."
resource: "SKSE_Source/src/LocationScanService.cpp"
tags: [location, scan, context]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Location scan service gathering situational context for LLM evaluations during encounters. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/LocationScanService.cpp` | C++ Source | 20.3KB | 504 |
| `SKSE_Source/src/LocationScanService.h` | C++ Header | 6.8KB | 159 |

# Code Surface

### `SKSE_Source/src/LocationScanService.cpp`

- Types and enums (1): `ScanBestBedsCallback`
- Key declarations (25): `ScanBestBedsCallback`, `operator`, `SetObject`, `void`, `Register`, `warn`, `info`, `Reset`, `OnGameReady`, `TriggerManualScan`, `ProcessEvent`, `debug`, `ScheduleScan`, `lk`, `threadLock`, `CancelDelay`, `RunScan`, `now`, `ShowHUDMessage`, `MakeFunctionArguments`, `ContinueScan`, `CacheKeywords`, `error`, `IsLocationTypeAllowed` ... (+1 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/LocationScanService.h`

- Types and enums (2): `LocationFingerprint`, `LocationScanService`
- Key declarations (15): `IsMeaningfullyDifferentFrom`, `GetSingleton`, `Register`, `Reset`, `OnGameReady`, `TriggerManualScan`, `GetGeneration`, `ProcessEvent`, `LocationScanService`, `ScheduleScan`, `CancelDelay`, `ContinueScan`, `BuildContextJson`, `IsLocationTypeAllowed`, `CacheKeywords`
- Namespaces: `OStimNet`

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


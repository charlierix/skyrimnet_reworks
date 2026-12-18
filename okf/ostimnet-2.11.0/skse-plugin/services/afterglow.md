---
type: Service
title: "Afterglow Service"
description: "Post-scene afterglow state and effects."
resource: "SKSE_Source/src/AfterglowService.cpp"
tags: [afterglow, scenes]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Afterglow service maintaining post-scene state after an OStim thread ends. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/AfterglowService.cpp` | C++ Source | 35.3KB | 871 |
| `SKSE_Source/src/AfterglowService.h` | C++ Header | 5.1KB | 116 |

# Code Surface

### `SKSE_Source/src/AfterglowService.cpp`

- Types and enums (0): -
- Key declarations (27): `TruncatePreview`, `ToLowerCopy`, `out`, `transform`, `ReadOStimGlobalBool`, `WillOStimEndThreadOnClimax`, `IsIntentAllowed`, `IsSexualScene`, `IsInAfterglow`, `lock`, `OnClimax`, `info`, `debug`, `OnPrefetchComplete`, `warn`, `OnSceneChangeImmediate`, `Tick`, `TryProceedToConfirmOrTransition`, `ShowConfirmationModal`, `move`, `ExecuteAfterglowTransition`, `MakeFunctionArguments`, `argScene`, `FireAfterglowComment` ... (+3 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/AfterglowService.h`

- Types and enums (2): `AfterglowService`, `ThreadAfterglowState`
- Key declarations (18): `GetSingleton`, `OnClimax`, `OnSceneChangeImmediate`, `Tick`, `IsInAfterglow`, `OnThreadEnd`, `Reset`, `IsSexualScene`, `ReadOStimGlobalBool`, `WillOStimEndThreadOnClimax`, `IsIntentAllowed`, `ToLowerCopy`, `OnPrefetchComplete`, `TryProceedToConfirmOrTransition`, `ShowConfirmationModal`, `ExecuteAfterglowTransition`, `FireAfterglowComment`, `StopNpcAfterglowThread`
- Namespaces: `OStimNet`

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


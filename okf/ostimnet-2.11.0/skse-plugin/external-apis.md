---
type: API
title: "External C++ APIs"
description: "Public API headers for OStim Navigator, OstimNG thread API and SkyrimNet."
resource: "SKSE_Source/src/api/OStimNavigator_PublicAPI.h"
tags: [api, cpp, headers]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Public C++ interfaces for sibling integrations: the OStim Navigator public API, the OstimNG thread API, and the SkyrimNet-facing public API header. It documents 3 member source file(s): C++ Header (3).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/api/OStimNavigator_PublicAPI.h` | C++ Header | 23.2KB | 543 |
| `SKSE_Source/src/api/OstimNG-API-Thread.h` | C++ Header | 13.2KB | 329 |
| `SKSE_Source/src/api/SkyrimNet_PublicAPI.h` | C++ Header | 19.7KB | 362 |

# Code Surface

### `SKSE_Source/src/api/OStimNavigator_PublicAPI.h`

- Types and enums (2): `Intent`, `enum Intent`
- Key declarations (5): `ONavFindFunctions`, `GetProcAddress`, `IntentFromString`, `transform`, `IntentToString`
- Namespaces: `OStimNavigatorAPI`

### `SKSE_Source/src/api/OstimNG-API-Thread.h`

- Types and enums (15): `InterfaceVersion`, `APIResult`, `ThreadEvent`, `Controls`, `KeyData`, `ActorData`, `NavigationData`, `ActorAlignmentData`, `SceneSearchResult`, `OptionsMenuItem`, `IThreadInterface`, `enum InterfaceVersion`, `enum APIResult`, `enum ThreadEvent`, `enum Controls`
- Key declarations (8): `void`, `MigrateThread`, `MigrateThreadToScene`, `GetAPI`, `GetProcAddress`, `requestAPI`, `NotifyEvent`, `NotifyControlInput`
- Namespaces: `OstimNG_API`

### `SKSE_Source/src/api/SkyrimNet_PublicAPI.h`

- Types and enums (0): -
- Key declarations (7): `bool`, `int`, `uint64_t`, `string`, `void`, `FindFunctions`, `GetProcAddress`

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


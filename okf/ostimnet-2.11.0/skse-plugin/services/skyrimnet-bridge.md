---
type: Service
title: "SkyrimNet Event Bridge"
description: "Converts OStim events into SkyrimNet event payloads and manages the event channel."
resource: "SKSE_Source/src/EventPayloadBuilder.h"
tags: [events, skyrimnet, bridge]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

SkyrimNet bridge service: SkyrimNetIntegration.cpp and .h host the integration entry points, and EventPayloadBuilder.h assembles event payloads for the SkyrimNet channel. It documents 3 member source file(s): C++ Header (2); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/EventPayloadBuilder.h` | C++ Header | 26.6KB | 509 |
| `SKSE_Source/src/SkyrimNetIntegration.cpp` | C++ Source | 167.5KB | 3366 |
| `SKSE_Source/src/SkyrimNetIntegration.h` | C++ Header | 11.3KB | 229 |

# Code Surface

### `SKSE_Source/src/EventPayloadBuilder.h`

- Types and enums (0): -
- Key declarations (24): `BuildBaseEventJson`, `GetIntent`, `GetFormattedMainActorNames`, `GetFormattedSecondaryActorNames`, `GetThreadType`, `BuildContinueThread`, `oldFormIDs`, `insert`, `push_back`, `empty`, `dump`, `BuildStop`, `BuildStopFromSnapshot`, `BuildThreadEscalated`, `BuildSpectatorAdded`, `GetActorDisplayName`, `FormatActorNames`, `BuildSpectatorFled`, `BuildIntentChanged`, `BuildPullout`, `GetPossessivePronoun`, `BuildVirginityRoleTag`, `BuildVirginityLost`, `BuildVirginityLostDiary`
- Namespaces: `OStimNet`, `detail`

### `SKSE_Source/src/SkyrimNetIntegration.cpp`

- Types and enums (2): `PurgeThenNarrateCallback`, `TransitionJoinState`
- Key declarations (40): `InitSkyrimNetAPI`, `GetSkyrimNetAPIVersion`, `GetPluginConfig`, `GetPluginConfigValue`, `RegisterDecorator`, `string`, `info`, `error`, `IsNotInOngoingEncounter`, `trace`, `HasInstalledDanceScenes`, `GetInstalledDanceTypes`, `JoinDanceTypesCsv`, `ComputeThreadPaceTier`, `transform`, `warn`, `ShowLLMRetryModal`, `void`, `move`, `Register`, `debug`, `snprintf`, `EvaluatePreStartSexualSceneImpl`, `EvaluatePreStartSexualScene` ... (+16 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/SkyrimNetIntegration.h`

- Types and enums (0): -
- Key declarations (14): `InitSkyrimNetAPI`, `GetSkyrimNetAPIVersion`, `GetPluginConfig`, `GetPluginConfigValue`, `Register`, `EvaluateExternalSexualThread`, `EvaluateJoinOngoingSex`, `EvaluateInviteToSex`, `EvaluateLocationScan`, `DispatchTransientReaction`, `TriggerSceneTransitionReaction`, `TriggerPaceChangeReaction`, `CaptureThreadPhysicalTraits`, `SummarizeEncounterAndFireStop`
- Namespaces: `OStimNet`

# Related

- [SkyrimNet Plugin Platform](/skyrimnet-plugin/platform.md) — plugin manifest consumed by the SkyrimNet host

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


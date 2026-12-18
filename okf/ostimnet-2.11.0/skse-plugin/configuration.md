---
type: System
title: "Configuration System"
description: "Config service parsing and validating settings plus the OStim options JSON contract."
resource: "SKSE/Plugins/OStim/options/OstimNetOptions.json"
tags: [config, json, settings]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Configuration service for runtime options: Config.cpp and Config.h parse and validate the settings model, and OstimNetOptions.json is the shipped options contract under SKSE/Plugins/OStim/options. It documents 3 member source file(s): C++ Header (1); C++ Source (1); JSON (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE/Plugins/OStim/options/OstimNetOptions.json` | JSON | 3.0KB | 95 |
| `SKSE_Source/src/Config.cpp` | C++ Source | 19.0KB | 559 |
| `SKSE_Source/src/Config.h` | C++ Header | 13.4KB | 309 |

# Code Surface

### `SKSE_Source/src/Config.cpp`

- Types and enums (0): -
- Key declarations (40): `LoadManifestDefaults`, `warn`, `info`, `error`, `GetValue`, `NearbyActorsRadius`, `NearbyActorsHumanoidOnly`, `UseCustomDescriptions`, `AllowSpawnedFurniture`, `ForceSlowStart`, `OstimScenesIntentRule`, `GmLlmVariant`, `FastLlmVariant`, `RagQueryLlmVariant`, `UseDecisions`, `ScheduledEvalPlayerThread`, `ScheduledEvalNpcThreads`, `ScheduledEvalIntervalSeconds`, `ProximityPauseRadius`, `CommentsPrioritizeNearestThread`, `CommentGenderPriority`, `CommentCooldownSeconds`, `EnablePaceChangeComments`, `EnableSpectators` ... (+16 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/Config.h`

- Types and enums (1): `Config`
- Key declarations (40): `GetSingleton`, `UseCustomDescriptions`, `AllowSpawnedFurniture`, `ForceSlowStart`, `OstimScenesIntentRule`, `CommentsPrioritizeNearestThread`, `CommentGenderPriority`, `CommentCooldownSeconds`, `EnablePaceChangeComments`, `ActionsCooldown`, `ActionsDeclineCooldown`, `EnableSpectators`, `SpectatorScanIntervalSeconds`, `SpectatorScanRadius`, `OstimSceneChangeDebounce`, `ClimaxDebounceSeconds`, `EnableInternalClimaxPromptCue`, `EnableBodyPartSizeCues`, `SpeedChangeDebounceSeconds`, `ShowConfirmationModalForAggressiveIntent`, `ShowConfirmationModalWithNoPlayer`, `ConfirmStartNewSex`, `ConfirmJoinOngoingSex`, `ConfirmInviteToYourSex` ... (+16 more in source)
- Namespaces: `OStimNet`

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


---
type: Service
title: "Thread Registry"
description: "Central registry of OStim threads, participants and state."
resource: "SKSE_Source/src/ThreadRegistry.h"
tags: [threads, registry]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Central registry service tracking OStim threads, participants, and per-thread state for the rest of the plugin. It documents 1 member source file(s): C++ Header (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ThreadRegistry.h` | C++ Header | 91.1KB | 1992 |

# Code Surface

### `SKSE_Source/src/ThreadRegistry.h`

- Types and enums (21): `ThreadType`, `ThreadPhase`, `PulloutDecision`, `TimelineEntryKind`, `TimelineEntry`, `SceneTransitionRecord`, `TransientReactionCue`, `CapturedActorPhysicalTraits`, `EncounterStopSnapshot`, `ThreadRegistry`, `ActiveSceneInfo`, `SpectatorInfo`, `DebugThreadSnapshot`, `DebugRegistryOverview`, `ClaimRecord`, `ActorEntry`
- Key declarations (40): `ThreadTypeToString`, `ThreadTypeFromString`, `transform`, `tolower`, `ThreadPhaseToString`, `PulloutDecisionToString`, `PulloutDecisionFromString`, `TimelineEntryKindToLabel`, `GetSingleton`, `AllocateClaimToken`, `lock`, `IntentToString`, `move`, `ConfirmClaim`, `erase`, `ConsumeActiveClaim`, `empty`, `end`, `warn`, `clear`, `HasPendingClaimForActors`, `DiscardPendingClaimsForActors`, `SetPhase`, `info` ... (+16 more in source)
- Namespaces: `OStimNet`

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


---
type: Service
title: "Decision Pipeline"
description: "Drives the multi-step LLM decision evaluations for scene actions."
resource: "SKSE_Source/src/SkyrimNetDecisions.cpp"
tags: [llm, decisions, evaluation]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Decision pipeline service: SkyrimNetDecisions.cpp and .h drive multi-step LLM decision evaluations for scene actions such as start, join, invite, and pullout. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/SkyrimNetDecisions.cpp` | C++ Source | 132.8KB | 2825 |
| `SKSE_Source/src/SkyrimNetDecisions.h` | C++ Header | 3.2KB | 88 |

# Code Surface

### `SKSE_Source/src/SkyrimNetDecisions.cpp`

- Types and enums (10): `ActorRoleScore`, `RoleActorItem`, `RoleCombination`, `ParticipantSnap`, `PreStartRoleCombo`, `NonSexParty`, `InviteeItem`, `InviteRoleCombo`, `CandidateSnap`, `ScanRoleCombo`
- Key declarations (35): `SanitizeSingleLine`, `SanitizeKey`, `IsPlayerFormID`, `IsExcludedClimaxAction`, `transform`, `snprintf`, `ShowDecisionRetryModal`, `void`, `move`, `ShouldFallbackToChatOnFailure`, `RunFallbackOnGameThread`, `GetChoiceAnswer`, `GetChoiceProbability`, `GetNoulAnswer`, `BalanceMainAndSecondaryRoles`, `BuildRoleCombinations`, `IsMaleFemalePair`, `IsActorWearingBodyOrPelvisClothes`, `IsUndressDisallowedIntent`, `CanAskUndressForActors`, `ResolvePreStartFurniture`, `info`, `IsAvailable`, `EvaluatePreStartSexualScene` ... (+11 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/SkyrimNetDecisions.h`

- Types and enums (0): -
- Key declarations (10): `IsAvailable`, `EvaluatePreStartSexualScene`, `void`, `EvaluateExternalSexualThread`, `EvaluateNonSexualScene`, `EvaluateJoinOngoingSex`, `EvaluateInviteToSex`, `EvaluateLocationScan`, `EvaluatePulloutDecision`, `SelectTransitionSpeaker`
- Namespaces: `OStimNet`

# Related

- [Decision Prompt Templates](/skyrimnet-plugin/prompts/decision-templates.md) — authoring templates for decision evaluations

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


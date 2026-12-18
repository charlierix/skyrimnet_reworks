---
type: Prompt
title: "Action Prompt Modules"
description: "Per-action prompt fragments rendering each action dialogue."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_change_dance.prompt"
tags: [prompts, actions, dialogue]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Per-action prompt fragments rendering each action dialogue. This concept documents 15 member source file(s): Prompt Modules (15).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_change_dance.prompt` | _curScene and _curScene.description != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_change_sex_scene_intent.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_change_sex_scene_pace.prompt` | speedDirection == "both" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_change_sex_scene_rag.prompt` | _curScene and _curScene.description != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_escalate_to_sex.prompt` | _tt == "dance" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_invite_to_your_sex.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_join_ongoing_sex.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_manage_intimate_scenes.prompt` | is_rag_sex_scene_change_available(npc.UUID) == "available" - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_pullout_decision.prompt` | ostimNetSettings.internalClimaxPromptCue and speakingNpc.isFemale | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_spectate_sex.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_spectate_sex_flee.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_start_care_scene.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_start_dance.prompt` | ostimPotentialParticipantsString != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_start_new_sex.prompt` | is_join_ongoing_sex_available(npc.UUID) == "available" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_actions/ostimnet_action_stop_sex.prompt` | _tt == "dance" - | - |

# Citations

All 15 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Action
title: "SkyrimNet Actions"
description: "The 16 action definitions: start, join, invite, intent, pace, dance, spectator, pullout and stop."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeDance.yaml"
tags: [actions, yaml, definitions]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

The 16 action definitions: start, join, invite, intent, pace, dance, spectator, pullout and stop. This concept documents 16 member source file(s): SkyrimNet Action Configs (16).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeDance.yaml` | ChangeDance | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_change_dance\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeSexScene.yaml` | ChangeSexScene | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_change_sex_scene_rag\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeSexSceneIntent.yaml` | ChangeSexSceneIntent | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_change_sex_scene_intent... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeSexScenePace.yaml` | ChangeSexScenePace | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_change_sex_scene_pace\"... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/EscalateToSex.yaml` | EscalateToSex | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_escalate_to_sex\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/InviteToYourSex.yaml` | InviteToYourSex | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_invite_to_your_sex\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/JoinOngoingSex.yaml` | JoinOngoingSex | TTON_CategoryStart | "{{render_template(\"ostimnet_actions/ostimnet_action_join_ongoing_sex\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ManageIntimateScenes.yaml` | ManageIntimateScenes | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_manage_intimate_scenes\... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/PulloutDecision.yaml` | PulloutDecision | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_pullout_decision\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/SpectatorOfSex.yaml` | SpectatorOfSex | - | "{{render_template(\"ostimnet_actions/ostimnet_action_spectate_sex\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/SpectatorOfSexFlee.yaml` | SpectatorOfSexFlee | - | "{{render_template(\"ostimnet_actions/ostimnet_action_spectate_sex_flee\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/StartCareScene.yaml` | StartCareScene | TTON_CategoryStart | "{{render_template(\"ostimnet_actions/ostimnet_action_start_care_scene\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/StartDance.yaml` | StartDance | TTON_CategoryStart | "{{render_template(\"ostimnet_actions/ostimnet_action_start_dance\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/StartIntimateScenes.yaml` | StartIntimateScenes | TTON_CategoryStart | Intimate & expressive actions - start sex, start non-sexual care action(huggi... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/StartNewSex.yaml` | StartNewSex | TTON_CategoryStart | "{{render_template(\"ostimnet_actions/ostimnet_action_start_new_sex\")}}" |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/StopSex.yaml` | StopSex | TTON_CategoryManage | "{{render_template(\"ostimnet_actions/ostimnet_action_stop_sex\")}}" |

# Example Action Config

Excerpt from `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/actions/ChangeDance.yaml`:

```yaml
customCategory: TTON_CategoryManage
name: ChangeDance
description: "{{render_template(\"ostimnet_actions/ostimnet_action_change_dance\")}}"
questEditorId: TTON_MainController
scriptName: TTON_Actions
executionFunctionName: ChangeDanceActionExecute
parameterMapping:
  - type: speaker
    name: akActor
    description: Speaker Actor parameter (triggering entity)
  - type: dynamic
    name: initiator
    description: Actor's display name who initiated or requested changing the dance.
    useNearbyActors: false
  - type: dynamic
    name: reasoning
    description: Describe the new dance style, rhythm, or move being initiated or agreed to in 1 short sentence.
  - type: dynamic
    name: danceType
    description: New dance style chosen from the available dance styles listed in the description.
enabled: true
eligibilityRules:
```

# Related

- [Action Prompt Modules](/skyrimnet-plugin/prompts/action-prompts.md) — runtime prompt fragments rendered for each action

# Citations

All 16 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

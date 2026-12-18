---
type: Action-Set
title: "FollowWait-Casual action set"
description: "Casual follow/wait action YAMLs (3)."
resource: "Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Casual follow/wait action YAMLs (3). This concept documents 3 member source file(s): SkyrimNet Action Configs (3).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml` | StartFollowing | sa_tagalong | "Use when {{ player.name }} asks the speaker to come along now and the speake... |
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/stopfollowing.yaml` | StopFollowing | sa_tagalong | 0184_severactions_tagalong.prompt points at this action only where these rules pass (it... |
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/tagalong.yaml` | TagAlong | sa_tagalong | "Category: the speaker walks along behind the player for a while without join... |

# Example Action Config

Excerpt from `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml`:

```yaml
customCategory: sa_tagalong
name: StartFollowing
description: "Use when {{ player.name }} asks the speaker to come along now and the speaker agrees in this line to walk behind them for a while without joining as a companion (a friend coming to the inn, a local curious to see the ruin), or when the speaker, told to wait while tagging along, comes along again. Not for the speaker going ahead to a place (travel), leading the way for {{ player.name }}, and not for joining up for the long road (Companionship)."
questEditorId: SeverActions
scriptName: SeverActions_Follow
executionFunctionName: TagAlong_Execute
parameterMapping:
  - type: speaker
    name: akActor
    description: the actor falling in behind {{ player.name }}
enabled: true
eligibilityRules:
  - conditions:
      # The Final Audit's General and Legates never follow anyone; its twelve
      # soldiers only with enterpriseLevyRecruitable on. String-compared custom
      # decorator: "" = free to follow.
      #
      # THIS RULE FAILS CLOSED, AND THAT IS DELIBERATE. SkyrimNet's
      # EligibilityChecker returns false for an UNREGISTERED decorator before
      # it ever compares, so if SeverActionsNative.dll is missing/stale (or
      # SkyrimNet is pre-API-v5) this action goes ineligible for EVERY NPC —
      # there is no fail-open formulation, inverting the operator behaves
```

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

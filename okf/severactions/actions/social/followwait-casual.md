---
type: Action set
title: "Casual Follow Actions"
description: "Casual follow and tag-along actions for informal convoy behaviour."
resource: "Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml"
tags: [followers, casual, tag-along]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Casual follow and tag-along actions for informal convoy behaviour. This concept documents 3 member source file(s): SkyrimNet Action Configs (3).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml` | StartFollowing | sa_tagalong | "Use when {{ player.name }} asks the speaker to come along now and the speake... |
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/stopfollowing.yaml` | StopFollowing | sa_tagalong | "Use when the speaker, who has been tagging along behind {{ player.name }}, s... |
| `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/tagalong.yaml` | TagAlong | sa_tagalong | "Category: the speaker walks along behind the player for a while without join... |

# Example Action Config

Excerpt from `Actions/FollowWait-Casual/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/startfollowing.yaml`:

```yaml
customCategory: sa_tagalong
name: StartFollowing
description: "Use when {{ player.name }} asks the speaker to come along now and the speaker agrees in this line to walk behind them for a while without joining as a companion: a friend coming to the inn, a curious local tagging along to see the ruin. Not for the speaker going ahead to a place (Journeys), and not for joining up for the long road (Companionship)."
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
      # Imperial tax collectors are loyal to the Empire alone — never
      # recruitable, by design (P2 Final Audit). String-compared custom
      # decorator: "" = not a collector.
      #
      # THIS RULE FAILS CLOSED, AND THAT IS DELIBERATE. SkyrimNet's
      # EligibilityChecker returns false for an UNREGISTERED decorator before
      # it ever compares, so if SeverActionsNative.dll is missing/stale (or
      # SkyrimNet is pre-API-v5) this action goes ineligible for EVERY NPC —
      # there is no fail-open formulation, inverting the operator behaves
```

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

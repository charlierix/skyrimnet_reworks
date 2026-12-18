---
type: Action set
title: "Follow and Wait Actions"
description: "Strict follower orders: resume following and waiting for the player."
resource: "Actions/FollowWait/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/resumefollowing.yaml"
tags: [followers, wait, orders]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Strict follower orders: resume following and waiting for the player. This concept documents 2 member source file(s): SkyrimNet Action Configs (2).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/FollowWait/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/resumefollowing.yaml` | ResumeFollowing | sa_companionship | CompanionGroup::Refusal (Native/src/CompanionGroup.h) applies these rules to the others... |
| `Actions/FollowWait/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/waitforplayerhere.yaml` | WaitForPlayerHere | sa_companionship | CompanionGroup::Refusal (Native/src/CompanionGroup.h) applies these rules to the others... |

# Example Action Config

Excerpt from `Actions/FollowWait/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/resumefollowing.yaml`:

```yaml
customCategory: sa_companionship
name: ResumeFollowing
description: "Use when {{ player.name }} calls back someone who is waiting for them, a companion or someone tagging along who was told to wait ('come on', 'follow me'), and they pick up and follow again in this line. Not for someone already walking with {{ player.name }}, who needs no action unless they pass the call on to others who are waiting, and not for rejoining after being sent home (SetCompanion)."
questEditorId: SeverActions
scriptName: SeverActions_FollowerManager
executionFunctionName: CompanionFollowWith
parameterMapping:
  - type: speaker
    name: akActor
    description: the companion picking up the road again
  - type: dynamic
    name: alsoFollowing
    description: "the other companions or people tagging along whom the player calls back along with the speaker in this same line, by their exact names as listed in Nearby Actors, as one text, comma-separated (e.g. 'Rin, Rayya'); for 'all of you' or 'everyone', those nearby who were waiting. Never the speaker, a bystander, someone already walking with the player, or someone told to stay. Leave empty when only the speaker comes"
    optional: true
    default: ""
enabled: true
defaultPriority: 7
# CompanionGroup::Refusal (Native/src/CompanionGroup.h) applies these rules to the others in alsoFollowing:
# a new rule here is a line there.
eligibilityRules:
  # OWNERSHIP GATE — same shape as waitforplayerhere.yaml (review finding on PR
  # #466). Without one, the LLM could hand ANY NPC to StartFollowing, which
```

# Related

- [Casual Follow Actions](/actions/social/followwait-casual.md) — Strict orders complement the casual follow variants.

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

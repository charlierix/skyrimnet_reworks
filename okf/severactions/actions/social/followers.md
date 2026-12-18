---
type: Action set
title: "Follower Actions"
description: "Follower actions: set companions, dismiss followers and companionship requests."
resource: "Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/companionship.yaml"
tags: [followers, companions]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Follower actions: set companions, dismiss followers and companionship requests. This concept documents 5 member source file(s): SkyrimNet Action Configs (5).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/companionship.yaml` | Companionship | sa_companionship | "Category: the player's companions, anyone walking along with the player, and... |
| `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/declinecompanionrequest.yaml` | DeclineCompanionRequest | sa_companionship | "Only while {{ player.name }} has just asked the speaker to travel with them... |
| `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dismissfollower.yaml` | DismissFollower | sa_companionship | "Use when {{ player.name }} tells the companion to go home or part ways now,... |
| `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/followerleaves.yaml` | FollowerLeaves | sa_companionship | "Very rare. Use only when the companion quits {{ player.name }}'s company for... |
| `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/setcompanion.yaml` | SetCompanion | sa_companionship | "Use when the speaker clearly agrees in this line to join {{ player.name }} a... |

# Example Action Config

Excerpt from `Actions/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/companionship.yaml`:

```yaml
customCategory: sa_companionship
name: Companionship
description: "Category: the player's companions, anyone walking along with the player, and standing duties: someone joins the player as a companion; someone walking with the player waits at this spot, or follows again after waiting; a companion parts ways and goes home, or quits for good after long mistreatment; the place where the player and a companion are standing becomes that companion's home; someone takes up or gives up attending another person as a bodyguard, squire or the like. Only for a decision made in this line; talk of someday is not. Walking along for a short while without joining is TagAlong."
enabled: true

eligibilityRules:
  - conditions:
      # A bound captive cannot act (see the is_kidnap_victim bullet in CLAUDE.md).
      - decoratorName: "is_kidnap_victim"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: ""
    logicalOperator: "AND"
    required: true
```

# Related

- [Companion Scripts](/scripts/companions.md) — Follower management scripts implement companion state.
- [Companion and Social Prompts](/prompts/companion-social.md) — Companion life, mind and gossip prompts enrich followers.
- [Daegon Kaekiri Patch](/patches/daegon-kaekiri.md) — The Daegon patch wires custom followers into these flows.

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

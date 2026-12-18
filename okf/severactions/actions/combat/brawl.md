---
type: Action set
title: "Brawl Actions"
description: "Brawl actions: challenge, accept, decline and forfeit unarmed duels."
resource: "Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptbrawl.yaml"
tags: [brawl, duel, tavern]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Brawl actions: challenge, accept, decline and forfeit unarmed duels. This concept documents 5 member source file(s): SkyrimNet Action Configs (5).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptbrawl.yaml` | AcceptBrawl | brawl | "Use when someone has dared the speaker to a fist-fight (a challenge waiting... |
| `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brawl.yaml` | Brawl | brawl | "Category: a fist-fight, fists only, that ends when someone drops or gives up... |
| `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/challengebrawl.yaml` | ChallengeBrawl | brawl | "Use when the speaker, in this line, squares up and dares someone present to... |
| `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/declinebrawl.yaml` | DeclineBrawl | brawl | "Use when a fist-fight challenge is waiting on the speaker's answer and they... |
| `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/forfeitbrawl.yaml` | ForfeitBrawl | brawl | "Use when the speaker, in a fist-fight already under way, gives up in this li... |

# Example Action Config

Excerpt from `Actions/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptbrawl.yaml`:

```yaml
customCategory: brawl
name: AcceptBrawl
description: "Use when someone has dared the speaker to a fist-fight (a challenge waiting on their answer, or {{ player.name }} daring them out loud just now) and the speaker says yes in this line. The fight starts at once: fists only. To start a fist-fight nobody asked for, ChallengeBrawl, so the other side can answer; to refuse, DeclineBrawl."
questEditorId: SeverActions
scriptName: SeverActions_Brawl
executionFunctionName: AcceptBrawl_Execute
parameterMapping:
  - type: speaker
    name: akAccepter
    description: the actor stepping into the brawl
  - type: dynamic
    name: challenger
    # optional is load-bearing: without it, SkyrimNet's missing-parameter
    # check aborts execution when the LLM omits the key (which the
    # description invites) — the accept silently never reached Papyrus.
    # Omitted → null → None, and AcceptBrawl_Execute(akChallenger = None)
    # resolves the pending challenge itself.
    optional: true
    description: "who the speaker will fight (as listed in Nearby Actors, or the player's name); leave empty when answering a challenge already waiting on them"
enabled: true
defaultPriority: 7
eligibilityRules:
```

# Related

- [Crime and Arrest Prompts](/prompts/crime-arrest.md) — Brawl dialogue is rendered from the crime prompt module.

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

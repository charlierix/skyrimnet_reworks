---
type: Action set
title: "Combat Actions"
description: "Combat actions: attack orders, yields, truce offers, camp challenges, road standoffs and wound tending."
resource: "Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/attacktarget.yaml"
tags: [combat, yield, truce, wounds]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Combat actions: attack orders, yields, truce offers, camp challenges, road standoffs and wound tending. This concept documents 8 member source file(s): SkyrimNet Action Configs (8).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/attacktarget.yaml` | AttackTarget | combat | "Use when the speaker attacks someone with weapons or magic in this very line... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/campchallenge.yaml` | CampChallenge | sa_campchallenge | "Category: only for the outlaw who stopped the player at their camp and deman... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/ceasefighting.yaml` | CeaseFighting | combat | "Use when the speaker, in a real fight, wants it stopped and calls it off in... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/combat.yaml` | Combat | combat | "Category: a real fight with weapons or magic: attack someone this very momen... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/letthempass.yaml` | LetThemPass | sa_campchallenge | "Only for the outlaw who stopped {{ player.name }} at their camp: the final v... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/runthemoff.yaml` | RunThemOff | sa_campchallenge | "Only for the outlaw who stopped {{ player.name }} at their camp: the final v... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/tendwound.yaml` | TendWound | combat | "Use when the speaker binds someone's wound or stump or splints their broken... |
| `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/yield.yaml` | Yield | combat | "Use when the speaker, losing a real fight, gives up in this line: lowers the... |

# Example Action Config

Excerpt from `Actions/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/attacktarget.yaml`:

```yaml
customCategory: combat
name: AttackTarget
description: "Use when the speaker attacks someone with weapons or magic in this very line: an ambush sprung, a sworn enemy met, a provocation answered with steel. The target is the one they fight against, never an ally they mean to defend; a companion turns on {{ player.name }} only when the bond between them is truly broken, and on another companion almost never. Not for readying a weapon, a conditional 'if you…', threats, bluster or jokes, or a fist-fight (that is Brawl)."
questEditorId: SeverActions
scriptName: SeverActions_Combat
executionFunctionName: AttackTarget_Execute
parameterMapping:
  - type: speaker
    name: akAttacker
    description: the actor making the first move
  - type: dynamic
    name: target
    description: "exact name of the person to fight against (never an ally the speaker means to defend), who must be present (as listed in Nearby Actors), or the player's name"
enabled: true
defaultPriority: 7
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_combat"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
    logicalOperator: "AND"
```

# Related

- [Combat Scripts](/scripts/combat.md) — Combat scripts resolve yields and truce state.
- [OAR Broken Arms Set](/animations/oar-broken-arms.md) — Combat injuries trigger OAR broken-limb animation sets.

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

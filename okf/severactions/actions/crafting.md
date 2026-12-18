---
type: Action set
title: "Crafting Actions"
description: "Crafting actions: smith items, brew potions, cook meals and run player commissions."
resource: "Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brewpotion.yaml"
tags: [crafting, smithing, cooking, commissions]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Crafting actions: smith items, brew potions, cook meals and run player commissions. This concept documents 6 member source file(s): SkyrimNet Action Configs (6).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brewpotion.yaml` | BrewPotion | crafting | "Use when the speaker commits in this line to brewing a named potion now for... |
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/collectcommission.yaml` | CollectCommission | crafting | "Use when {{ player.name }} has come for the finished order this smith or tai... |
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/commissionitem.yaml` | CommissionItem | crafting | "Use when a smith or tailor agrees in this line to make a named item for {{ p... |
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/cookmeal.yaml` | CookMeal | crafting | "Use when the speaker commits in this line to cooking a named dish now for so... |
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/crafting.yaml` | Crafting | crafting | "Category: the speaker makes something for a person who asked: a smith forgin... |
| `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/craftitem.yaml` | CraftItem | crafting | "Use when a smith agrees in this line to forge a specific weapon or armor pie... |

# Example Action Config

Excerpt from `Actions/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brewpotion.yaml`:

```yaml
customCategory: crafting
name: BrewPotion
description: "Use when the speaker commits in this line to brewing a named potion now for someone who asked for it: a healing draught, an antidote, a tonic. They go to the nearest alchemy lab, brew it and hand it over; it costs nothing. Potions only, not poisons. Not for brewing already under way, tidying ingredients, or selling a potion already in stock (Economy). Cooking food is CookMeal; smithing is CraftItem."
questEditorId: SeverActions
scriptName: SeverActions_Crafting
executionFunctionName: BrewPotion_Internal
parameterMapping:
  - type: speaker
    name: akActor
    description: the actor working the mortar and pestle
  - type: dynamic
    name: potionName
    description: "the potion's in-game name or its effect ('Potion of Minor Healing', 'Cure Disease')"
  - type: dynamic
    name: recipient
    description: "who receives it: exact name as listed in Nearby Actors, or the player's name"
  - type: dynamic
    name: itemCount
    description: "how many; above 1 only when several were asked for"
    optional: true
    default: 1
enabled: true
```

# Related

- [Plugin Datasets](/platform/datasets.md) — Labor curation data tunes crafting commission payouts.
- [Core and Support Prompts](/prompts/core-support.md) — Crafting context prompts are part of the core support modules.

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

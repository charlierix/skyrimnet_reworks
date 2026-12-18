---
type: Action-Set
title: "Outfit action set"
description: "Outfit management actions (9) plus one companion bio prompt module (severactions_worn_equipment) shipped inside this module."
resource: "Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/applyoutfitpreset.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Outfit management actions (9) plus one companion bio prompt module (severactions_worn_equipment) shipped inside this module. This concept documents 10 member source file(s): SkyrimNet Action Configs (9); Prompt Modules (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/applyoutfitpreset.yaml` | ApplyOutfitPreset | outfit | "Use when the speaker changes into one of their saved outfits right now, beca... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/clearsituationoutfit.yaml` | ClearSituationOutfit | outfit | "Use when the speaker is told, or decides, in this line to stop changing outf... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/equiparmor.yaml` | EquipArmor | outfit | "Use when the speaker puts on specific things from their own pack right now,... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/getdressed.yaml` | GetDressed | outfit | "Use when the speaker gets dressed again right now: told to, or done bathing,... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/outfit.yaml` | Outfit | outfit | "Category: the speaker's own clothes and gear, changed right now: put on or t... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/saveoutfitpreset.yaml` | SaveOutfitPreset | outfit | "Use when the speaker is asked, or decides, in this line to keep what they ar... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/setsituationoutfit.yaml` | SetSituationOutfit | outfit | "Use when {{ player.name }} tells the speaker to always wear one of their sav... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/undress.yaml` | Undress | outfit | "Use when the speaker takes off all their clothes and armor right now: they a... |
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/unequiparmor.yaml` | UnequipArmor | outfit | "Use when the speaker takes off specific things they are wearing or holding r... |

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0411_severactions_worn_equipment.prompt` | render_mode == "full" or render_mode == "action" or render_mode == "dialogue_... | Adds to SkyrimNet's own 0410_equipment (never replaces it). In "action", where base 0410 renders nothing, t... |

# Example Action Config

Excerpt from `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/applyoutfitpreset.yaml`:

```yaml
customCategory: outfit
name: ApplyOutfitPreset
description: "Use when the speaker changes into one of their saved outfits right now, because {{ player.name }} asked or they decided to. Takes off what they wear and puts that outfit on. Their saved outfits: {{ sever_outfit_presets(npc.UUID) }}. Not for single pieces (EquipArmor), putting back what they just took off (GetDressed), or a passing remark about what would suit them."
questEditorId: SeverActions
scriptName: SeverActions_Outfit
executionFunctionName: ApplyOutfitPreset_Execute
parameterMapping:
  - type: speaker
    name: akActor
    description: the actor changing clothes
  - type: dynamic
    name: presetName
    description: "which saved outfit to wear, spelled exactly as one of the saved outfit names in the description (e.g. 'home', 'travel')"
enabled: true
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_combat"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
    logicalOperator: "AND"
    required: true
```

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

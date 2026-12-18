---
type: Action-Set
title: "Camp action set"
description: "Camp actions (8 YAMLs): establish/break/upgrade camp and base management."
resource: "99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/BreakBase.yaml"
tags: [hearth, skyrimnet]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Camp actions (8 YAMLs): establish/break/upgrade camp and base management. This concept documents 8 member source file(s): SkyrimNet Action Configs (8).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/BreakBase.yaml` | BreakBase | camp | "Use only when {{ player.name }} and the speaker decide, in this line, to aba... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/BreakCamp.yaml` | BreakCamp | camp | "Use when the party packs up tonight's camp right now to move on, agreed or o... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/EstablishCamp.yaml` | EstablishCamp | camp | "Use when the speaker and {{ player.name }} settle, in this line, on making c... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/GoToBase.yaml` | GoToBase | camp | "Use when {{ player.name }} sends the speaker to the company's base to stay (... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/GoToCamp.yaml` | GoToCamp | camp | "Use when {{ player.name }} sends the speaker back to tonight's camp ahead of... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/PromoteCampToBase.yaml` | PromoteCampToBase | camp | "Use when {{ player.name }} and the speaker decide, in this line, that the ca... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/UpgradeBase.yaml` | UpgradeBase | camp | "Use when {{ player.name }} and the speaker decide, in this line, to build th... |
| `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/camping.yaml` | Camping | camp | "Category: the player's own campsite: pitch camp where the player stands (the... |

# Example Action Config

Excerpt from `99 Sever's Hearth/Actions/Camp/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/BreakBase.yaml`:

```yaml
customCategory: camp
name: BreakBase
description: "Use only when {{ player.name }} and the speaker decide, in this line, to abandon the company's base for good. Strikes its tents and puts out the fire; the stash chest's contents are kept. Not for leaving it for a while (a base stands while the company is away), moving it, or tonight's field camp (BreakCamp)."
questEditorId: SeversHearth
scriptName: SeversHearth_Camp
executionFunctionName: BreakBase
parameterMapping:
  - type: speaker
    name: akActor
    description: The actor striking the base (player or companion).
enabled: true
defaultPriority: 5
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_combat"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
      - decoratorName: "camp_base"
        arguments: ["currentActor"]
        comparisonOperator: "!="
        expectedValue: ""
```

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Action-Set
title: "Kidnap action set"
description: "Kidnap/abduction actions (4)."
resource: "Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/captives.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Kidnap/abduction actions (4). This concept documents 4 member source file(s): SkyrimNet Action Configs (4).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/captives.yaml` | Captives | sa_captives | No kidnap/restrain toggle gate here: ReleaseCaptive must stay reachable while any capti... |
| `Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/releasecaptive.yaml` | ReleaseCaptive | sa_captives | "Use when {{ player.name }} orders a captive set free, or the speaker decides... |
| `Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/restrainnpc.yaml` | RestrainNPC | sa_captives | "Use when the speaker, in this line, is ordered by {{ player.name }} or someo... |
| `Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/tiecaptivetofurniture.yaml` | TieCaptiveToFurniture | sa_captives | "Use when the speaker is leading a bound captive and, in this line, is told o... |

# Example Action Config

Excerpt from `Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/captives.yaml`:

```yaml
customCategory: sa_captives
name: Captives
description: "Category: seizing people and handling the captives the speaker's side holds, not a lawful arrest: bind someone here and lead them away; abduct a named person by force and hold them somewhere; or, for a captive already held, free them, loosen their bonds, move them, tie them to furniture, question them, or send a ransom demand. Only when it happens now, on an order or the speaker's own decision in this line; threats, jokes and plans for later are talk. Fetching or escorting someone who comes of their own will, and whom the speaker's side does not hold, is not Captives, even out of a dungeon or a cell. Arresting someone for the jail is Arrest."
enabled: true

# No kidnap/restrain toggle gate here: ReleaseCaptive must stay reachable while any captive is held.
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

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

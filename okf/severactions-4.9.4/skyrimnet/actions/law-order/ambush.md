---
type: Action-Set
title: "Ambush action set"
description: "Ambush initiation action YAMLs (3)."
resource: "Actions/Ambush/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/ambushstandoff.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Ambush initiation action YAMLs (3). This concept documents 3 member source file(s): SkyrimNet Action Configs (3).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Ambush/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/ambushstandoff.yaml` | AmbushStandoff | sa_ambush | "Category: only for a member of the armed group holding the player in an ambu... |
| `Actions/Ambush/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/thugattack.yaml` | ThugAttack | sa_ambush | "Only for one of the armed group holding {{ player.name }} in an ambush stand... |
| `Actions/Ambush/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/thugstanddown.yaml` | ThugStandDown | sa_ambush | "Only for one of the armed group holding {{ player.name }} in an ambush stand... |

# Example Action Config

Excerpt from `Actions/Ambush/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/ambushstandoff.yaml`:

```yaml
customCategory: sa_ambush
name: AmbushStandoff
description: "Category: only for a member of the armed group holding the player in an ambush standoff: once the player has answered the demand, end it by attacking or by backing off and leaving. Before they answer, no action."
enabled: true

eligibilityRules:
  - conditions:
      # A member of a live ambush standoff; "" for everyone else.
      - decoratorName: "is_ambush_thug"
        arguments: ["currentActor"]
        comparisonOperator: "!="
        expectedValue: ""
    logicalOperator: "AND"
    required: true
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

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

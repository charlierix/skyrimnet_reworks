---
type: Action-Set
title: "Furniture action set"
description: "Furniture-use actions (2)."
resource: "Actions/Furniture/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/furniture.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Furniture-use actions (2). This concept documents 2 member source file(s): SkyrimNet Action Configs (2).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Furniture/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/furniture.yaml` | Furniture | sa_furniture | "Category: the speaker sits, lies down or kneels at a piece of furniture near... |
| `Actions/Furniture/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/sitorlaydown.yaml` | SitOrLayDown | sa_furniture | "Use when the speaker, in this line, sits down, lies down to sleep or kneels... |

# Example Action Config

Excerpt from `Actions/Furniture/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/furniture.yaml`:

```yaml
customCategory: sa_furniture
name: Furniture
description: "Category: the speaker sits, lies down or kneels at a piece of furniture nearby (a chair, bench, bed or shrine) right now. Only when that happens in this line; talk about resting or sleeping later is not. Going somewhere else is travel."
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

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

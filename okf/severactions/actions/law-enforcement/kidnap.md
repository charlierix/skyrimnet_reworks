---
type: Action set
title: "Kidnap Actions"
description: "Kidnap actions: capture, restraint and captive management."
resource: "Actions/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/captives.yaml"
tags: [kidnap, captives, restraints]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Kidnap actions: capture, restraint and captive management. This concept documents 4 member source file(s): SkyrimNet Action Configs (4).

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
description: "Category: seizing people and handling the captives the speaker's side holds, not a lawful arrest: bind someone here and lead them away; abduct a named person to a place; or, for a captive already held, free them, loosen their bonds, move them, tie them to furniture, question them, or send a ransom demand. Only when it happens now, on an order or the speaker's own decision in this line; threats, jokes and plans for later are talk. Arresting someone for the jail is Arrest."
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

# Related

- [Arrest and Kidnap Scripts](/scripts/law-arrest.md) — Kidnap capture and restraint handlers live in the arrest script group.
- [Crime and Arrest Prompts](/prompts/crime-arrest.md) — Kidnap prompt context drives captive dialogue.

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Action-Set
title: "Enterprises-Camps action set"
description: "Outlaw camp-enterprise actions (7)."
resource: "Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/mustercamp.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Outlaw camp-enterprise actions (7). This concept documents 7 member source file(s): SkyrimNet Action Configs (7).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/mustercamp.yaml` | MusterCamp | sa_outlawcamp | "Use when the speaker, chief of a camp sworn to {{ player.name }}, agrees to... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/outlawcamp.yaml` | OutlawCamp | sa_outlawcamp | "Category: an outlaw camp's oath of service to the player: the chief swears t... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/recruitleaderlesscamp.yaml` | RecruitLeaderlessCamp | sa_outlawcamp | NO eventString. SkyrimNet registers it on DISPATCH success, never on the; function's re... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/releasecampfromservice.yaml` | ReleaseCampFromService | sa_outlawcamp | "Use when {{ player.name }} tells the speaker's sworn camp, in this exchange,... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/renouncecampoath.yaml` | RenounceCampOath | sa_outlawcamp | "Use when the speaker, chief of a camp sworn to {{ player.name }}, breaks the... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/sendcamphome.yaml` | SendCampHome | sa_outlawcamp | "Use when the speaker, chief of the war band now at {{ player.name }}'s side,... |
| `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/swearcamptoplayer.yaml` | SwearCampToPlayer | sa_outlawcamp | "Use when the speaker, chief of an outlaw camp, has just agreed to terms in t... |

# Example Action Config

Excerpt from `Actions/Enterprises-Camps/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/mustercamp.yaml`:

```yaml
customCategory: sa_outlawcamp
name: MusterCamp
description: "Use when the speaker, chief of a camp sworn to {{ player.name }}, agrees to rally the whole crew now, for a raid, a march or a fight that needs every blade. Every living member gathers to {{ player.name }} and follows as a war band until sent home. Not for a promise to come when called, a lone volunteer, or plans for later."
questEditorId: SeverActions
scriptName: SeverActions_Enterprises
executionFunctionName: MusterCamp
parameterMapping:
  - type: speaker
    name: akActor
    description: the CHIEF of the sworn camp rallying their people
enabled: true
defaultPriority: 5
eligibilityRules:
  - conditions:
      # Feature gate — same rationale as the other takeover actions.
      - decoratorName: "sever_camp_takeover"
        arguments: ["currentActor"]
        comparisonOperator: "!="
        expectedValue: ""
    logicalOperator: "AND"
    required: true
  - conditions:
```

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

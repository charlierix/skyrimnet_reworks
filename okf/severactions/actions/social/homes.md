---
type: Action set
title: "Home Actions"
description: "Home actions: assign homes, attend someone and stop attending."
resource: "Actions/Homes/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/assignhome.yaml"
tags: [homes, housing]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Home actions: assign homes, attend someone and stop attending. This concept documents 3 member source file(s): SkyrimNet Action Configs (3).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Homes/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/assignhome.yaml` | AssignHome | sa_companionship | "Use only when {{ player.name }} tells the companion that the place where the... |
| `Actions/Homes/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/attendsomeone.yaml` | AttendSomeone | sa_companionship | "Use when the speaker agrees in this line, or decides now on their own, to ta... |
| `Actions/Homes/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/stopattending.yaml` | StopAttending | sa_companionship | "Use when the speaker, who attends someone as a standing duty, gives that dut... |

# Example Action Config

Excerpt from `Actions/Homes/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/assignhome.yaml`:

```yaml
customCategory: sa_companionship
name: AssignHome
description: "Use only when {{ player.name }} tells the companion that the place where the two of them stand right now is the companion's to live in. It becomes their home, where they go when dismissed and spend their nights, marked exactly where {{ player.name }} stands. Not for naming a place elsewhere, and not for talk about houses, deeds or titles."
questEditorId: SeverActions
scriptName: SeverActions_FollowerManager
executionFunctionName: AssignHome
parameterMapping:
  - type: speaker
    name: akActor
    description: the follower putting down roots
  - type: dynamic
    name: homeName
    description: "the name of the place the companion and the player are both in right now, e.g. 'Breezehome'; the home is marked where the player stands, so never a place elsewhere"
enabled: true
defaultPriority: 5
eligibilityRules:
  - conditions:
      - decoratorName: "is_sever_follower"
        arguments: ["currentActor"]
        comparisonOperator: "!="
        expectedValue: ""
    logicalOperator: "AND"
```

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

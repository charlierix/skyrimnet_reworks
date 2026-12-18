---
type: Action set
title: "Travel Actions"
description: "Travel actions: travel to places, cancel travel and change travel speed."
resource: "Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/canceltravel.yaml"
tags: [travel, journeys, speed]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Travel actions: travel to places, cancel travel and change travel speed. This concept documents 4 member source file(s): SkyrimNet Action Configs (4).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/canceltravel.yaml` | CancelTravel | sa_journeys | Nested in Journeys (journeys.yaml): reachable only through that container. |
| `Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/changetravelspeed.yaml` | ChangeTravelSpeed | sa_journeys | Nested in Journeys (journeys.yaml): reachable only through that container. |
| `Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/journeys.yaml` | Journeys | sa_journeys | "Category: the speaker sets off on foot for another place right now, ahead of... |
| `Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/traveltoplace.yaml` | TravelToPlace | sa_journeys | TravelGroup::Refusal (Native/src/TravelGroup.h) applies these rules to the people sent.... |

# Example Action Config

Excerpt from `Actions/Travel/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/canceltravel.yaml`:

```yaml
# Nested in Journeys (journeys.yaml): reachable only through that container.
customCategory: sa_journeys
name: CancelTravel
description: "Use when the speaker, already on the way to a destination, calls the trip off in this line: {{ player.name }} tells them to stop, turn back or not go after all, or they change their mind now. They stop where they are; a companion falls back in behind {{ player.name }}, anyone else returns to their routine. Not for a trip that has not started."
questEditorId: SeverActions
scriptName: SeverActions_Travel
executionFunctionName: CancelTravel
parameterMapping:
  - type: speaker
    name: akNPC
    description: the actor who's no longer going anywhere
  # SkyrimNet requires the mapping count to equal the FULL Papyrus parameter
  # count, defaults included — CancelTravel(Actor, Bool restoreFollower = true)
  # is 2 VM params, so this static pad is load-bearing (with 1 mapping the
  # dispatch was rejected before the call).
  - type: static
    value: true
    name: restoreFollower
    description: restore their following job after the trip is called off
enabled: true
defaultPriority: 7
eligibilityRules:
```

# Related

- [Travel and Courier Scripts](/scripts/travel-couriers.md) — Travel core and courier scripts execute journeys.
- [Plugin Datasets](/platform/datasets.md) — The road network dataset anchors travel paths.

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

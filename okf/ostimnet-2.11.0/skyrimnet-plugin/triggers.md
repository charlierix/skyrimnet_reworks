---
type: Trigger
title: "SkyrimNet Triggers"
description: "Scene and spectator trigger definitions: sex start and stop, spectator added and fled, virginity lost (comment and diary variants)."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_sex_start.yaml"
tags: [triggers, yaml, events]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Scene and spectator trigger definitions: sex start and stop, spectator added and fled, virginity lost (comment and diary variants). This concept documents 7 member source file(s): SkyrimNet Action Configs (7).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_sex_start.yaml` | tton_sex_start | - | Reaction when OStim started |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_sex_stop_comment.yaml` | tton_sex_stop_comment | - | Reaction when OStim Ended |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_sex_stop_diary.yaml` | tton_sex_stop_diary | - | Reaction when OStim Ended |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_spectator_added.yaml` | tton_spectator_added | - | Reaction when a spectator was added to a scene in OStim |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_spectator_fled.yaml` | tton_spectator_fled | - | Reaction when a spectator fled the scene in OStim |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_virginity_lost.yaml` | tton_virginity_lost | - | Immediate in-character reaction when an actor loses their virginity during an... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_virginity_lost_diary.yaml` | tton_virginity_lost_diary | - | Private diary reflection after an encounter where virginity was lost |

# Example Action Config

Excerpt from `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/triggers/tton_sex_start.yaml`:

```yaml
name: tton_sex_start
description: Reaction when OStim started
eventCriteria:
  eventType: tton_event
  schemaConditions:
    - fieldPath: tton_type
      operator: equals
      value: sex_start
      caseSensitive: false
    - fieldPath: skipTrigger
      operator: equals
      value: false
    - fieldPath: speaker
      operator: not_equals
      value: ""
audience: nearby_npcs
response:
  type: direct_narration
  content: The encounter begins — {{originator}} reacts, unfiltered, carrying everything that came before.
enabled: true
cooldownSeconds: 30
priority: 2
```

# Related

- [Trigger Configuration Guide](/docs/trigger-guide.md) — configuration guide for these triggers

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Trigger
title: "Pregnancy abort trigger"
description: "abort_pregnancy.yaml: adult-pregnancy abort trigger for the SkyrimNet trigger system."
resource: "Triggers/Adult/SKSE/Plugins/SkyrimNet/external/severause.severactions/triggers/abort_pregnancy.yaml"
tags: [skyrimnet, triggers]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

abort_pregnancy.yaml: adult-pregnancy abort trigger for the SkyrimNet trigger system. This concept documents 1 member source file(s): SkyrimNet Action Configs (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Triggers/Adult/SKSE/Plugins/SkyrimNet/external/severause.severactions/triggers/abort_pregnancy.yaml` | "abort_pregnancy" | - | "Fires when the Abort Pregnancy spell is cast on a target, ending the target'... |

# Example Action Config

Excerpt from `Triggers/Adult/SKSE/Plugins/SkyrimNet/external/severause.severactions/triggers/abort_pregnancy.yaml`:

```yaml
name: "abort_pregnancy"
description: "Fires when the Abort Pregnancy spell is cast on a target, ending the target's pregnancy — with or without the target's consent."

eventCriteria:
  eventType: "active_effect"
  schemaConditions:
    - fieldPath: "effect"
      operator: "equals"
      value: "Abort Pregnancy"
      caseSensitive: false
    - fieldPath: "action"
      operator: "equals"
      value: "applied"

response:
  type: "direct_narration"
  content: "{{ player.name }} casts a spell on {{ event_json.target }}, ending the pregnancy."

audience: "target"

enabled: true
probability: 1
```

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Action set
title: "SLO Aroused Actions"
description: "SLO Aroused integration actions: read and modify arousal state."
resource: "Actions/Adult-SLOAroused/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arousalslo.yaml"
tags: [adult, arousal, slo]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

SLO Aroused integration actions: read and modify arousal state. This concept documents 2 member source file(s): SkyrimNet Action Configs (2).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Adult-SLOAroused/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arousalslo.yaml` | ArousalSLO | sa_arousal_slo | No eligibility rules: the arousal actions are exempt from the is_kidnap_victim sweep, a... |
| `Actions/Adult-SLOAroused/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/modifyarousalslo.yaml` | ModifyArousalSLO | sa_arousal_slo | "Use sparingly: once, when something that just happened clearly stirs or cool... |

# Example Action Config

Excerpt from `Actions/Adult-SLOAroused/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arousalslo.yaml`:

```yaml
customCategory: sa_arousal_slo
name: ArousalSLO
description: "Category: the speaker's own arousal, nudged up or down by something that just happened to them: a flirtation that lands, a kiss, a humiliation, a cold shock. At most once for such a moment, not on every flirtatious or heated line, and never to start anything physical."
enabled: true
# No eligibility rules: the arousal actions are exempt from the is_kidnap_victim sweep, and SkyrimNet
# hides this category whenever ModifyArousalSLO itself is ineligible.
```

# Related

- [Arousal and Fertility Scripts](/scripts/arousal-fertility.md) — SLO bridge scripts expose arousal state to actions.

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Config
title: "Speech Filters"
description: "Speech filter YAML: animal and mannequin speech and memory gating, combat grunts, heavy breathing, invisible continues, Paarthurnax speaks, romanization in parentheses and the faction filter."
resource: "plugins/skyrimnet/base/filters/animals_dont_speak.yaml"
tags: [content, yaml, filters]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Speech filter YAML: animal and mannequin speech and memory gating, combat grunts, heavy breathing, invisible continues, Paarthurnax speaks, romanization in parentheses and the faction filter. This concept documents 10 member source file(s): SkyrimNet Action Configs (10).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `plugins/skyrimnet/base/filters/animals_dont_speak.yaml` | Animals don't speak | - | Cats, dogs and wolves never talk. |
| `plugins/skyrimnet/base/filters/animals_no_memories.yaml` | Animals form no memories | - | Cats, dogs and wolves don't form memories. |
| `plugins/skyrimnet/base/filters/combat_grunts.yaml` | - | - | - |
| `plugins/skyrimnet/base/filters/heavy_breathing.yaml` | - | - | - |
| `plugins/skyrimnet/base/filters/invisible_continues.yaml` | - | - | - |
| `plugins/skyrimnet/base/filters/mannequins_dont_speak.yaml` | Mannequins don't speak | - | Display mannequins never talk. |
| `plugins/skyrimnet/base/filters/mannequins_no_memories.yaml` | Mannequins form no memories | - | Display mannequins don't form memories. |
| `plugins/skyrimnet/base/filters/paarthurnax_speaks.yaml` | Paarthurnax speaks | - | Paarthurnax can talk even when only speech-capable races may. |
| `plugins/skyrimnet/base/filters/romanization_in_parentheses.yaml` | - | - | - |
| `plugins/skyrimnet/base/filters/skyrimnet_filter_factions.yaml` | SkyrimNet filter factions | - | NPCs in these SkyrimNet factions are always allowed or always blocked. |

# Example Action Config

Excerpt from `plugins/skyrimnet/base/filters/animals_dont_speak.yaml`:

```yaml
kind: actor
name: Animals don't speak
description: Cats, dogs and wolves never talk.
RaceBlacklist:
  - ACLRaceCat
  - DogRace
  - WolfRace
```

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

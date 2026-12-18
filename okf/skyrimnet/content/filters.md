---
type: Content YAML
title: "Filter content YAMLs"
description: "Filter YAML actions gating AI speech and memory by actor class and state: animals, combat grunts, heavy breathing, mannequins, Paarthurnax, faction filters, romanization, invisibility."
resource: "plugins/skyrimnet/base/filters/animals_dont_speak.yaml"
tags: [actions, filters]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Filter YAML actions gating AI speech and memory by actor class and state: animals, combat grunts, heavy breathing, mannequins, Paarthurnax, faction filters, romanization, invisibility. This concept documents 10 member source file(s): SkyrimNet Action Configs (10).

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

# Related

- [ESP controller quest, factions & messages](/esp/quest-controller.md) — The faction speech filter pairs with the shipped whitelist and blacklist factions.

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

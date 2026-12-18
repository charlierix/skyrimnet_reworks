---
type: Config
title: "Voice Effects"
description: "Voice effect YAML for dragon priests, draugr, dremora, ghosts, narrator, player thoughts, vampire lords and werewolves."
resource: "plugins/skyrimnet/base/voice_effects/dragon_priest.yaml"
tags: [content, yaml, voice]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Voice effect YAML for dragon priests, draugr, dremora, ghosts, narrator, player thoughts, vampire lords and werewolves. This concept documents 8 member source file(s): SkyrimNet Action Configs (8).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `plugins/skyrimnet/base/voice_effects/dragon_priest.yaml` | Dragon Priest | - | - |
| `plugins/skyrimnet/base/voice_effects/draugr.yaml` | Draugr | - | - |
| `plugins/skyrimnet/base/voice_effects/dremora.yaml` | Dremora | - | - |
| `plugins/skyrimnet/base/voice_effects/ghost.yaml` | Ghost | - | - |
| `plugins/skyrimnet/base/voice_effects/narrator_effect.yaml` | Narrator Effect | - | - |
| `plugins/skyrimnet/base/voice_effects/player_thought_effect.yaml` | Player Thought Effect | - | - |
| `plugins/skyrimnet/base/voice_effects/vampire_lord.yaml` | Vampire Lord | - | - |
| `plugins/skyrimnet/base/voice_effects/werewolf.yaml` | Werewolf | - | - |

# Example Action Config

Excerpt from `plugins/skyrimnet/base/voice_effects/dragon_priest.yaml`:

```yaml
id: dragon_priest
name: Dragon Priest
sample: null
stages:
  - type: formant_shift
    params:
      semitones: -1.0
  - type: pitch_shift
    params:
      semitones: -4.0
  - type: eq
    params:
      mode: low
      freq_hz: 5000.0
      q: 0.8
      gain_db: -3.0
  - type: reverb
    params:
      room_size: 0.85
      decay: 0.8
      wet: 0.5
```

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Config
title: "Carry Tags"
description: "Carry-tag steering YAML for moods and styles: anger, body, composure, fear, joy, manner, pace, sorrow, steering, style, urgency and volume."
resource: "plugins/skyrimnet/base/config/carry_tags_anger.yaml"
tags: [content, yaml, carry-tags]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Carry-tag steering YAML for moods and styles: anger, body, composure, fear, joy, manner, pace, sorrow, steering, style, urgency and volume. This concept documents 12 member source file(s): SkyrimNet Action Configs (12).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `plugins/skyrimnet/base/config/carry_tags_anger.yaml` | Anger | - | "Anger, annoyance and contempt." |
| `plugins/skyrimnet/base/config/carry_tags_body.yaml` | Body and voice | - | "A tired, drunk, hurt or shaking voice." |
| `plugins/skyrimnet/base/config/carry_tags_composure.yaml` | Composure | - | "Calm, stern, cold or flat delivery." |
| `plugins/skyrimnet/base/config/carry_tags_fear.yaml` | Fear | - | "Fear, nerves and shyness." |
| `plugins/skyrimnet/base/config/carry_tags_joy.yaml` | Joy | - | "Happiness, excitement and pride." |
| `plugins/skyrimnet/base/config/carry_tags_manner.yaml` | Manner | - | "How the speaker treats the listener: sarcastic, teasing, tender, menacing." |
| `plugins/skyrimnet/base/config/carry_tags_pace.yaml` | Pace | - | "Slow, quick or deliberate speech." |
| `plugins/skyrimnet/base/config/carry_tags_sorrow.yaml` | Sorrow | - | "Sadness, grief and shame." |
| `plugins/skyrimnet/base/config/carry_tags_steering.yaml` | Steering | - | "A spoken direction such as [say bitterly in a low voice], held until the nex... |
| `plugins/skyrimnet/base/config/carry_tags_style.yaml` | Style | - | "A performance style held for the whole reply." |
| `plugins/skyrimnet/base/config/carry_tags_urgency.yaml` | Urgency | - | "Urgent, desperate or pleading speech." |
| `plugins/skyrimnet/base/config/carry_tags_volume.yaml` | Volume | - | "Whispering, murmuring, shouting: how loud the speaker is for the rest of the... |

# Example Action Config

Excerpt from `plugins/skyrimnet/base/config/carry_tags_anger.yaml`:

```yaml
kind: carry_audio_tags
name: Anger
description: "Anger, annoyance and contempt."
tags:
  - angry
  - angrily
  - furious
  - furiously
  - annoyed
  - irritated
  - frustrated
  - impatient
  - impatiently
  - bitter
  - bitterly
  - disgusted
```

# Related

- [Decision Prompts](/prompts/decisions.md) — Related: Decision Prompts

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

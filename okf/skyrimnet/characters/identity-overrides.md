---
type: Identity data
title: "Vanilla NPC identity overrides"
description: "Per-NPC identity YAML files for named vanilla NPCs (Astrid, Cicero, Kodlak, Ulfric, Sinding, Erik, etc.) supplying canonical bios and speech profiles."
resource: "plugins/skyrimnet/base/identity/vanilla_astrid.yaml"
tags: [characters, identity]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Per-NPC identity YAML files for named vanilla NPCs (Astrid, Cicero, Kodlak, Ulfric, Sinding, Erik, etc.) supplying canonical bios and speech profiles. This concept documents 12 member source file(s): SkyrimNet Action Configs (12).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `plugins/skyrimnet/base/identity/vanilla_astrid.yaml` | Vanilla - Astrid | - | - |
| `plugins/skyrimnet/base/identity/vanilla_cicero_dawnstar.yaml` | Vanilla - Cicero (Dawnstar) | - | - |
| `plugins/skyrimnet/base/identity/vanilla_cicero_loreius_farm.yaml` | Vanilla - Cicero (Loreius Farm) | - | - |
| `plugins/skyrimnet/base/identity/vanilla_erik.yaml` | Vanilla - Erik | - | - |
| `plugins/skyrimnet/base/identity/vanilla_felldir_the_old.yaml` | Vanilla - Felldir the Old | - | - |
| `plugins/skyrimnet/base/identity/vanilla_galmar_stone_fist.yaml` | Vanilla - Galmar Stone-Fist | - | - |
| `plugins/skyrimnet/base/identity/vanilla_gormlaith_golden_hilt.yaml` | Vanilla - Gormlaith Golden-Hilt | - | - |
| `plugins/skyrimnet/base/identity/vanilla_hakon_one_eye.yaml` | Vanilla - Hakon One-Eye | - | - |
| `plugins/skyrimnet/base/identity/vanilla_kodlak_whitemane.yaml` | Vanilla - Kodlak Whitemane | - | - |
| `plugins/skyrimnet/base/identity/vanilla_sam_guevenne.yaml` | Vanilla - Sam Guevenne | - | - |
| `plugins/skyrimnet/base/identity/vanilla_sinding.yaml` | Vanilla - Sinding | - | - |
| `plugins/skyrimnet/base/identity/vanilla_ulfric_stormcloak.yaml` | Vanilla - Ulfric Stormcloak | - | - |

# Example Action Config

Excerpt from `plugins/skyrimnet/base/identity/vanilla_astrid.yaml`:

```yaml
kind: succession
name: Vanilla - Astrid
from: npc:skyrim.esm:0x01BDE8
to: npc:skyrim.esm:0x04D6D1
```

# Related

- [Character bio assembly modules](/prompts/character-bio.md) — Override YAMLs supply canonical bios for the named NPCs covered by the rosters.

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Config
title: "SkyrimNet registration manifests"
description: "SkyrimNet-side plugin registration: config manifest (config/plugins/SeverActions/manifest.yaml) and external-package manifest.json."
resource: "00 Core/SKSE/Plugins/SkyrimNet/config/plugins/SeverActions/manifest.yaml"
tags: [skyrimnet]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

SkyrimNet-side plugin registration: config manifest (config/plugins/SeverActions/manifest.yaml) and external-package manifest.json. This concept documents 2 member source file(s): SkyrimNet Action Configs (1); Dataset Files (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/config/plugins/SeverActions/manifest.yaml` | - | - | ── LLM Variants ──; Each variant is a named LLM-config bucket, listed as its own row on... |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/manifest.json` | 825B | object (12 keys) |

# Example Action Config

Excerpt from `00 Core/SKSE/Plugins/SkyrimNet/config/plugins/SeverActions/manifest.yaml`:

```yaml
plugin:
  name: SeverActions
  version: "3.0"
  description: "SkyrimNet companion / outfit / arrest / cast-spell action pack"
  icon: "\U0001F30A"

# ── LLM Variants ──
# Each variant is a named LLM-config bucket, listed as its own row on SkyrimNet's
# AI > LLMs page. Native/src/LlmVariantCore.h says which background prompt goes
# to which; check_release check 2 keeps the names here and there in step.
# A variant with no saved settings starts from the fields below, or SkyrimNet's
# base model when they are empty; never from sever_background's row.
variants:
  - name: sever_stories
    description: "SeverActions stories: off-screen life events, retainer work stories and courier letters."
  - name: sever_banter
    description: "SeverActions banter: follower banter and ambient banter between nearby NPCs."
  - name: sever_decisions
    description: "SeverActions decisions: the ambient action director, its adjudicator and the parley verdict."
  - name: sever_assessments
    description: "SeverActions assessments: relationship, companion-to-companion, reputation and intimacy stance reads."
  - name: sever_summaries
```

# Dataset Schemas

### `00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/manifest.json`

- Root: object (12 keys)
- `type` -> str
- `id` -> str
- `author` -> str
- `version` -> str
- `min_skyrimnet_version` -> str
- `title` -> str
- `tagline` -> str
- `description` -> str

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

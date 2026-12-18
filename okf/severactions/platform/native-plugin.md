---
type: Runtime
title: "Native Plugin and Distribution"
description: "Native SKSE plugin, its TOML config, SkyrimNet plugin registration manifests, master ESP and CustomAI distribution INI."
resource: "00 Core/SKSE/Plugins/SkyrimNet/config/plugins/SeverActions/manifest.yaml"
tags: [skse, native, dll, esp]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Native SKSE plugin, its TOML config, SkyrimNet plugin registration manifests, master ESP and CustomAI distribution INI. This concept documents 6 member source file(s): SkyrimNet Action Configs (1); Dataset Files (1); Config Files (2); Asset Binaries (2).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/config/plugins/SeverActions/manifest.yaml` | - | - | ── LLM Variants ──; Each variant is a named LLM-config bucket, listed as its own row on... |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/manifest.json` | 825B | object (12 keys) |

## Config Files

| File | Size | Sections |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActionsNative.toml` | 177B | 3 |
| `00 Core/SeverActions_CustomAI_DISTR.ini` | 13.9KB | 0 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActionsNative.dll` | 10.6MB | native SKSE plugin binary |
| `00 Core/SeverActions.esp` | 574.5KB | compiled game plugin |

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

# Config Files

### `00 Core/SKSE/Plugins/SeverActionsNative.toml`

```ini
[Info]
Name = "SeverActionsNative"
Author = "Severause"
Version = "4.9.2"

[Compatibility]
MinimumSKSEVersion = 131
MinimumSkyrimVersion = 353

[Features]
AddressLibrary = true
```

### `00 Core/SeverActions_CustomAI_DISTR.ini`

- note: SeverActions — Custom AI Follower Detection via SPID
- note: ====================================================
- note: 

# Related

- [Native API Documents](/platform/api-reference.md) — The native API documents describe the DLL exports.
- [Plugin Datasets](/platform/datasets.md) — The plugin loads its JSON datasets at startup.
- [Magelight Map View](/content/magelight-map-view.md) — PrismaUI renders the Magelight web views over the game.

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

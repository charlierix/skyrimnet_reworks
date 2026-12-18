---
type: Reference
title: "SkyrimNet Plugin Registration & Settings"
description: "SkyrimNet external-plugin identity manifest and settings schema."
resource: "SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/settings/AgencyEngine.yaml"
tags: [skyrimnet, integration, manifest, settings]
timestamp: 2026-10-09T18:06:14Z
---

# Overview

SkyrimNet external-plugin identity manifest and settings schema. This concept documents 2 member source file(s): SkyrimNet Action Configs (1); Dataset Files (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/settings/AgencyEngine.yaml` | - | - | AgencyEngine — SkyrimNet plugin settings schema.; |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/manifest.json` | 588B | object (11 keys) |

# Example Action Config

Excerpt from `SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/settings/AgencyEngine.yaml`:

```yaml
# AgencyEngine — SkyrimNet plugin settings schema.
#
# Shipped inside the external plugin as settings/AgencyEngine.yaml.
# Keep this filename: it preserves Plugin_AgencyEngine and players' values in
# config/plugins/AgencyEngine/settings.yaml. Two purposes:
#
#   1. `variants:` declares named LLM-config profiles. When the plugin calls
#      SendCustomPromptToLLM(promptName, variant, ctx, cb), SkyrimNet resolves
#      the LLM config for that variant — its base config with whatever the user
#      has overridden for this plugin layered on top. With no variant entry the
#      call silently falls back to SkyrimNet's default Dialogue LLM.
#
#   2. `schema.fields:` declares the settings SkyrimNet shows in its own in-game
#      UI. Impulse cadence and gating live in the plugin's own SKSE Menu Framework
#      page instead — only the LLM plumbing belongs here, because only SkyrimNet
#      can act on it.

plugin:
  name: AgencyEngine
  version: "0.1.0"
  description: "Companion interiority for SkyrimNet — periodic impulses of what a follower is noticing, wanting, or deciding, written from what has actually happened to them."

```

# Dataset Schemas

### `SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/manifest.json`

- Root: object (11 keys)
- `id` -> str
- `type` -> str
- `title` -> str
- `tagline` -> str
- `description` -> str
- `author` -> str
- `tags` -> array (2 entries)
- `nsfw` -> bool

# Related

- [Impulse Base Prompt Framework](/prompts/impulse-framework.md) — The registration payload points SkyrimNet at the impulse prompt set

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/AgencyEngine-v0.11.1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: System
title: "Bio-block system"
description: "Bio-block enrichment: default dataset (SeverActions_BioBlocks.default.json), BIO_BLOCKS_API.md and the 0040 character_bio prompt module."
resource: "00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Bio-block enrichment: default dataset (SeverActions_BioBlocks.default.json), BIO_BLOCKS_API.md and the 0040 character_bio prompt module. This concept documents 3 member source file(s): Prompt Modules (1); Dataset Files (1); Documents (1).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0040_severactions_bio_blocks.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | Bio Blocks: the library blocks applied to this character, each a "### Title" section, under this file's own... |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json` | 109.6KB | object (6 keys) |

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `00 Core/SKSE/Plugins/SeverActions/API/BIO_BLOCKS_API.md` | 22.7KB | 330 | 11 |

# Dataset Schemas

### `00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json`

- Root: object (6 keys)
- `version` -> int
- `packs` -> array (2 entries)
- `nextId` -> int
- `tabs` -> array (10 entries)
- `blocks` -> array (180 entries)
- `factionRules` -> array (0 entries)

# Document Contents

### `00 Core/SKSE/Plugins/SeverActions/API/BIO_BLOCKS_API.md`

- # Bio Blocks public API (v4)
- ## The functions
- ## Keys
- ## Recipe
- ## What an NPC carries (v2)
- ## Listing blocks (v4)
- ## Hearing changes (v2)
- ## One block per NPC (v3)
- ## Every-save assignments
- ## What the player can do
- ## Rules and caveats

# Related

- [SkyrimNet registration manifests](/skyrimnet/registration.md) — The bio-block prompt module ships inside the registered external SkyrimNet package

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

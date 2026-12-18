---
type: Data
title: "Curation & distribution lists"
description: "GoodsSkip.json, TruceSkip.json, labor_curation.json curation datasets plus SeverActions_CustomAI_DISTR.ini package-distribution config."
resource: "00 Core/SKSE/Plugins/SeverActions/GoodsSkip.json"
tags: [data, config]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

GoodsSkip.json, TruceSkip.json, labor_curation.json curation datasets plus SeverActions_CustomAI_DISTR.ini package-distribution config. This concept documents 4 member source file(s): Dataset Files (3); Config Files (1).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActions/GoodsSkip.json` | 694B | object (3 keys) |
| `00 Core/SKSE/Plugins/SeverActions/TruceSkip.json` | 870B | object (3 keys) |
| `00 Core/SKSE/Plugins/SeverActions/labor_curation.json` | 42.3KB | object (4 keys) |

## Config Files

| File | Size | Sections |
|---|---|---|
| `00 Core/SeverActions_CustomAI_DISTR.ini` | 13.9KB | 0 |

# Dataset Schemas

### `00 Core/SKSE/Plugins/SeverActions/GoodsSkip.json`

- Root: object (3 keys)
- `_comment` -> str
- `items` -> array (3 entries)
- `unlisted` -> array (0 entries)

### `00 Core/SKSE/Plugins/SeverActions/TruceSkip.json`

- Root: object (3 keys)
- `_comment` -> str
- `places` -> array (1 entries)
- `npcs` -> array (0 entries)

### `00 Core/SKSE/Plugins/SeverActions/labor_curation.json`

- Root: object (4 keys)
- `comment` -> str
- `_famousNote` -> array (9 entries)
- `block` -> array (2 entries)
- `assign` -> array (251 entries)

# Config Files

### `00 Core/SeverActions_CustomAI_DISTR.ini`

- note: SeverActions — Custom AI Follower Detection via SPID
- note: ====================================================
- note: 

# Related

- [Papyrus combat modules](/scripts/modules/combat.md) — TruceSkip.json governs truce-gated combat targets
- [Economy & currency modules](/scripts/modules/economy.md) — GoodsSkip and labor curation lists shape trade goods and job placement

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

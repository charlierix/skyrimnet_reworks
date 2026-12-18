---
type: Dataset
title: "Plugin Datasets"
description: "Plugin data files: labor curation, road network, bio blocks defaults, localization and truce skip settings."
resource: "00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json"
tags: [data, json, localization]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Plugin data files: labor curation, road network, bio blocks defaults, localization and truce skip settings. This concept documents 5 member source file(s): Dataset Files (5).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json` | 109.6KB | object (6 keys) |
| `00 Core/SKSE/Plugins/SeverActions/SeverActions_L10n.json` | 301.1KB | object (11 keys) |
| `00 Core/SKSE/Plugins/SeverActions/TruceSkip.json` | 870B | object (3 keys) |
| `00 Core/SKSE/Plugins/SeverActions/labor_curation.json` | 42.3KB | object (4 keys) |
| `00 Core/SKSE/Plugins/SeverActions/road_network.json` | 186.5KB | object (5 keys) |

# Dataset Schemas

### `00 Core/SKSE/Plugins/SeverActions/SeverActions_BioBlocks.default.json`

- Root: object (6 keys)
- `version` -> int
- `packs` -> array (2 entries)
- `nextId` -> int
- `tabs` -> array (10 entries)
- `blocks` -> array (180 entries)
- `factionRules` -> array (0 entries)

### `00 Core/SKSE/Plugins/SeverActions/SeverActions_L10n.json`

- Root: object (11 keys)
- `_nativeLang` -> str
- `en` -> object (840 keys)
- `fr` -> object (840 keys)
- `de` -> object (840 keys)
- `it` -> object (0 keys)
- `es` -> object (0 keys)
- `ru` -> object (840 keys)
- `pl` -> object (0 keys)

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

### `00 Core/SKSE/Plugins/SeverActions/road_network.json`

- Root: object (5 keys)
- `version` -> int
- `_note` -> str
- `source` -> str
- `nodes` -> array (1830 entries)
- `edges` -> array (1772 entries)

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

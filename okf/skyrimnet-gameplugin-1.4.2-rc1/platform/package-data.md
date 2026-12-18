---
type: Config
title: "Package Data"
description: "Base package manifest.json declaring the prompt package plus the serialize_gameplugin.ps1 packaging utility."
resource: "plugins/skyrimnet/base/manifest.json"
tags: [platform, packaging]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Base package manifest.json declaring the prompt package plus the serialize_gameplugin.ps1 packaging utility. This concept documents 2 member source file(s): Dataset Files (1); Asset Binaries (1).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `plugins/skyrimnet/base/manifest.json` | 670B | object (10 keys) |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `utilities/serialize_gameplugin.ps1` | 1.3KB | binary asset |

# Dataset Schemas

### `plugins/skyrimnet/base/manifest.json`

- Root: object (10 keys)
- `id` -> str
- `type` -> str
- `title` -> str
- `tagline` -> str
- `description` -> str
- `author` -> str
- `version` -> str
- `min_skyrimnet_version` -> str

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

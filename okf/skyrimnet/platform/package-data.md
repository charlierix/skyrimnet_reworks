---
type: Plugin data
title: "Package assets & interface data"
description: "Distribution assets: base manifest.json, SkyrimNet HUD interface textures (dds), creature voice placeholder wavs, NPCsNamesDistributor.ini."
resource: "plugins/skyrimnet/base/manifest.json"
tags: [assets, config]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Distribution assets: base manifest.json, SkyrimNet HUD interface textures (dds), creature voice placeholder wavs, NPCsNamesDistributor.ini. This concept documents 6 member source file(s): Dataset Files (1); Config Files (1); Asset Binaries (4).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `plugins/skyrimnet/base/manifest.json` | 607B | object (10 keys) |

## Config Files

| File | Size | Sections |
|---|---|---|
| `SKSE/Plugins/NPCsNamesDistributor.ini` | 2.1KB | 4 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `Sound/Voice/SkyrimNet.esp/creature_flame_atronach/flame_atronach.wav` | 816.8KB | binary asset |
| `Sound/Voice/SkyrimNet.esp/creature_skeleton/skeleton.wav` | 994.5KB | binary asset |
| `interface/SkyrimNet/Skyrimnet1.dds` | 333.1KB | DDS texture |
| `interface/SkyrimNet/Skyrimnet2.dds` | 333.1KB | DDS texture |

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

# Config Files

### `SKSE/Plugins/NPCsNamesDistributor.ini`

- [NameContext]
- [Obscurity]
- [DisplayName]
- [Hotkeys]
- note: Enables or disables Names and Titles.
- note: See Name Context section on mod's Description.
- note: Enables or disables Obscuring Names.

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

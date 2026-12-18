---
type: System
title: "Sever's Hearth expansion core"
description: "Expansion core: SeversHearthNative.dll + TOML (SKSE/Plugins root), hearth.json module data, dialogue seq and the SeversHearth ESP."
resource: "99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json"
tags: [hearth]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Expansion core: SeversHearthNative.dll + TOML (SKSE/Plugins root), hearth.json module data, dialogue seq and the SeversHearth ESP. This concept documents 5 member source file(s): Dataset Files (1); Config Files (1); Asset Binaries (3).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json` | 693B | object (8 keys) |

## Config Files

| File | Size | Sections |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.toml` | 177B | 3 |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.dll` | 1.1MB | native SKSE plugin binary |
| `99 Sever's Hearth/00 Core/SeversHearth.esp` | 46.3KB | compiled game plugin |
| `99 Sever's Hearth/00 Core/seq/SeversHearth.seq` | 8B | Sequencer file |

# Dataset Schemas

### `99 Sever's Hearth/00 Core/SKSE/Plugins/SeverActions/Modules/hearth.json`

- Root: object (8 keys)
- `id` -> str
- `version` -> str
- `name` -> str
- `group` -> str
- `requires` -> array (1 entries)
- `scripts` -> array (1 entries)
- `yamls` -> array (8 entries)
- `scriptStamps` -> object (1 keys)

# Config Files

### `99 Sever's Hearth/00 Core/SKSE/Plugins/SeversHearthNative.toml`

```ini
[Info]
Name = "SeversHearthNative"
Author = "Severause"
Version = "0.1.1"

[Compatibility]
MinimumSKSEVersion = 131
MinimumSkyrimVersion = 353

[Features]
AddressLibrary = true
```

# Related

- [Camp action set](/hearth/camp-actions.md) — The camp action set extends the Hearth runtime module

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

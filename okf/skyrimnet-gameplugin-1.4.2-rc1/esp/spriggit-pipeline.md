---
type: Reference
title: "Spriggit Pipeline"
description: "Spriggit export metadata and module-level record data for the SkyrimNet.esp plugin."
resource: "spriggit/SkyrimNet/RecordData.json"
tags: [esp, spriggit, tooling]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Spriggit export metadata and module-level record data for the SkyrimNet.esp plugin. This concept documents 2 member source file(s): Dataset Files (2).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/RecordData.json` | 335B | object (4 keys) |
| `spriggit/SkyrimNet/spriggit-meta.json` | 125B | object (4 keys) |

# Dataset Schemas

### `spriggit/SkyrimNet/RecordData.json`

- Root: object (4 keys)
- `SpriggitSource` -> object (2 keys)
- `ModKey` -> str
- `GameRelease` -> str
- `ModHeader` -> object (3 keys)
- Example entry: `{"PackageName": "Spriggit.Json.Skyrim"}`

### `spriggit/SkyrimNet/spriggit-meta.json`

- Root: object (4 keys)
- `PackageName` -> str
- `Version` -> str
- `Release` -> str
- `ModKey` -> str

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

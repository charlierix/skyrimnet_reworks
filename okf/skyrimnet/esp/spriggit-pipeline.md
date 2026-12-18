---
type: Build pipeline
title: "Spriggit export pipeline"
description: "Spriggit metadata, RecordData/GroupRecordData indexes, the SkyrimNet test-cell export and utilities/serialize_gameplugin.ps1 that generates the export."
resource: "spriggit/SkyrimNet/Cells/9/3/GroupRecordData.json"
tags: [esp, tooling]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Spriggit metadata, RecordData/GroupRecordData indexes, the SkyrimNet test-cell export and utilities/serialize_gameplugin.ps1 that generates the export. This concept documents 7 member source file(s): Dataset Files (6); Asset Binaries (1).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Cells/9/3/GroupRecordData.json` | 90B | object (3 keys) |
| `spriggit/SkyrimNet/Cells/9/3/SkyrimNetTestCell - 0012E7_SkyrimNet.esp/RecordData.json` | 4.4KB | object (12 keys) |
| `spriggit/SkyrimNet/Cells/9/GroupRecordData.json` | 87B | object (3 keys) |
| `spriggit/SkyrimNet/Cells/GroupRecordData.json` | 29B | object (1 keys) |
| `spriggit/SkyrimNet/RecordData.json` | 335B | object (4 keys) |
| `spriggit/SkyrimNet/spriggit-meta.json` | 125B | object (4 keys) |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `utilities/serialize_gameplugin.ps1` | 1.3KB | binary asset |

# Dataset Schemas

### `spriggit/SkyrimNet/Cells/9/3/GroupRecordData.json`

- Root: object (3 keys)
- `BlockNumber` -> int
- `GroupType` -> str
- `Unknown` -> int

### `spriggit/SkyrimNet/Cells/9/3/SkyrimNetTestCell - 0012E7_SkyrimNet.esp/RecordData.json`

- Root: object (12 keys)
- `FormKey` -> str
- `IsCompressed` -> bool
- `MajorRecordFlagsRaw` -> int
- `EditorID` -> str
- `SkyrimMajorRecordFlags` -> array (1 entries)
- `Name` -> object (2 keys)
- `Flags` -> array (2 entries)
- `Lighting` -> object (8 keys)

### `spriggit/SkyrimNet/Cells/9/GroupRecordData.json`

- Root: object (3 keys)
- `BlockNumber` -> int
- `GroupType` -> str
- `Unknown` -> int

### `spriggit/SkyrimNet/Cells/GroupRecordData.json`

- Root: object (1 keys)
- `Unknown` -> int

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

# Related

- [ESP controller quest, factions & messages](/esp/quest-controller.md) — Spriggit indexes and the test-cell export accompany the controller-side records.

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

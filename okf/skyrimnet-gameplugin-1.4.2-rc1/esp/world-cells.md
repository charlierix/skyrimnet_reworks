---
type: Reference
title: "ESP World and Cell Records"
description: "SkyrimNetTestCell group and record data (nested GroupRecordData and RecordData JSON)."
resource: "spriggit/SkyrimNet/Cells/9/3/GroupRecordData.json"
tags: [esp, records, cells]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

SkyrimNetTestCell group and record data (nested GroupRecordData and RecordData JSON). This concept documents 4 member source file(s): Dataset Files (4).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Cells/9/3/GroupRecordData.json` | 90B | object (3 keys) |
| `spriggit/SkyrimNet/Cells/9/3/SkyrimNetTestCell - 0012E7_SkyrimNet.esp/RecordData.json` | 4.4KB | object (12 keys) |
| `spriggit/SkyrimNet/Cells/9/GroupRecordData.json` | 87B | object (3 keys) |
| `spriggit/SkyrimNet/Cells/GroupRecordData.json` | 29B | object (1 keys) |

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

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

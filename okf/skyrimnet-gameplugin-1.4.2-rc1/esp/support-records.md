---
type: Reference
title: "ESP Perks, Globals, Keywords, Messages"
description: "Telepathy perks, pray-animation global, dialogue and follow target keywords and UI message records."
resource: "spriggit/SkyrimNet/Globals/prayAnimationGlobal - 000E99_SkyrimNet.esp.json"
tags: [esp, records, misc]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Telepathy perks, pray-animation global, dialogue and follow target keywords and UI message records. This concept documents 7 member source file(s): Dataset Files (7).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Globals/prayAnimationGlobal - 000E99_SkyrimNet.esp.json` | 132B | object (4 keys) |
| `spriggit/SkyrimNet/Keywords/SkyrimNet_DialogueTargetKeyword - 000002_SkyrimNet.esp.json` | 116B | object (3 keys) |
| `spriggit/SkyrimNet/Keywords/SkyrimNet_FollowTargetKeyword - 000006_SkyrimNet.esp.json` | 114B | object (3 keys) |
| `spriggit/SkyrimNet/Messages/skynet_DeleteHistoryMessage - 000009_SkyrimNet.esp.json` | 719B | object (7 keys) |
| `spriggit/SkyrimNet/Messages/skynet_DiaryScopeMessage - 0012DC_SkyrimNet.esp.json` | 961B | object (7 keys) |
| `spriggit/SkyrimNet/Perks/SkyrimNet_TelepathyCanonicalPerk - 0012DE_SkyrimNet.esp.json` | 448B | object (7 keys) |
| `spriggit/SkyrimNet/Perks/SkyrimNet_TelepathyPerk - 0012DD_SkyrimNet.esp.json` | 349B | object (7 keys) |

# Dataset Schemas

### `spriggit/SkyrimNet/Globals/prayAnimationGlobal - 000E99_SkyrimNet.esp.json`

- Root: object (4 keys)
- `MutagenObjectType` -> str
- `FormKey` -> str
- `EditorID` -> str
- `Data` -> int

### `spriggit/SkyrimNet/Keywords/SkyrimNet_DialogueTargetKeyword - 000002_SkyrimNet.esp.json`

- Root: object (3 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Color` -> str

### `spriggit/SkyrimNet/Keywords/SkyrimNet_FollowTargetKeyword - 000006_SkyrimNet.esp.json`

- Root: object (3 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Color` -> str

### `spriggit/SkyrimNet/Messages/skynet_DeleteHistoryMessage - 000009_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Description` -> object (2 keys)
- `Name` -> object (2 keys)
- `INAM` -> str
- `Flags` -> array (1 entries)
- `MenuButtons` -> array (2 entries)

### `spriggit/SkyrimNet/Messages/skynet_DiaryScopeMessage - 0012DC_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Description` -> object (2 keys)
- `Name` -> object (2 keys)
- `INAM` -> str
- `Flags` -> array (1 entries)
- `MenuButtons` -> array (5 entries)

### `spriggit/SkyrimNet/Perks/SkyrimNet_TelepathyCanonicalPerk - 0012DE_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Description` -> object (2 keys)
- `NumRanks` -> int
- `Playable` -> bool
- `Hidden` -> bool

### `spriggit/SkyrimNet/Perks/SkyrimNet_TelepathyPerk - 0012DD_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Description` -> object (2 keys)
- `NumRanks` -> int
- `Playable` -> bool
- `Hidden` -> bool

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

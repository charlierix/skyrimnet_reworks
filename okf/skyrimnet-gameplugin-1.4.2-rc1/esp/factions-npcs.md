---
type: Reference
title: "ESP Factions and NPCs"
description: "Actor whitelist, blacklist and following-player factions plus the test NPC records."
resource: "spriggit/SkyrimNet/Factions/SkyrimNet_ActorBlacklistFaction - 0012DB_SkyrimNet.esp.json"
tags: [esp, records, actors]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Actor whitelist, blacklist and following-player factions plus the test NPC records. This concept documents 5 member source file(s): Dataset Files (5).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Factions/SkyrimNet_ActorBlacklistFaction - 0012DB_SkyrimNet.esp.json` | 91B | object (2 keys) |
| `spriggit/SkyrimNet/Factions/SkyrimNet_ActorWhitelistFaction - 0012DA_SkyrimNet.esp.json` | 91B | object (2 keys) |
| `spriggit/SkyrimNet/Factions/SkyrimNet_FollowingPlayerFaction - 000E8B_SkyrimNet.esp.json` | 468B | object (7 keys) |
| `spriggit/SkyrimNet/Npcs/SkyrimNet_TestNpcAlpha - 0012E8_SkyrimNet.esp.json` | 952B | object (17 keys) |
| `spriggit/SkyrimNet/Npcs/SkyrimNet_TestNpcBeta - 0012E9_SkyrimNet.esp.json` | 966B | object (17 keys) |

# Dataset Schemas

### `spriggit/SkyrimNet/Factions/SkyrimNet_ActorBlacklistFaction - 0012DB_SkyrimNet.esp.json`

- Root: object (2 keys)
- `FormKey` -> str
- `EditorID` -> str

### `spriggit/SkyrimNet/Factions/SkyrimNet_ActorWhitelistFaction - 0012DA_SkyrimNet.esp.json`

- Root: object (2 keys)
- `FormKey` -> str
- `EditorID` -> str

### `spriggit/SkyrimNet/Factions/SkyrimNet_FollowingPlayerFaction - 000E8B_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Relations` -> array (2 entries)
- `CrimeValues` -> object (2 keys)
- `Ranks` -> array (1 entries)
- `VendorValues` -> object (0 keys)

### `spriggit/SkyrimNet/Npcs/SkyrimNet_TestNpcAlpha - 0012E8_SkyrimNet.esp.json`

- Root: object (17 keys)
- `FormKey` -> str
- `IsCompressed` -> bool
- `MajorRecordFlagsRaw` -> int
- `EditorID` -> str
- `SkyrimMajorRecordFlags` -> array (0 entries)
- `Configuration` -> object (5 keys)
- `Factions` -> array (0 entries)
- `Race` -> str

### `spriggit/SkyrimNet/Npcs/SkyrimNet_TestNpcBeta - 0012E9_SkyrimNet.esp.json`

- Root: object (17 keys)
- `FormKey` -> str
- `IsCompressed` -> bool
- `MajorRecordFlagsRaw` -> int
- `EditorID` -> str
- `SkyrimMajorRecordFlags` -> array (0 entries)
- `Configuration` -> object (5 keys)
- `Factions` -> array (0 entries)
- `Race` -> str

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

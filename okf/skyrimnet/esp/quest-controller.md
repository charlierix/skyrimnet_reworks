---
type: ESP records
title: "ESP controller quest, factions & messages"
description: "skynet_MainController and skynet_Mcm quests, whitelist/blacklist/following factions, pray-animation global and diary/delete messages."
resource: "spriggit/SkyrimNet/Factions/SkyrimNet_ActorBlacklistFaction - 0012DB_SkyrimNet.esp.json"
tags: [esp, quests]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

skynet_MainController and skynet_Mcm quests, whitelist/blacklist/following factions, pray-animation global and diary/delete messages. This concept documents 8 member source file(s): Dataset Files (8).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Factions/SkyrimNet_ActorBlacklistFaction - 0012DB_SkyrimNet.esp.json` | 91B | object (2 keys) |
| `spriggit/SkyrimNet/Factions/SkyrimNet_ActorWhitelistFaction - 0012DA_SkyrimNet.esp.json` | 91B | object (2 keys) |
| `spriggit/SkyrimNet/Factions/SkyrimNet_FollowingPlayerFaction - 000E8B_SkyrimNet.esp.json` | 468B | object (7 keys) |
| `spriggit/SkyrimNet/Globals/prayAnimationGlobal - 000E99_SkyrimNet.esp.json` | 132B | object (4 keys) |
| `spriggit/SkyrimNet/Messages/skynet_DeleteHistoryMessage - 000009_SkyrimNet.esp.json` | 719B | object (7 keys) |
| `spriggit/SkyrimNet/Messages/skynet_DiaryScopeMessage - 0012DC_SkyrimNet.esp.json` | 961B | object (7 keys) |
| `spriggit/SkyrimNet/Quests/skynet_MainController - 000802_SkyrimNet.esp.json` | 3.9KB | object (8 keys) |
| `spriggit/SkyrimNet/Quests/skynet_Mcm - 000D63_SkyrimNet.esp.json` | 1.3KB | object (6 keys) |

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

### `spriggit/SkyrimNet/Globals/prayAnimationGlobal - 000E99_SkyrimNet.esp.json`

- Root: object (4 keys)
- `MutagenObjectType` -> str
- `FormKey` -> str
- `EditorID` -> str
- `Data` -> int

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

### `spriggit/SkyrimNet/Quests/skynet_MainController - 000802_SkyrimNet.esp.json`

- Root: object (8 keys)
- `FormKey` -> str
- `EditorID` -> str
- `VirtualMachineAdapter` -> object (3 keys)
- `Name` -> object (2 keys)
- `Flags` -> array (3 entries)
- `Priority` -> int
- `NextAliasID` -> int
- `Aliases` -> array (1 entries)

### `spriggit/SkyrimNet/Quests/skynet_Mcm - 000D63_SkyrimNet.esp.json`

- Root: object (6 keys)
- `FormKey` -> str
- `EditorID` -> str
- `VirtualMachineAdapter` -> object (4 keys)
- `Name` -> object (2 keys)
- `Flags` -> array (3 entries)
- `NextAliasID` -> int

# Related

- [Quest controller scripts](/scripts/quest-controllers.md) — The controller quest is scripted by skynet_MainController and friends.
- [ESP dialogue & follow packages](/esp/packages.md) — Controller state drives the dialogue and follow AI packages.

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

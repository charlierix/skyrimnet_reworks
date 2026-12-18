---
type: Reference
title: "ESP Quest Records"
description: "Spriggit quest records for the main controller quest and the MCM quest."
resource: "spriggit/SkyrimNet/Quests/skynet_MainController - 000802_SkyrimNet.esp.json"
tags: [esp, records, quests]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Spriggit quest records for the main controller quest and the MCM quest. This concept documents 2 member source file(s): Dataset Files (2).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Quests/skynet_MainController - 000802_SkyrimNet.esp.json` | 3.9KB | object (8 keys) |
| `spriggit/SkyrimNet/Quests/skynet_Mcm - 000D63_SkyrimNet.esp.json` | 1.3KB | object (6 keys) |

# Dataset Schemas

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

- [Papyrus Controllers](/scripts/controllers.md) — Attach scripts: Papyrus Controllers

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: ESP records
title: "ESP dialogue & follow packages"
description: "Spriggit records for player/NPC dialogue, follow and talk-to-player AI packages and their template variants."
resource: "spriggit/SkyrimNet/Packages/SkyrimNet_FollowPlayerPackage - 000E8E_SkyrimNet.esp.json"
tags: [esp, packages]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Spriggit records for player/NPC dialogue, follow and talk-to-player AI packages and their template variants. This concept documents 9 member source file(s): Dataset Files (9).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/Packages/SkyrimNet_FollowPlayerPackage - 000E8E_SkyrimNet.esp.json` | 3.2KB | object (19 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_FollowPlayerPackageTemplate - 000E8D_SkyrimNet.esp.json` | 20.1KB | object (18 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_NPCDialoguePackage - 000004_SkyrimNet.esp.json` | 2.3KB | object (18 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_NPCDialoguePackageTemplate - 000005_SkyrimNet.esp.json` | 6.2KB | object (18 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerDialoguePackage - 000003_SkyrimNet.esp.json` | 3.1KB | object (19 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerDialoguePackageTemplate - 000001_SkyrimNet.esp.json` | 6.2KB | object (17 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerFollowPackage - 000008_SkyrimNet.esp.json` | 1.8KB | object (17 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerFollowPackageTemplate - 000007_SkyrimNet.esp.json` | 3.9KB | object (17 keys) |
| `spriggit/SkyrimNet/Packages/SkyrimNet_TalkToPlayerPackage - 000E9D_SkyrimNet.esp.json` | 3.0KB | object (19 keys) |

# Dataset Schemas

### `spriggit/SkyrimNet/Packages/SkyrimNet_FollowPlayerPackage - 000E8E_SkyrimNet.esp.json`

- Root: object (19 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Flags` -> array (2 entries)
- `Type` -> str
- `PreferredSpeed` -> str
- `InterruptFlags` -> array (12 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str

### `spriggit/SkyrimNet/Packages/SkyrimNet_FollowPlayerPackageTemplate - 000E8D_SkyrimNet.esp.json`

- Root: object (18 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Flags` -> array (2 entries)
- `Type` -> str
- `PreferredSpeed` -> str
- `InterruptFlags` -> array (13 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str

### `spriggit/SkyrimNet/Packages/SkyrimNet_NPCDialoguePackage - 000004_SkyrimNet.esp.json`

- Root: object (18 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Flags` -> array (1 entries)
- `Type` -> str
- `InterruptFlags` -> array (1 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_NPCDialoguePackageTemplate - 000005_SkyrimNet.esp.json`

- Root: object (18 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Flags` -> array (1 entries)
- `Type` -> str
- `InterruptFlags` -> array (1 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerDialoguePackage - 000003_SkyrimNet.esp.json`

- Root: object (19 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Type` -> str
- `PreferredSpeed` -> str
- `InterruptFlags` -> array (1 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerDialoguePackageTemplate - 000001_SkyrimNet.esp.json`

- Root: object (17 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Type` -> str
- `PreferredSpeed` -> str
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int
- `ScheduleMinute` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerFollowPackage - 000008_SkyrimNet.esp.json`

- Root: object (17 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Type` -> str
- `PreferredSpeed` -> str
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int
- `ScheduleMinute` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_PlayerFollowPackageTemplate - 000007_SkyrimNet.esp.json`

- Root: object (17 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Type` -> str
- `PreferredSpeed` -> str
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str
- `ScheduleHour` -> int
- `ScheduleMinute` -> int

### `spriggit/SkyrimNet/Packages/SkyrimNet_TalkToPlayerPackage - 000E9D_SkyrimNet.esp.json`

- Root: object (19 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Flags` -> array (2 entries)
- `Type` -> str
- `PreferredSpeed` -> str
- `InterruptFlags` -> array (12 entries)
- `ScheduleMonth` -> int
- `ScheduleDayOfWeek` -> str

# Related

- [ESP controller quest, factions & messages](/esp/quest-controller.md) — Dialogue and follow packages are orchestrated by the main controller quest.

# Citations

All 9 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

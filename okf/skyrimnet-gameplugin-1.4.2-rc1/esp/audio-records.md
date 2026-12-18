---
type: Reference
title: "ESP Audio Records"
description: "Voice and audio sound categories, the dialogue sound output model and the silent voice type."
resource: "spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryBardSinging - 0012E3_SkyrimNet.esp.json"
tags: [esp, records, audio]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Voice and audio sound categories, the dialogue sound output model and the silent voice type. This concept documents 5 member source file(s): Dataset Files (5).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryBardSinging - 0012E3_SkyrimNet.esp.json` | 324B | object (7 keys) |
| `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryVirtualSpeakers - 0012E5_SkyrimNet.esp.json` | 339B | object (7 keys) |
| `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryVoice - 0012E4_SkyrimNet.esp.json` | 318B | object (7 keys) |
| `spriggit/SkyrimNet/SoundOutputModels/SkyrimNet_SOMDialogue2DDry - 0012E6_SkyrimNet.esp.json` | 486B | object (5 keys) |
| `spriggit/SkyrimNet/VoiceTypes/SilentVoice - 000E9A_SkyrimNet.esp.json` | 71B | object (2 keys) |

# Dataset Schemas

### `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryBardSinging - 0012E3_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Flags` -> array (1 entries)
- `Parent` -> str
- `StaticVolumeMultiplier` -> float
- `DefaultMenuVolume` -> float

### `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryVirtualSpeakers - 0012E5_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Flags` -> array (1 entries)
- `Parent` -> str
- `StaticVolumeMultiplier` -> float
- `DefaultMenuVolume` -> float

### `spriggit/SkyrimNet/SoundCategories/SkyrimNet_AudioCategoryVoice - 0012E4_SkyrimNet.esp.json`

- Root: object (7 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Name` -> object (2 keys)
- `Flags` -> array (1 entries)
- `Parent` -> str
- `StaticVolumeMultiplier` -> float
- `DefaultMenuVolume` -> float

### `spriggit/SkyrimNet/SoundOutputModels/SkyrimNet_SOMDialogue2DDry - 0012E6_SkyrimNet.esp.json`

- Root: object (5 keys)
- `FormKey` -> str
- `EditorID` -> str
- `Data` -> object (1 keys)
- `Type` -> str
- `OutputChannels` -> object (3 keys)

### `spriggit/SkyrimNet/VoiceTypes/SilentVoice - 000E9A_SkyrimNet.esp.json`

- Root: object (2 keys)
- `FormKey` -> str
- `EditorID` -> str

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

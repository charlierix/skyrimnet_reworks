---
type: System
title: "ESP Record Pipeline"
description: "Compiled TT_OStimNet.esp plus Spriggit RecordData and spriggit metadata describing the record pipeline."
resource: ".spriggit/TT_OStimNet.esp/RecordData.yaml"
tags: [esp, spriggit, records]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Compiled TT_OStimNet.esp plus Spriggit RecordData and spriggit metadata describing the record pipeline. This concept documents 3 member source file(s): SkyrimNet Action Configs (1); Dataset Files (1); Asset Binaries (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `.spriggit/TT_OStimNet.esp/RecordData.yaml` | - | - | - |

## Dataset Files

| File | Size | Root |
|---|---|---|
| `.spriggit/TT_OStimNet.esp/spriggit-meta.json` | 127B | object (4 keys) |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `TT_OStimNet.esp` | 6.5KB | compiled game plugin |

# Example Action Config

Excerpt from `.spriggit/TT_OStimNet.esp/RecordData.yaml`:

```yaml
SpriggitSource:
  PackageName: Spriggit.Yaml.Skyrim
  Version: 0.41
ModKey: TT_OStimNet.esp
GameRelease: SkyrimSE
ModHeader:
  Flags:
  - Small
  Author: DEFAULT
  MasterReferences:
  - Master: Skyrim.esm
    FileSize: 0
  INTV: 1
```

# Dataset Schemas

### `.spriggit/TT_OStimNet.esp/spriggit-meta.json`

- Root: object (4 keys)
- `PackageName` -> str
- `Version` -> str
- `Release` -> str
- `ModKey` -> str

# Related

- [ESP Spells and Magic Effects](/esp/spells-and-magic-effects.md) — records produced by the same pipeline

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

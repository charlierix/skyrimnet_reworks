---
type: Runtime data
title: "Native runtime data"
description: "Data shipped beside the native plugin: decorators.html reference, legacy-fingerprints.json, voice blocklist packs, UI sound cues and logo image."
resource: "SKSE/Plugins/SkyrimNet/legacy-fingerprints.json"
tags: [runtime, skse]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Data shipped beside the native plugin: decorators.html reference, legacy-fingerprints.json, voice blocklist packs, UI sound cues and logo image. This concept documents 10 member source file(s): Dataset Files (2); Web UI Assets (1); Asset Binaries (7).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/legacy-fingerprints.json` | 220.4KB | object (4 keys) |
| `SKSE/Plugins/SkyrimNet/voice_blocklist/index.json` | 974B | object (3 keys) |

## Web UI Assets

| File | Size | Lines | Note |
|---|---|---|---|
| `SKSE/Plugins/SkyrimNet/docs/decorators.html` | 138.2KB | 5328 | UI view: SkyrimNet Decorator Documentation |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/assets/SkyrimNetLogo256.jpg` | 18.0KB | binary asset |
| `SKSE/Plugins/SkyrimNet/assets/empty_100ms.wav` | 4.8KB | binary asset |
| `SKSE/Plugins/SkyrimNet/assets/input_end.wav` | 39.9KB | binary asset |
| `SKSE/Plugins/SkyrimNet/assets/input_start.wav` | 39.9KB | binary asset |
| `SKSE/Plugins/SkyrimNet/assets/no_transcription.wav` | 184.6KB | binary asset |
| `SKSE/Plugins/SkyrimNet/voice_blocklist/packs/ashe-crystal-heart-9e9fa5355c1e.bin` | 90.3KB | binary asset |
| `SKSE/Plugins/SkyrimNet/voice_blocklist/packs/serana-dialogue-addon-6c94acb98730.bin` | 282.1KB | binary asset |

# Dataset Schemas

### `SKSE/Plugins/SkyrimNet/legacy-fingerprints.json`

- Root: object (4 keys)
- `schema_version` -> int
- `generated_at` -> str
- `commits_scanned` -> int
- `blobs` -> array (5014 entries)

### `SKSE/Plugins/SkyrimNet/voice_blocklist/index.json`

- Root: object (3 keys)
- `schema` -> int
- `revision` -> int
- `blocks` -> array (2 entries)

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

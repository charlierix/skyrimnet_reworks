---
type: System
title: "Voice Blocklist"
description: "Voice blocklist index JSON plus two voice-pack fingerprint bin packs (Ashe Crystal Heart, Serana Dialogue Addon)."
resource: "SKSE/Plugins/SkyrimNet/voice_blocklist/index.json"
tags: [runtime, voice, fingerprints]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Voice blocklist index JSON plus two voice-pack fingerprint bin packs (Ashe Crystal Heart, Serana Dialogue Addon). This concept documents 3 member source file(s): Dataset Files (1); Asset Binaries (2).

# Member Files

## Dataset Files

| File | Size | Root |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/voice_blocklist/index.json` | 974B | object (3 keys) |

## Asset Binaries

| File | Size | Type |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/voice_blocklist/packs/ashe-crystal-heart-9e9fa5355c1e.bin` | 90.3KB | binary asset |
| `SKSE/Plugins/SkyrimNet/voice_blocklist/packs/serana-dialogue-addon-6c94acb98730.bin` | 282.1KB | binary asset |

# Dataset Schemas

### `SKSE/Plugins/SkyrimNet/voice_blocklist/index.json`

- Root: object (3 keys)
- `schema` -> int
- `revision` -> int
- `blocks` -> array (2 entries)

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

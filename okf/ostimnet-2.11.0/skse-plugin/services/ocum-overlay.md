---
type: Service
title: "OCum Overlay Reader"
description: "Reads OCum overlay state for scene context."
resource: "SKSE_Source/src/OCumOverlayReader.h"
tags: [ocum, overlay]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

OCum overlay reader service surfacing OCum overlay state to the rest of the plugin. It documents 1 member source file(s): C++ Header (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/OCumOverlayReader.h` | C++ Header | 33.6KB | 787 |

# Code Surface

### `SKSE_Source/src/OCumOverlayReader.h`

- Types and enums (4): `OCumOverlay`, `OCumIntensity`, `OCumCacheEntry`, `enum OCumIntensity`
- Key declarations (37): `GetOCumTextures`, `warn`, `debug`, `GetFormID`, `GetName`, `get`, `lower`, `transform`, `tolower`, `push_back`, `ExtractTextureLevel`, `stoi`, `FilenameMatchesArea`, `areaLower`, `TextureFilename`, `ComputeMouthIntensity`, `ComputeButtIntensity`, `GetOCumButtDescription`, `ComputeAnalIntensity`, `GetOCumAnalDescription`, `GetOCumMouthDescription`, `ComputeBreastIntensity`, `GetOCumBreastDescription`, `ComputeFacialIntensity` ... (+13 more in source)
- Namespaces: `OStimNet`

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


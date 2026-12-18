---
type: Config
title: "Native Build System"
description: "CMake presets, vcpkg dependencies and configuration, clang-format and Windows version resource."
resource: "SKSE_Source/.clang-format"
tags: [cmake, vcpkg, build]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Native build toolchain: CMake project definition and presets, the vcpkg dependency manifest and configuration, clang-format rules, and the Windows version resource. It documents 6 member source file(s): vcpkg Config (2); CMake Presets (1); CMake Project (1); Clang-Format Config (1); Windows Version Resource (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/.clang-format` | Clang-Format Config | 810B | 29 |
| `SKSE_Source/CMakeLists.txt` | CMake Project | 5.7KB | 137 |
| `SKSE_Source/CMakePresets.json` | CMake Presets | 1.8KB | 56 |
| `SKSE_Source/vcpkg-configuration.json` | vcpkg Config | 191B | 7 |
| `SKSE_Source/vcpkg.json` | vcpkg Config | 396B | 15 |
| `SKSE_Source/version.rc` | Windows Version Resource | 642B | 33 |

# Code Surface

### `SKSE_Source/CMakeLists.txt`

- project: `OStimNet`
- declared targets (0): -

### `SKSE_Source/CMakePresets.json`

- configurePresets: base, debug, release
- buildPresets: build-debug, build-release

### `SKSE_Source/vcpkg-configuration.json`

- dependencies (0): -

### `SKSE_Source/vcpkg.json`

- dependencies (6): nlohmann-json, spdlog, directxtk, rapidcsv, yaml-cpp, zlib

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


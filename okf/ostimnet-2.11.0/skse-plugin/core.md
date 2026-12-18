---
type: System
title: "SKSE Plugin Core"
description: "SKSE plugin load path, messaging interface and the compiled OStimNet.dll artifact."
resource: "SKSE/Plugins/OStimNet.dll"
tags: [skse, plugin, dll]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

SKSE native plugin entry point: plugin.cpp performs plugin initialization and lifecycle wiring, PCH.h is the shared precompiled header, and OStimNet.dll is the compiled binary shipped under SKSE/Plugins. It documents 3 member source file(s): C++ Header (1); C++ Source (1); Windows Binary (DLL) (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE/Plugins/OStimNet.dll` | Windows Binary (DLL) | 3.1MB | — |
| `SKSE_Source/PCH.h` | C++ Header | 232B | 15 |
| `SKSE_Source/plugin.cpp` | C++ Source | 13.3KB | 295 |

# Code Surface

### `SKSE_Source/plugin.cpp`

- Types and enums (1): `HotkeyInputSink`
- Key declarations (10): `SetupLogging`, `create_directories`, `PrintToConsole`, `info`, `GetSingleton`, `ProcessEvent`, `RegisterHotkeyInputSink`, `Init`, `critical`, `warn`
- Namespaces: `SKSE`

# Notes

- OStimNet.dll is the shipped artifact; the toolchain that builds it is documented in the skse-plugin/build-system concept.

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


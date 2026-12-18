---
type: Service
title: "Debug Console Commands"
description: "In-game debug console command implementation."
resource: "SKSE_Source/src/DebugConsoleCommand.cpp"
tags: [debug, console]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Debug console command service exposing in-game inspection and testing commands. It documents 2 member source file(s): C++ Header (1); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/DebugConsoleCommand.cpp` | C++ Source | 65.6KB | 1573 |
| `SKSE_Source/src/DebugConsoleCommand.h` | C++ Header | 1.2KB | 44 |

# Code Surface

### `SKSE_Source/src/DebugConsoleCommand.cpp`

- Types and enums (11): `LoadInfoSnapshot`, `ClipboardGuard`, `LoadedModuleInfo`, `ReadFileResult`, `HandleGuard`, `ZipWriter`, `AddedEntryInfo`, `CentralDirEntry`, `StreamGuard`, `ProgressGuard`, `BundleSpec`
- Key declarations (40): `ConsolePrintLine`, `ConsolePrintMultiline`, `iss`, `ToLowerAscii`, `out`, `transform`, `TrimAscii`, `FormatBytes`, `snprintf`, `FormatFormID`, `FormatPackedSKSEVersion`, `FormatPluginVersion`, `GetLocalTimeNow`, `FormatTimestampFilename`, `FormatTimestampHuman`, `WideToUtf8`, `CopyTextToClipboard`, `memcpy`, `verData`, `GetSkseLogDirectory`, `Open`, `AddEntry`, `replace`, `AddTextEntry` ... (+16 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/DebugConsoleCommand.h`

- Types and enums (0): -
- Key declarations (3): `CaptureLoadInfo`, `Register`, `CreateDebugBundle`
- Namespaces: `OStimNet`

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).


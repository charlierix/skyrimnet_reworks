---
type: Module
title: "Target Selector Prompts"
description: "Standalone target selector prompts for dialogue and scene speakers plus player dialogue targets."
resource: "plugins/skyrimnet/base/prompts/target_selectors/dialogue_speaker_selector.prompt"
tags: [prompts, decisions, selectors]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Standalone target selector prompts for dialogue and scene speakers plus player dialogue targets. This concept documents 2 member source file(s): Prompt Modules (2).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/target_selectors/dialogue_speaker_selector.prompt` | random < zerochance | - |
| `plugins/skyrimnet/base/prompts/target_selectors/player_dialogue_target_selector.prompt` | crosshairTarget and crosshairTarget.UUID and crosshairTarget.UUID != 0 | - |

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

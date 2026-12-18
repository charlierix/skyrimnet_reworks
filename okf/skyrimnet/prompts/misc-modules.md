---
type: Prompt modules
title: "Misc prompt modules"
description: "Remaining prompt support dirs: web, target_selectors, documentation."
resource: "plugins/skyrimnet/base/prompts/documentation/category.prompt"
tags: [prompts, misc]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Remaining prompt support dirs: web, target_selectors, documentation. This concept documents 6 member source file(s): Prompt Modules (6).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/documentation/category.prompt` | length(documentation.decorators) > 0 | - |
| `plugins/skyrimnet/base/prompts/documentation/main.prompt` | decorator.category == category | - |
| `plugins/skyrimnet/base/prompts/target_selectors/dialogue_speaker_selector.prompt` | random < zerochance | - |
| `plugins/skyrimnet/base/prompts/target_selectors/player_dialogue_target_selector.prompt` | crosshairTarget and crosshairTarget.UUID and crosshairTarget.UUID != 0 | - |
| `plugins/skyrimnet/base/prompts/web/bundled_base.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/web/test_decorators_render.prompt` | - | Web Debug: Test Decorators Renderer |

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

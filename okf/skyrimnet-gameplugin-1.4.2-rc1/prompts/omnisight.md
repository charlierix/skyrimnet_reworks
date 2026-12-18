---
type: Module
title: "Omnisight Observation Prompts"
description: "Omnisight observation prompts: describe actor, book page, furniture, location, scene and default, plus the per-object omnisight submodules for actor, default, furniture, location and scene."
resource: "plugins/skyrimnet/base/prompts/omnisight/describe_actor.prompt"
tags: [prompts, omnisight, observation]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Omnisight observation prompts: describe actor, book page, furniture, location, scene and default, plus the per-object omnisight submodules for actor, default, furniture, location and scene. This concept documents 11 member source file(s): Prompt Modules (11).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/omnisight/describe_actor.prompt` | beast | an empty string is truthy in Inja: test the length |
| `plugins/skyrimnet/base/prompts/omnisight/describe_book_page.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_default.prompt` | location_name | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_furniture.prompt` | is_indoors | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_location.prompt` | default(angle_count, 1) > 1 | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_scene.prompt` | is_indoors | - |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_actor/0000_base.prompt` | - | Omnisight Actor Submodule - Mods can add numbered .prompt files here to extend actor capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_default/0000_base.prompt` | - | Omnisight Default Submodule - Mods can add numbered .prompt files here to extend default capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_furniture/0000_base.prompt` | - | Omnisight Furniture Submodule - Mods can add numbered .prompt files here to extend furniture capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_location/0000_base.prompt` | - | Omnisight Location Submodule - Mods can add numbered .prompt files here to extend location capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_scene/0000_base.prompt` | - | Omnisight Scene Submodule - Mods can add numbered .prompt files here to extend scene capture context |

# Citations

All 11 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

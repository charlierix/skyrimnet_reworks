---
type: Prompt modules
title: "Omnisight scene-perception prompts"
description: "Scene-awareness prompt modules: shared omnisight components plus per-domain generators (actor, item, location, outfit, furniture, default, scene)."
resource: "plugins/skyrimnet/base/prompts/omnisight/describe_actor.prompt"
tags: [prompts, omnisight]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Scene-awareness prompt modules: shared omnisight components plus per-domain generators (actor, item, location, outfit, furniture, default, scene). This concept documents 15 member source file(s): Prompt Modules (15).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/omnisight/describe_actor.prompt` | beast | an empty string is truthy in Inja: test the length |
| `plugins/skyrimnet/base/prompts/omnisight/describe_book_page.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_default.prompt` | location_name | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_furniture.prompt` | is_indoors | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_item.prompt` | item_editor_id | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_location.prompt` | default(angle_count, 1) > 1 | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_outfit.prompt` | length(outfit_pieces) > 0 | - |
| `plugins/skyrimnet/base/prompts/omnisight/describe_scene.prompt` | is_indoors | - |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_actor/0000_base.prompt` | - | Omnisight Actor Submodule - Mods can add numbered .prompt files here to extend actor capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_default/0000_base.prompt` | - | Omnisight Default Submodule - Mods can add numbered .prompt files here to extend default capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_furniture/0000_base.prompt` | - | Omnisight Furniture Submodule - Mods can add numbered .prompt files here to extend furniture capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_item/0000_base.prompt` | - | Omnisight Item Submodule - Mods can add numbered .prompt files here to extend item capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_location/0000_base.prompt` | - | Omnisight Location Submodule - Mods can add numbered .prompt files here to extend location capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_outfit/0000_base.prompt` | - | Omnisight Outfit Submodule - Mods can add numbered .prompt files here to extend outfit capture context |
| `plugins/skyrimnet/base/prompts/submodules/omnisight_scene/0000_base.prompt` | - | Omnisight Scene Submodule - Mods can add numbered .prompt files here to extend scene capture context |

# Citations

All 15 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Prompt modules
title: "Prompt transformers"
description: "Modules transforming request context before prompt rendering."
resource: "plugins/skyrimnet/base/prompts/transformers/native_dialogue_transformer.prompt"
tags: [prompts, framework]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Modules transforming request context before prompt rendering. This concept documents 4 member source file(s): Prompt Modules (4).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/transformers/native_dialogue_transformer.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/transformers/player_option_translation.prompt` | exists("translationLanguage") | The player's options in the Dialogue Menu: one call for a whole list, into a language, in a speech pattern,... |
| `plugins/skyrimnet/base/prompts/transformers/subtitle_translation.prompt` | lineCount > 1 | The translation line under a vanilla line's subtitle, for lines the game's own string tables cannot translate. |
| `plugins/skyrimnet/base/prompts/transformers/universal_translator.prompt` | exists("spokenLanguage") and spokenLanguage | Ordered for prompt caching like dialogue_response. The cached system block is the NPC's stable profile and... |

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

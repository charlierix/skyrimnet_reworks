---
type: Module
title: "Transformer Prompts"
description: "Transformer prompts: native dialogue transformer, player option translation, subtitle translation and universal translator."
resource: "plugins/skyrimnet/base/prompts/transformers/native_dialogue_transformer.prompt"
tags: [prompts, translation]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Transformer prompts: native dialogue transformer, player option translation, subtitle translation and universal translator. This concept documents 4 member source file(s): Prompt Modules (4).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/transformers/native_dialogue_transformer.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/transformers/player_option_translation.prompt` | exists("translationLanguage") | The player's options in the Dialogue Menu: one call for a whole list, into a language, in a speech pattern,... |
| `plugins/skyrimnet/base/prompts/transformers/subtitle_translation.prompt` | lineCount > 1 | The translation line under a vanilla line's subtitle, for lines the game's own string tables cannot translate. |
| `plugins/skyrimnet/base/prompts/transformers/universal_translator.prompt` | exists("spokenLanguage") and spokenLanguage | Ordered for prompt caching like dialogue_response. The cached system block is the NPC's stable profile and... |

# Related

- [Translation Tables](/prompts/translation/translation-tables.md) — Related: Translation Tables

# Citations

All 4 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Prompt set
title: "Agent prompt entrypoints"
description: "Top-level Jinja .prompt entrypoints driving dialogue responses, player dialogue/thoughts, NPC thoughts, diaries, gamemaster scene planning and action selection, agent chats, profile updates, STT hints and warmup."
resource: "plugins/skyrimnet/base/prompts/agent_chat.prompt"
tags: [prompts, framework]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Top-level Jinja .prompt entrypoints driving dialogue responses, player dialogue/thoughts, NPC thoughts, diaries, gamemaster scene planning and action selection, agent chats, profile updates, STT hints and warmup. This concept documents 17 member source file(s): Prompt Modules (17).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/agent_chat.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/agent_knowledge_builder.prompt` | is_quest_active("MQ305") | - |
| `plugins/skyrimnet/base/prompts/agent_prompt_helper.prompt` | currentPrompt | This will not appear in output |
| `plugins/skyrimnet/base/prompts/bard_song_lyrics.prompt` | exists("previous_lyrics_refused") | - |
| `plugins/skyrimnet/base/prompts/character_profile_update.prompt` | factions and length(factions) > 0 | ...{% endblock %} {% block interject_summary %}...{% endblock %} {% block background %}...{% endblock %} {%... |
| `plugins/skyrimnet/base/prompts/dialogue_response.prompt` | decnpc(npc.UUID).universalTranslatorSpeechPattern | Ordered for prompt caching: the system message and the event history repeat from one reply to the next, so... |
| `plugins/skyrimnet/base/prompts/diary_entry.prompt` | lastDiaryEntry | - |
| `plugins/skyrimnet/base/prompts/dynamic_bio_update.prompt` | actor.race | - |
| `plugins/skyrimnet/base/prompts/gamemaster_action_selector.prompt` | not is_continuous_mode | - |
| `plugins/skyrimnet/base/prompts/gamemaster_scene_planner.prompt` | location.description | - |
| `plugins/skyrimnet/base/prompts/native_action_selector.prompt` | structured_json_actions | - |
| `plugins/skyrimnet/base/prompts/native_action_selector_drilldown.prompt` | structured_json_actions | - |
| `plugins/skyrimnet/base/prompts/npc_thoughts.prompt` | length(promptForThoughts) > 0 | Identity-link tail correction. Every instruction above names the BODY, and this is the freshest position in... |
| `plugins/skyrimnet/base/prompts/player_dialogue.prompt` | triggeringEvent and triggeringEvent.type | Ordered for prompt caching, as dialogue_response is: the system message and the event history repeat from o... |
| `plugins/skyrimnet/base/prompts/player_thoughts.prompt` | triggeringEvent and triggeringEvent.type == "book_read" | Ordered for prompt caching, as dialogue_response is: the system message and the event history repeat from o... |
| `plugins/skyrimnet/base/prompts/stt_hints.prompt` | - | STT name hints: the names the player is likely to say, sent to speech-to-text with each push-to-talk and op... |
| `plugins/skyrimnet/base/prompts/warmup.prompt` | loop.index <= 8 | Warmup Template - Pre-renders templates and decorators to populate callback caches This template is rendere... |

# Related

- [Shared prompt components & helpers](/prompts/shared-components.md) — Top-level entry prompts extend and include these shared Jinja components.
- [System-head modules](/prompts/system-head.md) — System-head modules open rendered prompts for cache-friendly reuse.
- [Translation tables](/prompts/translation-tables.md) — Dialogue strings resolve through the generic and unique translation tables.
- [Character bio assembly modules](/prompts/character-bio.md) — Dialogue, thoughts and diary prompts embed the assembled character bios.
- [Omnisight scene-perception prompts](/prompts/omnisight.md) — Omnisight modules contribute scene observations to prompt context.
- [Memory prompt modules](/prompts/memory-modules.md) — Memory recall and write formatting is shared across conversational prompts.

# Citations

All 17 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

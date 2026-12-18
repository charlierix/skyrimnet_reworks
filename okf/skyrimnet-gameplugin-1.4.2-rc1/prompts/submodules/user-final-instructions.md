---
type: Module
title: "User Final Instructions"
description: "User final instructions submodule variants (14) shaping the final user message for different prompt flows."
resource: "plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0150_environmental_awareness.prompt"
tags: [prompts, submodules, user]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

User final instructions submodule variants (14) shaping the final user message for different prompt flows. This concept documents 14 member source file(s): Prompt Modules (14).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0150_environmental_awareness.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0160_telepathy_reception.prompt` | triggeringEvent and triggeringEvent.type == "dialogue_player_telepathy" and e... | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0200_combat_status.prompt` | not default(combat_at_end, false) | combat_at_end (passed by dialogue_response): the combat status goes out at the very end of the prompt, besi... |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0210_unseen_threat.prompt` | (render_mode == "full" or render_mode == "thoughts") and exists("unseenThreat") | Someone this speaker never saw is killing the people around them (HiddenPlayerMask.h ApplyUnseenThreat). |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0500_response_format.prompt` | not default(stable_split, false) | stable_split: dialogue_response renders this in its cached system message instead. |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0650_audio_tags.prompt` | has_audio_tags and (dialogue_mode or thought_mode) and not default(stable_spl... | Fateless runs Inworld TTS-2. The inworld engine is left out: a saved older model_id may speak a direction a... |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0700_extra_instructions.prompt` | not is_narration_enabled() | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0740_quest_dialogue.prompt` | feature_enabled("quest_actions") | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0750_embedded_actions.prompt` | not default(stable_split, false) and embed_actions_in_dialogue and eligible_a... | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0760_spoken_language.prompt` | render_mode == "full" or render_mode == "thoughts" | The character's spoken language and the translation of their lines, in <translation> blocks SkyrimNet pairs... |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0800_direct_narration.prompt` | triggeringEvent and (triggeringEvent.type == "direct_narration" or triggering... | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0805_merged_events.prompt` | render_mode == "full" and exists("speech_turn") | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/0810_continue_narration.prompt` | triggeringEvent and triggeringEvent.type == "continue_narration" | - |
| `plugins/skyrimnet/base/prompts/submodules/user_final_instructions/8000_recent_state_changes.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | Track vital stats and equipment state changes |

# Citations

All 14 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

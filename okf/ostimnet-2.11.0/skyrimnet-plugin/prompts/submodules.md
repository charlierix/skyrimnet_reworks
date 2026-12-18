---
type: Prompt
title: "Prompt Submodules"
description: "Injected submodules: OStim scenes system head, cum overlay, sex instructions, transient cue, character-bio fragment and GM block."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/character_bio/0401_tton_ocum_details.prompt"
tags: [prompts, submodules, injection]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Injected submodules: OStim scenes system head, cum overlay, sex instructions, transient cue, character-bio fragment and GM block. This concept documents 6 member source file(s): Prompt Modules (6).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/character_bio/0401_tton_ocum_details.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/character_bio/9999_tton_gm.prompt` | render_mode == "tton_gm" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/system_head/0201_ostim_scenes.prompt` | not npcData.isVirtual | NPC can see and hear the scene |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/user_final_instructions/0501_cum_overlay.prompt` | is_plugin_loaded("OCum.esp") | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/user_final_instructions/0502_sex.prompt` | threadID != "-1" and ostimnet_actor_is_sexual(npc.UUID) == "true" and not npc... | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/submodules/user_final_instructions/0805_ostim_transient_cue.prompt` | not npcData.isVirtual | - |

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

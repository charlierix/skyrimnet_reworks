---
type: Prompt-Set
title: "Core prompt system"
description: "Core shared prompt modules used across all SkyrimNet generations (7 files)."
resource: "Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0012_severactions_action_header.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Core shared prompt modules used across all SkyrimNet generations (7 files). This concept documents 7 member source file(s): Prompt Modules (7).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0012_severactions_action_header.prompt` | render_mode == "action" | - |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0013_severactions_action_rules.prompt` | render_mode == "action" | The drill-down (the only render_mode "action" caller) sees no history; this is its commitment rule. |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0085_severactions_gold.prompt` | first_person | - |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0095_severactions_inventory.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | What a non-player character carries besides gold and worn gear (get_inventory); the player's pack is 0096. |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0096_severactions_player_inventory.prompt` | render_mode == "full" or render_mode == "action" | The player's pack in an NPC speaker's full profile and the drill-down, for trades and hand-overs; each grou... |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0180_severactions_nearbyref.prompt` | render_mode == "full" | Objects near the speaker, for their own speaking profile. 0181 is the drill-down's copy, which adds contain... |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0181_severactions_nearbyref_action.prompt` | render_mode == "action" | The drill-down's copy of 0180 (keep the two loops in sync), adding container contents so an item can be nam... |

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

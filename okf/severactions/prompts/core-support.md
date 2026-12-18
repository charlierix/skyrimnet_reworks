---
type: Prompt module
title: "Core and Support Prompts"
description: "Core prompt modules: central character-bio context including the external bio-blocks prompt, plus courier, group meeting, crafting and survival prompt layers."
resource: "00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0040_severactions_bio_blocks.prompt"
tags: [prompts, core, couriers, survival]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Core prompt modules: central character-bio context including the external bio-blocks prompt, plus courier, group meeting, crafting and survival prompt layers. This concept documents 12 member source file(s): Prompt Modules (12).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `00 Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0040_severactions_bio_blocks.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | Bio Blocks: the library blocks applied to this character, each a "### Title" section, under this file's own... |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0012_severactions_action_header.prompt` | render_mode == "action" | - |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0013_severactions_action_rules.prompt` | render_mode == "action" | The drill-down (the only render_mode "action" caller) sees no history; this is its commitment rule. |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0085_severactions_gold.prompt` | first_person | - |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0095_severactions_inventory.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | What a non-player character carries besides gold and worn gear (get_inventory); the player's pack is 0096. |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0096_severactions_player_inventory.prompt` | render_mode == "full" or render_mode == "action" | The player's pack in an NPC speaker's full profile and the drill-down, for trades and hand-overs; each grou... |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0180_severactions_nearbyref.prompt` | render_mode == "full" | Objects near the speaker, for their own speaking profile. 0181 is the drill-down's copy, which adds contain... |
| `Prompts/Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0181_severactions_nearbyref_action.prompt` | render_mode == "action" | The drill-down's copy of 0180 (keep the two loops in sync), adding container contents so an item can be nam... |
| `Prompts/Couriers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_letter_writer.prompt` | npcFormId and npcFormId != 0 | - |
| `Prompts/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0152_crafting_commission.prompt` | _commission_smith or get_faction_rank(npc.UUID, 525992) >= 0 | A smith's or tailor's deferred commissions: JobBlacksmithFaction and JobTailorFaction by decimal FormID 330... |
| `Prompts/GroupMeeting/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0260_severactions_engaged_participants.prompt` | npc and npc.UUID | The speaker's traveling party, shown to a party member: player teammates (is_follower) and ENGAGED NPCs (Sk... |
| `Prompts/Survival/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0170_severactions_survival.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A follower's hunger, fatigue and cold (0-100). The sever_* decorators report 0 for anyone SeverActions' sur... |

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

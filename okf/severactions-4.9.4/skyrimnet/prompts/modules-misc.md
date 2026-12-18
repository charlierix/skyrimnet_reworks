---
type: Prompt-Set
title: "Domain misc prompts"
description: "Remaining domain prompt modules: ambient (3), couriers, crafting, items, kidnap, magic (2), outfit, survival (11 files total)."
resource: "Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_action_adjudicator.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Remaining domain prompt modules: ambient (3), couriers, crafting, items, kidnap, magic (2), outfit, survival (11 files total). This concept documents 11 member source file(s): Prompt Modules (11).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_action_adjudicator.prompt` | reason and reason != "" | - |
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_ambient_action_director.prompt` | currentWeather.isRaining | A deed announce's topic opens "with <target>: " (AmbientActionScanner); drop it so the target is not named... |
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_ambient_banter.prompt` | whoUUID and whoUUID != 0 | Only what others could hear or see: thoughts, telepathy, monologue and diary events are private to one actor. |
| `Prompts/Couriers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_letter_writer.prompt` | npcFormId and npcFormId != 0 | Only the author's and the recipient's own lines: the list holds everyone talking near the author. |
| `Prompts/Crafting/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0152_crafting_commission.prompt` | _commission_smith or get_faction_rank(npc.UUID, 525992) >= 0 | A smith's or tailor's deferred commissions: JobBlacksmithFaction and JobTailorFaction by decimal FormID 330... |
| `Prompts/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0280_severactions_readbook.prompt` | render_mode == "full" | Book reading aloud, for the reader's own speaking profile, from SeverActions_Loot's StorageUtil keys: Sever... |
| `Prompts/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0178_severactions_kidnap.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | Either side of an active kidnap, restraint or lead (kidnap_context): the captive, the captor or whoever lea... |
| `Prompts/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0035_severactions_knownspells.prompt` | render_mode == "full" or render_mode == "action" | The speaker's own spells by school (get_spell_list), in their full profile and the drill-down, where the Ma... |
| `Prompts/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0036_severactions_magic_learning.prompt` | render_mode == "full" | The tome they study (sever_spell_study), else their rank in each school (the skill the learning rule reads)... |
| `Prompts/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0415_outfit_context.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The actor's outfit presets and situation outfits (outfit_context: "" without any, or with the outfit system... |
| `Prompts/Survival/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0170_severactions_survival.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A follower's hunger, fatigue and cold (0-100). The sever_* decorators report 0 for anyone SeverActions' sur... |

# Citations

All 11 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

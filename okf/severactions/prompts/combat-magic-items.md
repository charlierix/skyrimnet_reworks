---
type: Prompt module
title: "Combat, Magic, Item and Outfit Prompts"
description: "Combat, magic, item and outfit prompt modules, including the worn-equipment bio context."
resource: "Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0411_severactions_worn_equipment.prompt"
tags: [prompts, combat, magic, items, outfit]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Combat, magic, item and outfit prompt modules, including the worn-equipment bio context. This concept documents 7 member source file(s): Prompt Modules (7).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Actions/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0411_severactions_worn_equipment.prompt` | render_mode == "full" or render_mode == "action" or render_mode == "dialogue_... | Adds to SkyrimNet's own 0410_equipment (never replaces it). In "action", where base 0410 renders nothing, t... |
| `Prompts/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0160_severactions_combat.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | This actor's fight, truce or surrender, from SeverActions_Combat's SeverCombat_* StorageUtil keys. |
| `Prompts/Combat/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0162_severactions_missing_limb.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | Limbs this actor lost in a fight and lives without, and bones broken in one (survivable dismemberment, Livi... |
| `Prompts/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0280_severactions_readbook.prompt` | render_mode == "full" | Book reading aloud, for the reader's own speaking profile, from SeverActions_Loot's StorageUtil keys: Sever... |
| `Prompts/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0035_severactions_knownspells.prompt` | render_mode == "full" or render_mode == "action" | The speaker's own spells by school (get_spell_list), in their full profile and the drill-down, where the Ma... |
| `Prompts/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0036_severactions_magic_learning.prompt` | render_mode == "full" | The tome they study (sever_spell_study), else their rank in each school (the skill the learning rule reads)... |
| `Prompts/Outfit/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0415_outfit_context.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The actor's outfit presets and situation outfits (outfit_context: "" without any, or with the outfit system... |

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

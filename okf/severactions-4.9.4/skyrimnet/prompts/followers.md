---
type: Prompt-Set
title: "Follower prompts"
description: "Follower command prompt modules (6 files)."
resource: "Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0175_severactions_follower.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Follower command prompt modules (6 files). This concept documents 6 member source file(s): Prompt Modules (6).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0175_severactions_follower.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | A current companion's role, feelings, fighting style and routine; anyone else's SeverActions home and routine. |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0179_severactions_conversation_discipline.prompt` | render_mode == "stable" or (render_mode == "full" and not default(stable_spli... | Group-talk discipline for SeverActions companions, in NPC dialogue only (responseTarget type player, npc or... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0182_severactions_recruit_request.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC the player has just asked to become a companion through the hotkey, the quick wheel or the Actions p... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0183_severactions_recent_journey.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | A follower who just made a trip with the player, by the map, a carriage or a ferry. Only the party holds th... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0184_severactions_attendance.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | One NPC attending another in their work hours, from both sides, with the role the player gave it in their o... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0184_severactions_tagalong.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC SeverActions walks behind the player (StartFollowing) or parks for them without a companion's place:... |

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

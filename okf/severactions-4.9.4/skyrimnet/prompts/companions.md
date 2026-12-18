---
type: Prompt-Set
title: "Companion prompts"
description: "Companion life, gossip and companion-mind prompt modules (8 files)."
resource: "Prompts/CompanionLife-Gossip/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0185_severactions_gossip.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Companion life, gossip and companion-mind prompt modules (8 files). This concept documents 8 member source file(s): Prompt Modules (8).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/CompanionLife-Gossip/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0185_severactions_gossip.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | Local Gossip - What's been happening around town |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_follower_banter.prompt` | fUUID and fUUID != 0 | The companions' own events, so a busy town's chatter does not push theirs out; the player's lines included. |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_offscreen_life.prompt` | isSubject | storySubject: an NPC the player follows with no home; their own AI keeps their routine, so the day is writt... |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0176_severactions_offscreen_life.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | What an NPC has been doing away from the player: a dismissed follower, a homed NPC who never followed, or a... |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_quest_awareness.prompt` | npcUUID and npcUUID != 0 | Identity and personality only: a "thoughts" profile would add inventories, gold, familiarity and the other... |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_relationship_assess.prompt` | npcUUID and npcUUID != 0 | Only events this companion took part in or was near: the unfiltered list is every NPC's chatter. |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_relationship_interfollower.prompt` | npcUUID and isNumber(npcUUID) and npcUUID != 0 | Dedup watermarks, sent from FollowerData by the dispatcher; a missing one reads 0 (everything counts as new). |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0177_severactions_quest_awareness.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | Quests this companion saw at the player's side: quest_awareness's lines, "" without a record (records are m... |

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Prompt module
title: "Companion and Social Prompts"
description: "Companion and social prompt modules: companion life and mind, gossip, familiarity, followers and ambient lines."
resource: "Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_action_adjudicator.prompt"
tags: [prompts, companions, gossip, familiarity]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Companion and social prompt modules: companion life and mind, gossip, familiarity, followers and ambient lines. This concept documents 21 member source file(s): Prompt Modules (21).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_action_adjudicator.prompt` | reason and reason != "" | - |
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_ambient_action_director.prompt` | currentWeather.isRaining | A deed announce's topic opens "with <target>: " (AmbientActionScanner); drop it so the target is not named... |
| `Prompts/Ambient/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_ambient_banter.prompt` | whoUUID and whoUUID != 0 | Only what others could hear or see: thoughts, telepathy, monologue and diary events are private to one actor. |
| `Prompts/CompanionLife-Gossip/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0185_severactions_gossip.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | Local Gossip - What's been happening around town |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_follower_banter.prompt` | fUUID and fUUID != 0 | The companions' own events, so a busy town's chatter does not push theirs out; the player's lines included. |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_offscreen_life.prompt` | isSubject | storySubject: an NPC the player follows with no home; their own AI keeps their routine, so the day is writt... |
| `Prompts/CompanionLife/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0176_severactions_offscreen_life.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | What an NPC has been doing away from the player: a dismissed follower, a homed NPC who never followed, or a... |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_quest_awareness.prompt` | npcUUID and npcUUID != 0 | Identity and personality only: a "thoughts" profile would add inventories, gold, familiarity and the other... |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_relationship_assess.prompt` | npcUUID and npcUUID != 0 | Only events this companion took part in or was near: the unfiltered list is every NPC's chatter. |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_relationship_interfollower.prompt` | npcUUID and isNumber(npcUUID) and npcUUID != 0 | Dedup watermarks, sent from FollowerData by the dispatcher; a missing one reads 0 (everything counts as new). |
| `Prompts/CompanionMind/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0177_severactions_quest_awareness.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | Quests this companion saw at the player's side: quest_awareness's lines, "" without a record (records are m... |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_intimacy_assess.prompt` | npcUUID and npcUUID != 0 and not decnpc(npcUUID).isChild | ── Who they are ── |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_reputation_assess.prompt` | npcUUID and npcUUID != 0 | The dispatch's memories carry ids the reply may cite; without them, SkyrimNet's own pick, untagged. |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0045_severactions_familiarity.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | What this NPC knows of the player: the impression sever_reputation_assess writes from their own memories (s... |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0046_severactions_intimacy_consent.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | How open this NPC is to intimacy with the player: the LLM-set stance (sever_intimacy_stance), never derived... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0175_severactions_follower.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | A current companion's role, feelings, fighting style and routine; anyone else's SeverActions home and routine. |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0179_severactions_conversation_discipline.prompt` | render_mode == "stable" or (render_mode == "full" and not default(stable_spli... | Group-talk discipline for SeverActions companions, in NPC dialogue only (responseTarget type player, npc or... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0182_severactions_recruit_request.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC the player has just asked to become a companion through the hotkey, the quick wheel or the Actions p... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0183_severactions_recent_journey.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | A follower who just made a trip with the player, by the map, a carriage or a ferry. Only the party holds th... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0184_severactions_attendance.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | One NPC attending another in their work hours, from both sides, with the role the player gave it in their o... |
| `Prompts/Followers/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0184_severactions_tagalong.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC SeverActions walks behind the player (StartFollowing) or parks for them without a companion's place:... |

# Citations

All 21 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

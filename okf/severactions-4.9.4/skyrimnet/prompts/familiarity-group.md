---
type: Prompt-Set
title: "Familiarity & group-meeting prompts"
description: "Familiarity progression and group-meeting prompt modules (5 files)."
resource: "Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_intimacy_assess.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Familiarity progression and group-meeting prompt modules (5 files). This concept documents 5 member source file(s): Prompt Modules (5).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_intimacy_assess.prompt` | npcUUID and npcUUID != 0 and not decnpc(npcUUID).isChild | ── Who they are ── |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_reputation_assess.prompt` | npcUUID and npcUUID != 0 | The dispatch's memories carry ids the reply may cite; without them, SkyrimNet's own pick, untagged. |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0045_severactions_familiarity.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | What this NPC knows of the player: the impression sever_reputation_assess writes from their own memories (s... |
| `Prompts/Familiarity/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0046_severactions_intimacy_consent.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | How open this NPC is to intimacy with the player: the LLM-set stance (sever_intimacy_stance), never derived... |
| `Prompts/GroupMeeting/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0260_severactions_engaged_participants.prompt` | npc and npc.UUID | The speaker's traveling party, shown to a party member: player teammates (is_follower) and ENGAGED NPCs (Sk... |

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

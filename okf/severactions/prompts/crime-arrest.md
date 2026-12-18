---
type: Prompt module
title: "Crime and Arrest Prompts"
description: "Crime prompt modules: arrest, trespass, brawl, kidnap and combat truce system prompts plus NPC bio context."
resource: "Prompts/Arrest-Trespass/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0176_severactions_trespass.prompt"
tags: [prompts, arrest, crime, trespass]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Crime prompt modules: arrest, trespass, brawl, kidnap and combat truce system prompts plus NPC bio context. This concept documents 14 member source file(s): Prompt Modules (14).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Arrest-Trespass/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0176_severactions_trespass.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC who caught the player trespassing, while TrespassMonitor holds back the vanilla warn-and-follow for... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_parley_verdict.prompt` | charges and charges != "" | - |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0165_severactions_jailed.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An NPC held in an SA jail cell, read from the native jail roster (sever_jail_name); ships with the DLL that... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0274_severactions_parley.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A guard questioning one of the player's companions over a bounty (the parley, ParleyDriver.h): both sides,... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0275_severactions_bounty.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | Everyday law awareness: an NPC's own bounty, and for a hold authority (guard, jarl, housecarl, steward) the... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0276_severactions_persuasion_active.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The guard confronting the player over a bounty after the player chose to talk their way out (ArrestPlayer's... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0277_severactions_judgment_active.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The judgment hold (DispatchPhase 6, reached only by an arrest dispatch with a sender): for the sender, the... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0278_severactions_dispatch_active.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A cross-cell dispatch before judgment: DispatchPhase 1-2 travel and approach, 3-4 the home search, 5 the wa... |
| `Prompts/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0279_severactions_arrest_in_progress.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A same-cell arrest (ArrestState 1 approach, 2 cuffing, 3 march to jail, 4 the prisoner's plea), for its gua... |
| `Prompts/Brawl/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0161_severactions_brawl.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A fist-fight this actor is in, has been challenged to or just finished. sever_brawl_state builds the text (... |
| `Prompts/Combat-Truce/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0186_severactions_truce.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An outlaw holding their fire at the player (the Truce layer). sever_truce builds the posture text ("" for e... |
| `Prompts/Combat-Truce/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0187_severactions_camp.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | An outlaw's camp: who leads it, and what that means for how they talk. sever_camp is "" outside a known cam... |
| `Prompts/Combat-Truce/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0189_severactions_camp_challenge.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The one outlaw who stopped the player at their camp and is waiting on a verdict: camp_challenge_pending is... |
| `Prompts/Kidnap/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0178_severactions_kidnap.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | Either side of an active kidnap, restraint or lead (kidnap_context): the captive, the captor or whoever lea... |

# Citations

All 14 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

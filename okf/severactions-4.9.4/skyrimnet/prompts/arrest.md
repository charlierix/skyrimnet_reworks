---
type: Prompt-Set
title: "Arrest & justice prompts"
description: "Arrest and trespass prompt modules (9 files)."
resource: "Prompts/Arrest-Trespass/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0176_severactions_trespass.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Arrest and trespass prompt modules (9 files). This concept documents 9 member source file(s): Prompt Modules (9).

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

# Citations

All 9 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

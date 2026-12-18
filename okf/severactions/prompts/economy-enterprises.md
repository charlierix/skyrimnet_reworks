---
type: Prompt module
title: "Economy and Enterprises Prompts"
description: "Economy and enterprises prompt modules: location-only and anywhere economy layers plus the large enterprises prompt set."
resource: "Prompts/Economy-Anywhere/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0075_severactions_merchant.prompt"
tags: [prompts, economy, enterprises]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Economy and enterprises prompt modules: location-only and anywhere economy layers plus the large enterprises prompt set. This concept documents 27 member source file(s): Prompt Modules (27).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Economy-Anywhere/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0075_severactions_merchant.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A merchant's stock at their usual asking prices and how far they will bargain ("action" covers the buy/sell... |
| `Prompts/Economy-Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0150_debt_context.prompt` | _debt_info != "" | The speaker's open tabs and loans (debt_context: "" without debts). The settling rules render only where th... |
| `Prompts/Economy-LocationOnly/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0080_severactions_merchantloc.prompt` | render_mode == "transform" or render_mode == "full" or render_mode == "though... | Render-mode gate — "action" covers buy/sell/vendor drill-downs. |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_ancel_vaugier_C21.prompt` | - | Battlemage Ancel Vaugier is the frost-caster of the Imperial Fiscal Levy's Solitude patrol, walking its rou... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_decimus_curio_C27.prompt` | - | Battlemage Decimus Curio is the caster of the Imperial Fiscal Levy's Markarth patrol, a former Imperial Cit... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_herennia_nepos_C2B.prompt` | - | Battlemage Herennia Nepos is the caster of the Imperial Fiscal Levy's Morthal patrol and the detail's corre... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_junia_merula_C29.prompt` | - | Battlemage Junia Merula is the storm-caster of the Imperial Fiscal Levy's Falkreath patrol, the strongest r... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_nadir_sarran_C23.prompt` | - | Battlemage Nadir Sarran walks the Imperial Fiscal Levy's Solitude patrol with a physician's roll on his bel... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/battlemage_tullia_bassa_C25.prompt` | - | Battlemage Tullia Bassa is the other half of the Imperial Fiscal Levy's Whiterun patrol, and she was a Legi... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/decanus_aemilia_ruso_C26.prompt` | - | Decanus Aemilia Ruso is the shield of the Imperial Fiscal Levy's Markarth patrol, a stonemason's daughter o... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/decanus_aranwe_fidelis_C22.prompt` | - | Decanus Aranwe Fidelis is the one Altmer among the Imperial Fiscal Levy's twelve and a shield of its Solitu... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/decanus_numerius_silo_C2A.prompt` | - | Decanus Numerius Silo is the shield of the Imperial Fiscal Levy's Morthal patrol, a Legion sapper and a bri... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/decanus_postumus_varro_C24.prompt` | - | Decanus Postumus Varro is the shield of the Imperial Fiscal Levy's Whiterun patrol, a two-soldier round tha... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/decanus_torvald_falco_C28.prompt` | - | Decanus Torvald Falco is the shield of the Imperial Fiscal Levy's Falkreath patrol: a Nord born in Bruma an... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/general_cassius_vero_C09.prompt` | - | General Cassius Vero holds the Imperial Fiscal Levy, the Treasury's own military commission raised by writ... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/legate_drusilla_metella_C0B.prompt` | - | Legate Drusilla Metella is the Final Audit's fire-mage and the quietest of its three officers, a pale, burn... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/legate_livia_aquillia_C0A.prompt` | - | Legate Livia Aquillia is second to General Cassius Vero in the Imperial Fiscal Levy and the mind of its Fin... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/characters/optio_sabina_prisca_C20.prompt` | - | Optio Sabina Prisca is the senior non-commissioned officer of the Imperial Fiscal Levy detail posted to Sky... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/sever_retainer_worklife.prompt` | npcUUID and npcUUID != 0 | User-configured world setting / tone / content rating — same submodule the |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0168_severactions_retainer.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A retainer's standing with the player: current service, a steward's seat, how a former retainer left, a let... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0169_severactions_enterprises_summary.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The player's enterprises at a glance, on the player's own bio: the player's own lines and thoughts see it,... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0169_severactions_retainer_hearing.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A retainer's grievance or open request, and once the player has sent word to talk it out, the hearing that... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0171_severactions_npc_employment.prompt` | render_mode == "stable" or render_mode == "thoughts" or render_mode == "trans... | SeverActions Enterprises — the NPC labor market: this NPC's own job working for another NPC (npc_employer),... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0172_severactions_hold_taxes.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The jarl's hold tax: "you" in the jarl's own speaker modes, third person in the drill-down and as a listene... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0173_severactions_final_audit.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The Final Audit as the fifteen collectors know it: the state as facts only. Conduct comes from tax_audit_sc... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0174_severactions_final_audit_court.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | What a hold's guards, jarl and housecarls have been told about the Imperial Fiscal Levy while an audit runs... |
| `Prompts/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0188_severactions_war_band.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | The armed company at the player's back, shown to bystanders only: not to its own members (0187 gives them t... |

# Citations

All 27 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Prompt-Set
title: "Economy prompts"
description: "Economy prompt variants: core, anywhere, location-only (3 files)."
resource: "Prompts/Economy-Anywhere/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0075_severactions_merchant.prompt"
tags: [skyrimnet, prompt]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Economy prompt variants: core, anywhere, location-only (3 files). This concept documents 3 member source file(s): Prompt Modules (3).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `Prompts/Economy-Anywhere/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0075_severactions_merchant.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | A merchant's stock at their usual asking prices and how far they will bargain ("action" covers the buy/sell... |
| `Prompts/Economy-Core/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/system_head/0150_debt_context.prompt` | _debt_info != "" | The speaker's open tabs and loans (debt_context: "" without debts). The settling rules render only where th... |
| `Prompts/Economy-LocationOnly/SKSE/Plugins/SkyrimNet/external/severause.severactions/prompts/submodules/character_bio/0080_severactions_merchantloc.prompt` | render_mode == "transform" or render_mode == "full" or render_mode == "though... | Render-mode gate — "action" covers buy/sell/vendor drill-downs. |

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

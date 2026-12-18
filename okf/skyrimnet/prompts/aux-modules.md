---
type: Prompt modules
title: "Auxiliary submodule prompts"
description: "Auxiliary prompt modules: dev/mcm_test plus single-file submodules (guidelines, cache_split, dev)."
resource: "plugins/skyrimnet/base/prompts/dev/mcm_test.prompt"
tags: [prompts, misc]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Auxiliary prompt modules: dev/mcm_test plus single-file submodules (guidelines, cache_split, dev). This concept documents 3 member source file(s): Prompt Modules (3).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/dev/mcm_test.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/submodules/cache_split/npc_profile_dynamic.prompt` | - | The part of the NPC's profile that changes between calls (health, location, inventory, quests, memories). R... |
| `plugins/skyrimnet/base/prompts/submodules/guidelines/0500_roleplay_guidelines.prompt` | render_mode == "thoughts" or render_mode == "book" | A prompt laid out for caching keeps guidelines in its cached system message and says this at its end instead. |

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

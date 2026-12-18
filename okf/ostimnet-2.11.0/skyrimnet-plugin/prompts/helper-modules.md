---
type: Prompt
title: "Prompt Helper Modules"
description: "Reusable helpers: compact and verbose event contexts, body parts, furniture, recent events."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_event_compact.prompt"
tags: [prompts, helpers, context]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Reusable helpers: compact and verbose event contexts, body parts, furniture, recent events. This concept documents 5 member source file(s): Prompt Modules (5).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_event_compact.prompt` | tton_type == "sex_start" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_event_verbose.prompt` | tton_type == "sex_start" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_furniture_bit.prompt` | length(_furnNearby.actorIds) > 1 | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_recent_events.prompt` | exists("npc") and existsIn(npc, "UUID") | Use events context variable if set by C++, otherwise fetch via decorator |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/helpers/ostimnet_sex_body_parts.prompt` | _bpScene and _bpScene.activeBodyParts and length(_bpScene.activeBodyParts) > 0 | - |

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

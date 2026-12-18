---
type: Prompt components
title: "Shared prompt components & helpers"
description: "Reusable Jinja building blocks extended or included by entrypoints: components/ (incl. context components) and helpers/."
resource: "plugins/skyrimnet/base/prompts/components/agent_tools_base.prompt"
tags: [prompts, framework]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Reusable Jinja building blocks extended or included by entrypoints: components/ (incl. context components) and helpers/. This concept documents 18 member source file(s): Prompt Modules (18).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/components/agent_tools_base.prompt` | availableTools | - |
| `plugins/skyrimnet/base/prompts/components/character_bio_dialogue_target.prompt` | responseTarget | This prompt is used when the actor is the target in a dialogue. |
| `plugins/skyrimnet/base/prompts/components/character_bio_full.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/components/character_bio_interject_inline.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/components/character_bio_short_inline.prompt` | - | {% endblock %} |
| `plugins/skyrimnet/base/prompts/components/context/component_npc_state_summary.prompt` | npc.isFollowing | Get nearby NPCs once and store the result |
| `plugins/skyrimnet/base/prompts/components/context/component_recent_events.prompt` | length(scene.short_lived_events) > 0 | Get nearby NPCs once and store the result |
| `plugins/skyrimnet/base/prompts/components/context/scene_context.prompt` | sourceEntity | Get nearby NPCs once and store the result |
| `plugins/skyrimnet/base/prompts/components/context/scene_context_full.prompt` | get_short_lived_events_count() > 0 | The header is inside of the block |
| `plugins/skyrimnet/base/prompts/components/context/scene_context_target_selection.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/components/dialogue_action.prompt` | feature_enabled("quest_actions") | Body for the TriggerDialogueLine action |
| `plugins/skyrimnet/base/prompts/components/event_history.prompt` | not exists("events") or length(events) == 0 | Use events context variable if set by C++, otherwise fetch via decorator |
| `plugins/skyrimnet/base/prompts/components/event_history_compact.prompt` | not exists("events") or length(events) == 0 | Use events context variable if set by C++, otherwise fetch via decorator |
| `plugins/skyrimnet/base/prompts/components/event_history_verbose.prompt` | exists("npc") and existsIn(npc, "UUID") | Use events context variable if set by C++, otherwise fetch via decorator |
| `plugins/skyrimnet/base/prompts/components/memory_access.prompt` | memories | - |
| `plugins/skyrimnet/base/prompts/helpers/evaluate_mood.prompt` | - | - |
| `plugins/skyrimnet/base/prompts/helpers/generate_profile.prompt` | num_factions > 0 | - |
| `plugins/skyrimnet/base/prompts/helpers/generate_search_query.prompt` | - | - |

# Citations

All 18 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

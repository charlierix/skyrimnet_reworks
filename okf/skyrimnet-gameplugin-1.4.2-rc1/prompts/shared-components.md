---
type: Module
title: "Shared Prompt Components"
description: "Reusable prompt components: agent tool base, dialogue action component, character bio variants (full, short inline, dialogue target, interject inline), event history (plain, compact, verbose), memory access and scene-context components."
resource: "plugins/skyrimnet/base/prompts/components/agent_tools_base.prompt"
tags: [prompts, components]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Reusable prompt components: agent tool base, dialogue action component, character bio variants (full, short inline, dialogue target, interject inline), event history (plain, compact, verbose), memory access and scene-context components. This concept documents 15 member source file(s): Prompt Modules (15).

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

# Related

- [Prompt Entry Points](/prompts/entrypoints.md) — Included by: Prompt Entry Points

# Citations

All 15 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

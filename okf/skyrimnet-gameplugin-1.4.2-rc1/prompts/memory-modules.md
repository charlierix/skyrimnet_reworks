---
type: Module
title: "Memory Pipeline Prompts"
description: "Memory pipeline prompts: memory builder, generate memory, evaluate memory relevance, memory ranker and mood evaluator."
resource: "plugins/skyrimnet/base/prompts/memory/evaluate_memory_relevance.prompt"
tags: [prompts, memory]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Memory pipeline prompts: memory builder, generate memory, evaluate memory relevance, memory ranker and mood evaluator. This concept documents 5 member source file(s): Prompt Modules (5).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/memory/evaluate_memory_relevance.prompt` | event.targetActor != 0 | - |
| `plugins/skyrimnet/base/prompts/memory/generate_memory.prompt` | actor.is_main_actor | include the setting in memory generation |
| `plugins/skyrimnet/base/prompts/memory/memory_builder.prompt` | event.targetActor != 0 | - |
| `plugins/skyrimnet/base/prompts/memory/memory_ranker.prompt` | playerRelationship | - |
| `plugins/skyrimnet/base/prompts/memory/mood_evaluator.prompt` | event.targetActor != 0 | - |

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

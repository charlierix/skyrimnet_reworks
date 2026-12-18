---
type: Prompt modules
title: "Memory prompt modules"
description: "Modules formatting memory recall and memory write operations."
resource: "plugins/skyrimnet/base/prompts/memory/evaluate_memory_relevance.prompt"
tags: [prompts, memory]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Modules formatting memory recall and memory write operations. This concept documents 5 member source file(s): Prompt Modules (5).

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

All 5 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

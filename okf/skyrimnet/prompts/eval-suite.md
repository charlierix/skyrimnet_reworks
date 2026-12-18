---
type: Prompt modules
title: "Prompt evaluation suite"
description: "Evaluation prompts exercising character dialogue and behavior quality."
resource: "plugins/skyrimnet/base/prompts/eval/bench_flag_judge.prompt"
tags: [prompts, testing]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Evaluation prompts exercising character dialogue and behavior quality. This concept documents 10 member source file(s): Prompt Modules (10).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/eval/bench_flag_judge.prompt` | length(judge_examples) > 0 or length(judge_preferences) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/bench_pair_judge.prompt` | length(judge_examples) > 0 or length(judge_preferences) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/bench_rate_judge.prompt` | judge_task.kind == "text" | - |
| `plugins/skyrimnet/base/prompts/eval/bench_text_flag_judge.prompt` | length(judge_examples) > 0 or length(judge_preferences) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/bench_text_pair_judge.prompt` | length(judge_examples) > 0 or length(judge_preferences) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/judge_calibration.prompt` | length(judge_preferences) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/judge_preferences.prompt` | judge_task.kind == "text" | - |
| `plugins/skyrimnet/base/prompts/eval/judge_scene.prompt` | length(judge_scene.location) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/label_assist.prompt` | length(judge_messages) > 0 | - |
| `plugins/skyrimnet/base/prompts/eval/tag_list.prompt` | t == "flat" | - |

# Related

- [Test decorator modules](/prompts/test-decorators.md) — Evaluation prompts build on the decorator harness.

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

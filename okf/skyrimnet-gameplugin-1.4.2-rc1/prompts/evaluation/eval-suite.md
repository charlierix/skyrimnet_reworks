---
type: Module
title: "Evaluation Suite Prompts"
description: "Offline evaluation prompts: bench flag, text, rate and pair judges, judge calibration, judge preferences, scene judge, label assistant and tag list."
resource: "plugins/skyrimnet/base/prompts/eval/bench_flag_judge.prompt"
tags: [prompts, eval, judges]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Offline evaluation prompts: bench flag, text, rate and pair judges, judge calibration, judge preferences, scene judge, label assistant and tag list. This concept documents 10 member source file(s): Prompt Modules (10).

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

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

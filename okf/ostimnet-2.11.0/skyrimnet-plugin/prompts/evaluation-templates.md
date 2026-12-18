---
type: Prompt
title: "Runtime Evaluation Prompts"
description: "Runtime evaluation prompts including pre-start, external thread, nonsexual scene, scene delta, encounter summary, scene query and location scan."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_external_sexual_thread.prompt"
tags: [prompts, evaluation]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Runtime evaluation prompts including pre-start, external thread, nonsexual scene, scene delta, encounter summary, scene query and location scan. This concept documents 10 member source file(s): Prompt Modules (10).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_external_sexual_thread.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_invite_to_sex.prompt` | reason != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_join_ongoing_sex.prompt` | reason != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_nonsexual_scene.prompt` | _isDance | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_prestart_sexual.prompt` | reason != "" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_evaluate_pullout_decision.prompt` | - | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_generate_scene_query.prompt` | mode == "care" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_scan_location.prompt` | playerSelectionChance != "never" | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_scene_delta.prompt` | isDance | - |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/ostimnet_evaluations/ostimnet_summarize_encounter.prompt` | isDance | - |

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

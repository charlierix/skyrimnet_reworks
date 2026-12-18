---
type: Reference
title: "LLM Evaluations"
description: "How LLM evaluations drive start, join, invite and pullout decisions."
resource: "docs/Evaluations.md"
tags: [llm, evaluations, decisions]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

How LLM evaluations drive start, join, invite and pullout decisions. This concept documents 1 member source file(s): Documents (1).

# Member Files

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `docs/Evaluations.md` | 6.7KB | 72 | 14 |

# Document Contents

### `docs/Evaluations.md`

- # LLM Evaluations
- ## 1. Action Parameter Evaluations
- ### `intent` Parameter
- ### `targetActors` Parameter
- ### `speed` Parameter
- ## 2. Custom Game Master Evaluations
- ### Pre-Start Sexual Evaluation (`ostimnet_evaluate_prestart_sexual`)
- ### External Sexual Thread Evaluation (`ostimnet_evaluate_external_sexual_thread`)
- ### Pullout Decision Evaluation (`ostimnet_evaluate_pullout_decision`)
- ### Location Scan Evaluation (`ostimnet_scan_location`)
- ### Semantic RAG Scene Selection & Reranking (`ostimnet_generate_scene_query` + `ostimnet_rerank_scene_candidates`)
- ### Invite to Sex Evaluation (`ostimnet_evaluate_invite_to_sex`)
- ### Join Ongoing Sex Evaluation (`ostimnet_evaluate_join_ongoing_sex`)
- ### Non-Sexual Scene Evaluation (`ostimnet_evaluate_nonsexual_scene`)
- Versions documented: 2 — 1. Action Parameter Evaluations; 2. Custom Game Master Evaluations

# Related

- [/skse-plugin/services/decisions.md](/skse-plugin/services/decisions.md) — C++ pipeline running these evaluations

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

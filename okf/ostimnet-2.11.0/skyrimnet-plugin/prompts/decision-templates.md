---
type: Prompt
title: "Decision Prompt Templates"
description: "Decision templates for external threads, invite, join, nonsexual scene, pre-start, pullout, rerank, location scan and transition speaker."
resource: "SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_external_sexual_thread.prompt"
tags: [prompts, decisions, jinja]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Decision templates for external threads, invite, join, nonsexual scene, pre-start, pullout, rerank, location scan and transition speaker. This concept documents 9 member source file(s): Prompt Modules (9).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_external_sexual_thread.prompt` | step == 1 | Decision template: 2-step evaluation for an external sexual OStim thread. Step 1 (step == 1): Determine the... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_invite_to_sex.prompt` | actor == player.UUID | Decision template: 1-step evaluation for InviteToYourSex. Evaluates whether non-inviter current participant... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_join_ongoing_sex.prompt` | actor == player.UUID | Decision template: 1-step evaluation for JoinOngoingSex. Evaluates whether current participants accept the... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_nonsexual_scene.prompt` | step == 1 | Decision template: 2-step evaluation for a non-sexual interaction (StartCareScene or StartDance). Step 1 id... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_prestart_sexual.prompt` | step == 1 | Decision template: 2-step evaluation before starting a new sexual encounter (StartNewSex). Step 1 identifie... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_evaluate_pullout_decision.prompt` | sceneDescription != "" | Decision template: determines whether the male partner pulls out before climax or finishes inside during va... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_rerank_scene_candidates.prompt` | reasoning != "" | Decision template: Stage 2 semantic reranker for OStim RAG scene selection. Receives the Top-K structurally... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_scan_location.prompt` | step == 1 | Decision template: multi-step location scan for NPC-driven intimate encounters. Step 1: Select an initiatin... |
| `SKSE/Plugins/SkyrimNet/external/tetherball88.ostimnet/prompts/decisions/ostimnet_select_transition_speaker.prompt` | secondaryActorNames != "" | Decision template: selects which non-player participant vocalizes in response to a mid-scene transition. |

# Citations

All 9 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

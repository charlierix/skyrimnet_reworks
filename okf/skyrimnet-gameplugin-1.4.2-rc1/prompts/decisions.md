---
type: Module
title: "Decision Prompts"
description: "Decision prompts: evaluate mood, dialogue and scene speaker selection, player dialogue target selection, narration continuation selector and memory recall gate."
resource: "plugins/skyrimnet/base/prompts/decisions/continue_narration_selector.prompt"
tags: [prompts, decisions, gates]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Decision prompts: evaluate mood, dialogue and scene speaker selection, player dialogue target selection, narration continuation selector and memory recall gate. This concept documents 6 member source file(s): Prompt Modules (6).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/decisions/continue_narration_selector.prompt` | crosshairTarget and crosshairTarget.UUID | Decision template: who carries the scene on when the player presses Continue Narration, as one choice over... |
| `plugins/skyrimnet/base/prompts/decisions/dialogue_speaker_selector.prompt` | existsIn(ss, "strictness") | Decision template: who speaks next and to whom, as one choice over the legal (speaker, target) pairs the ga... |
| `plugins/skyrimnet/base/prompts/decisions/evaluate_mood.prompt` | exists("speaker_last_line") and speaker_last_line != "" | Decision template: the speaker's mood as one choice over the mood list. Rendered into a decisions request (... |
| `plugins/skyrimnet/base/prompts/decisions/memory_recall_gate.prompt` | recent_conversation != "" | Decision template: which of an NPC's memories, if any, the player's line asks about, so that recall returns... |
| `plugins/skyrimnet/base/prompts/decisions/player_dialogue_target_selector.prompt` | crosshairTarget and crosshairTarget.UUID | Decision template: who the player is addressing, as one choice over the legal (speaker, target) pairs the g... |
| `plugins/skyrimnet/base/prompts/decisions/scene_speaker_selector.prompt` | existsIn(lastSpeaker, "name") and existsIn(lastDialogueTarget, "name") | Decision template: in continuous mode, who speaks next and to whom, as one choice over the legal (speaker,... |

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

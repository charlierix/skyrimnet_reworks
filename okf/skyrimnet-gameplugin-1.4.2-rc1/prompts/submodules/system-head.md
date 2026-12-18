---
type: Module
title: "System Head Modules"
description: "System-head prompt modules (8) assembling the shared instruction skeleton for prompts."
resource: "plugins/skyrimnet/base/prompts/submodules/system_head/0010_instructions.prompt"
tags: [prompts, submodules, system]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

System-head prompt modules (8) assembling the shared instruction skeleton for prompts. This concept documents 8 member source file(s): Prompt Modules (8).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/submodules/system_head/0010_instructions.prompt` | not default(task_at_end, false) and not (default(stable_split, false) and (re... | Under stable_split the thoughts and book tasks are left out. The full and transform tasks stay: the transfo... |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0010_setting.prompt` | - | This file controls the "Setting". You should describe how your particular world of Skyrim plays, and any ot... |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0020_format_rules.prompt` | not default(stable_split, false) | - |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0100_actor_bios.prompt` | responseTarget and responseTarget.UUID != 0 | end render mode check |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0150_telepathy_awareness.prompt` | exists("npc") and existsIn(npc, "UUID") and has_perk(npc.UUID, "SkyrimNet_Tel... | - |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0200_scene_context.prompt` | responseTarget | - |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0250_omnisight.prompt` | has_current_scene_description() and is_scene_newer_than_location() | - |
| `plugins/skyrimnet/base/prompts/submodules/system_head/0400_speech_style_bio.prompt` | render_mode == "full" or render_mode == "transform" | This is the LAST block of the system prompt, so whatever voice it describes is the model's freshest instruc... |

# Related

- [Prompt Entry Points](/prompts/entrypoints.md) — Assembled by: Prompt Entry Points

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

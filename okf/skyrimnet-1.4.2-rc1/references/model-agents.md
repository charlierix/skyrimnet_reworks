---
type: Reference
title: "Model Agents and Usage"
description: "The specialized LLM roles SkyrimNet assigns — dialogue, GameMaster, memory generation, character profiles, action evaluation, mood, speaking-turn selection and memory search — and where each is configured."
resource: "docs/Agents.md"
tags: [reference, agents, llm, models, configuration]
timestamp: 2026-12-17T23:40:00Z
---

# Overview

SkyrimNet leverages different models to perform different functions such as NPC roleplaying, memory generation and retrieval, and meta evaluation. All of these models work together to bring Skyrim to life seamlessly. Models and their parameters can be viewed and changed under **Advanced Configuration > OpenRouter** in the UI.

This concept documents 1 member source file.

# Member Files

| File | Role |
|---|---|
| `docs/Agents.md` | Per-agent usage reference for the model roles SkyrimNet runs |

# Agent Roles

## Default Model

- **Text Generation** — takes the character and scene context of the NPC that is speaking and generates dialogue.
- **Game Master** — analyzes the current scene, characters, events and actions to initiate a dynamic, natural interaction between NPCs and/or the player character.
- **Memory Generation** — memories are generated from recent dialogue and events, evaluated for importance, given a score and ranked against the character's other memories; they are explorable under the Memories section of the UI.

## Character Profile Generation

- **Profile Generation** — creates a profile automatically for NPCs that do not have a pre-built profile (e.g. non-vanilla NPCs not already included).
- **Dynamic Profile Updates** — profiles are periodically updated using recent events and important memories; the sections it updates are configurable under **Advanced Configuration > DynamicBio**.

## Action_Evaluation

- **Action Usage** — evaluating the context of the current dialogue, this model determines the appropriate action to use (e.g. Follow player, Wait, `Slap_target`).

## Meta

- **Mood Evaluation** — analyzes the NPC's mood to determine the emotional state from dialogue and recent interactions (dialogue context, speaker information, recent events) and picks the most appropriate mood for voice modulation and facial expressions.
- **Speaking Turn Evaluation** — determines which single Skyrim NPC should speak next, if anyone; decided dynamically by evaluating social interactions, relationships, personalities and current events. NPCs with a clear and compelling reason to react, comment or interject do so by this model's determination; if nobody has a strong reason to speak, the dialogue chain ends.
- **Memory Search** — based on recent events and current context, generates a search query optimized for semantic similarity and keyword matching; the retrieved memories are then used for the context of the default model.

# Cross-links

- Where these agents sit in the overall feature map: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).
- The memory surface the memory agents read and write: [memory, diary & data query API](/api/data-queries.md).
- The YAML-native equivalent of the native C++ registration path: [action creation](/workflows/actions.md).

# Citations

[1] `docs/Agents.md` — default model roles (text generation, Game Master, memory generation), character profile generation (static and dynamic), Action_Evaluation, and meta roles (mood, speaking turn, memory search) plus their UI configuration locations.

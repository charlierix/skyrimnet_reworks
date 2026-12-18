---
type: Overview
title: "SkyrimNet 1.4.2-rc1 Developer Kit"
description: "Entry concept for the SkyrimNet 1.4.2-rc1 developer kit: what ships in it, the feature map of SkyrimNet itself, and the licensing scope of the bundled API headers."
tags: [skyrimnet, developer-kit, overview, licensing]
timestamp: 2026-12-17T23:06:00Z
---

# Overview

The SkyrimNet developer kit 1.4.2-rc1 is a self-contained pack for mod authors and developers integrating with SkyrimNet. Nothing in it belongs in a Skyrim install or inside a mod: it is documentation and build tooling. The kit is designed to be unpacked and worked from its own directory — the tools, docs and agent command all find each other by relative path from the kit root.

This concept documents 3 member source file(s) and summarizes the kit layout the README describes.

# Member Files

| File | Role |
|---|---|
| `README.txt` | Kit orientation: folder map and the two shipped tools |
| `docs/FEATURES.md` | Full feature tour of SkyrimNet itself |
| `CppAPI/LICENSE` | MIT license covering the plugin API headers |

# Kit Contents

| Folder | Contents |
|---|---|
| `tools/` | Headless command-line tools: no game, no SkyrimNet install, nothing to configure; run with no arguments for usage |
| `docs/` | Modding documentation: prompts, triggers, actions, mod integration, Beta 25 migration guide |
| `.claude/` | Agent command: start Claude Code here and run `/migrate-beta25` for a guided Beta 24 to Beta 25 migration |
| `CppAPI/` | MIT-licensed headers for calling SkyrimNet from another SKSE plugin |

The bundled executables `content-convert.exe` and `content-validate.exe` are covered in [content-tools](/content-tools.md).

# Feature Map (from docs/FEATURES.md)

SkyrimNet is a native Windows DLL that loads inside Skyrim as a single SKSE plugin — no separate program, virtual machine or server window. Its documented feature areas:

- **Conversation** — context-aware NPC dialogue with streaming TTS, hand-written bios, continuous scene mode, realistic perception, an optional GameMaster director, virtual NPCs and `@Name` direct targeting.
- **Language models** — per-job model assignment (dialogue, action selection, vision); Fateless, OpenRouter presets, any OpenAI-compatible service, or local engines (LM Studio, Ollama, KoboldCpp, llama.cpp).
- **Memory** — per-NCP private stores with vector recall, importance/decay, NPC diaries, World Knowledge with condition scoping, Knowledge Packs (`.sknpack`) and NPC Groups.
- **Speech** — PocketTTS (default, in-process), XTTS, Zonos, Chatterbox, Higgs, OpenAI-compatible, ElevenLabs, Inworld and Fateless engines; live voice cloning, Voice Effects recipes, local Whisper speech-to-text.
- **Vanilla dialogue** — voicing the player's menu picks, Dialogue Actions, AI-assisted dialogue choice.
- **In-game chat overlay** — Prisma/Magelight UI panel with history, `@` targeting, whisper `^` and group `&` modifiers, slash commands, message edit/delete.
- **Vision (OmniSight)** — screenshots of actors/items/locations/furniture described by a vision model and fed into prompts.
- **Triggers** — YAML files that react to events, firing thoughts, dialogue, narration, persistent events, diary/bio generation, virtual-NPC toggles or voice effects.
- **Bard songs** — AI-composed, AI-performed songs via Suno or Fateless, cached per save; `/compose` and `/playsong`.
- **NPC thoughts and telepathy** — unvoiced internal thoughts plus an optional telepathy perk mechanic.
- **NPC actions** — a library extended by YAML actions, Papyrus-registered actions or native C++ actions, with nested categories.
- **Content Library** — plugins (prompts, bios, triggers, actions, knowledge) from the hub, with local-edit layers.
- **Web dashboard** (`localhost:8080`) — characters, memories, world knowledge, triggers, voice, OmniSight, prompts, actions, diary, agents, content library, settings, game data explorer, logs.
- **Cloud GPU (VastAI)** — managed rental for heavy voice models.
- **Modder API** — Papyrus API (`SkyrimNetApi`) and public C++ DLL API; see [core, action & event registration](/api/core-registration.md).
- **MCP server** (port 8889) — Model Context Protocol tools for external AI assistants.

# Integration Paths

Mods integrate with SkyrimNet by registering actions, decorators and event hooks, creating memories and world knowledge (with embeddings), marking actors busy, sending directed dialogue or narration, and subscribing to lifecycle ModEvents. The native C++ entry point resolves function pointers once at startup via `FindFunctions`; see [core, action & event registration](/api/core-registration.md).

# Licensing

`CppAPI/LICENSE` is an MIT License, copyright (c) 2025-2026 Fateless.Ai. It covers exactly the plugin API headers `PublicAPI.h`, `PublicAPIMemoryQuery.h` and `PublicAPIDiaryQuery.h`: they may be included in any mod, open or closed source. SkyrimNet itself is licensed separately and is not open source.

# Citations

- Source kit README: `README.txt` (kit layout, tool purposes)
- Feature tour: `docs/FEATURES.md`
- License text: `CppAPI/LICENSE`

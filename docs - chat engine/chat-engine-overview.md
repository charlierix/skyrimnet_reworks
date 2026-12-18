# Chat engine — overview

**Status:** high-level draft 1 · design doc, nothing implemented yet.
**Sibling:** [README.md](README.md) (the intent of this folder).

This doc maps the pieces of the chat / memory / bios machinery **as SkyrimNet and SeverActions implement them today**, states what NightCityNet is (and is not), and lists what would carry into a standalone chat engine. Claims are grounded in the okf knowledge bundles — paths in [Sources](#8-sources); anything not grounded there is marked *(design choice)*.

---

## 1. The lineage at a glance

| Project | What it is | What we take from it |
|---|---|---|
| **SkyrimNet** (beta 29.1) | One native SKSE DLL inside Skyrim running the entire NPC conversation loop: input capture, context assembly, multi-model routing, streaming TTS, memory, bios, YAML triggers, vision, dashboard | the architecture: bios + gated prompt modules + vector memory + streaming speech + model routing |
| **SeverActions** (4.7.0) | Action + prompt pack on SkyrimNet (~120 actions, 79 prompt templates, Magelight UI menu) | the action pattern: data-declared actions, eligibility, category drill-down, a commitment rule, background "life" AI calls |
| **NightCityNet** (0.2.2) | LLM-driven NPC brain for Cyberpunk 2077 by another author | proof the engine can live outside Skyrim (§1.1); a lighter memory stack pattern (§4) |

### 1.1 NightCityNet: related?

**Related — the guess was right.** NightCityNet does not reimplement the chat pipeline; it ships **SkyrimNet's engine binary unmodified**: `stt/FatelessAiEngine.dll`, pinned in its third-party notices to *SkyrimNet dev @ b44a74cff*, with the role "whisper, Silero VAD and microphone capture for local speech-to-text, **the LLM calls**, Pocket TTS". So its STT → processing → TTS pipeline **is SkyrimNet's engine**, embedded in a Cyberpunk host:

```mermaid
flowchart TD
    subgraph host["Cyberpunk 2077 host"]
        lua["CET Lua bridge: TalkType, TalkMic, debug window"] --> brain
        reds["redscript UI: phone, calls, input box (Codeware)"] --> brain
        bone["Boneware: lipsync, expressions"] --> brain
    end
    brain["NightCityNet.dll — the brain<br/>inja prompt templates, cpp-httplib, nlohmann/json, RedFS"]:::ncn
    brain --> mem["memory: SQLite per NPC<br/>+ all-MiniLM-L6-v2 embeddings (ONNX in-process)<br/>+ LadybugDB / Kuzu embedded graph fact store"]
    brain --> eng["FatelessAiEngine.dll = SkyrimNet's engine<br/>whisper, Silero VAD, mic capture, LLM calls, Pocket TTS"]:::sky
    brain --> voices["voice services: Inworld / ElevenLabs or None<br/>per-character clones from the game's own lines (permission-gated)"]
    brain --> panel["control panel 127.0.0.1:8477<br/>config.defaults.json + config.user.json layering"]
    class ncn ncn
    class eng sky
    classDef ncn fill:#7c3aed,color:#fff
    classDef sky fill:#2563eb,color:#fff
```

Two takeaways:

1. **The engine / game split is proven.** NightCityNet is exactly "SkyrimNet's engine lifted out of Skyrim and hosted by another game" — done by binary reuse, with a new C++ brain written around it.
2. **What we do differently.** NightCityNet treats the engine as a black box. Here the thing worth deriving is the *pattern* — prompt-module shapes, render gates, memory fields, action declarations — re-hosted as our own engine, not the binaries.

> **Unrelated:** NightCityNet's `cyberpunk_docs` (holo studios, follower elevator) are framework-independent CP2077 modding guides — irrelevant to the chat engine design.

---

## 2. The turn loop

```mermaid
flowchart TD
    subgraph inputss["Input"]
        mic["mic (hold-to-talk)"] --> vad["VAD (Silero)"]
        vad --> stt["STT (whisper, local or cloud)"]
        txt["typed (chat overlay: @target, ^ whisper, & group)"]
        stt --> bus["input text"]
        txt --> bus
    end
    bus --> orch["chat orchestrator (the loop owner)"]
    orch -. "while the user still speaks" .-> warm["action eligibility pre-warm (cheap model)"]
    orch --> ctx["context assembly (bios + modules + state + memory)"]
    ctx --> route["model router (role to provider)"]
    route --> llm["dialogue model (the smart one)"]
    llm -- "stream" --> send["streaming feeder"]
    send -- "first sentence" --> tts["TTS engine (live cloning or preset)"]
    tts --> fx["voice effect chain (per character)"]
    fx --> out["audio out + overlay text"]
    send -- "each further sentence" --> tts
    llm -- "the line committed an action?" --> drill["action drill-down (cheap model: category, then action)"]
    drill --> consent["consent gate: line-agreement rule or confirm card"]
    consent --> eff["effector: game system in SkyrimNet, tool calls standalone"]
    orch -- "after the turn" --> mem["memory write pipeline"]
    orch -- "background loops" --> life["relationship reads, banter, off-screen life (cheap model)"]
```

Observations worth keeping:

- **Streaming is the spine.** Tokens flow straight into TTS; the first sentence speaks while the rest generates. Action eligibility is pre-warmed *during* transcription so the turn never waits on that prompt.
- **Multi-job model routing.** One smart model for dialogue; fast/cheap models for action picking, speaker selection and background calls; a vision model for OmniSight. Providers are mixable per job (Fateless, OpenRouter, any OpenAI-compatible, local).
- **Perception gate.** NPCs only hear what plausibly reaches them: audience radius, whisper shrinks it, `@target` addresses someone directly. A standalone engine keeps this as an input-scope concept — who shares the room or channel *(design choice)*.

---

## 3. Context assembly — how a prompt is built

SkyrimNet never renders one big prompt. It renders a different one per **render mode** (`full` dialogue, `thoughts`, `action` drill-down, `stable`, `transform`). Every **prompt module** is a small numbered template (`0012_…`, `0040_…`, `0750_…`; the number sorts it) with a **render gate** — a condition on live state deciding whether it renders *at all* (`render_mode == "action"`, `first_person`, `event.targetActor != 0` …). Packs can override a base module at the same path — SeverActions' `0750_embedded_actions.prompt` replaces SkyrimNet's base action rubric. Modules read live state through **decorators**: 100+ Inja template functions (location, inventory, gold, combat, factions, quests, time, memory …).

```mermaid
flowchart TD
    call["prompt build for render mode"] --> head
    subgraph layers["modules, in numbered order"]
        head["system head + roleplay guidelines"] --> bio
        bio["character bio, first person (name_id.prompt) or generated on the fly"] --> blocks
        blocks["bio blocks: assigned trait blocks + faction rules"] --> wk
        wk["world knowledge: condition passes? always-in, else by relevance"] --> memr
        memr["memory recall: vector match, then ranker"] --> state
        state["live state decorators: place, gear, gold, time, needs, relationships"] --> hist
        hist["recent dialogue and events"]
    end
    hist --> fin["final instructions + action rubric (embedded actions)"]
    fin --> prompt["rendered prompt"]
```

| Piece | What it is | Standalone equivalent *(design choice)* |
|---|---|---|
| Render modes | one prompt shape per job (dialogue / action / thoughts / …) | same: a "profile" parameter per call |
| Prompt modules | ordered, gated, overridable, pack-shippable templates | same, minus the Inja/game specifics |
| Render gates | per-module conditions over live state | gate expressions over a context snapshot |
| Decorators | 100+ template functions reading game state | state providers: persona, session, world facts, relationship values |
| Layering | Content Library packs, local edits on top | same pack model with precedence |

---

## 4. Memory

Per-character private store; memories are written from that character's **first-person POV** and recalled **by meaning** (vector match from a local embedder), not keywords. The prompt pipeline is five modules: `evaluate_memory_relevance` → `generate_memory` → `memory_builder` → `memory_ranker` → `mood_evaluator`.

```mermaid
flowchart TD
    subgraph wp["write path (after a turn)"]
        evt["event: turn, action, trigger, diary time"] --> rel["evaluate relevance: worth remembering? whose POV?"]
        rel -- "relevant" --> gen["generate memory (first person)"]
        rel -- "not relevant" --> drop["dropped"]
        gen --> build["memory builder"]
        build --> store["private per-character store"]
        evt --> mood["mood evaluator"]
        diary["diary entries: periodic self-summaries"] --> store
    end
    subgraph rp["read path (context assembly)"]
        q["current situation"] --> vec["vector match (by meaning)"]
        vec --> rank["ranker: importance, relationship, decay"]
        rank --> sel["selected memories into context"]
    end
    store --> vec
    dec["decay: fade over time unless important"] -.-> store
    wkn["world knowledge store: conditional facts, knowledge packs"] -. "condition passes, or by relevance" .-> sel
```

- **Importance & decay.** A memory of being attacked outweighs a pleasantry; memories fade at a rate driven by how important they were.
- **Diaries.** NPCs write periodic summaries of their day; each entry becomes searchable memory.
- **World Knowledge.** Facts bigger than one character ("a dragon attacked Helgen"), scoped by template-expression conditions like `contains(get_location(actorUUID), "Whiterun")` or `get_quest_stage("MQ104") >= 13`; bundled into exportable **Knowledge Packs**. **NPC Groups** scope them (and triggers and chat group mode).
- **NightCityNet's lighter stack** is an existence proof for another engine: SQLite per NPC + MiniLM embeddings + **LadybugDB (Kùzu) embedded graph fact store** — episodic text *plus* a graph of facts and relationships. Worth borrowing at least as a design slot *(design choice)*.

---

## 5. Bios

- **Hand-written first-person bios** per named character, shipped as `name_id.prompt` files (~1,500 across a–z, DLC and CC included); popular mods get bio packs in the Content Library.
- **Fallback generation:** no shipped bio → one generated from game data; the dashboard edits and regenerates with a diff preview.
- **Dynamic bios:** triggers can generate or replace bios on events.
- **Bio Blocks (SeverActions):** reusable trait blocks (a quirk, a backstory beat, a way of speech) in a JSON library (180 default blocks); assigned to characters or whole factions; injected into bios by module `0040`; other mods add read-only blocks via an API; import/export JSON.
- **Tooling:** `partition_bios.py` + `overrides.csv` split the corpus into shareable packs.

For a standalone engine the shape is clean: identity = **base bio + assigned blocks + faction/membership rules**, all plain text with an assignment layer on top.

---

## 6. Actions — the SeverActions way

- **Declared as data.** YAML actions say what the AI may do, with what parameters, and when they are eligible; in SkyrimNet the effector behind one is a Papyrus quest script (or native code). Standalone: the effector is a **tool call** into a registered adapter *(design choice)*.
- **Two-step selection.** The model first picks a broad category, then the specific action — the second prompt is smaller and cheaper. Eligibility is cached and pre-warmed during the user's turn.
- **The commitment rule.** An NPC acts only on what it agreed to or decided **in the line it just spoke**; plans for later stay talk. The rubric lives in action-header prompts rendered only in the `action` mode; the drill-down sees no dialogue history.
- **Background AI ("life loops").** Relationship assessments (rapport / trust / loyalty / mood) every 4–10 game hours over what passed between the characters; companion and ambient banter; off-screen life; letters; retainer stories. All separately switchable, routed to cheaper models via LLM Overrides; "no change" is a normal result and values never drift by themselves. A standalone engine keeps this as a background scheduler with cooldowns *(design choice)*.
- **Consent-adjacent UX.** Consequential acts get surfaced: SkyrimNet's settings gate which actions exist and who may use them; NightCityNet shows a yes/no card for money (timeout, and the NPC *remembers whether you paid*).

---

## 7. Speech

- **STT:** local Whisper (`tiny` → `large-v3-turbo`; CPU / CUDA / Vulkan / OpenCL) behind a **Silero VAD** gate; hold-to-talk; cloud STT optional. NightCityNet ships exactly this stack via the engine DLL (plus its own whisper.cpp copy and FFmpeg decode for cloning sources).
- **TTS ladder:** local CPU (Piper, Kokoro) → local cloning (PocketTTS) → self-hosted servers (XTTS, Zonos, Chatterbox, Higgs) → cloud (ElevenLabs, Inworld, Fateless, OpenAI-compatible). Live cloning or preset voices, per character.
- **Voice identity:** per-character voice profile + **voice effects** — YAML recipes of pitch / formant / reverb / distortion / echo / EQ (werewolf, draugr, ghost, narration overlays).
- Hard principle to keep: **the first sentence speaks while the model still writes**; the host thread never waits on network or TTS.

---

## 8. What carries over, what changes

| SkyrimNet / SeverActions piece | Standalone equivalent *(design choice)* |
|---|---|
| SKSE DLL host | an ordinary process / service, no game dependencies |
| Game-state decorators (Papyrus / ESP reads) | pluggable state providers (persona, session, world facts) |
| Render gates + prompt modules + packs | same shapes: ordered templates, gate expressions, precedence layers |
| Actions calling Papyrus quest scripts | tool calls into registered adapters |
| Commitment rule + eligibility + cooldowns | keep as-is; it is game-independent discipline |
| co-save persistence (~50 versioned records) | SQLite / files per character |
| Prisma/Magelight chat overlay | web UI (+ optional lightweight client) |
| TTS into game audio | TTS into local audio out or a stream to the client |
| Vanilla dialogue, bard songs, telepathy perks | dropped (game-specific) |
| OmniSight vision, GameMaster director | optional later services behind feature flags |
| VastAI cloud GPU provisioning | dropped; keep the "choose TTS endpoint" concept only |

---

## 9. Open questions

1. **Process shape** — one service, or an NCN-style split (engine process + thin brain)?
2. **Memory store** — pure vector store, or episodic + graph (SQLite + Kùzu-style) from day one?
3. **Voice stack day-1** — which rungs of the ladder; what is the cloning-permission policy?
4. **Pack format** — mirror SkyrimNet's `.prompt` / YAML shapes for content reuse, or define our own with converters?
5. **Action vocabulary v0** — adapters for what effects first? Likely chat-native operations only, effectors growing over time.

---

## 10. Sources

| Claim area | Path |
|---|---|
| SkyrimNet capabilities, memory, speech, prompts, actions, dashboard | `okf/skyrimnet/overview.md`, `okf/skyrimnet/prompts/memory-modules.md`, `okf/skyrimnet/prompts/characters/index.md`, `okf/skyrimnet/bios-tooling/partitioning.md`, `okf/skyrimnet/runtime/chat-overlay.md`, `okf/skyrimnet/papyrus/voice-input.md` |
| SeverActions actions, prompts, bio blocks, background AI | `okf/severactions/docs/readme.md`, `okf/severactions/prompts/core.md`, `okf/severactions/references/bio-blocks.md` |
| NightCityNet engine reuse, memory stack, setup, voices | `nightcitynet/nexus release/NightCityNet/README.txt`, `nightcitynet/nexus release/licenses/THIRD_PARTY_NOTICES.md`, `nightcitynet/nexus release/licenses/FatelessAiEngine-LICENSE.txt` |
| NightCityNet docs unrelatedness | `nightcitynet/cyberpunk_docs/README.md` |
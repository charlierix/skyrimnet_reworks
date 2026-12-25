# Workflow overview — worker & thinker loops

Design doc. No code exists yet. Convention: ✅ verified in a cited local source, ⚠️ must be confirmed in-game / via MCP (`open-questions.md` tracks those).

---

## 0. What exists today (the current call graph)

The two big per-NPC model calls, both gated on "this NPC is in the spotlight":

| Call | Triggered by | What it produces |
|---|---|---|
| **dialogue_response** ✅ `plugins/skyrimnet/base/prompts/dialogue_response.prompt` | target selector picked this NPC for the player's line (✅ `prompts/decisions/player_dialogue_target_selector.prompt`), or the speaker selector in continuous mode | speech (voiced), plus **embedded actions** the reply invokes (✅ the `0750_embedded_actions` submodule in the prompt spine) |
| **npc_thoughts** ✅ `prompts/npc_thoughts.prompt` | reaction events, combat, `GenerateNPCThought` nudges (✅ `SkyrimNetApi.psc` line 384) | a private, unvoiced thought — "logged only to your own memory" (✅ prompt text), so it resurfaces later through recall |

```mermaid
flowchart LR
    P["player line"] --> TSEL["target selector\n(decision prompt, 1 NPC)"]
    TSEL --> DR["dialogue_response call\n(speech + embedded actions)"]
    DR --> OUT["voiced reply + actions"]
    EVE["reaction / combat events"] --> NT["npc_thoughts call\n(private, memory-logged)"]
    GNT["GenerateNPCThought nudge"] --> NT
    CM["continuous mode"] --> SSEL["scene speaker selector\n(opportunistic pinball)"]
    SSEL --> DR
```

**The gap everything else lives with:** only the addressed NPC makes a real decision. If Jenassa was not picked by the target selector, she never gets a call — no reaction, no memory, no action. In continuous mode the speaker selector *may* pick her up in later pinball, but that is speech-shaped and not guaranteed. Stated intents ("I'll meet you at the inn") have no owner that checks they actually happened.

---

## 1. Worker / action ensurer

A cheap, mostly-code loop on an in-game-hour cadence (same clock style as AgencyEngine ✅ `settings/AgencyEngine.yaml`). It never speaks.

1. **Tick** — maintenance quest fires (Papyrus `WaitGameTime`, DLL ticker later).
2. **Hear** — a cheap-model **gap-check call**, rendered by SkyrimNet with game context, reviews the recent event tail vs. the ledger. ⚠️ What context a custom prompt can see is Q1 — the DLL route reads events directly instead (✅ `PublicGetRecentEvents` v3).
3. **Ledger work** — write notes for newly observed intents, re-open stale ones, mark dispatched intents verified when evidence events exist, **clean up resolved/aged notes** (the user-requested janitor duty).
4. **Dispatch** — for each actionable note, either
   - **execute**: plain-Papyrus queue → `SkyrimNetApi.ExecuteAction` + cooldowns (✅ PSC lines 59–63), or
   - **nudge**: push it through the NPC's head — `GenerateNPCThought`, or an `npc_thought` trigger on the tick event — so thought → memory → next dialogue picks it up naturally.
5. **Verify next tick** — evidence check closes the loop; failures re-queue with bounded retries.

```mermaid
flowchart TD
    A["tick (1 game-hour)"] --> B["gap-check call\n(cheap variant, game context)"]
    B --> C{"stated intent\nwithout evidence?"}
    C -->|"yes"| D["open / refresh ledger note\n+ board queue entry"]
    C -->|"group address seen"| M["enqueue thinker dispatch\nfor non-addressed followers"]
    C -->|"evidence for old note"| V["mark note verified\n→ cleanup pass deletes it"]
    D --> E{"disposition"}
    E -->|"execute"| F["Papyrus executor:\nExecuteAction + cooldown"]
    E -->|"nudge"| G["GenerateNPCThought /\nnpc_thought trigger"]
    M --> H["thinker call per follower\n(intent JSON | private thought)"]
    H --> D
    F --> K["lastrun evidence on board"]
    G --> K
```

---

## 2. Thinker

The dialogue spine, re-aimed. A per-follower model call that receives roughly what dialogue_response receives (identity, profile, event history) but answers with a **detailed intent instead of speech** — the high-level decision the frontal cortex would have made, recorded for the worker to act on.

- Fires **only for followers not directly addressed** on a **group address** ("what do you guys think?", "you guys", "everyone") — so the cost stays bounded. Later can extend to any line that concerns the party.
- The addressed follower still gets the normal dialogue_response call (their speech + embedded actions keep working).
- Non-addressed followers may not speak — that is fine; their thinker output is logged (intent note, and in route T1 their private thought also enters their own memory ✅ stock npc_thoughts behavior), which enriches future dialogue through the existing memory recall gate (✅ `prompts/decisions/memory_recall_gate.prompt`).
- This is a complement, not a replacement, for the speaker-selector pinball: pinball is opportunistic speech; the thinker is guaranteed interiority.

---

## 3. Group address (multicast) handling

The target selector answers "who is the player addressing" with **one** NPC (✅ selector decision template). Multicast therefore needs an extra decision layer:

| Strategy | How | Cost | Notes |
|---|---|---|---|
| **D1 (default): let the worker LLM decide** | the gap-check call sees the event tail including the player's raw line ⚠️ (Q1/Q6) and returns dispatch instructions | +1 cheap call per tick, amortized | no regex guessing; the model understands "ok, let's ghost up" was for everyone because *context* says so |
| **D2 (cheap trigger route)** | YAML trigger on `dialogue_player` with a regex over the line (`you guys|everyone|all of you|roster names`) → response `npc_thought`, `targetScope: all_pinned_actors` ⚠️ (Q4) | 0 extra LLM calls for detection | crude but zero-code; stock thought machinery does the per-follower fan-out |

Dispatch mechanics (both strategies):
- **Roster** = our follower enumeration (vanilla follower factions / the action bridge's `is_follower` decorator per-actor ✅ `workflows/actions.md`; roster *list* enumeration ⚠️ Q7). Cap N thinkers per event (setting, default 3).
- **Serialization & correlation**: Papyrus `SendCustomPromptToLLM` callbacks carry **no request id** ⚠️ (Q8) — either serialize (next follower after each callback) or require the thinker JSON to echo the actor name (`{"actor":"Jenassa", ...}`) and correlate on parse. In C++ the callback closure captures the id natively (✅ `PublicAPI.h` callback is a `std::function` — capture per NPC).

---

## 4. Worked example — the ghost-spell party cast

Today's pain: "ok, let's ghost up" → target selector picks **Lydia** → Lydia speaks *and* her embedded action casts the spell. Jenassa and Erik said nothing, no calls ran, no spells. We had to address each follower manually.

```mermaid
sequenceDiagram
    autnumber
    participant P as Player
    participant TS as Target selector
    participant D as dialogue_response (Lydia)
    participant W as Worker (cheap LLM + code)
    participant T as Thinker (Jenassa, Erik)
    participant EX as Executor (Papyrus)

    P->>TS: "Ok, let's ghost up."
    TS->>D: Lydia selected
    D->>P: Lydia speaks + casts Ghost spell (embedded action)
    Note over W: next tick — gap check sees group address in the event tail
    W->>W: opens notes, enqueues thinker dispatch (cap 2)
    W->>T: thinker prompt (once per non-addressed follower)
    T-->>W: intent JSON — "cast ghost spell with the party"
    W->>EX: board queue entries
    EX->>EX: ExecuteAction GhostSpell for Jenassa & Erik (cooldowned)
    Note over W: next tick — spell_cast evidence → notes verified → cleanup deletes them
```

Result: one line, two extra cheap-ish calls (or D2 route: zero scheduling code, one thought call each), and all three followers act. Nobody speaks who wasn't going to speak.

---

## 5. Note lifecycle (ledger)

One note = one stated intent tracked from observation to disposal.

```mermaid
stateDiagram-v2
    [*] --> open: observed in gap check / thinker output
    open --> dispatched: executor fires or nudge sent
    dispatched --> verified: evidence event seen next tick
    verified --> resolved: cleaned up
    open --> stale: age exceeds TTL without dispatch
    dispatched --> failed: max attempts / cooldown rejections
    stale --> resolved: cleanup (intent expired)
    failed --> open: re-queued (bounded retries)
    resolved --> [*]
```

| Transition | Storage effect |
|---|---|
| open | ledger row inserted (diary entry / tagged memory / own DB — route-dependent) |
| dispatched | board queue entry popped; `lastrun` evidence written (StorageUtil) |
| verified → resolved | ledger row deleted (cleanup pass); board keys recycled |
| stale / failed | row deleted or archived by policy; a `failed` note may leave a one-line persistent event so future dialogue knows the attempt failed |

The cleanup pass runs inside every tick after dispatch: anything resolved, past TTL, or pointing at a despawned/loaded-out actor is removed, and the board ring buffers are rewritten compactly.

---

## 6. Cost model

| Call | Frequency | Shape | Model |
|---|---|---|---|
| dialogue_response | unchanged (as today) | big, cached spine, TTS | player's dialogue model |
| npc_thoughts | unchanged | medium | thought model |
| **worker gap check** | 1 per tick (1 game-hour default; 0 when no followers active) | small context, tiny JSON out | **cheap variant** ( AgencyEngine rationale: non-latency-critical → cheapest sensible ✅ `settings/AgencyEngine.yaml`) |
| **thinker** | only on detected group addresses × (followers − 1), capped | dialogue-sized in, ~hundreds of tokens out, no TTS | dialogue model by default, overridable |
| executor | code only | — | — |

Knobs (settings schema): tick cadence, max worker calls/tick, group-address marker strategy, thinker cap per event, combat suppression, auto-execute on/off (nudge-only mode), per-variant model overrides (✅ `schema.fields` + `variants:` mechanism proven by AgencyEngine).

---

## 7. Explicitly unchanged by this design

- **No edits to `dialogue_response.prompt` or `npc_thoughts.prompt`**, and no core-plugin changes at all — the loops ride public APIs. (T1 uses the stock thought machinery with our topic content, which is additive-by-design.)
- The worker never speaks for an NPC. Nudges and thoughts go through the NPC's own head; actions only via the action system.
- Non-followers are never looped (roster gate) — the cost reason this exists.
- The addressed NPC's normal flow (speech + embedded actions + TTS) is untouched.

---

## Cross-links

Implementation routes and the storage/DB answer: [implementation-options.md](./implementation-options.md) · Verification queue: [open-questions.md](./open-questions.md) · Ancestor sketch: [`docs - plugin/looped-agent.md`](<../docs - plugin/looped-agent.md>)

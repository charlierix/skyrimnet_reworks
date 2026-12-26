# Prompt comparison — `dialogue_response` vs `npc_thoughts`, and where the thinker fits

Reference doc for the loop designs in this folder, written from the actual files in `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (1.4.2-rc1). Convention: ✅ = read in the cited file; ⚠️ = engine-side, confirm in-game / via MCP. Names: the thought prompt is **`npc_thoughts.prompt`** (plural); the YAML *trigger response type* is `npc_thought` (singular) — don't conflate them.

Question this doc answers: **what are the two stock per-NPC prompts, what data does each receive, what is each output for — and does `npc_thoughts` already do the thinker's job?** Short answer: no — §5.

## 1. The three call shapes at a glance

| | `dialogue_response.prompt` | `npc_thoughts.prompt` | thinker (planned, T2) |
|---|---|---|---|
| Plain English | "frontal cortex" — the speech call | private reflection call | decision call / inner voice |
| File | `plugins/skyrimnet/base/prompts/dialogue_response.prompt` (105 lines) ✅ | `plugins/skyrimnet/base/prompts/npc_thoughts.prompt` (62 lines) ✅ | `prompts/fw_thinker.prompt` (ours, doesn't exist yet) |
| When it runs | target selector / speaker selector picked this NPC ✅ | reaction events, combat, `GenerateNPCThought` nudges ✅ | group address to non-addressed followers ⚠️ Q4/Q15 (or maybe when worker loop thinks it should be called) |
| Model tier | dialogue model, TTS ✅ workflow-overview §6 | thought model ✅ | dialogue model default, overridable ✅ impl-options §6 |
| Output | voiced in-character speech (+ ≤1 `ACTION:` line, optional narration / audio tags / `<internal_thought>`) | 1–2-sentence silent monologue — "logged only to your own memory" ✅ | intent JSON `{actor, intent, confidence, action_hint, speechworthy}` ✅ impl-options §4 |
| Who consumes it | engine: TTS, subtitles, action execution, quest beats | memory store; resurfaces in later prompts through recall + event history ✅ | worker ledger → executor / nudge |

One spine, three task framings:

```mermaid
flowchart LR
    A[identity + profile + event history] --> B{task framing at the end of the prompt}
    B -->|speech + embedded actions| C[dialogue_response: voiced reply + ACTION line]
    B -->|feel, don't decide| D[npc_thoughts: 1-2 sentence silent monologue]
    B -->|decide, don't speak| E[thinker, planned: intent JSON]
```

Files read for this doc: the two entry prompts plus the shared spine they render — `submodules/system_head/0010_instructions`, `0100_actor_bios`, `0400_speech_style_bio`; `submodules/user_final_instructions/0500_response_format`, `0650_audio_tags`, `0750_embedded_actions`; `components/event_history`, `components/dialogue_action` ✅ — plus `SkyrimNetApi.psc` (`GenerateNPCThought`, `SendCustomPromptToLLM`) and the kit's prompt docs (`WORKFLOW_PROMPTS.md`, `WORKFLOW_TRIGGERS.md`). Sibling out of scope: `player_thoughts.prompt` mirrors the thought surface for the player (book-read triggers etc., `prompts/entrypoints.md` ✅).

## 2. `dialogue_response.prompt` — the speech call

Exact file: `sources/SkyrimNet-GamePlugin-1.4.2-rc1/plugins/skyrimnet/base/prompts/dialogue_response.prompt` ✅

Layout, in order (the file's own header comment says this ordering exists for prompt caching — system and history repeat between replies so the provider can reuse them; breakpoints are ignored by providers without caching ✅):

1. **`[ system ]` — cached identity + performance contract**
   - Identity line: `You are {{ decnpc(npc.UUID).name }}, a {{ gender }} {{ race }} in Skyrim.` ✅
   - `render_character_profile("stable", …)` + `("speech_style", …)` — the stable bio subset and the voice profile ✅
   - `render_subcomponent("guidelines", "full")` — the roleplay / spoken-style guidelines (**rendered only here; the thought channel never renders them**) ✅
   - `0500_response_format` (spoken branch) — natural voice, narration rules (~1 in 4 responses, asterisks, "your character's actions only"), the `ACTION:` format rules, optional `<internal_thought>` rules when `allow_inline_internal_thoughts`, "never emit `<thinking>` tags — TTS reads them" ✅
   - `0650_audio_tags` — voice-performance tag catalogs per TTS engine (Higgs / Chatterbox / Fateless / freeform), when the NPC has tags enabled ✅
   - `0750_embedded_actions` — the full available-action list with PARAMS schemas, one-ACTION-per-reply rule, category `intent` requirement, `TriggerDialogueLine` gold rule ✅
2. **Event history** — `components\event_history` with `cache_history: true`: an anchor hides up to a quarter of the window's head so the history's opening stays cache-stable; the NPC's own line + its paired inline thoughts render as one `[ assistant ]` message ✅
3. **`[ user ]` — uncached task tail** (everything needed to answer *this beat*, at the freshest position):
   - `system_head` full (`stable_split`, `speech_cached`, `task_at_end`): setting, **bios — the NPC's full bio + the dialogue target's bio when a `responseTarget` exists**, telepathy awareness if the perk is present, scene context, omnisight ✅
   - `user_final_instructions` full (`combat_at_end`): environmental awareness, telepathy reception, merged speech turns (`speech_turn`), extra instructions, narration-trigger branches, recent stat/equipment state changes ✅
   - Universal-translator speech-pattern line when the NPC has one ✅
   - Combat status (moved to the very end by `combat_at_end`) ✅
   - **"Said and done since you last spoke"** — up to 5 pending events after this NPC's last own dialogue line; player narration and pickpockets count; lines directed at this NPC are marked `(to you)`; coaching: answer what was said to you, don't quote it back, narration-first means respond to what just happened ✅
   - Knocked-down branch ("you are down… short and pained") and combat branch (urgent, brief, about the fight), plus the **addressee's combat stance** (`combat_stance`): enemy → taunt/threat/demand/plea/bargain, turned (+ `mind_control`) → betrayal voice, ally → warnings/orders/calls for help ✅
   - **Eligible actions repeated by name** + `TriggerDialogueLine` quest beats (`components\dialogue_action` at end, `available_dialogue(npc.UUID, "fires")`) — the file's comment: models stopped writing the ACTION line when the list sat only in the cached system message; repeating it at the end is how tool-calling harnesses keep a cached tool list in reach ✅
   - Closing: with actions, "end your reply with one `ACTION:` line… Narrating it does not make it happen"; without, "Respond in character now." ✅

Inputs the file actually references ✅: `npc`/`decnpc()`, `player`, `events` (+ `event.id/type/targetActor/originatingActor`), `responseTarget`, `eligible_actions`, `embed_actions_in_dialogue`, `available_dialogue(...)`, `unseenThreat` (0210 gate), optional `maxRecentEvents` (event_history override).

Output goal ✅: be the character's mouth for this beat — speech (TTS/subtitles) plus at most one world-affecting action; quest beats fire through `TriggerDialogueLine`. It is the only prompt of the three that *acts on the world* and the only one that *speaks*.

## 3. `npc_thoughts.prompt` — the reflection call

Exact file: `…/prompts/npc_thoughts.prompt` ✅ (62 lines; much smaller and entirely uncached)

Layout:

1. **`[ system ]`**: identity line + `system_head` @ render mode **`thoughts`** ✅:
   - `0010` task: *"Think internally as {{ name }}. React to what just happened and what it means to you."* ✅
   - `0020` format rules (rendered — the thoughts call passes no `stable_split`) ✅
   - `0100` bios: the NPC's **full** bio; a dialogue-target bio only if the engine supplies `responseTarget` ⚠️ (not referenced by this prompt's own markup)
   - `0250` omnisight; `0150` telepathy-awareness if the perk is present ✅
   - `0400_speech_style_bio` is **skipped** — its gate is `full`/`transform` only; the voice profile is not reinforced in the thought channel ✅
2. **Event history** — `components\event_history`, no `cache_history`: the plain recent window; when no engine-supplied `events` context exists it falls back to `get_recent_events(get_event_history_count(npc.UUID), [npc.UUID])` ⚠️ (whether the engine ever supplies the `events` context var to thought calls is unconfirmed).
3. **`[ user ]`**: `user_final_instructions` @ `thoughts` → environmental awareness, unseen threat (when provided), spoken-language translation blocks (`thoughts` is in the 0760 gate ✅), combat status (renders inline here — dialogue only moves it to the end), recent state changes ✅. Then the in-prompt task:
   - **Required thought topic** when `promptForThoughts` is non-empty (fed by `GenerateNPCThought(actor, promptHint)` ✅ PSC:384, or a trigger's content): *"REQUIRED THOUGHT TOPIC… private internal thought — NOT dialogue. No one hears it. Do not address anyone."* ✅
   - Branches: **"What Just Happened"** (the `triggeringEvent`, verbose) → *"What's your gut reaction? A flash of feeling, a suspicion, a memory stirred"*; **"In Combat"** → *"the fear or fury, the pain, what drives you to keep swinging"*; otherwise **"Reflect"** → *"What are you feeling right now? Don't describe what's happening — feel it."* ✅
   - FINAL INSTRUCTION: *"silent, unvoiced internal thought… It is logged only to your own memory. Respond with 1–2 sentences… The thought must read in {{ name }}'s voice… not in a narrator's voice."* ✅
   - Identity-link tail correction (entity_led body / contested heads) ✅
   - `0500` thoughts branch shapes the output: first person, no quotation marks, *react emotionally — don't narrate what's happening, feel it*, 1–2 short sentences, one optional *physical* action when narration is enabled, "each thought should be new — a fresh beat" ✅
   - Footnote: `0650` audio-tag guidance *also* renders for thought lines when the NPC has tags enabled (its `thought_mode` branch, "**Dialogue/thoughts:**" ✅) — leftover of the shared output path; it does not voice the thought (the prompt text says otherwise ✅).

Invocation surfaces ✅: `GenerateNPCThought(npcActor, promptHint)` respects per-NPC/global cooldowns from `NpcThoughts.yaml` and skips silently when the actor is dead / unconscious / sleeping or is the player (header comment, PSC ~374–384); YAML triggers with response type `npc_thought` and `targetScope` (`triggering_actor`, `all_pinned_actors`, `all_nearby_actors`, …) ✅ `WORKFLOW_TRIGGERS.md`. Output destination: memory — and because `event_history` renders past `npc_thoughts` entries (paired with their spoken line within 60 s, standalone otherwise ✅), a logged thought automatically resurfaces in every later prompt that includes the history.

Inputs ✅: `npc`/`decnpc()`, `events` (via the component fallback ⚠️ above), `promptForThoughts`, `triggeringEvent`, `is_in_combat(npc.UUID)`; conditionally `responseTarget` ⚠️ / `unseenThreat` ⚠️ (gates shared with dialogue).

Output goal ✅: interiority, not decisions — a durable in-voice emotional record that enriches later speech through recall. Nothing parses it; nothing executes from it.

## 4. Side-by-side: what differs, concretely

| Dimension | `dialogue_response` | `npc_thoughts` |
|---|---|---|
| Roleplay guidelines | ✅ rendered | ✗ never rendered |
| Dialogue-target bio (`responseTarget`) | ✅ via `0100`/`0200` gates | only if the engine supplies the var ⚠️ |
| Speech-style block (`0400`) | ✅ (incl. entity-led "speaking through X's mouth" override) | ✗ gate excludes `thoughts` |
| Combat framing | full: status at end + knocked-down + addressee stance | inline status + `is_in_combat` branch only |
| "Said and done since you last spoke" tail | ✅ | ✗ |
| Action vocabulary (`0750`, tail repeat, `dialogue_action`) | ✅ twice (cached + tail) | ✗ absent |
| `promptForThoughts` / `triggeringEvent` | ✗ not referenced | ✅ are the task itself |
| Output contract | speech + ≤1 `ACTION:` + tags + optional `<internal_thought>` | plain 1–2 sentences |
| Voice shaping | narration ratio, quote-back ban, vary openings | "don't repeat the previous thought verbatim" |
| Cache layout | heavily engineered (anchors, breakpoints) | plain |
| Destination | TTS + engine action parsing + quest beats | memory only |

Worth keeping on the map: there is a **third interiority surface** — `<internal_thought>` blocks *inside* dialogue replies when `allow_inline_internal_thoughts` is set, stored as private memory after the spoken line ✅. That one answers "what do I think *while saying this*"; `npc_thoughts` answers "what do I feel *right now, unaddressed*".

## 5. Where the thinker fits — the three-way verdict

**Short answer: `npc_thoughts` does *not* already do the thinker's job, and `dialogue_response` doesn't either. The thinker is the dialogue call's decision scaffold with the speech replaced by intent — exactly how the design folder already frames it ("dialogue spine, re-aimed", ✅ workflow-overview §2).**

Overlap (real, but partial): the thinker's **T1 route is stock `npc_thoughts` with a topic** — `GenerateNPCThought(actor, hint)` per non-addressed follower ✅. Same input family (identity, bio, history), same per-NPC unvoiced shape, and it works today at zero prompt surface. What comes out, though, is a *feeling*, not a decision. What the thought channel structurally cannot give the worker:

1. **Wrong aim at the freshest position.** Both `0010` ("react to what just happened and what it means to you") and `0500` ("react emotionally — don't narrate what's happening, feel it"; 1–2 sentences) steer *away* from planning, toward affect. A decision call needs the opposite framing there.
2. **No action vocabulary.** `0750`, the action-name tail and `dialogue_action` never render in the thought channel — the model never sees the names/params the worker would execute. An "intent to cast the ghost spell" can only appear if someone smuggles it into a prose topic hint; there is no schema to confirm against and no eligibility view.
3. **No structured output.** Free-form prose: no `actor` echo, no `confidence`, `action_hint` or `speechworthy`. The worker cannot parse that reliably at scale; the designed correlation fallback `{"actor": …}` ✅ impl-options §4 presupposes JSON.
4. **Missing the decision-quality context.** No "said and done since you last spoke" tail, no pending-line coaching, no addressee stance — the features that make `dialogue_response` answer *this beat*. A thinker intending "I'll cover the door" needs the same beat-fidelity.
5. **Size contract.** 1–2 sentences carry an intent *gist*, not the "detailed intent" the design promises. The 750-char Papyrus response cap ✅ documented is no obstacle to the JSON contract — but it pins T2 compactness (Q2).

And `dialogue_response` is not the thinker either: its task is "speak to the one you answer as 'you'", it ends "Respond in character now.", and its cost tier is the TTS-sized dialogue model ✅ workflow-overview §6. Borrowing its scaffold is the right move; shipping it as-is is not.

**Division of labour** — the three channels answer three different questions:

| Question | Channel | Destination |
|---|---|---|
| What do I *say*? | `dialogue_response` | game: TTS, subtitles, actions, quest beats |
| What do I *feel*? | `npc_thoughts` (+ `<internal_thought>` during real replies) | my memory → enriches later speech |
| What would I *do*, even when nobody addressed me? | thinker intent JSON (T2) | worker ledger → executor / nudge |

They are complementary, not competing: leaving `npc_thoughts` untouched preserves the interiority/memory pipeline ✅ workflow-overview §7, while the thinker adds the missing decision channel. Two design consequences worth flagging:

- **Un-nudged thinker intents are invisible to future dialogue.** A thought (T1) lands in memory and resurfaces through `event_history` automatically ✅; a T2 intent JSON lives on the worker's ledger — outside SkyrimNet's DB — so nothing downstream sees it unless the worker *executes* it, or bridges it back into the world as a nudge (`GenerateNPCThought` / trigger `npc_thought`) or a durable write (diary / world knowledge ✅ impl-options §1). The `speechworthy` field and the nudge channel are exactly that bridge — keep them.
- **Don't inherit the reflection contract in `fw_thinker.prompt` (T2).** Reuse the dialogue scaffold (identity → profile → history → task + eligible-actions tail) but write a decision instruction and the compact JSON contract. Skip `0650` audio tags, the narration-ratio rules, the `TriggerDialogueLine` quest beats (a worker should not fire quest lines), and the quote-back coaching. The **eligible-actions tail is the single most valuable piece to keep** — the same "repeat the tool list at the freshest position" trick that fixed dropped ACTION lines ✅ dialogue_response tail comment.

If T2 is blocked (Q1 renders, cap, wiring), the honest fallback remains T1-with-topic + nudge-only worker: decisions arrive as memories and get acted on indirectly — weaker, but zero new prompt surface ✅ impl-options §4.

## 6. Open threads this doc leans on

All already tracked in [open-questions.md](./open-questions.md) — none new: Q1 (can an external custom prompt render the stock components — decides how literally "dialogue-shaped" T2 can be), Q2 (750-char cap behavior), Q4 (`all_pinned_actors` coverage / double-call with the addressed follower), Q8 (callback correlation), Q10 (`GenerateNPCThought` model + dedup), Q14 (thinker tuning).

## Cross-links

Behavior: [workflow-overview.md](./workflow-overview.md) · Routes & storage: [implementation-options.md](./implementation-options.md) · Verification queue: [open-questions.md](./open-questions.md) · Ancestor sketch: [`docs - plugin/looped-agent.md`](<../docs - plugin/looped-agent.md>)

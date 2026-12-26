# Design overview — v2: dispatcher plus three model tiers

Design doc — no code exists yet. ✅ verified in a cited local source · ⚠️ confirm in-game / via MCP (tracked in [open-questions.md](./open-questions.md)). Companion docs: [worker-options.md](./worker-options.md) (why these shapes), [contracts.md](./contracts.md) (call contracts), [storage-and-bridges.md](./storage-and-bridges.md) (where outputs land).

## 0. Measured baseline — why the loop must be stingy

Numbers from the live playthrough DB in `v1/test cases - live db/` (17,943 events, keyed on real time):

| Metric | Value |
|---|---|
| LLM-backed event rows per active minute | mean 3.0, p50 2, p90 6, p99 15, max 29 |
| player lines per active minute | mean 0.77, p90 2 (about 46 per active hour) |
| gap between consecutive player lines | p50 57 s, p90 193 s, 46 percent over 60 s |
| LLM-backed rows per wall hour | about 17 (the log spans idle time) |
| game clock vs wall clock | about 24–28 game hours per played hour (measured over sessions of continuous play), so 1 in-game hour is about 2–3 real minutes |
| `npc_thoughts` rows for the whole playthrough | 8 |

LLM-backed rows are dialogue, background dialogue, GameMaster lines, narration, diary creations and thoughts. Rows are a floor on model calls, not a count of them.

Three consequences:

1. v1's in-game-hour tick fires about 25 times per played hour whether or not anything happened, and a same-beat decision still waits up to an in-game hour (2–3 real minutes) — cost when idle, latency when it matters.
2. There is headroom for small, well-spread calls (the median load is low; bursts exist), not for bursts of our own.
3. The loop must self-throttle: one call in flight, minimum spacing, rolling budgets, and everything that piled up merged into one pass.

## 1. Architecture

```mermaid
flowchart TD
    E[Event stream: dialogue, actions, failures] --> G[Gate pass reads recent events]
    D[Dispatcher: poll, budgets, combat gate] --> G
    G -->|party line pending| T[Thinker for one non-addressed follower]
    G -->|new stated intent| A[Analyzer intake or classify]
    G -->|done or failed answers| L[Ledger update]
    T --> S[Scraper]
    A --> S
    S --> L
    L --> X[Dispatch: ExecuteActionByUUID with our own cooldowns]
    L --> W[Durable writes: fw_intent event, outcome line, world knowledge]
    W --> E
    X --> E
```

Three principles:

1. **One model call in flight.** The dispatcher fires one call, waits for its callback, then picks the next. This caps the added load, enforces spacing and makes callback correlation trivial — callbacks carry no request id, and with one slot there is nothing to confuse.
2. **Nothing runs without a reason.** Code decides legality (budgets, cooldowns, combat, caps); a call happens only when an item is due.
3. **Typed where possible, free text only where needed.** The decision model answers frequent small questions with typed keys; chat models are reserved for outputs that must contain new text.

The player-side party watcher from the v1 notes is the gate's `address` question: one pass reads the player's line stream and decides party / one person / nobody. That is party-level, not per follower.

## 2. The dispatcher loop

Driver in P1–P3: an always-on maintenance quest polling in real time (about 10 s, code only). At P4, C++ event callbacks set the dirty flags and the poll becomes a safety net. There are no per-event Papyrus notifications for dialogue to subscribe to (checked against the Papyrus header and the live log: only package and timeline events exist), so before C++ the 'eyes' are themselves a model call.

```
poll (about every 10 s wall, code only):
    if a call is in flight: exit
    if no companion near the player, or all in combat: exit
    if a dispatch is ready (approved action, our cooldown elapsed, actor free):
        ExecuteActionByUUID + record lastrun + loud line on failure     # no model call
    else if a pass is due (heartbeat elapsed or dirty):
        build candidates (the legal next calls)
        fire ONE call for the top candidate; mark in flight
callback:
    parse (typed answers or JSON); on failure count it and back off double
    update ledger; durable writes; set cooldowns
    clear in flight; adapt the heartbeat from the result
```

- **Adaptive heartbeat.** While passes keep finding something new, pass every 90 s or so (one pass usually covers one player line, since the median gap between lines is 57 s); after repeated 'nothing new' passes, back off to 5 minutes; the rolling cap bounds the total.
- **Backlog merging.** Each pass covers everything since the previous pass. Several player lines may arrive during a long thinker call — they are treated as one beat and the prompt says so. This is the planned answer to getting backed up: never a burst, slightly later but complete.
- **Verify-then-dispatch.** Each pass checks evidence for dispatched notes before dispatching new work, so a just-verified parent unblocks its children in the same pass (composite asks).

### Priority table — what gets the next call

| Priority | Due item | Call made |
|---|---|---|
| 1 | party-relevant beat pending and a non-addressed companion has no intent yet | thinker, one follower per pass |
| 2 | new stated intent to intake (single or composite) | analyzer intake |
| 3 | dispatched notes past their evidence window | gate pass with batched done questions |
| 4 | failed transient notes with variations left | analyzer classify |
| 5 | free interiority budget | thinker in feel-and-intend mode |
| 6 | maintenance: cleanup, refresh notes, stand-down expiry | code; occasionally a gate pass |

The gate may reorder inside the candidate set (its `next` question picks among the keys the code offers). Code never offers an illegal candidate.

### Budget knobs (defaults)

| Knob | Default |
|---|---|
| minimum spacing between our calls | 20 s wall |
| rolling cap, all tiers | 10 calls per 10 minutes |
| thinker fan-out cap per event | 3 followers |
| thinker budget | 3 calls per 10 minutes |
| heartbeat, active / idle | 90 s / 300 s |
| evidence window after dispatch | 3 minutes wall |
| maximum open notes | 8 (intake pauses while full) |

Expected volume during active talk (estimate — to be measured in the N12 soak): gate 20–40, analyzer 6–12, thinker 3–8 calls per active hour — about 30–60 calls in all, roughly +15 to +35 percent on the measured ~180 LLM-backed rows per active hour, spread out and capped at 10 calls per 10 minutes. Idle cost: about 12 tiny gate passes per hour at the idle heartbeat.

## 3. The three model tiers

| Tier | Surface | Jobs | Output |
|---|---|---|---|
| Gate | decision template via `SendCustomDecisionToLLM` on the decisions model (typed answers and probabilities; no chat fallback when no decisions route is configured) | eyes, address triage, pick next call, batched done/failed checks | choice keys and yes/no with probabilities |
| Analyzer | chat prompt via `SendCustomPromptToLLM` on a cheap named variant (variants resolve per-plugin configs and fall back silently to the dialogue model) | intent intake and decomposition, failure classification | small JSON |
| Thinker | chat prompt on the dialogue model by default, overridable the same way | per-follower intent and one inner line | small JSON with one text field |

The decision model cannot write free text, so intents, argument values and inner voice need a chat tier; the gate runs most often, so its cost and reliability dominate. [worker-options.md](./worker-options.md) weighs the alternatives, including analyzer-only as the fallback when no decisions route is configured.

## 4. What each call reads and returns

| Call | Reads | Returns |
|---|---|---|
| gate pass | recent events since the last pass, roster tags, open notes, due verifications | address (party / one / nobody), next (nothing / intake / thinker-key / classify), done per due note |
| analyzer intake | the beat, roster names, the actor's action names | notes with intent, action hint, args, evidence class, optional sequence |
| analyzer classify | failed note, engine failure text, short tail | structural or transient, next variation |
| thinker | identity, profile, recent tail, eligible action names with params | intent, action, confidence, speak flag, one-line thought |

Full sketches and JSON shapes: [contracts.md](./contracts.md).

## 5. Notes v2

```mermaid
stateDiagram-v2
    [*] --> open
    open --> blocked: has a parent note
    blocked --> open: parent verified
    open --> dispatched: executor fires or nudge sent
    dispatched --> verified: evidence pass
    dispatched --> failed: variation ladder exhausted
    failed --> open: variation requeue
    open --> stale: too old without dispatch
    open --> suppressed: player stand-down
    stale --> resolved
    verified --> resolved
    suppressed --> [*]
    resolved --> [*]
```

Adds to v1's lifecycle — each point comes from the v1 case analyses:

- `evidence` class per note: `exact` (an event type to match), `claim` (verify weakly on the actor's own words), `none` (one dispatch, then expiry), `state` (needs the P4 state queries).
- `depends_on`: composite asks chain notes; children stay `blocked` until the parent verifies.
- Variation ladder: every retry must change something (different args, a different action, or a nudge); structural failures skip retries and end loud.
- `suppressed`: a player stand-down line parks related notes.
- `refresh_every`: maintenance intents (buff upkeep) re-open on a timer.

## 6. Worked example — the ghost-spell party cast

```mermaid
sequenceDiagram
    participant P as Player
    participant N as Normal reply flow (Lydia)
    participant D as Dispatcher
    participant G as Gate
    participant T as Thinker (Maelia then Laurel)
    participant X as Executor
    P->>N: ok, let's ghost up
    N->>P: Lydia speaks and casts through her own reply
    D->>G: next heartbeat pass over the merged tail
    G-->>D: address is party, next is thinker for Maelia
    D->>T: intent call
    T-->>D: intent JSON plus one inner line
    D->>X: cast for Maelia and write fw_intent
    D->>T: intent call for Laurel
    T-->>D: intent JSON plus one inner line
    D->>X: cast for Laurel and write fw_intent
    Note over D,G: later passes verify with claim-class evidence, then clean up
```

The addressed follower's normal reply (speech plus embedded action) is untouched. One gate pass and two thinker calls cover the other two followers. Verification uses claim-class evidence: in this build successful casts leave no event rows, so the note closes on the actor's own words or expires — it is never re-dispatched blind.

## 7. Test-case coverage map

| v1 case | v2 owner |
|---|---|
| tc-01 multicast single responder | gate `address` + thinker fan-out with caps; refresh notes for buff upkeep |
| tc-02 sequential teaching | `depends_on` plan children, verified one by one |
| tc-03 sleep promises | evidence class `none`: one dispatch, loud outcome, no churn |
| tc-04 composite take and read | analyzer `sequence` + `depends_on`, verify-then-dispatch |
| tc-05 transfer asks | intake, eligibility pre-check, execute; nudge-first variation |
| tc-06 wait / stay / hold | out of scope (combat suppression only) |
| tc-07 failures as dead ends | structural vs transient classification, variation ladder, world-knowledge write |
| tc-08 player as gap checker | loud outcomes for every give-up; stand-down class |
| tc-09 self-reports washing away | verified snapshots written as persistent events |
| tc-10 interiority gaps | thinker budget on party-relevant beats, not only address-shaped lines |
| tc-11 combat coordination | out of scope (combat suppression) |
| tc-12 state interrogation | verified facts written as world knowledge |

## 8. Scope rules (unchanged from v1)

- Combat: suppress — bodies are run by other systems in combat; no loop calls.
- The loops never speak for an NPC; nudges go through the NPC's own thoughts.
- Followers only (roster gate); stock prompts are never edited.

## 9. Build ladder v2

| Phase | Ships | Acceptance (observable) |
|---|---|---|
| P0 skeleton | manifest, settings with variants, gate template registered | content-layer scan line with 0 issues; settings page appears ⚠️ |
| P1 eyes and ledger | quest loop, heartbeat gate passes, StorageUtil ledger, own event schema registered, durable writes | a spoken party line is detected by a gate pass within one heartbeat, and a `fw_intent` event is visible in that actor's next prompt ⚠️ N3 |
| P2 executor | scraper, dispatch queue, our cooldowns, eligibility pre-check, loud outcomes, variation ladder | a scripted transfer ask is executed or fails loud within a few passes, with no player retries |
| P3 thinker and interiority budget | thinker prompt, fan-out caps, analyzer intake and classify | ghost-spell replay: one line and every follower casts, within the call caps |
| P4 C++ | event callbacks (free eyes), exact diary writes with tags, own SQLite board (v1 §1.1 unchanged), state queries for evidence class `state` | heartbeat retired to a safety net; exact and state evidence classes live |
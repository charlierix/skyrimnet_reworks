# Worker and scheduler options — pros and cons

Design doc answering two questions from the v2 brief: (1) what exactly is 'the worker' — a decision model that kicks off often, a cheap analyzer chat model, or both; (2) how calls get scheduled so the game is not flooded. ✅ verified in a cited local source · ⚠️ confirm in-game (open-questions.md).

## 1. Worker shapes

### W-A — one big chat call per tick (the v1 design)

A single cheap chat 'gap check' per tick reads the event tail and returns a JSON diff: notes to open, notes verified, dispatch instructions.

- **Pros:** simplest mental model; one prompt to tune; free text available everywhere.
- **Cons:** JSON at the cheap tier is the whole system's weak point (parse drift); one call carries triage, verification and decomposition; it runs even when nothing happened; the largest context among the cheap options; verifying many notes inflates the output.
- **Cost:** one medium call per tick regardless of need.

### W-B — decision model only

All worker judgments become typed decision questions: address shape, which call next, done or failed per note, disposition.

- **Pros:** cheapest per call; typed keys and probabilities — no free-text parsing; one template can carry several questions per pass, so verification batches for free; this is how SkyrimNet already runs its own frequent gates (mood, speaker and target selection).
- **Cons:** cannot produce free text, so note wording, action argument values and inner voice are impossible; option keys must exist at render time (dynamic roster keys are plausible but unverified ⚠️ N7); no chat fallback when no decisions provider is configured — a fallback path is required; splitting a composite ask into sub-intents fits fixed choices poorly.

### W-C — decision gate plus an on-demand cheap analyzer (recommended)

The gate does everything typed and frequent. The analyzer — a cheap chat model returning tiny JSON — runs only when free text is unavoidable: intent intake and decomposition, failure classification.

- **Pros:** the most frequent call (the gate) is also the smallest and the most reliable; the analyzer runs rarely; each prompt has one job, which makes tuning and soak testing simpler; degrades gracefully — without a decisions route the gate falls back to a chat-shaped pass on the analyzer variant ⚠️ N2.
- **Cons:** two cheap prompts plus the thinker prompt to maintain; one pass may need the gate and then the analyzer — two calls, serialized by the single slot, which adds one spacing interval of latency.
- **Cost:** dominated by heartbeat gate passes (section 3).

### W-D — cheap chat analyzer only

The v1 gap check, but scheduled by the dispatcher instead of a fixed tick.

- **Pros:** one cheap prompt; no dependency on the decisions route; free text when needed.
- **Cons:** pays chat prices (latency, tokens, parse risk) on every heartbeat; typed questions (did it happen? was this for the party?) are more reliable and cheaper as decisions.

### W-E — C++ native worker (P4)

Event callbacks set dirty flags; C++ reads events directly, keeps its own SQLite board and calls prompts and decisions with native correlation.

- **Pros:** the 'eyes' become free — no heartbeat calls; exact evidence queries; no Papyrus response cap; no correlation issue.
- **Cons:** a second SKSE DLL to build and ship; a later phase by design.

### Verdict table

| Shape | Parse reliability | Cheap-tier cost | Free text when needed | Works without a decisions route | Fit |
|---|---|---|---|---|---|
| W-A | low to medium | high (always on) | yes | yes | superseded |
| W-B | high (typed) | lowest | no | no — needs a fallback | the gate half of W-C |
| W-C | high for the gate, contained for the analyzer | low | yes, rarely | degraded mode | P1–P3 |
| W-D | low to medium | medium to high | yes | yes | fallback if N2 fails |
| W-E | high | lowest (no heartbeat) | yes | yes | P4 |

**Recommendation:** W-C, with W-D as the declared fallback when no decisions route is configured on the rig (N2), and W-E when the DLL phase lands.

## 2. Scheduler shapes

### S-A — fixed in-game-hour tick (v1)

- **Pros:** dead simple; a proven pattern (AgencyEngine impulses run on an in-game clock).
- **Cons:** the tick fires about 25 times per played hour whether or not anything happened, and a same-beat decision still waits up to an in-game hour (2–3 real minutes); work bunches at the tick.
- **Verdict:** kept only as the slow maintenance sweep (cleanup, refresh checks), not for decisions.

### S-B — event triggers only (the zero-code route from v1)

A YAML trigger on player dialogue events with a group-address pattern fans an unvoiced thought out to pinned actors.

- **Pros:** zero code; same beat; rides the stock thought path into memory.
- **Cons:** pattern matching only; the output is an unstructured feeling, not an intent an executor can use; fan-out scope and double-call risk are unverified ⚠️ N8; no ledger.
- **Verdict:** an optional same-beat interiority complement, not the worker.

### S-C — single-slot priority dispatcher with adaptive heartbeat (recommended)

One call in flight; a priority table picks the next call; the eyes are a gate pass that backs off when nothing is happening.

- **Pros:** a hard cap on added load; backlog merges naturally (several lines become one pass); correlation by construction; latency adapts to activity.
- **Cons:** during a long thinker call, new lines wait one extra spacing interval; in P1–P3 detection costs a heartbeat call (P4 removes that cost).

### S-D — two slots (gate slot plus worker slot)

- **Pros:** heartbeat passes continue while a thinker call runs.
- **Cons:** two callbacks can interleave — callbacks carry no request id — so jobs need tagging; doubles the burst ceiling.
- **Verdict:** a later knob, off by default.

## 3. Where detection ('eyes') comes from before C++

| Source | Cost | Latency | Notes |
|---|---|---|---|
| Heartbeat gate pass reading recent events through a decorator | one tiny call per heartbeat (about 90 s active, 5 min idle) | at most one heartbeat | main design; the stock thoughts prompt already reads events through such a decorator when no events are supplied |
| Pattern trigger fan-out | no loop calls (one stock thought per pinned actor) | same beat | complement only |
| C++ event callbacks (P4) | none | same beat | retires the heartbeat to a safety net |

## 4. Considered and rejected for now

- Firing the thinker on every party-relevant line without a budget — a cost step-change against a baseline of 8 thought rows for the whole playthrough.
- Pattern matching as the primary group-address detector — context decides whether a line was for everyone, and a model reads context better than a pattern does.
- Per-follower round-robin polling — spends calls on followers with nothing pending.
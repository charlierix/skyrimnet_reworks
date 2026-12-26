# TC-10 — Group moments with zero per-follower interiority

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Private, unvoiced thought events are nearly absent from the log: 8 `npc_thoughts` rows in 17,943 events (Maelia 3, Laurel 3, Astra 2), all of them physical-touch/hair-trigger reactions from a single evening. For every group-directed line where a follower was not the dialogue target — 247 instances in the same-window check (tc-01) — the log holds no record of any internal position for the unaddressed members: no reaction, no objection, no intent. Nothing exists that a later recall could surface.

## Examples

### The entire logged interiority of the party (8 rows, all touch-reactive)

- `#2685` Maelia: “Warm weight, not a poke — deliberate, she means it. Friendly, judgment passed, and I'm leaning in a heartbeat more than I planned. *She leans slightly into the touch.*”
- `#3469` Laurel: “Two full breaths — longer than 'still here' needs. Warm through all the Deathlord dust, and honest as I am aloud, I didn't want it to stop.”
- `#10337` Laurel: “That palm has drifted exactly where it shouldn't, and three seconds is two too many. I already gave my answer back in that cave — the board stays a board, and so do I.”

### Group plans passing a follower like it never reached them

- `#2674` Sybil→Maelia: “Oh, they'll both be coming, so we'll be a party of me plus the three of you, and probably what we'll do is onl…” — Laurel and Astra are the subjects of the plan and leave zero footprint (no reply, no thought, no memory trigger) in the check window.
- `#2742` Sybil→Astra: “Alright, I think you guys are established. Welcome here. I made sure that your bodies were both reasonable, so…” — both-of-you addressee, no party reply recorded.
- `#2845` Sybil→Maelia: “Sharing stories right now would just be hallucinated backstory. That's not the point. The point is to make sur…” — no party reply, no thoughts.

## Observable notes

- `npc_thoughts` 8 / `player_thoughts` 7+1 over a 25-day playthrough; dialogue events 6,479 in the same period. Memories (2,165) are dialogue-derived, not independent interiority.
- Dumps: `.stage/thoughts.txt`, `.stage/multicast_party.txt`.

## Analysis

**Verdict:** In scope — the thinker's founding case. The stock reflection channel produced **8 `npc_thoughts` rows in 17,943 events**, all touch-reactive from a single evening; across the 247 group-directed no-reply windows (tc-01's detector), no unaddressed follower left any internal position anywhere in the log — "nothing exists that a later recall could surface." That is exactly the thinker's promise (workflow §2): guaranteed interiority as a complement to the speaker selector's opportunistic pinball.

**How the loops help**

- Fan-out on a group address gives every non-addressed follower one call whose output lands somewhere durable: T1 stock thoughts log straight into the actor's memory ✅, and T2 intents are bridged back into memory by the worker's nudge channel — the prompt-comparison §5 fix for "un-nudged thinker intents are invisible to future dialogue."
- Replay of `#2674` ("we'll be a party of four…" — Laurel and Astra are the subjects, zero footprint): after fan-out, both hold a private take in memory; the recall gate (✅ `memory_recall_gate.prompt`) can surface objection or enthusiasm in later speech.

**Holes & proposed modifications**

1. **Coverage gap: group address ≠ group-relevant.** The design fires thinkers only on address-shaped lines; tc-10's sharpest instances are lines that change followers' situation without addressing anyone (`#2674`). → Adopt workflow §2's own "later" clause now: D1's gap-check may enqueue thinkers for party-concern lines, budget-bounded; the D2 regex stays address-shaped.
2. **Cost over-correction.** 8 thoughts per playthrough → a fan-out per relevant line is a step-change. → Add an **interiority budget**: N per tick across the roster (default 2–3), priority-ordered (named-in-line > party-plan flag > generic group line), as another workflow §6 knob.
3. **Same-beat vs. tick** (same as tc-01): interiority a tick late is less wrong than absent, but prefer same-beat routes when available (D2 trigger, P4 dialogue callback).
4. **Output aim caution:** stock `npc_thoughts` steers feel-not-decide (prompt-comparison §5.1) — exactly right for interiority, wrong for intents. T2 must not inherit the reflection contract; T1 thoughts should keep it (they are interiority, never dispatches).

**Detailed flow — proposed design (budgeted interiority fan-out)**

```mermaid
sequenceDiagram
    autonumber
    participant Pl as Player
    participant W as Worker tick (gap check)
    participant Tk as Thinker (Laurel, Astra)
    participant M as Their memories
    participant L as Ledger (bridge)
    Pl->>W: dialogue event: party-relevant line, no follower addressed
    W->>W: interiority budget check - 2 slots free this tick
    W->>Tk: thinker call (or T1 GenerateNPCThought with topic)
    Tk->>M: private take persisted via the stock thought path
    Tk->>L: optional intent JSON when decision-shaped (speechworthy false)
    Note over L,M: later recall surfaces the take inside future dialogue
    W->>L: bridge memory-worthy intents as nudges - they are invisible to dialogue otherwise
```

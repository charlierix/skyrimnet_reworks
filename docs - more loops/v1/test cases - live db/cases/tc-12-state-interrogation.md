# TC-12 — “What actually happened?” is answerable only by asking

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

The player functions as the query engine for party/world state: who holds which item, whether a requested action ever happened, what a scene actually contained. Answers arrive through dialogue and his own observation; most of them exist nowhere in the event log, and several only materialize after he asks. The closest this DB gets to a state-lookup row is one hand-off event after a direct question.

## Examples

### The journal interrogation — the one question that resolved into a row

- `#17953` Sybil→Astra: “Did I not keep the journal? Or does one of you have the journal?”
- `#17954` Astra: “That would be me — I pocketed the scorched journal off Wyndelius's desk that night, and it reads li…” (no item event for the pocketing exists anywhere)
- `#17957` item_given: “Astra gave Scorched Journal to Wilhelm” — the single material trace, 12 minutes after the question.
- Read-aloud follows: `#17959` Astra→Wilhelm: “*Reading low, pacing to the fire's crackle…* Here's the marrow: 'Las…”

### States known only from NPC speech (no rows)

- `#17706` Sybil→Astra: “Did I accidentally throw one of you?” → `#17707` Astra: “You threw me — mid-yield, no less. I'd barely finished surrendering when your telekinesis scooped u…” — the throw itself left no event row; speech is the entire record.
- `#7851` Sybil→Laurel: “Laurel, your open inventory spell, I don't know who you were pointing it at, but it pulled up an inventory between you and I.” — attribution unresolved for everyone but the observer.

### Days-later audits of whether anything ever happened

- `#9585` Sybil→Laurel: “I see green. We never did the transmute spell, did we? Iron in the gold.” — answered by re-teaching later (`#15041`/`#15046`, tc-02).
- `#13772` Sybil→Astra: “So from my perspective, Astra, you just casually opened that master lock without any assistance, and then you two stood there and talked, and then you used your expert spell. So the spell wasn't necessary, you were able to just bl…” — the player reconstructs the true action sequence from memory of watching; no row preserves it.
- `#17893` Sybil→Laurel: “Was it a Draugr Lord? I don't see him.” → `#17894` Laurel: “Astra's got me patched and… wait — the potions still working!”
- Related player observation reports: `#11914` (tc-08), `#4149` (tc-08).

## Observable notes

- Contrast: `#17957` is the only hand-off in the family that produced an item row; tc-04/tc-05 asks never did, and their outcomes stayed unknown until someone spoke or the player looked.
- Dumps: `.stage/curated2.txt` (ghost-chain window `#17932`–`#17960`), `.stage/curated.txt`.

## Analysis

**Verdict:** Partially in scope. The case is a *state* problem and the loops are an *intent* system — but verified loop dispatches are precisely where reliable state comes from, and today the only query engine is dialogue with the player. The journal interrogation (`#17953`–`#17959`) needed him to interrogate Astra, and the answer she volunteered had no backing row (the pocketing was never recorded; only the hand-off `#17957` is ground truth). The loops can make loop-produced state queryable without anyone asking.

**How the loops help**

- Every verified dispatch is a fact: the tome moved, the spell was learned, the party is ghosted. → Emit these as **world-knowledge writes** (`AddWorldKnowledge` ✅ PSC:998 — party-level, condition-injected into future prompts) as a byproduct of the verify pass; the recall gate (✅ `memory_recall_gate.prompt`) then carries state answers *before* the question.
- At P4 the board's own SQLite (implementation-options §1.1) is externally readable — "who holds what, what happened to my asks" becomes a dashboard question instead of an in-game interrogation.
- Replay of `#17953`: the pocketing predates the loops and stays dark; but the hand-off and read-aloud from here would leave loop-verified state, so Astra's answer could be grounded instead of self-reported.

**Holes & proposed modifications**

1. **Facts must not expire like intents.** The cleanup pass deletes resolved rows; state living only in the ledger would be deleted by the janitor exactly when the player asks about it next week. → Facts belong in world knowledge (durable, engine-read) while the ledger keeps its own lifecycle rows; at P4 a `fact` kind with age-based (not resolution-based) expiry may join the DB schema if wanted.
2. **Pre-loop state stays dark** (the pocketed journal, the telekinesis throw `#17706`, unattributed inventory spells `#7851`). Out of remit; P4 state queries (tc-03 hole 2) narrow the darkness without closing it. Do not promise "the loop knows everything that happened."
3. **Answer discipline:** NPC answers grounded in loop-written world knowledge are claims *the loop verified* — phrase the writes with provenance ("the ledger observed…") so recall distinguishes verified fact from NPC memory text (tc-09's pool).

**Detailed flow — proposed design (state question answered from grounded loop state)**

```mermaid
sequenceDiagram
    autonumber
    participant W as Worker tick
    participant L as Ledger
    participant G as World knowledge store
    participant P as Player
    participant D as dialogue_response (Astra)
    Note over W,L: earlier - hand-off verify pass
    W->>L: note verified: Scorched Journal handed to Wilhelm
    W->>G: fact write via AddWorldKnowledge, with provenance (ledger observed)
    Note over P,D: later - the question
    P->>D: "Does one of you have the journal?"
    D->>G: recall gate renders the durable fact into the prompt
    D-->>P: grounded answer from loop-verified state - no improvised pocketing claim
```

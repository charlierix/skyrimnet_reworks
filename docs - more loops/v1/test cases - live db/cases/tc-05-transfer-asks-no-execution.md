# TC-05 — Single transfer asks (tomes, gold): ask → silence

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Even single-action, single-follower hand-offs (“take this spell tome from me”) produced no item events within the check window. The channels work elsewhere in the DB (`item_given` 142, `gold_given` 9), so these are not logging gaps — the ask simply never converts into an action row, and nothing re-attempts it.

> NOTE: some of these are false negatives, the action probably did happen, but didn't survive long term storage.  but examples of stt complaining about needing to try again are failures that I'd like to tackle with the worker loop seeing that intent was talked about, but no action fired

## Examples

All verified NONE within +1 game-day (`.stage/verify_followthrough.txt`):

- `#13263` Sybil→Astra: “Before I forget Astra, I found this spell tome Consecrate Dead. Go ahead and take it from me.” → no `item_taken_from_player`; the spell never gets learned (teach-style `spell_learned` rows exist only for dialogue teaching sessions, tc-02).
- `#13907` Sybil→Maelia: “Yep, just take a spell tome burning touch.” → NONE.
- Gold split `#4419` (also cited in tc-01): “…each of you take 1,000. You go ahead and start first, Astra. Take 1,000 gold off of me.” → NONE.
- Ask→failure pair: `#7816` “Try again, Malia. Less talking. Just take the axe.” followed by failure `#7824` “Astra doesn't have Dwarven War Axe for Sybil to give - no 'Dwarven War Axe'…” — the transfer is asked twice and still no movement row lands.
- Cross-follower relays fail the same way: `#11311` “Astra doesn't have Wrothgarian rum for Laurel to give…”; `#15207` “Maelia doesn't have wrapped pouch of fire salts for Astra to give…”

## Observable notes

The channel is proven: `#353` “Eirid gave Sweet Roll to Sybil”; `#1215` “Sybil gave Barkeeper's Clothes to Michelle”; `#971` “Isabelle Rolaine took Letter from Isabelle from Sybil”; `#57`-area gold rows “Michelle gave 10 gold to Haran”. Direct asks to the party just do not reliably produce them.

Dumps: `.stage/verify_followthrough.txt`, `.stage/failure_events.txt`.

## Analysis

**Verdict:** In scope — the worker's purest case: single follower, single action, stated intent, no evidence, no retry. No thinker needed. The design's mismatch rule (implementation-options §5) exists for exactly this shape, and the DB confirms the gap while proving the channels work elsewhere (`item_given` 142, `gold_given` 9).

**How the loops help**

- The ask (`#13263`, `#13907`, `#4419`) opens a note; disposition = execute; `ExecuteAction` + cooldown (⚠️ Q3 eligibility semantics) attempts the transfer; the next tick verifies from item-move rows at P2, or from actor *inventory state* at P4 — which turns "absence of a row" into an actual answer.
- Ask→failure pairs (`#7816`→`#7824` Dwarven War Axe, `#11311` rum relay, `#15207` fire salts relay) become `failed` notes *with the engine's reason* instead of silent dead ends: the one-line persistent event keeps future dialogue honest ("I don't have it to give") instead of letting NPCs re-promise.

**Holes & proposed modifications**

1. **False negatives (user note + README caveat):** the action may have happened without a surviving row, so blind re-execution risks double-takes and bogus failure records. → Prefer state over absence wherever possible (P4 inventory query via the C++ query headers); at P2/P3 cap this class at one re-attempt and require a **variation** for any re-dispatch (different action, or the nudge-through-head path) — consistent with tc-01/tc-03's claim-class policy.
2. **The `failed → open` requeue as designed retries the identical action.** → Add a variation-or-nudge requirement on requeue, nudge-first for the transfer class (a "did the tome make it to you?" `GenerateNPCThought` resolves ambiguity in-character and cheaply): success and failure both resolve through dialogue instead of blind executor loops.
3. **Eligibility pre-check before spending a dispatch.** the same "doesn't have X to give" rules that produced the failure rows will bounce the executor too (⚠️ Q3). → Check eligibility (eligible-actions view / Q3 probe outcome) before dispatch; ineligible → `failed` with reason immediately, no retry burn on a structurally impossible transfer.

**Detailed flow — proposed design**

```mermaid
sequenceDiagram
    autonumber
    participant Pl as Player
    participant W as Worker tick
    participant L as Ledger
    participant Ex as Executor
    participant N as Nudge channel
    Pl->>W: (dialogue event) "Take the spell tome from me."
    Note over W: tick 1
    W->>L: note open (transfer tome, class item-move)
    W->>Ex: eligibility pre-check (Q3) then ExecuteAction
    Note over W: tick 2 - verify pass
    alt item-move evidence row
        L->>L: verified - cleanup
    else no row - P4 inventory state query
        alt actor holds the tome
            L->>L: verified-weak (state, not event) - cleanup
        else not held
            L->>L: failed with engine reason
            W->>N: variation requeue: nudge first (think about completing the hand-off)
            Note over N: dialogue resolves success or failure in character
            W->>L: still nothing by TTL - expire loud: one-liner event + world-knowledge write
        end
    end
```

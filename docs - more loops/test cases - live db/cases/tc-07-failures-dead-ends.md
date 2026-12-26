# TC-07 — Recorded action failures as dead ends (incl. cast fizzles)

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

148 failure rows across 14 sub-classes (item_not_found 29, take_item_failed 22, item_purchase_failed 20, container_unreachable 15, item_give_failed 14, item_unreachable 14, container_not_found 12, corpse_unreachable 11, …). 18 rows sampled across all major sub-classes: **zero retries within ≤2 game-days by the same actor** in every case (`.stage/verify_failretry.txt`). Failures get written to the log and then nothing works them: no re-attempt, no re-route, no closure — the player notices by eye or not at all.

> NOTE: some of those failures may be legitimate.  though a loop trying a couple different variations before giving up would be more robust.  failed spells may also be valid - novice casting expert spells have a probability of success

## Examples

### Failed searches (retry ≤2d = 0 each)

- `#3687` “Astra couldn't find a Burial Urn nearby”; `#3720` “Astra couldn't find a Coffin nearby”; `#4168` “Maelia couldn't find a Urn nearby”; `#4263` “Maelia couldn't find a chest nearby”.
- `#4189` “Laurel couldn't find any Potion of Healing nearby”; `#7199` “Maelia couldn't find any Gold nearby”; `#5255` “Astra couldn't find any Spell Tome: Repel Undead nearby”.

### Failed takes / reaches

- `#4961` “Astra couldn't find Letter from Jarl of Falkreath in Sybil's inventory…”; `#3042` “Laurel couldn't find one-hand sword, two-hand sword in Sybil's inventory…”; `#5647` “Laurel couldn't reach Sybil to take Forsworn Arrow”; `#6420` “Astra couldn't reach Arvel the Swift to take Arvel's journal, Golden Claw”.

### Cast fizzles — attempt logged, nothing follows

- `#17638` narration: “Maelia doesn't know the spell 'Disguise - Ghost'.” → practice `#17640` “*Maelia sweeps a hand through the casting motion — nothing, not even a flicker.*…”
- `#17817` narration: “Maelia tries to cast Firebolt, but the spell will not come: nothing is cast.” → `#17829` “Spell fizzled on me — pike it is, then!”
- `#17849` narration: “Maelia gathers Conjure Flame Atronach but cannot loose it, and lets the magic g…” → `#17850` “Twice in one barrow — Firebolt, now the atronach. Word to the wise: don't plan around my fire tonight…” — the failure pattern ends up as small-talk instead of a re-routed attempt.

### Actor concentration

Top (type, actor) pairs: item_not_found Laurel 14 and Astra 9; container_not_found Astra 8; take_item_failed Astra 8; container_unreachable Astra 8; item_purchase_failed Kerah 7, Keerava 4 (market runs ending in nothing).

## Observable notes

- Dumps: `.stage/failure_events.txt` (148 rows with player-line context where found), `.stage/failure_counts.txt`, `.stage/verify_failretry.txt`.

## Analysis

**Verdict:** In scope — the failure-handling half the design promises (`failed → open` requeue with bounded retries, workflow §5) and this DB is what its absence looks like: 148 failure rows, 18 sampled across sub-classes, **0 retries in ≤2 game-days** — failures get written, then worked by no one. The user's note is the policy in one line: a loop trying a couple different variations before giving up, while legitimate failures stay legitimate.

**How the loops help**

- The next-tick evidence pass converts both symptom classes into notes with a disposition: engine failure rows (`#7824`, container_unreachable, …) land as `failed`-with-reason, and the silent no-evidence family (tc-05) surfaces without waiting for the player's eyes (tc-08).
- Cast fizzles (`#17638`/`#17640`, `#17817`, `#17849`) gain closure: dispatch attempts are cooldown-aware and Q3-checkable, and the give-up outcome writes the knowledge the party currently only gets as throwaway small-talk (`#17829`/`#17850`) — future dialogue stops planning around a spell that failed twice tonight.

**Holes & proposed modifications**

1. **`failed → open` as drawn retries the identical action** — it re-hits the same wall and burns cooldowns. → Replace with a **variation ladder**: every requeue must change something (different action, different args, execute→nudge downgrade, eligibility re-check); N variations (default 2) then expire loud. Exactly the note's "try a couple different variations before giving up."
2. **No retryable-vs-legitimate distinction.** Much of the 148 is *structural*: `item_not_found`/`container_unreachable` (the object isn't there) and probability fizzles (novice casting expert spells). Retrying those is worse than nothing. → Classify on intake: **structural** skips the ladder and fails loud immediately (+ world-knowledge write when party-relevant: "Maelia lacks Firebolt"); **transient** (reachability that changes, contested target) walks the ladder. The Q3 eligibility pre-check (tc-05) catches most of the structural class *before* dispatch.
3. **Successful casts never produce rows** — only fizzles plus `spell_learned`/`spell_studied`/`spell_transfer_failed` exist in this vocabulary. A verify pass requiring cast rows would re-dispatch casts that worked. → Casts verify as evidence-class `claim` (contemporaneous narration/speech, tc-01 policy), or via P4 state queries; the probability case stays bounded by one attempt per variation.
4. Out of remit: `item_purchase_failed` vendor runs (Kerah 7, Keerava 4) — not roster followers; the roster gate rightly excludes them.

**Detailed flow — proposed design (the failure-working ladder)**

```mermaid
flowchart TD
    A["tick evidence pass"] --> B{"failure found?"}
    B -->|"engine failure row"| C["classify: structural or transient"]
    B -->|"intent with no evidence"| C
    C -->|"structural"| D["fail loud: one-liner event plus world knowledge when party-relevant"]
    C -->|"transient"| E{"variations left, default 2?"}
    E -->|"yes"| F["requeue changed: other action or args, execute-to-nudge downgrade, or eligibility re-check"]
    F --> G["dispatch, cooldown-aware"]
    G --> H["next tick: verify"]
    H --> B
    E -->|"no"| D
    D --> I["resolved; cleanup pass deletes"]
```

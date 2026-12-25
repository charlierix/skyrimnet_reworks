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

(later)

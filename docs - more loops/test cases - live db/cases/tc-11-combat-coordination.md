# TC-11 — Multi-follower combat imperatives, follow-through untraceable

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Combat repeatedly produces imperatives naming two or three followers at once (“Hold still, both of you”, “Astra, Maelia, keep that thing busy”). Compliance is untraceable in the log: there is no position/hold event channel, and the event vocabulary contains no successful-cast row at all — only `spell_learned`, `spell_studied`, `spell_transfer_failed`. NPC-to-NPC combat pinball exists in dialogue, but whether a player multi-order reached every named follower is unknowable from rows; only speech promises and the two logged fizzles stand in for evidence.

> NOTE: combat is mostly out of scope for these loops.  their bodies are controlled by scripts for most of it, so they talk and talk, but the scripts just do what they do.  adding more calls in a loop won't change the scripted behaviors

## Examples

### Player multi-target imperatives (party-relevant, from `#3292`–`#4117`)

- `#3292` Sybil→Laurel(+Maelia): “It's down — it's finally down! Laurel, stay with me, don't you dare bleed out on that floor. Maelia's hurt too. Hold still, both of you.”
- `#3423` Sybil→Maelia(+Astra): “Astra, hold on — the Light's on you, just breathe through it. Maelia, keep that axe busy, she's still down!”
- `#3662` Sybil→Astra(+both): “Down he goes! Maelia, take that ankle now — Astra, keep that shard in his face! I'll finish the second one!”
- `#3753` Sybil→Laurel(+Astra): “Got you, Laurel — stay down a breath, my healing's on you. Astra, that husk needs to be between us and Saerek's blade right now, not after!”
- `#4117` Sybil→Laurel(all three named): “Laurel! Hold on — I'm on you! Astra, Maelia, keep that thing busy while I get her up!”
- `#4067` Sybil→Maelia(+Laurel): “Hold still, Maelia — healing's coming through ye now! Laurel's got the Scourge reeling, so keep your head down and let me work!”

### Compliance exists only as speech

- `#17873` Laurel: “Staying down — but I'm bleeding badly. Someone get healing on me!” → `#17874` Astra: “Hold still — I'm out of magicka, so take my hands and a potion instead!”
- `#17797` Laurel: “Got it — stepping right, loose when I'm clear!” · `#17799` Laurel: “Holding — finish it before the atronach gets ideas!”
- `#17726` Astra: “On it — axe is in, keep your shield up and breathe!” (answering Maelia's `#17725`)

### The only machine-readable combat-action traces for party members are failures

- `#17817` narration: “Maelia tries to cast Firebolt, but the spell will not come: nothing is cast.”
- `#17849` narration: “Maelia gathers Conjure Flame Atronach but cannot loose it, and lets the magic g…”
- Successful casts never produce rows anywhere in the playthrough — a cast that worked is visible only if the follower volunteers it in speech (e.g. `#17744` “Firebolt's flying, keep clear of the line!”).

## Observable notes

- Event vocabulary check: no cast-success event type exists; outcome-ish channels (`death` 716, `combat_spoils` 93, `trap_hit` 68) log world outcomes, not order compliance.
- Dumps: `.stage/curated2.txt` (ghost-chain window), `.stage/multicast_party.txt`, `.stage/multicast_hits.txt`.

## Analysis

**Verdict:** Out of scope per the user's note — combat bodies are script-driven, and the design already suppresses the loops in combat (workflow §6 knob). Neither extra calls nor a ledger changes what the scripts do; compliance lines (`#17873`, `#17797`) are characters talking, not a channel verification could close. Same reasoning as tc-06's combat cases, applied to every multi-target imperative here.

**Nuggets worth salvaging to the valid analyses** (not worth new open-question entries):

- The event vocabulary has **no cast-success rows at all** (only fizzles plus `spell_learned`/`spell_studied`/`spell_transfer_failed`). Any evidence map must never plan on cast rows — casts verify as class `claim` (absorbed in tc-01) or via P4 state queries (absorbed as tc-07 hole 3).
- `combat_spoils`/`death` rows are the only machine-readable combat outcomes; a *post-combat* worker digest (after-action notes into world knowledge after the suppression window) is a possible P4 nicety but outside this design's remit — parked unless wanted.

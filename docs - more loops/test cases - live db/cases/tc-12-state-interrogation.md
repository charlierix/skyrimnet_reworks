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

(later)

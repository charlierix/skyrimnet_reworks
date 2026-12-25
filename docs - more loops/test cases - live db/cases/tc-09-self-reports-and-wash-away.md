# TC-09 — Self-reported history vs. missing event rows

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Two integrity problems make party history hard to reconstruct from the DB. (1) Followers narrate past actions (sleeping, reading, watching, being given things) that never produced event rows — the claim is the only record. (2) Reference breakage: 10 rows across `memories` and `diary_entries` carry `related_event_ids` pointing at event ids that no longer exist in `events` — durable text survives while its cited evidence is gone (log trimming or id faults; the visible effect is identical).

## Examples

### Self-reports with no underlying rows

(The sleep channel itself never fires for followers — tc-03; the reading channel likewise — tc-04.)

- `#10962` Laurel (20th of Frost Fall, 7:23 AM): “Ha — you worked that while we slept? Good on you. Let me feel what it does before we march. *Laurel pulls the Falm…” — a while-we-slept claim; no sleep rows exist for any of them.
- `#16495` Astra (9th of Sun's Dusk, 9:30 AM): “…t there on the tomb floor. She gave me a couple of her books and took first watch while I slept. Not every barrow gra…” — a compound claim (give + watch + sleep), no rows for any part.
- `#11756` Laurel (23rd of Frost Fall, 12:25 PM): “Ready — slept like a stone and the tome's got three hours left, which I'll chew through on quiet stretches of the…” — sleep + reading a tome, no rows.
- `#2120` Maelia (1st of Hearthfire, 1:19 PM): “…ed with belts, gloves, cloaks, and two pairs of heels — you raided a whole armory while I slept. Let me try some on.”
- `#15464`/`#15471` Maelia (4th of Sun's Dusk): “I'll read the dialogue copy now…” / “I asked to read it, and the stew can outlast a verdict…” — reading claims around a book that has no event trail.

### Dangling `related_event_ids` — text outlives its evidence

All verified against the live `events` table (dumps: `.stage/dangling_detail.txt`):

- memories `#271` missing event `#2284`: “Offered my thigh as her touch-test; got 'some other time, still very new.' Not cold — honest, and the not-…”
- memories `#612` missing `#1701344288`: “At Blind Cliff Cave (Waterside) in The Reach, Sybil tested her game's arousal event on me—it hit as raw want…”
- memories `#673` missing `#5724`: “We ride Kibell's carriage from Markarth to Whiterun, and at the stables Laurel needles me over our thirty-three Forswor…”
- memories `#751` missing `#6166`: “Bled on my knees begging Sybil while she chatted candlelight and looted arrows — then my wounds closed unl…”
- memories `#1546` missing `#13329`: “Ward down under my hammer, arrow through the gap — one Thalmor credited properly to my hand, no dead man…”
- memories `#1600` missing `#14024`: “Quarter past eleven, same wide hall. The last of them hung back where no blade could reach…”
- Mirror rows in `diary_entries`: `#44`, `#233`, `#573`, `#601` carry the same missing ids (diary text mirrors memory text in these cases).

## Observable notes

- `memories`: 2,165 rows holding 74,822 event references — 6 dangling. `diary_entries`: 809 rows holding 28,609 references — 4 dangling. Wash-away is rare per reference, but where it occurs the affected claims are exactly the vivid, cited kind above.
- Memories per party member: Astra 577, Laurel 571, Maelia 439 — the claims accumulate faster than any evidence channel behind them.

## Analysis

(later)

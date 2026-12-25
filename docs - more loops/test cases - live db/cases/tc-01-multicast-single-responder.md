# TC-01 — Group command, single responder

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Player issues one line addressed to the whole party (or naming two followers). Only the follower the dialogue selector picked answers or acts; the rest are silent and nothing else happens. Getting every follower to actually fire the requested action required one-by-one re-prompts. The “Ghost Up” sequence at Wilhelm's inn is the cleanest instance; two in-combat group cast-asks show the same shape with zero casts from anyone; a group gold-split ask evaporates entirely.

## Examples

### “Ghost Up” at the inn (Middas, 12th of Sun's Dusk, 3:25–4:00 AM)

- `#17932` Sybil→Astra: “Alright, Ghost Up!” → `#17933` Astra alone: “Ghost squad, assembled — and apparently the disguise doesn't just make me look dead…” No trace from Maelia or Laurel.
- Player must re-prompt individually:
  - `#17934` Sybil→Laurel: “Laurel, you want to ghost up? Maelia, ghost up?” → `#17935` Laurel: “Sure, why not — three spirits walking into Wilhelm's at three in the morning…”
  - `#17936` Sybil→Maelia: “Maelia?” → `#17937` Maelia: “Aye, ghost me up — fair warning though, I learned this off you barely a day ago, same as Laurel…”
  - `#17938` Sybil→Astra: “Astra, you may want to reapply so it doesn't wear off early.” → `#17939` Astra: “Reapplying now…”
- Net: four commands plus a reapply nudge to get all three followers acting. No activation event rows exist for anyone — “acting” is only visible as NPC self-narration (e.g. `#17926` Astra: “*Half-transparent, Astra drifts a step toward the iron door.*…”).

### Group freeze-cast asks in the barrow (Tirdas, 11th of Sun's Dusk)

- `#17671` Sybil→Maelia: “Can you guys try Freeze Nearby Draugr?” → `#17672` Maelia alone: “Don't know that one — my Soothe's already got them drowsy, hit them now!” No cast row from anyone.
- `#17818` Sybil→Laurel: “Can you guys please try to freeze him? Like we spent all this time…” → `#17820` Laurel: “No frost in my pocket — it's fire and sun with me! Roasting it where it stands!” No cast rows; the miss is acknowledged later: `#17834` Laurel: “Crushed by a rockfall before anyone could frost it — the barrow heard your request and took it literally.”

### Group gold split (Tirdas, 9th of Hearthfire, 1:24 AM)

- `#4419` Sybil→Astra: “Well, let's solve the gold problem right now. I'm holding like 3,200 gold, so each of you take 1,000. You go ahead and start first, Astra. Take 1,000 gold off of me.”
- Checked +1 game-day: no `item_taken_from_player` / `gold_given` / related row by any party member. The ask evaporates (the `gold_given` channel does fire elsewhere in this DB, so it is not a logging gap).

## Observable notes

- Detector pass: 249 party-directed group-address lines this playthrough; 247 had no party reply inside the detector window (~4.8 game-hours, same location). Most hits are chatter; the command-shaped ones above are the sharp instances.
- Dumps: `.stage/multicast_party.txt`, `.stage/multicast_hits.txt`, `.stage/ghost_player_lines.txt`.

## Analysis

(later)

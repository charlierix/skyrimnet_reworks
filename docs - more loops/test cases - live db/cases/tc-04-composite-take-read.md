# TC-04 — Composite ask: one line, two actions (“take it and read it”)

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

A single player line orders two actions: take a written item from the player (or a corpse), then read it. In every logged instance **neither** the item movement **nor** a follower `book_read` row followed. `book_read` fires only for the player in this build (78 rows across the playthrough; followers 0, ever). The “read” half survives only as NPC narration or nothing at all — one description, two actions, and the second action has no trace.

> NOTE: my biggest issue is the lack of action chaining.  I talk to them, they loot the book.  I then have to talk to them so that they read the book.  this is because dialogue response can only do one action at the end (first time is loot, second time is read).  this is where I want the smaller loop running regularly to see that the loot occurred, but the initial intent of taking AND reading is only half complete.  so the loop can either directly kick off the second action, or call the thinker to figure out the action

## Examples

All verified: no item move and no follower `book_read` within +1 game-day (`.stage/verify_followthrough.txt`).

- `#4959` Sybil→Astra (7:40 AM): “Go ahead and take it from me and read it. Every playthrough, it's the same thing. He's just…”
- `#10132` Sybil→Laurel (5:37 PM): “Take it and read it. That's why I did it, because you weren't grabbing it off the rock.”
- `#13362` Sybil→Astra (9:29 PM): “I read it, but I didn't take it, so you could take it off the corpse.” — the player had already done the read half himself; the take+read relay to Astra still produced nothing.
- `#13370` Sybil→Astra (10:08 PM): “…You were talking about looting the bo…” (pipeline conversation, no chain follows).
- `#16491` Sybil→Astra (9:22 AM): “Now that we're out of earshot, you should probably read that book before giving Windhelm too…”
- `#17627` Sybil→Maelia (2:27 PM): “If we do it the quest way, we need to read his journal, take it back to that innkeeper, th…”
- Document interludes, same no-chain pattern: `#11257`, `#11290`.
- Intent-only variants: `#5257` Astra “…Give it here; I'll read it before the next dra…”; `#9773` Laurel “…a hunter's journal lying by the bedroll here… I'll read it while your voice…”

### Contrast — the only completed written-item chain

The journal interrogation (tc-12, `#17953`–`#17959`) did complete: single action (hand-off `#17957` “Astra gave Scorched Journal to Wilhelm”), single addressee, then read-aloud `#17959` — after the player explicitly asked who had it. The composite asks above never got even that far.

## Observable notes

- 8 composite asks detected (`.stage/book_composite.txt`); `book_read` rows: Sybil 78, party 0.
- Item-move channels do fire elsewhere (`item_given` 142 rows), so absence here is not a logging gap.
- Dumps: `.stage/book_composite.txt`, `.stage/book_item_events.txt`, `.stage/verify_followthrough.txt`.

## Analysis

(later)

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

(later)

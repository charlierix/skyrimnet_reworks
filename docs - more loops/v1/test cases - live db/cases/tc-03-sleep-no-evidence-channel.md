# TC-03 — Sleep/bed claims: the evidence channel never fires for followers

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

The party constantly talks about sleeping, bedrolls, watches, and inns — but the sleep evidence channel never produces a row for any of them: every `sleep_start`/`sleep_stop` row belongs to the player (11 + 11). Follower rest exists only as self-narration inside dialogue, which cannot be checked against anything, and explicit “go sleep” instructions produce no visible outcome either way — the player is left probing the action vocabulary by trial and error.

## Examples

### Direct instructions, no evidence rows

- `#3036` Sybil→Laurel (Loredas, 6th of Hearthfire, 1:43 AM): “Okay, we'll outfit you next, Laurel. But before I do, if you guys wanted to sleep, now would be a good time. Like I said, time is irrelevant here, but if you wanted to sleep, go for it.” → no sleep rows for anyone.
- `#2343` Sybil→Maelia (Tirdas, 2nd of Hearthfire, 11:44 AM): “It didn't work. So I don't think you can sleep in these. Try one more time. Sit or lay down, I think is the command.” → player reduced to guessing command phrasing; no evidence row either way.
- `#16877` Sybil→Laurel (Morndas, 10th of Sun's Dusk, 6:58 PM): “…if you want we could we could stay here like through the night and then into tomorro…” → no rows.

### Self-narration standing in for events (unverifiable)

- `#17204` Maelia: “Dawn, snow, and Astra still upright in that chair like she never met the bedrolls. I slept, I'm rested, and I'm bor…”
- `#7365` Astra: “Morning, Sybil. The ledgers closed on time, so I slept like a apprentice with a clean conscience — rare currency…”
- `#16461` Laurel: “Morning. I slept better than I earned — the window edge agreed with me, whatever Astra thinks of her diplomacy…”
- `#16495` Astra: “…She gave me a couple of her books and took first watch while I slept. Not every barrow gra…”
- `#8774` Laurel: “Skeptical, are we? Flat gravel, a rock spur at our backs, and I've slept on far worse — watch and learn. Bedrolls up…”
- `#17244` Astra: “Slept like a rock and hit like two — note to self, steal your b…”
- `#11935` Laurel: “A chair it is, then — slept upright in worse, though usually I was at least drunk first…”

## Observable notes

- Party-relevant bed/sleep lines: 396 across the playthrough (`.stage/bed_hits.txt`).
- `sleep_start` by actor: Sybil 11; Maelia / Astra / Laurel 0 — i.e. the channel exists but never fires for followers in this build.

## Analysis

**Verdict:** Partially in scope. The root defect is a missing evidence/action channel for follower sleep (396 bed/sleep lines; `sleep_start`: Sybil 11, followers 0) — that belongs to the game plugin, not the loops, and no loop can create rows that the engine never emits. What the loops legitimately do: stop the churn around unverifiable promises and make the channel's absence durable knowledge instead of a lesson each player re-learns by trial (`#2343` guessing command phrasing at a bedroll).

**How the loops help (bounded)**

- "Go sleep"-type instructions open notes whose evidence-map entry is class `none`. One dispatch attempt (or nudge: `GenerateNPCThought` "try the bedroll"), then the class-`none` policy: no second blind attempt without a *variation*; expire loudly with a one-line persistent event, and write `AddWorldKnowledge` (✅ Papyrus PSC:998, party-level: "bedrolls don't work for us") so future dialogue stops making the promise.
- Follower self-narration of resting (`#17204`, `#16461`, …) stays claim-not-evidence — consistent with the README's rule and tc-08's stance.

**Holes & proposed modifications**

1. **Evidence map needs an explicit `none` class with policy** (shared with tc-01/tc-04) so verification never burns retries on actions that cannot produce rows.
2. **Prefer state queries over absence-of-rows at P4.** `PublicGetRecentEvents` ✅ cannot prove a negative; direct state (rest/attribute) queries from the C++ query headers would turn absence into state — worth adding to the verification queue as a candidate probe.
3. **Keep the remit:** rested-state flavor ("I slept, I'm rested") belongs to the thinker/narration layer; the worker handles explicit instructions only.

**Compact flow — proposed design**

```mermaid
flowchart TD
    A["instruction: go sleep - note open"] --> B["dispatch once (execute or nudge)"]
    B --> C["tick: evidence map says class none"]
    C --> D{"variation available?"}
    D -->|yes| B
    D -->|no| E["expire loud: one-liner event plus world-knowledge write"]
    E --> F["cleanup - dialogue stops re-promising sleep"]
```

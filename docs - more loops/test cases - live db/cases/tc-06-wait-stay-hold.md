# TC-06 — Wait / stay / hold commands without compliance evidence

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

22 wait/stay/follow-shaped commands to party members were detected. Compliance evidence does not exist: the whole DB contains exactly **1** `follower_stays` row (`#6815`, Arvel recruit-retention — not a party command outcome). Positions and holds are never logged, so nobody and nothing could verify “is the party actually holding?” from the event log.

> NOTE: I think these are outside the scope of this loop logic.  when in combat, other scripts are controlling them.  `#3275` is me talking, nothing they have control of.  `#2366` is also just talk

## Examples

- `#3292` Sybil→Laurel+Maelia: “It's down — it's finally down! Laurel, stay with me, don't you dare bleed out on that floor. Maelia's hurt too. Hold still, both of you.” → no rows; the log continues with dialogue only.
- `#17870` Sybil→Laurel: “Laurel, stay down — I'm putting Sun Shards into the Wight Lord!” → `#17873` Laurel: “Staying down — but I'm bleeding badly.” Compliance exists only as speech.
- `#3769` Sybil→Maelia: “…stay behind the husk and don't try s…” → nothing.
- `#3275` (self-directed): “We're a bit out-leveled here. Okay, I'll try to stay behind cover more.” → unverifiable.
- `#2366` (hypothetical framing): “Remember that the game is frozen outside this house. We could literally wait here a week and nothing would change outs…” → no rows.

### Contrast — transitions that ARE logged

“Follow me. I need your help.” `#1890` → `follower_recruited` `#1892` (Maelia) two minutes later. Recruit transitions exist for every party member (`#2726` Astra, `#2730` Laurel, `#6541` Arvel, `#8952` Sapphire). Joining is an event; holding/waiting is not.

## Observable notes

- Dumps: `.stage/follower_cmds.txt` (22 commands), `.stage/curated2.txt` (follower_stays/recruited section).

## Analysis

**Verdict:** Out of scope for these loops, per the user's note — and the design agrees. During combat the followers' bodies are script-driven; the loops explicitly suppress in combat (workflow §6 knob) and no execute/verify the loops could perform would change scripted hold behavior. The residual non-combat "wait here" family has no evidence channel at all (exactly 1 `follower_stays` row in the whole DB, and that one is a recruit-retention artifact, not a command outcome), so a compliance-tracking loop would have nothing to verify and would only add noise. `#3275` (self-directed musing) and `#2366` (hypothetical framing) are not commands in any enforceable sense; `#17870`-type combat holds are the scripts' domain even though the compliance line (`#17873`) is in-character.

**Thin future hook only:** if a P4 state channel ever exists (actor position/stance query from the C++ query headers), "is the party actually holding?" becomes a state *question* the ledger could answer — not an action it enforces. Not worth an open-question entry until such a channel is confirmed.

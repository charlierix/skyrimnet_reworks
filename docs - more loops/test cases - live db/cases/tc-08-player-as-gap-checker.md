# TC-08 — The player manually plays the verify loop

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

The only working gap-check in this playthrough is the player's own eyes: he notices “nothing happened”, re-issues the request, guesses at command phrasing, or re-routes around a broken action. 38 such no-op/verify lines to party members were logged. Every retry impulse originates with the player — the follower-side retry counts in tc-07 are zero everywhere — and every detection required him to be watching at the right moment.

> NOTE: a lot of these are just issues, wouldn't be solved by a loop

## Examples

### Bare no-op detection + retry

- `#2015` Sybil→Maelia: “Nothing happened. Go ahead and try again.”
- `#2140` Sybil→Maelia: “It didn't work. I'm gonna try it.”
- `#2343` Sybil→Maelia: “It didn't work. So I don't think you can sleep in these. Try one more time. Sit or lay down, I think is the command.” — includes vocabulary-guessing (see tc-03).
- `#3906` Sybil→Astra: “Go ahead and try again, Astra. Equip your stuff.”
- `#4427` Sybil→Maelia: “Try again, Maelia.”
- `#6095` Sybil→Laurel: “Go ahead and try again.”
- `#7816` Sybil→Maelia: “Try again, Malia. Less talking. Just take the axe.” → failure row `#7824` 25 minutes later (tc-05).

### Late audits — the check happens days after the ask

- `#9585` Sybil→Laurel: “I see green. We never did the transmute spell, did we? Iron in the gold.” — the transmute lesson surface-check happens days after the event window; then `#9597`: “Nothing Happened. That's unfortunate. I have a feeling that type of spell isn't doable by you.”
- `#4149` Sybil→Laurel: “I don't think I saved after you learned it. You want to try again, Laurel? Learn Conjure, Flame, Atronach?” — the gap is a save/load, discoverable only by the player.
- `#10724` Sybil→Astra: “Still didn't work. It's called conjure, gargoyle, the spell.” → `#10727` “It's not a toam, you have to learn the spell. Condor, gargoyle.” — repeated manual retries plus name-correction before the learning row finally lands (`#10732`).

### Visual inspection standing in for event evidence

- `#11914` Sybil→Laurel: “I saw you crouch down there, Laurel, but nothing happened. I don't know if you failed. Try using your spell first and then unlock it.”
- `#4540` Sybil→Astra: “I timed out. Um, try again. So that house, that guy that was asking about…” — even timeouts are player-timed.
- `#4878` Sybil→Astra: “That didn't work. Yeah, it's all for alchemy. So, magic is pretty basic in this. It's basically how much mana you currently have, and I just looked. You have 135 mana…” — the player reads runtime state (mana) himself and re-plans the cast.
- `#3938` Sybil→Laurel: “Nothing happened when I clicked on it. I'm carrying Sarelek's Skull Key.”

## Observable notes

- 38 retry/no-op player lines to party (detector: didn't-work / nothing-happened / try-again patterns over player-line JSON). Dumps: `.stage/curated2.txt` (retry/no-op section), `.stage/curated.txt` (ghost/cast window: `#9597`, `#10724`, `#11914–#11916`).
- Counterpart: tc-07 shows the actors themselves never retry their failures (0 in samples) — re-attempt pressure exists only here, from the player.

## Analysis

(later)

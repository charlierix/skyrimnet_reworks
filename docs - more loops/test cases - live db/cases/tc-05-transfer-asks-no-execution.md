# TC-05 — Single transfer asks (tomes, gold): ask → silence

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Even single-action, single-follower hand-offs (“take this spell tome from me”) produced no item events within the check window. The channels work elsewhere in the DB (`item_given` 142, `gold_given` 9), so these are not logging gaps — the ask simply never converts into an action row, and nothing re-attempts it.

> NOTE: some of these are false negatives, the action probably did happen, but didn't survive long term storage.  but examples of stt complaining about needing to try again are failures that I'd like to tackle with the worker loop seeing that intent was talked about, but no action fired

## Examples

All verified NONE within +1 game-day (`.stage/verify_followthrough.txt`):

- `#13263` Sybil→Astra: “Before I forget Astra, I found this spell tome Consecrate Dead. Go ahead and take it from me.” → no `item_taken_from_player`; the spell never gets learned (teach-style `spell_learned` rows exist only for dialogue teaching sessions, tc-02).
- `#13907` Sybil→Maelia: “Yep, just take a spell tome burning touch.” → NONE.
- Gold split `#4419` (also cited in tc-01): “…each of you take 1,000. You go ahead and start first, Astra. Take 1,000 gold off of me.” → NONE.
- Ask→failure pair: `#7816` “Try again, Malia. Less talking. Just take the axe.” followed by failure `#7824` “Astra doesn't have Dwarven War Axe for Sybil to give - no 'Dwarven War Axe'…” — the transfer is asked twice and still no movement row lands.
- Cross-follower relays fail the same way: `#11311` “Astra doesn't have Wrothgarian rum for Laurel to give…”; `#15207` “Maelia doesn't have wrapped pouch of fire salts for Astra to give…”

## Observable notes

The channel is proven: `#353` “Eirid gave Sweet Roll to Sybil”; `#1215` “Sybil gave Barkeeper's Clothes to Michelle”; `#971` “Isabelle Rolaine took Letter from Isabelle from Sybil”; `#57`-area gold rows “Michelle gave 10 gold to Haran”. Direct asks to the party just do not reliably produce them.

Dumps: `.stage/verify_followthrough.txt`, `.stage/failure_events.txt`.

## Analysis

(later)

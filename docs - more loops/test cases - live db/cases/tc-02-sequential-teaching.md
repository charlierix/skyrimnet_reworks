# TC-02 — Capability rollout only works one-on-one

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Teaching one spell to the entire party was only ever achieved through consecutive 1-on-1 dialogue sequences — each with its own teach narration, practice round, and `spell_learned` row. Even when the player opened with group wording (“I'll teach you guys…”), the result was a series of individual sessions; no group ask ever produced a group result.

## Examples

### Soothe (three individuals, two mornings)

- `#4863` (Middas, 10th of Hearthfire, 6:35 PM): Astra's own session — “Sybil guided Astra through the foundational Illusion spell, Soothe.”
- `#7114` (Turdas, 18th, 7:46 AM): group opener Sybil→Astra: “I'll teach you guys Soothe. The problem with Fury and Frenzy, I've tried it with other followers. They try to use it like a regular destruction spell and they just blow through their mana.” → followed by separate learn rows same morning: Laurel `#7120` (8:03 AM), Maelia `#7127` (8:21 AM).

### Disguise - Ghost (Tirdas, 11th of Sun's Dusk, 2:55–4:38 PM) — the full chain

- Maelia: `#17632` “Not from me — you're the only spook in the party so far. Teach it to me before we leave, though?” → `#17633` “Go for it. It's called Disguise Ghost.” → teach narration `#17635`; first attempt fails (`#17638` narration: “Maelia doesn't know the spell 'Disguise - Ghost'.”), practice `#17640` (“*Maelia sweeps a hand through the casting motion — nothing, not even a flicker.*…”); learn row `#17639`.
- Laurel, individually prompted: `#17641` “Would you like to learn it, Laurel? Disguise ghost?” → `#17642` → narration `#17643` → learn `#17645`.
- Astra, individually prompted: `#17646` “I show that you learned it. How about you, Astra, Disguised Ghost?” → `#17647` → narration `#17648` → learn `#17651`.
- Practice also one-by-one: `#17654` “You're a ghost, Astra. You want to try Laurel to cast it?” → `#17655`; `#17656`–`#17658` Laurel's attempt; then Maelia invited again `#17660` “Well, you're the only solid looking one left, Maelia. You want to try it?” → `#17662` Astra: “Four for four — the shelf finally held. Whole party…”
- That same night, actually using the spell again needed the TC-01 fan-out (`#17932`–`#17939`).

### Other spells, same shape

- Conjure Gargoyle: `#9808` Laurel (29th of Hearthfire), `#10732` Astra (19th of Frost Fall — only reached after manual retries `#10724`/`#10727`), `#14776` Conjurer Adept. Roughly 20 game-days between the first two.
- Transmute Ore: `#15041` Astra, `#15046` Maelia (2nd of Sun's Dusk), sequential rows.

## Observable notes

- `spell_learned` rows: 44 total, originating from Sybil (tagged to the student in targeting); no group-taught rows exist.
- Dumps: `.stage/ghost_player_lines.txt`, `.stage/ghost_mentions.txt`, `.stage/curated2.txt` (spell_learned section).

## Analysis

(later)

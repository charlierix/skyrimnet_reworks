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

**Verdict:** Partially in scope. The loops can *track* and *verify* a party-wide teaching rollout — that part is loop-friendly — but cannot *conduct* a lesson, by design: the worker never speaks, the thinker doesn't speak either. Each lesson must stay in the normal dialogue flow with the player (and the group wording never producing a group session was partly the engine's single-address limitation that tc-01's fan-out now relieves).

**How the loops help**

- A group opener ("I'll teach you guys Soothe", `#7114`) is a group address: fan-out gives non-addressed followers T2 intents ("learn Soothe"), which become **children of a plan note** — not immediate executions, since teaching waits on the player's sessions.
- `spell_learned` is the cleanest evidence channel in this DB (44 rows, tagged to the student): a plan tracker turns day-spanning rollouts (Conjure Gargoyle: ~20 game-days between Laurel `#9808` and Astra `#10732`, reached only after tc-08's manual retries) into verified progress instead of memory-only claims.
- Stragglers get one legitimate lever: past TTL, a **nudge** ("ask Sybil to finish teaching you Soothe") lands in the follower's memory so the ask resurfaces in later idle dialogue — the NPC requesting, never the loop speaking for the player.

**Holes & proposed modifications**

1. **No ledger structure for multi-part plans.** Notes are flat single intents. → Add a `plan` kind with per-actor children (each a standard-lifecycle note); a child resolves on `spell_learned(actor, spell)` evidence; the parent resolves when all children are terminal.
2. **No "requires the player" disposition.** Dispatch is execute or nudge only. → Add `assistant-needed`: the child stays open across ticks without auto-dispatch; nudge-to-request allowed on a cooldown; expiry produces the loud outcome (one-line persistent event) so an abandoned lesson can't silently wash away (tc-09 shape).
3. Out of the loops' depth by construction: in-lesson mechanics — practice narration, mishandled spell names (`#10724`), the player's save/load gap (`#4149`). Tracker only.

**Detailed flow — proposed design**

> NOTE: getting a parse error in this mermaid diagram

```mermaid
sequenceDiagram
    autonumber
    participant Pl as Player
    participant Dr as dialogue_response (Astra)
    participant Fx as Fan-out layer (same beat)
    participant Tk as Thinker (Maelia, Laurel)
    participant Ld as Ledger (plan note)
    participant Ws as Worker tick (hourly)
    Pl->>Dr: "I'll teach you guys Soothe." (group wording)
    Dr-->>Pl: Astra gets the lesson (teach narration, practice, spell_learned)
    Fx->>Tk: fan-out to Maelia and Laurel (cap 3)
    Tk-->>Ld: intent "learn Soothe" per follower (actor echoed)
    Ld->>Ld: plan note opens, one child per follower (assistant-needed)
    Note over Ws: following ticks, over days
    Ws->>Ld: check spell_learned evidence per child
    Ws->>Ld: child verified on row; TTL stragglers nudged (ask to be taught)
    Ws->>Ld: all children terminal - parent resolved with journal line
```

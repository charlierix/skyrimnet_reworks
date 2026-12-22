# Doctrine packs — LLM-authored heuristics the fast layer executes

Companion docs: [README.md](./README.md) · [combat-internals.md](./combat-internals.md) · [skyrimnet-combat-surfaces.md](./skyrimnet-combat-surfaces.md) · [plugin-sketch.md](./plugin-sketch.md)

## The concept

A **doctrine pack** is a small declarative file per follower (or archetype) that our native interpreter executes at reaction speed. It is how "followers author scripts" becomes real:

- The **authoring tier** (LLM or human) writes the pack.
- The **interpreter** (C++, frame tick) applies it as scoring modifiers and hard gates on top of vanilla behavior.
- No pack → vanilla behavior, untouched.

This is the compression the vision wants: the LLM never runs during a fight — it decides *what the rules are*, once, outside the fight.

## Pack format (sketch — not final)

```yaml
# doctrine/lydia.pack.yaml
npc: "Lydia"              # or archetype: "shield_maiden"
version: 3
author: "lydia-persona"    # who suggested it — provenance only

spells:
  deny: ["Fury"]            # hard gate: interpreter swaps it out this fight
  cast_max_per_fight:
    "Fury": 1               # …or cap instead of outright deny
  prefer:
    - match: { school: conjuration }
      until_magicka_below: 60
    - match: { effect: damage_health, aoe: true }
      when_enemies_at_least: 3

positioning:
  archetype: ranged_holdback  # named profile interpreted natively
  standoff_distance: 500      # units
  retreat_crowd_at: 2         # if ≥2 combatants in melee ring, back off
  switch_melee_if: solo_enemy_low_health

targets:
  priority: [archers, mages]  # scored from weapon/spell reads
  isolate: true               # prefer the target with fewest adjacent allies

reactions:
  base_reaction_ms: 220       # humanizer-style knobs, per doctrine
  mistake_chance: 0.35
  dodge_cooldown_s: 2.5
```

Every block maps to something the interpreter can do deterministically — except target-class reads (⚠️ verify what weapon/spell data is cheaply available per enemy on the game thread).

## Candidate mechanisms (reaction tier)

All need RE verification ⚠️; each is small and independent:

| Complaint | Mechanism | Confidence |
|---|---|---|
| Spell idiocy | at combat start equip the doctrine "opening spell"; when the engine casts a denied/capped spell, swap equipped spell so it can't re-pick it | ⚠️ needs `Actor` equip-spell API confirmation |
| Spell preference | regenerate per-archetype CSTY overrides from the pack (raise/lower style magic scores) | ⚠️ CSTY clone/override path unproven; Combat AI Uncapped proves style-only changes ship as data ⚠️ |
| Melee auger | standoff: hold distance band via movement commands for ranged profiles; borrow combat-ai-ng's backoff/advance executors as reference ✅ | medium — executor code exists in reference ✅, ranged variant ⚠️ |
| Crowd | enemy-count feature (combat-ai-ng already computes group numbers ✅) gates aggressive actions | high |
| Target pick | re-select target when the isolation rule fires | ⚠️ engine target ownership unexamined (`CombatController` target path) |

Honest fallback note: several of these are approximable *without* the DLL — an ESP with archetype combat styles, a Papyrus quest script ticking 1×/s doing spell swaps. Slower and cruder, but zero toolchain risk; the DLL makes them exact and frame-accurate. Phase ordering in [plugin-sketch.md](./plugin-sketch.md) reflects this.

## Tactical tier — decisions at pivots (v12)

The interpreter is blind to *quality judgment*; the decision model adds it at pivots only. Templates live in our plugin's `prompts/decisions/` ✅ (v12 contract):

| Pivot | Template sketch | Native fallback (`no_decisions_route` ✅) |
|---|---|---|
| combat start | `combat/doctrine_mode` — choice: `hold_ranged` / `skirmish` / `frontline` / `protect_player` | archetype default from pack |
| enemy-count change while multiple | `combat/focus_target` — choice over visible enemies | pack `targets.priority` heuristic |
| magicka starved | noul: keep reserving for the signature spell? | deny casting until regen threshold |

The returned probabilities can seed the interpreter's scoring (ask once, act many — ⚠️ tune the cache against fight length).

## Authoring tier — the loop

1. **Observe.** DLL aggregates hits dealt/taken, spells cast, distance violations, near-deaths — via event-callback aggregation (our own Battle Summaries ⚠️→✅). At fight end, one factual summary string per follower.
2. **Suggest.** The follower reacts in persona. In-game path: a trigger on combat end emits an `npc_thought` / dialogue line ("I should keep my distance next time") ✅ trigger response types include `npc_thought` (`docs - plugin/README.md`).
3. **Author.** The authoring LLM — in-game via `PublicSendCustomPromptToLLM` with the summary + persona + current pack as context, or the external A0 authoring agent — produces a pack (or diff).
4. **Validate.** Schema check, fail-closed: invalid pack → vanilla behavior + log entry. No half-loaded doctrine.
5. **Deliver.** User approval (MCM / dialogue option ⚠️ design choice), file written under the plugin's data folder, hot-reloaded.
6. **External path.** This workspace can author packs offline and ship them inside release content — the in-game loop exists for play-time adaptation, not the only route.

Persistence stance ⚠️: packs are content-like files (stable across saves); per-fight aggregates stay runtime. Revisit save-bound doctrine state only if a real need appears.
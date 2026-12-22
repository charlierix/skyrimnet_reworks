# Combat AI Rework — what's possible

Companion docs:

- [combat-internals.md](./combat-internals.md) — how vanilla combat behaves today, what EnhancedCombatAI (combat-ai-ng) proves about hooking it, and the ecosystem's evidence
- [skyrimnet-combat-surfaces.md](./skyrimnet-combat-surfaces.md) — every SkyrimNet surface a combat plugin can use, with a timing budget for each
- [combat-doctrine-packs.md](./combat-doctrine-packs.md) — the "script pack" concept: LLM-authored combat doctrine that the fast layer executes
- [plugin-sketch.md](./plugin-sketch.md) — concrete MVP architecture and build phases for a first plugin

**Verification convention:** ✅ = verified in a listed local source. ⚠️ = user-reported or must be confirmed in-game / in RE sources before relying on it. Same convention as [docs - plugin/README.md](../docs%20-%20plugin/README.md).

---

## The idea (distilled)

Combat stays **scripted and vanilla-shaped** — no real-time LLM anywhere. We add hooks for three speeds of brain:

| Tier | Latency budget | Brain | Decides |
|---|---|---|---|
| **Reaction** | per frame / swing, < 100 ms | native C++ heuristics + doctrine-pack rules | spacing, spell gating, target focus, crowd avoidance |
| **Tactical** | moments, ~0.5–2 s ⚠️ (measure in-game) | SkyrimNet decision model (`PublicSendCustomDecisionToLLM`, v12) | doctrine mode at combat start, opening spell, focus target when outnumbered |
| **Authoring** | out of combat, minutes | LLM — in-game via v8 custom prompts, or the external authoring agent (this workspace) | revise doctrine packs from battle summaries + follower suggestions |

LLMs are too slow to react in real time but excellent at scripting heuristics — so the authoring tier *compiles* into doctrine packs the native tier executes. Decision models fill the middle: typed choices with probabilities, cheap enough to run at the handful of moments a fight actually pivots.

## The two concrete complaints any design must fix

1. **Spell idiocy.** Standard spell logic gravitates to lowest-cost casts, so a Fury spell gets spammed like a fireball (⚠️ user-observed; the engine-side selection mechanism is not yet located in our sources). Fast tier needs explicit spell deny/cap/prefer tables; tactical tier picks the *opening* spell deliberately.
2. **Melee auger.** Once engaged, followers close and brawl inside the crowd instead of hanging back and isolating one enemy. EnhancedCombatAI proves a post-hook layer can control spacing/backoff natively ✅ (`sources/combat-ai-ng/HOOK_PATTERN_EXPLANATION.md`), while its advanced movement pathing is melee-only ✅ (`src/ActionExecutor.cpp` L372) — ranged standoff is exactly our open ground.

## Design spine

- **Vanilla stays in charge of execution.** We influence decisions by adjusting inputs the engine respects (combat styles, equipped spells, movement commands) rather than replacing the AI stack — the post-hook "enhance, don't replace" philosophy ✅ (`HOOK_PATTERN_EXPLANATION.md`).
- **No follower record edits.** Per-NPC behavior arrives at runtime (doctrine packs, style overrides, spell swaps); follower ESPs stay untouched.
- **Fallback is vanilla.** No pack loaded → the hook layer observes and intervenes in nothing.
- **SkyrimNet side ships as a content plugin**, same artifact family as `docs - plugin/`: manifest, `prompts/decisions/`, triggers, settings — plus our SKSE DLL beside it. AgencyEngine is the working exemplar of the combined shape ✅ (`sources/AgencyEngine-v0.11.1/`).

## Sources of truth

| What | Where |
|---|---|
| Combat hook evidence | `sources/combat-ai-ng/` (HOOK_PATTERN_EXPLANATION.md, Hooks.cpp, DecisionMatrix.cpp, INI template) |
| SkyrimNet C++ API 1.4.2-rc1 | `sources/SkyrimNet-1.4.2-rc1-dev-tools/CppAPI/PublicAPI.h` |
| Shipped decision templates | `sources/SkyrimNet-GamePlugin-1.4.2-rc1/plugins/skyrimnet/base/prompts/decisions/` |
| Trigger/action workflows | `sources/SkyrimNet-1.4.2-rc1-dev-tools/docs/modding/` |
| Papyrus surface | `sources/SkyrimNet-GamePlugin-1.4.2-rc1/Source/Scripts/SkyrimNetApi.psc` |
| OKF concept bundles | `okf/skyrimnet-1.4.2-rc1/`, `okf/skyrimnet-gameplugin-1.4.2-rc1/`, `okf/agencyengine-0.11.1/` |
| MCP (in-game, port 8889) | `get_monitored_events`, `get_decorators`, `validate_custom_*` — source of truth for anything live |

MCP is the source of truth for live event shapes, decorator names and function signatures; source files may be stale.
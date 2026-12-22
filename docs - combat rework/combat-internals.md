# Combat internals — vanilla behavior, EnhancedCombatAI evidence, ecosystem

Companion docs: [README.md](./README.md) · [skyrimnet-combat-surfaces.md](./skyrimnet-combat-surfaces.md) · [combat-doctrine-packs.md](./combat-doctrine-packs.md) · [plugin-sketch.md](./plugin-sketch.md)

## What the engine does today

| Area | Behavior | Evidence |
|---|---|---|
| Combat styles (CSTY) | Per-style probability knobs drive aggression, approach, magic/ranged likelihoods. combat-ai-ng reads and enhances them, e.g. `style->generalData.magicScoreMult` | ✅ `sources/combat-ai-ng/src/CombatStyleEnhancer.cpp` L80 + `COMBAT_STYLE_ENHANCEMENT.md`; full CSTY field walk ⚠️ needs CK/RE inspection |
| Spell selection | Gravitates to cheapest casts; a Fury spell gets spammed like an attack spell | ⚠️ user-observed; engine mechanism not yet located in our sources — candidate RE paths (CombatMagic / CombatController) unexamined |
| Engagement | Followers close to melee and brawl in the crowd once engaged | ⚠️ user-observed; consistent with combat-ai-ng shipping backoff/retreat/flanking actions ✅ |
| Decision style | Vanilla combat AI is "probability-based combat styles" (their words) — continuous, no deliberate moments of choice | ✅ quote from `sources/combat-ai-ng/README.md`; deeper mechanics ⚠️ |

The two complaints are engine-internal behaviors — which is why no YAML trigger alone can fix them, and why the native hook layer is the core of the rework.

## What EnhancedCombatAI (combat-ai-ng) proves ✅

`sources/combat-ai-ng/` (nexus id 169257, tavvfiq). It is our working reference for **how** to touch combat from an SKSE plugin, not a product we must accept.

### 1. Post-hook on Character::Update
- Hook target: `RE::Character::Update`, vtable index `0x0AD` — `src/Hooks.cpp` L45-51 (`CharacterVTable.write_vfunc(0x0AD, ...)`).
- Pattern per `HOOK_PATTERN_EXPLANATION.md`: run vanilla first, then evaluate and intervene. Documented benefits: current animation/position state, no interference with vanilla's already-made decisions, compatibility with other mods, "enhance not replace".
- Our rework adopts the same pattern: observe + influence **after** vanilla decided.

### 2. A score-based decision matrix is tractable per-frame
- `src/DecisionMatrix.cpp` L27+: evaluates seven action families per candidate — survival, interrupt, evasion, backoff, flanking, feinting, offense — each producing a priority score; highest priority wins within an epsilon tie window.
- Cadence: `ProcessingInterval = 0.1` (100 ms) in `EnhancedCombatAI.ini.template` — a full re-evaluation loop at frame scale is cheap.

### 3. Humanizer knobs make it organic
From `EnhancedCombatAI.ini.template`:
- Reaction delay: base 200 ms + random variance, reduced per skill level, floor 50 ms.
- Mistake probability per level **and per action** (e.g. retreat ×0.3, power attack ×1.0).
- Cooldowns per action family (bash 3 s, dodge 2 s).

Doctrine packs should expose exactly this class of knobs per NPC, not hard-code them.

### 4. Advanced movement is melee-limited
- `src/ActionExecutor.cpp` L372-373: "CPR only works for melee-only actors (no ranged weapons or magic) … fall back to direct movement."
- Optional integrations documented in-repo: CPR (pathing via animation graph variables), BFCO, TK Dodge RE, Precision, SKSE Menu Framework.
- Implication: "hang back and shoot" for casters/archers needs its own mechanism (styles/spell swaps/packages) ⚠️ — unproven anywhere in the repo.

### 5. What it deliberately does NOT do
- **No spell-selection intelligence.** Magic appears in `src/`/`include/` only as equipped/casting state checks — it never chooses *which* spell. This is our niche.
- No cross-NPC coordination; every decision is per-actor.

## Ecosystem map

| Mod / project | Role in our design | Status |
|---|---|---|
| EnhancedCombatAI (combat-ai-ng) | hook pattern, decision matrix, humanizer reference | ✅ cloned at `sources/combat-ai-ng/` |
| ProjectGapClose | precedent for the vtable post-hook | ✅ referenced in `HOOK_PATTERN_EXPLANATION.md` |
| CPR / BFCO / TK Dodge RE / Precision | optional movement + animation integrations | ✅ documented in repo; ⚠️ VR availability unverified |
| Reactive Combat | deflects / recoil SKSE framework | ⚠️ nexus description only (user-provided), not cloned |
| Combat AI Uncapped | scriptless CSTY uncap (ESL) — proof style-only rebalance ships as pure data | ⚠️ nexus description only |
| Battle Summaries | per-NPC factual fight summaries without extra LLM calls — the summary idea shipping today | ⚠️ nexus description via user; our plan re-implements natively (Phase 1) |
| AgencyEngine | exemplar of the combined artifact: ESP + SKSE DLL + Papyrus bridge + SkyrimNet prompts + MCM | ✅ `sources/AgencyEngine-v0.11.1/`, `okf/agencyengine-0.11.1/` |

## VR caveats ⚠️ — read before any DLL work

- combat-ai-ng targets **SE/AE 1.6.640+** with CommonLibSSE-NG. Our runtime is **Skyrim VR**.
- VR needs CommonLibVR and its own address library; vtable indices (like `0x0AD`) may differ. The *pattern* transfers; every address must be re-derived.
- Integration mods (CPR, TK Dodge, …) must exist for VR before we rely on them.
- Papyrus-only phases (see [plugin-sketch.md](./plugin-sketch.md)) avoid all of this for Phase 0.
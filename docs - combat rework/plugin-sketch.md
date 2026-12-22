# Plugin sketch — PartyFavorsCombat (MVP)

Companion docs: [README.md](./README.md) · [combat-internals.md](./combat-internals.md) · [skyrimnet-combat-surfaces.md](./skyrimnet-combat-surfaces.md) · [combat-doctrine-packs.md](./combat-doctrine-packs.md)

## Artifact shape (mimic AgencyEngine ✅)

```
Data/
  SKSE/Plugins/
    PartyFavorsCombat.dll              # native layer
    PartyFavorsCombat.ini              # interpreter knobs + toggles
    SkyrimNet/external/{author}.partyfavors-combat/
      manifest.json                # content plugin (Hub or external layer) ✅
      doctrine/                    # shipped example packs (runtime-written ones land beside)
      prompts/decisions/*.prompt   # tactical-tier templates
      triggers/*.yaml              # battle summaries + doctrine narration
      settings/PartyFavorsCombat.yaml  # user-facing knobs + LLM variants
```

Two loosely coupled halves talking over the SkyrimNet surface ([skyrimnet-combat-surfaces.md](./skyrimnet-combat-surfaces.md)):

- **Native half (DLL):** post-hook `RE::Character::Update` (vtable `0x0AD` on SE — ⚠️ re-derive for VR) ✅ pattern from combat-ai-ng; feature computation; doctrine interpreter; fight aggregation; decision calls at pivots.
- **SkyrimNet half (content plugin):** decision templates, summary/narration triggers, settings + variants. Ships and iterates independently ✅.

## Phases

### Phase 0 — YAML only, prove the data spine (no DLL, no C++ toolchain)
- Trigger on `combat` state change ✅ (WORKFLOW_TRIGGERS.md L255) → `npc_thought`/`diary_entry` battle summary. Exact event payloads verified live with `get_monitored_events` ⚠️.
- Optional: `settings/` schema + read-only doctrine display, so the UX exists before the interpreter.
- Deliverable: battle summaries exist per follower with zero DLL work — validates event shapes, audiences, and narration quality.

### Phase 1 — DLL observer
- Hook + features only: combat membership, enemy counts, distances, spells cast, hits dealt/taken. Doctrine reader loads packs but logs what it *would* do (dry-run).
- Fight-end aggregation → delivered via a registered decorator (v5) ✅ into the next prompt with no extra LLM call (Battle Summaries mechanism, ours ⚠️→✅), plus a `partyfavors_fight_summary` custom event (v17) for narration triggers.

### Phase 2 — Doctrine interpreter (fix the two complaints first)
- Spell gating (deny / cap / prefer + opening-spell equip) and standoff/crowd rules.
- Humanizer knobs from the pack, INI-tunable like the reference ✅ (`EnhancedCombatAI.ini.template`).
- Success test: a follower with a `ranged_holdback` pack stops augering; Fury fires at most once per fight.

### Phase 3 — Tactical decisions (v12)
- Pivot-moment decision templates with native fallback handling `no_decisions_route` ✅.
- Gate: measured in-game decision latency ⚠️ must fit the pivot window before anything waits on it.

### Phase 4 — Authoring loop + narration + MCM
- Fight summary → suggestion → doctrine diff → user approval → hot reload.
- Follower-voiced doctrine changes via triggers on our custom events; SKSE Menu Framework–style live config is an option (combat-ai-ng does it ✅).

## Machines & build reality

The current pipeline (`plugins/README.md`) is CK/ESP-oriented: dev (this container) → CK machine → VR PC. A C++ DLL adds a **build machine requirement**: MSVC + CommonLib (CommonLibSSE-NG for SE; CommonLibVR needed for the game ⚠️).

- Candidate: CK machine — the SkyrimNet C++ convention itself is VS 2022 v143 ✅ (`docs - plugin/README.md`), so a toolchain there is reusable.
- Phase 0 needs nothing; start the VR/CLVR address spike in parallel with Phase 1 so the mapping risk is known early ⚠️.
- Releases stay the same shape: MO2 folders through the existing transfer path.

## Open questions

| # | Question | Resolution path |
|---|---|---|
| 1 | VR address for `Character::Update` vtable; CLVR maturity | CLVR repo + disassembly spike ⚠️ |
| 2 | Force per-cast spell choice, or only re-equip gating? | RE CombatMagic / CombatController inspection ⚠️ |
| 3 | Engine target-selection override feasibility | CommonLib target-select paths ⚠️ |
| 4 | Real decision-model latency in fights | Phase 3 instrumentation, log callback deltas ⚠️ |
| 5 | Standoff movement for ranged actors without CPR | packages vs direct movement experiments ⚠️ |
| 6 | Doctrine state across saves | keep packs as content; runtime aggregates only ⚠️ |
| 7 | Coexistence with EnhancedCombatAI if the user runs it | same hook style composes; load-order test ⚠️ |

## What "done" means for the MVP

1. **No pack** → observation logs only; behavior identical to vanilla.
2. **Test pack on one follower** → the two complaints fixed in measurable terms: denied spell casts ≤ cap; standoff distance held ≥ X% of fight time in ranged profile.
3. **Fight ends** → summary exists, authoring proposal generated, approval deploys it, next fight reflects the change — all without a rebuild.
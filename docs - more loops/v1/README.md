# Follower Loops — worker & thinker (design index)

Design phase. Nothing is implemented yet. This folder is the current home for the background-follower-loop design; it supersedes the single-watchdog draft in [`docs - plugin/looped-agent.md`](<../docs - plugin/looped-agent.md>) (kept as the ancestor sketch — its bulletin board, tick options and verification checklist all carry over).

Updated: 2026-12-24.

## What this design adds

The two big model calls today, both only when a specific NPC is in the spotlight:

| Call | Prompt | When it runs |
|---|---|---|
| Dialogue reply (the "frontal cortex") | `plugins/skyrimnet/base/prompts/dialogue_response.prompt` ✅ | target selector / speaker selector picked this NPC |
| Private reflection | `plugins/skyrimnet/base/prompts/npc_thoughts.prompt` ✅ | reaction events, combat, `GenerateNPCThought` nudges |

Two new loops run *behind* those, for **followers only** (model-call cost containment):

1. **Worker / action ensurer** — cheap, mostly code. Reads what was said, checks evidence of what actually happened, executes or nudges the gap. Keeps its own note ledger: writes notes, works notes from previous runs, cleans up resolved ones.
2. **Thinker** — a dialogue_response-shaped call per follower that outputs **detailed intent instead of speech**, so high-level decisions happen even when the follower was not directly addressed. Enables multicast: "what do you guys think we should do?" gives *every* follower a chance to intend (and the worker executes the intents), not just the one the target selector picked.

Packaged as a separate content plugin in the SeverActions / OStim / AgencyEngine style.

## Doc map

| Doc | Contents |
|---|---|
| [workflow-overview.md](./workflow-overview.md) | How the whole system behaves: current calls, worker loop, thinker loop, multicast dispatch, worked ghost-spell example, cost model. Mermaid diagrams. |
| [implementation-options.md](./implementation-options.md) | Verified implementation routes: packaging, the "can plugins add DB tables" answer, loop drivers, thinker routes T1–T3, worker routes W1–W2b, model-variant wiring, build ladder P0–P4. |
| [open-questions.md](./open-questions.md) | Everything that must be confirmed in-game before relying on it, with how to verify each. Iterate here. |
| [prompt-comparison.md](./prompt-comparison.md) | The two stock per-NPC prompts — `dialogue_response` vs `npc_thoughts` — exactly what each receives, what each output is for, side-by-side differences, and the verdict that `npc_thoughts` does *not* already do the thinker's job; design guidance for `fw_thinker.prompt` (T2). |

## Terminology

- **Tick** — one run of a loop (recommended cadence: in-game hour, AgencyEngine-style).
- **Note** — one row in the worker's ledger (intent, dispatch, evidence, failure), with a status: `open → dispatched → verified → resolved`, exits `stale` / `failed`.
- **Board** — the Papyrus-side mirror of live queue state (StorageUtil), what the executor reads.
- **Group address** — a player line directed at several followers at once ("you guys", roster names, …).
- **Nudge** — pushing an intent through the NPC's head (`GenerateNPCThought`, `npc_thought` trigger) instead of executing the action directly.

## Sources of truth

| What | Where |
|---|---|
| Kit docs (1.4.2-rc1) | `sources/SkyrimNet-1.4.2-rc1-dev-tools/docs/modding/` and `okf/skyrimnet-1.4.2-rc1/` |
| Game plugin (prompts, Papyrus API) | `sources/SkyrimNet-GamePlugin-1.4.2-rc1/` and `okf/skyrimnet-gameplugin-1.4.2-rc1/` |
| C++ API | `sources/SkyrimNet-1.4.2-rc1-dev-tools/CppAPI/PublicAPI.h` (+ query headers) |
| Second-DLL precedent | `sources/OStimNet-2.11.0/SKSE_Source/` (`SkyrimNetIntegration.cpp`, `ScheduledEvalService.cpp`, `ModEventDispatch.h`) |
| External-plugin precedents | AgencyEngine (`cleanestpoison.agencyengine`), OStimNet (`tetherball88.ostimnet`), SeverActions (`severuse.severactions`), ours (`perfnormbeast.extra-follower-commands`) |
| Live state | SkyrimNet MCP (`localhost:8889`) and `temp/SkyrimNet.log` — MCP is the source of truth for anything live |

The action vocabulary the worker executes comes from the sibling pack: [`docs - plugin/extra-follower-commands.md`](<../docs - plugin/extra-follower-commands.md>).

## Verification convention

✅ = verified in a listed local source (file cited in the doc). ⚠️ = must be confirmed in-game / via MCP before relying on it. Carried from `docs - plugin/README.md`.

## Status

Rough-design iteration with the user. Next step: walk the open questions (the pivotal ones: can external chat prompts render the built-in event-history components; C++ custom-prompt response cap; `ExecuteAction` eligibility semantics; what exactly `all_pinned_actors` covers).
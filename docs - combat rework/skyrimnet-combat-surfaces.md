# SkyrimNet surfaces usable by a combat rework

Companion docs: [README.md](./README.md) · [combat-internals.md](./combat-internals.md) · [combat-doctrine-packs.md](./combat-doctrine-packs.md) · [plugin-sketch.md](./plugin-sketch.md)

Every surface below is reachable from a native SKSE plugin (CppAPI), from Papyrus (`SkyrimNetApi`), or as plain content files. Sources: `CppAPI/PublicAPI.h` ✅, `okf/skyrimnet-1.4.2-rc1/api/*.md` ✅, `docs - plugin/README.md` ✅.

## 1. Events — knowing when the fight pivots

| Surface | What it gives | Where |
|---|---|---|
| Trigger event types `hit` / `combat` | `hit`: `aggressor`, `target`, `weapon_id`, `flags`; `combat`: `actor`, `target`, `new_state` (Combat/NonCombat) | ✅ `sources/SkyrimNet-1.4.2-rc1-dev-tools/docs/modding/WORKFLOW_TRIGGERS.md` L254-255 |
| `PublicRegisterEventCallback` (v5) | Native subscription to any event type — combat start/end without polling | ✅ `PublicAPI.h`, `okf/skyrimnet-1.4.2-rc1/api/core-registration.md` |
| `PublicRegisterEventByUUID` (v17) + v18 event schemas | Emit **our own** events (e.g. `partyfavors_doctrine_changed`, `partyfavors_fight_summary`) with flags (ephemeral, short-lived) so other content can react | ✅ core-registration v17/v18 sections |
| YAML triggers on `mod_event`/`custom` | Narrate our events: NPC thoughts, diary entries, bio updates | ✅ WORKFLOW_TRIGGERS.md |

Note: `hit` is trigger-visible, but SkyrimNet keeps raw hit spam out of the LLM's dialogue context — the premise Battle Summaries is built on (⚠️ user-report). Our DLL aggregates hits itself (Phase 1) rather than asking the LLM to remember them.

## 2. Decisions — the tactical tier (v12)

`PublicSendCustomDecisionToLLM(templateName, contextJson, maxProbabilities, callback)` ✅ (`PublicAPI.h` L878+):

- Template = **decision template** under `prompts/decisions/` in *our own* plugin — `[ state <name> ]` / `[ question <id> choice|score|noul ]` / `[ criteria ]` blocks. Concrete shipped reference: `plugins/skyrimnet/base/prompts/decisions/evaluate_mood.prompt` ✅. Six shipped examples exist (speaker selectors, mood, memory-recall gate) ✅ (`okf/skyrimnet-gameplugin-1.4.2-rc1/prompts/decisions.md`).
- Answers: `choice` → chosen key; `noul` → true/false (yes at p ≥ 0.5); `score` → number. Callback JSON includes per-answer `probabilities` and `confidence` — ask once, reuse the distribution ✅.
- **No chat fallback**: without a decision provider the callback errors `no_decisions_route` ✅ — our plugin must fall back to native heuristics (or a chat prompt) itself. This makes the tier *optional by design*: doctrine works without it; decisions upgrade it when available.
- Runs on SkyrimNet's `decisions` variant; per-plugin model overrides via `settings/{Name}.yaml` `variants` ✅ (`docs - plugin/README.md`).

Latency budget ⚠️: SkyrimNet already runs decisions like mood/speaker selection per dialogue turn, so small-model round trips are viable — but real combat-time latency must be measured (log callback deltas) before anything waits on it. Design rule: **fire decisions only at pivot moments** (combat start, target died, enemy count changed, doctrine conflict) while the native tier keeps acting meanwhile.

## 3. Custom LLM prompts — the authoring tier (v8)

`PublicSendCustomPromptToLLM(promptName, variant, contextJson, callback)` ✅ (`PublicAPI.h` L676+): renders our registered template with injected context vars, calls back with free text on a ThreadPool worker. Out-of-combat use only in our design: doctrine revision, suggestion drafting.

Thread-safety rule (v8 and v12) ✅: **callbacks run on a worker thread — never call RE:: functions from them.** Marshal back to the game thread via `SKSE::GetTaskInterface()->AddTask` (the same pattern SkyrimNet itself mandates for session state) ✅.

## 4. Zero-extra-call delivery — decorators (v5)

`PublicRegisterDecorator` (v5) registers an actor decorator usable inside any prompt template as `{{ my_decorator(npc.UUID) }}`; called live (optionally forced live via `PublicSetDecoratorVolatile`, v17) ✅.

This is the cleanest way to deliver **battle summaries to the next prompt with zero extra LLM calls** — mirror Battle Summaries' premise ⚠️→ ours ✅: the DLL's aggregated fight facts render as context wherever SkyrimNet builds that NPC's prompt.

## 5. Actor state plumbing

| Surface | Use | Since |
|---|---|---|
| `PublicSetActorBusy` / `ClearActorBusy` / `IsActorBusy` | mark a follower as executing a doctrine maneuver so SkyrimNet doesn't pile actions on top | v6 ✅ |
| `PublicFormIDToUUID` / `PublicUUIDToFormID` / `PublicGetActorNameByUUID` | bridge RE:: actors ↔ SkyrimNet entities (player = `0x00000014`) | v3 ✅ |
| Memory/diary/event queries (`PublicGetRecentEvents`, …) | factual fuel for summaries and authoring prompts | ✅ `okf/skyrimnet-1.4.2-rc1/api/data-queries.md` |
| `PublicGetPluginConfigValue` + `settings/{Name}.yaml` | user-facing tuning of interpreter knobs, model variants | v3 ✅ |

## 6. Actions — dialogue-time behaviors, not real-time combat

- `PublicRegisterCPPAction` (v2): native actions executable through SkyrimNet's LLM action system ✅. Combat-relevant use is *around* fights: "Lydia, fight from range" → an action writes the positioning profile, eligibility `is_in_combat` keeps it from firing mid-fight ✅ (`docs - plugin/README.md` decorators list).
- Papyrus `ExecuteAction(name, originator, argsJson)` ✅ (`SkyrimNetApi.psc`) lets scripts force actions deterministically when needed.

## 7. Tier → surface map

| Tier | Surface | Fired by | Consumed by |
|---|---|---|---|
| Reaction | native hook + doctrine interpreter | 100 ms tick | engine inputs (styles, spell equip, movement) |
| Tactical | `PublicSendCustomDecisionToLLM` (v12) | pivot events via `PublicRegisterEventCallback` | doctrine mode / focus target / opening spell |
| Authoring | `PublicSendCustomPromptToLLM` (v8) or external agent | battle end + user request | doctrine pack YAML (validated) |
| Context | decorator (v5) summarizing the last fight | next prompt render | SkyrimNet scene prompts, zero extra calls |
| Narration | YAML triggers on our custom events | doctrine change, milestones | NPC thoughts / dialogue / diary ✅ |

## 8. MCP cross-checks (in-game, port 8889) ⚠️

Before hardening anything: `get_monitored_events` (real `hit`/`combat` payloads), `get_decorators` (exact names), `validate_custom_trigger` / `validate_prompt` (our own files), `get_quest_script_functions` (only if a Papyrus bridge is needed).
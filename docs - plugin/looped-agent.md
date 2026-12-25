# Looped Agent — ticking follower watchdog with bulletin board & action queue

> **Superseded:** this sketch grew into the two-loop design in [`docs - more loops`](<../docs - more loops/README.md>) (worker + thinker). Kept as the ancestor — its bulletin board, tick options and verification checklist carry over there.

Working-name candidates: **FollowerWatch**, **Watchman**, **IntentKeeper**, *TickBoard*. Codename used below: **FW**.

Companion docs: [README.md](./README.md) (shared formats and verification convention) · [extra-follower-commands.md](./extra-follower-commands.md).

## What it does

Four behaviors in one loop:

1. **Tick** — fires on a timer (recommended: in-game hour cadence, like AgencyEngine's impulses).
2. **Bulletin board** — a small state table the loop reads and writes: last tick's observations, each follower's latest stated desire, and a follow-up queue.
3. **Intent→action gap detection** — followers say what they want ("I'll scout ahead") but keep standing around. The loop notices when stated intent and action evidence don't line up and queues the fix.
4. **Queue execution without the LLM** — pending actions are executed by plain code each tick (Papyrus calling `SkyrimNetApi.ExecuteAction`), with an optional *nudge* channel (`GenerateNPCThought`) when the fix should go through the NPC's head instead of straight action.

## Why a plugin's needed (the gap in SkyrimNet itself)

Verified from the local docs:

- Triggers are **event-driven only** — the event table in `WORKFLOW_TRIGGERS.md` has no timer/interval type. Something else must produce the tick event.
- YAML **actions fire only when the action-evaluation LLM picks them** during dialogue. Nothing re-issues them later.
- SkyrimNet keeps no generic script-facing scratch state. Papyrus-side state must live in our own scripts; `StorageUtil` is the standard pattern (`headers/StorageUtil.psc` ships in the GamePlugin sources).

## Prior art (all verified locally)

| Prior art | What to copy |
|---|---|
| AgencyEngine v0.11.1 (`sources/AgencyEngine-v0.11.1/`) | The cadence + interiority loop: periodic impulses written from recent events, a pending-impulse character-bio hook (`plugins/skyrimnet-base` sibling `prompts/submodules/character_bio/7200_pending_impulse.prompt` inside its external folder), and an expiry-check decision call through a cheap LLM variant. FW is the same shape with an action queue on top. |
| SeverActions `TTON-Fire` trigger | A Papyrus/DLL-emitted mod event driving SkyrimNet triggers (`event_name == "TTON-Fire"` → `persistent_event`). Proof the custom-event → trigger channel works. |
| `SkyrimNetApi.psc` event bridge | `RegisterEvent(eventType, content, originator, target)` creates an in-SkyrimNet `custom` event that triggers can react to — the Papyrus→SkyrimNet channel. |
| SeverActions native-stub pattern | Papyrus stub script declaring `native` functions, DLL implementing them — needed only for the evidence-pull route below. |

## Tick source — three options

### A. Pure Papyrus (recommended first build)

An always-running maintenance quest with a game-time loop:

```papyrus
Scriptname FW_TickQuest extends Quest

float Property CadenceGameHours = 1.0 Auto

Event OnInit()
    KeepAlive()
EndEvent

Function KeepAlive()
    while True
        Utility.WaitGameTime(CadenceGameHours)
        Tick()
    endwhile
EndFunction

Function Tick()
    ; 1) surface the tick inside SkyrimNet so triggers see it
    SkyrimNetApi.RegisterEvent("fw_tick", "fw_tick", None, None)
    ; 2) execute pending queue entries (plain code, no LLM)
    ExecutePendingQueue()
EndFunction
```

Pros: no C++ toolchain, ~60 lines. Cons: one VM fiber blocked per loop (fine at this cadence); the quest must be condition-flagged to start at game start (or restarted on load) — `OnInit`-only looping is a classic mod pattern. ⚠️ Verify behavior across menu pauses and fast travel/sleep (game-time may warp).

### B. SKSE native ticker (AgencyEngine style)

A small DLL emits an SKSE ModEvent (`FW-Tick`) and a Papyrus bridge exposes task APIs (SeverActions-native pattern). REQUIRED for the **evidence pull** upgrade: reading SkyrimNet's recent events is C++-only — `PublicGetRecentEvents(formId, count, filter)` from `CppAPI/PublicAPI.h` (thread-safe, guarded by `PublicIsMemorySystemReady()`).

### C. External MCP loop (companion, not the core)

The MCP server on port 8889 lets an out-of-game agent poll game state and read/write memories — but it cannot run Papyrus, so it cannot execute the queue. Use later for analysis tooling or dashboards.

## Bulletin board (StorageUtil schema)

One form-keyed table (stored under our quest) plus per-actor keys. Entries are JSON strings parsed with `SkyrimNetApi.GetJsonString/GetJsonInt/GetJsonBool`.

| Key | Value | Purpose |
|---|---|---|
| `fw/observation/<tick>` | `"..."` | Last tick's observations (ring buffer, cap ~24) |
| `fw/intent/<actorUUID>` | `{"text":"...","tick":12,"expires_tick":15}` | Last stated desire per follower |
| `fw/queue/<n>` | queue entry below | Pending work, popped FIFO |
| `fw/lastrun/<actorUUID>` | `{"action":"...","tick":13}` | Evidence log of executed actions |

Queue entry example:

```json
{
  "actor": "<actorUUID>",
  "mode": "execute",          " 
  "action": "TravelToPlace",  " 
  "args": {"place": "Riverwood"},
  "reason": "said she'd meet Jon at the inn 2 ticks ago",
  "created": "game 12:17",
  "attempts": 0,
  "status": "pending"
}
```

*(comment above is doc shorthand — real JSON carries no comments; actorUUID resolved at runtime via `SkyrimNetApi.GetEntityUUID(actor)`)*

### Surfacing the board to the LLM

- **Custom decorator** `fw_board(actorUUID)` registered from our Papyrus: `SkyrimNetApi.RegisterDecorator("fw_board", "FW_Decorators", "GetBoardJson")`; returns pending queue + last observation as markdown or `{}`.
- **character_bio submodule** `prompts/submodules/character_bio/7300_fw_pending.prompt` renders the decorator's output so the NPC "knows" what she said she'd do. **The render_mode guard must be line 1** — SkyrimNet requires `render_mode` and `{% if %}` within the first five lines (AgencyEngine's hook documents failing exactly this). Bios render into *other NPCs'* prompts too (`scene_context`, speaker selector) — without the guard, private state leaks scene-wide.
- Big cross-NPC facts → `RegisterPersistentEvent` so they enter world context instead.

⚠️ Decorator caveat (from `prompts-and-decorators.md`): calling a mod-added decorator on an NPC that is neither speaker nor target errors — render only for `npc`, never over nearby-NPC loops.

## Intent→action gap detection

Three capture paths, chosen by build stage:

1. **LLM decision per tick (no DLL)** — on tick: `SkyrimNetApi.SendCustomPromptToLLM("fw_intent_check", "fw_decision", contextJson, callback)`. The template lives in our plugin's `prompts/` and is rendered by SkyrimNet with full game context available to decorators; the callback parses JSON (`OnLLMResponse(response, success)` → `GetJson*`) and writes intents/queue entries. Route through a cheap model via the `variants:` mechanism in `settings/FW.yaml` (AgencyEngine's settings file is the working reference).
2. **DLL evidence pull (upgrade)** — `PublicGetRecentEvents(actorFormId, 20, "dialogue")`; compare dialogue evidence against executed actions ourselves, zero LLM.
3. **No-LLM heuristics** — purely from the board: intents that aged past `expires_tick` without a matching `fw/lastrun` entry escalate. (Without path 1 or 2 the plugin cannot *newly hear* dialogue; this only re-checks intents already written to the board.)

Mismatch rule example:

```text
if intent.age > 1 tick
   and no fw/lastrun entry matching the intent's action class
   and is_follower(actor) and not is_in_combat(actor)
then queue entry (mode=execute) for best-matching action,
     or queue entry (mode=nudge) when speech is the right fix.
```

The intent→action map is a small static table in the bridge script (optionally shipped as a `knowledge/*.sknpack` the decision prompt consults).

## Queue executor (no LLM)

```papyrus
Function ExecutePendingQueue()
    int i = 0
    int n = StorageUtil.StringListCount(Self, "fw/queue")
    while i < n
        string s    = StorageUtil.StringListGet(Self, "fw/queue", i)
        string act  = SkyrimNetApi.GetJsonString(s, "action", "")
        string uuid = SkyrimNetApi.GetJsonString(s, "actor", "")
        Actor a     = SkyrimNetApi.GetActorByUUID(uuid)
        if act != "" && a != None
            if SkyrimNetApi.GetRemainingCooldown(act) == 0
                string argsJson = BuildArgsJson(s)          ; from entry.args
                SkyrimNetApi.ExecuteAction(act, a, argsJson)
                SkyrimNetApi.SetActionCooldown(act, 30)     ; anti-spam
                ; write fw/lastrun/<uuid>, mark entry done
            endif
        endif
        i += 1
    endwhile
EndFunction
```

Every API used here is verified in `SkyrimNetApi.psc`: `ExecuteAction`, `ExecuteActionByUUID`, `GetRemainingCooldown`, `SetActionCooldown`, `GetActorByUUID`, `GetJsonString`.

⚠️ Verify in-game:
- Does `ExecuteAction` run the action's **eligibility rules** or bypass them? If it bypasses, replicate guards in code (skip if `is_in_combat`, follower checks, etc.) or pre-resolve.
- Does it work with **YAML plugin actions** (including SeverActions'/ours), or only Papyrus-registered actions?

For behavior with no registered action, the executor can also call the underlying Papyrus functions directly (the same signatures YAML `parameterMapping` mirrors).

### The nudge channel

For `mode: nudge` entries (or when auto-execution is off), close the loop through the NPC's head:

- Direct: `SkyrimNetApi.GenerateNPCThought(actor, "you said you'd scout ahead — do it")` — verified function.
- Trigger route: register the tick event *per pending follower* (originator = that follower); a trigger turns it into an `npc_thought` with `targetScope: "triggering_actor"`. Thought → memory → dialogue model picks the intention up next turn.

## Optional nudge/awareness trigger (YAML only)

```yaml
name: fw_tick_nudge
description: "FollowerWatch tick -> private pending-work thought"
eventCriteria:
  eventType: "custom"
  schemaConditions:
    - fieldPath: "description"
      operator: "equals"
      value: "fw_tick"
      caseSensitive: true
response:
  type: "npc_thought"
  content: "There is still something you said you would do. Do it."
  targetScope: "triggering_actor"
enabled: true
cooldownSeconds: 300
probability: 1.0
priority: 5
```

⚠️ Confirm with `get_monitored_events` on a live tick which extraData field Papyrus' `content` lands under (`description` vs `data`) and which operators the trigger schema accepts (`equals` is documented; regex/contains also exist).

## Settings & LLM variants

`settings/FW.yaml` (schema mirrors AgencyEngine's working reference):

- `schema.fields`: `Cadence (game hours)` → `tick.cadence`, `Max queue per tick`, `Enable auto-execute`, `Enable nudges`, `Observation ring size`.
- `variants:` — one cheap `fw_decision` profile for the per-tick decision LLM (non-latency-critical; AgencyEngine points impulse/resolve variants at a cheap model deliberately).

Plugin reads its own settings via `SkyrimNetApi.GetConfigInt("FW", "tick.cadence", 1)` (verified family: `GetConfigString/Int/Bool/Float`, `PatchConfig`).

## File layout

```text
SKSE/Plugins/SkyrimNet/external/partyfavors.followerwatch/
    manifest.json
    prompts/submodules/character_bio/7300_fw_pending.prompt   (guard on line 1!)
    prompts/fw_intent_check.prompt                            (if LLM capture)
    triggers/fw_tick_nudge.yaml
    knowledge/fw_intent_map.sknpack                           (optional)
    settings/FW.yaml
Scripts/Source/FW_TickQuest.psc (+ .pex)                       (Papyrus side)
SKSE/Plugins/FollowerWatch.dll                                 (only if route B)
```

## Build order

1. **P1** — Papyrus tick + StorageUtil board + observations + `RegisterEvent("fw_tick", …)`; verify arrival with MCP `get_monitored_events` and the dashboard event monitor.
2. **P2** — decorator + bio submodule (guard line-1) + queue executor driving 2–3 well-understood actions; settle `ExecuteAction` semantics ⚠️.
3. **P3** — decision-LLM capture (`SendCustomPromptToLLM`) + settings variants; intent map.
4. **P4** — nudge trigger and/or `GenerateNPCThought`; optional DLL evidence pull (`PublicGetRecentEvents`).

## Verification checklist

- [ ] MCP `get_monitored_events`: `custom` event shape seen from a manual/forced tick.
- [ ] `validate_custom_trigger` passes for the nudge trigger (real eventType + real field name).
- [ ] `validate_prompt` for the bio submodule; no "character_bio submodule validation failed" banner in-game.
- [ ] One full loop observed: follower states intent → tick finds gap → queue entry → `ExecuteAction` fires → `lastrun` written → no re-queue.
- [ ] Save/reload: board survives, queue resumes, no duplicate double-tick.
- [ ] Cadence & caps respected; no spam around fast travel/sleep; dead actor references cleaned.

## Open questions (⚠️ verify before relying)

1. `ExecuteAction` eligibility semantics + YAML-action compatibility.
2. `custom` event extraData field naming for Papyrus-provided content.
3. Which built-in decorators expose recent dialogue/events to the decision template (dashboard Decorators page / MCP `get_decorators`).
4. `WaitGameTime` loop behavior while paused in menus.
5. Whether `RegisterEvent` carries structured JSON usable as `event_json.*` in trigger templates, or description-string only.

Sources: same set as [`README.md`](./README.md).

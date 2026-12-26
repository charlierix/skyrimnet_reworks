# Implementation options — worker & thinker loops

Design doc, no code yet. ✅ = verified in a cited local source; ⚠️ = confirm in-game / via MCP (tracked in [open-questions.md](./open-questions.md)).

---

## 1. Can a plugin add tables to the SkyrimNet DB?

**Short answer: no schema API — but the DB's built-in stores are usable, and the ledger does not need a custom table.**

- The whole public surface (audited: core registration ✅ `okf/skyrimnet-1.4.2-rc1/api/core-registration.md`, queries ✅ `okf/skyrimnet-1.4.2-rc1/api/data-queries.md`, API v2–v19 changelog ✅) exposes memories, diary, world knowledge, events, places, embeddings — **no DDL, no exec-SQL, no table registration**. The database is SkyrimNet-internal (its own docs say filters "apply in SQL before truncation" ✅ data-queries.md).
- The precedents agree: SeverActions, OStimNet and AgencyEngine add **content roots** (actions/prompts/triggers, own SKSE config under `config/plugins/...` ✅ their source trees) — none adds DB schema.

Table-shaped surfaces a plugin CAN use:

| Surface | Write | Read | Ledger fit |
|---|---|---|---|
| **Diary** (per-actor) | C++ `PublicAddDiaryEntry` + tags ✅ v11 | `PublicQueryDiaryEntries` tag-filtered, `IdAsc` + `minId` write-order paging ✅ | **best for the C++ route** — purpose-built append-note → read-back-new bookkeeping |
| **Memories** (per-actor, embedded) | C++ `PublicAddMemory` ✅ v5 (Papyrus ❌ none) | typed `MemoryQuery` ✅ v10 | durable "she said she'd do X" notes that dialogue recall surfaces naturally |
| **World knowledge** (shared, condition-injected) | Papyrus `AddWorldKnowledge` ✅ `SkyrimNetApi.psc:998`; C++ ✅ v7 | get-for-actor ✅ | party-level durable facts ("the party is ghosted-up") |
| **Events w/ custom schema** | `PublicRegisterEventSchema` ✅ v18 + emit | recent-event reads (C++ ✅) | typed event rows with TTL/ephemeral/shortLived flags; not a relational table |
| **Trigger-written diary / npc_thought** | YAML `diary_entry` / `npc_thought` responses ✅ WORKFLOW_TRIGGERS.md | diary/memory reads | structured-ish writes with zero code |
| **Own save-scoped storage** | Papyrus `StorageUtil` (in-save; ancestor ✅) or own JSON keyed by `PublicGetSaveUniqueID` ✅ v7 | free-form | the P1/P2 ledger; lives outside SkyrimNet's DB |

Papyrus boundary that shapes early phases: **no memory/diary/recent-event reads or structured writes from Papyrus** — the PSC audit found none ✅ (`GenerateDiaryEntry` is an LLM *generation* call ✅ PSC 481; `AddWorldKnowledge` ✅ 998). So: pure-Papyrus ledger = StorageUtil board + trigger-written diary/thoughts; the rich ledger arrives with the DLL.

### 1.1 Own SQLite DB — yes, via our own DLL (P4)

A second SKSE plugin can bundle SQLite and keep its **own** database file — Papyrus cannot (no such surface in the stock PSC). This is not exotic in this ecosystem: **SkyrimNet itself runs SQLite 3.50.4, journal_mode=delete, with a save-specific file** ✅ live `temp/SkyrimNet.log` (2026-12-23): `Initializing save-specific database at: …\SkyrimNet\data\SkyrimNet-1796701357413-310629.db`. We mirror that pattern for the *board* only:

| Aspect | Design |
|---|---|
| Access | own `FollowerLoops.dll` (P4), sqlite3 amalgamation vendored; P1–P3 stay on the StorageUtil board (§5 W1, keys already uuid-qualified `fw/intent/<actorUUID>`) |
| File | `Data/SKSE/Plugins/FollowerLoops/data/<saveUniqueID>.db`, rebound at save-load |
| Save qualification | `PublicGetSaveUniqueID()` ✅ v7 — the log line above shows SkyrimNet names its own file by the same id. One file per save; no cross-save bleed |
| UUID qualification | `actor_uuid` from `GetEntityUUID` / C++ `PublicGetEntityUUID` ✅ (uppercase hex); board keyed `(save_id, actor_uuid, status)` plus a `successor_of` table for identity migration (v15 runtime actor succession ✅, documented at PSC 1070+) — reads resolve through the successor chain |
| Lifecycle | `SkyrimNet_TimelineResolved` ModEvent ✅ live-verified (`ModEventSender.cpp:82` in the log) → run the Clear policy (Q17); SKSE save events → close/rebind |
| Concurrency | SkyrimNet callbacks arrive on its ThreadPool ✅ (core-registration.md) while Papyrus touches the board — treat the DLL as **single writer**: one serialized connection behind a mutex, or a write queue drained from one thread (Q18) |
| Cleanup policy | notes expire by tick; a deleted save leaves an orphan DB file (SKSE cannot enumerate saves) — accept small files, sweep only own-id paths |
| Out-of-game bonus | the file is externally readable (dashboards, dev tooling, the A0-side agent) — neither StorageUtil (inside the .ess) nor SkyrimNet's internal DB offers that |

Do **not** open SkyrimNet's own `SkyrimNet-*.db` directly — internal schema, lock contention, timeline-clear semantics; for that store, stay on the public API.

Board sketch (§5 W2 consumes it):

```sql
CREATE TABLE board (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  save_id    TEXT NOT NULL,
  actor_uuid TEXT NOT NULL,
  kind       TEXT NOT NULL,   -- intent | dispatch | evidence | failure
  status     TEXT NOT NULL,   -- open | dispatched | verified | resolved | stale | failed
  payload    TEXT NOT NULL,   -- JSON: action, args, why, origin tick
  created_tick INTEGER, updated_tick INTEGER, attempts INTEGER DEFAULT 0,
  evidence_event_id INTEGER
);
CREATE INDEX idx_board_open ON board(save_id, actor_uuid, status);

CREATE TABLE successor_of (
  save_id TEXT, from_uuid TEXT, to_uuid TEXT, recorded_tick INTEGER
);
```

One-time P4 migration: import the StorageUtil board rows, then the DLL owns the board; Papyrus board keys become a read-only mirror (or are dropped).

## 2. Packaging — separate content plugin (SeverActions / OStim style)

Ship inside the mod archive at `Data/SKSE/Plugins/SkyrimNet/external/{author}.{slug}/` ✅ (MIGRATING_TO_BETA25; AgencyEngine, OStimNet `tetherball88.ostimnet`, SeverActions `severuse.severactions` all do this). Plugin-Hub publishing stays optional. The content-layer scanner picks the folder up automatically ✅ (`temp/SkyrimNet.log` scans ours, `perfnormbeast.extra-follower-commands`, already).

Candidate layout — codename **FW**, id `perfnormbeast.follower-loops` (rename freely):

```text
SKSE/Plugins/SkyrimNet/external/perfnormbeast.follower-loops/
    manifest.json                      ← OStimNet shape: id/type/title/author/tags/min_skyrimnet_version/mods ✅
    settings/FollowerLoops.yaml        ← variants + schema fields (see §6)
    prompts/fw_gap_check.prompt        ← P2 worker call
    prompts/fw_thinker.prompt          ← P3 thinker call
    triggers/fw_tick_nudge.yaml        ← nudge channel (npc_thought on tick)
    triggers/fw_group_address.yaml     ← D2 detection option (regex → npc_thought)
Scripts/Source/FW_MaintenanceQuest.psc ← tick + board + executor (ships compiled)
SKSE/Plugins/FollowerLoops.dll         ← P4 only
```

The DLL, when it exists, is a **second SKSE plugin** resolved against SkyrimNet's function-pointer table (`FindFunctions` at `kDataLoaded` ✅ core-registration.md), built on the SeverActions native-stub pattern; OStimNet's `SKSE_Source/` is a complete C++ template ✅ (`SkyrimNetIntegration.cpp`, `ScheduledEvalService.cpp`, `ModEventDispatch.h`).

## 3. Loop driver

| Option | Mechanism | Verdict |
|---|---|---|
| **L1 Papyrus maintenance quest** | always-on quest, `Utility.WaitGameTime(cadence)` loop, `RegisterEvent("fw_tick", …)` ✅ ancestor sketch `docs - plugin/looped-agent.md` | build first; pause / fast-travel / sleep warp ⚠️ Q11 |
| **L2 DLL timers** | OStim `ScheduledEvalService` / AgencyEngine lens clocks ✅ | P4; fixes L1 edge cases and unlocks event callbacks |

C++ adds **push-based hearing** — no polling: `PublicRegisterEventCallback("dialogue_player_text" / "dialogue_npc" / …)` ✅ v5. Callbacks run on SkyrimNet's ThreadPool (no `RE::` calls from them ✅ core-registration.md); the worker can react to a line in the same beat instead of next tick.

## 4. Thinker routes

| Route | Mechanism | Cost / quality | Notes |
|---|---|---|---|
| **T1 stock thought** | `GenerateNPCThought(actor, hint)` per non-addressed follower ✅ PSC 384 | cheapest; unstructured thought, memory-logged by stock npc_thoughts ✅ | zero prompt surface; dispatcher can be the D2 trigger (`npc_thought`, `all_pinned_actors` ⚠️ Q4) |
| **T2 custom chat prompt (Papyrus)** | own `fw_thinker.prompt` in the dialogue spine's shape (identity + profile + history → intent JSON), fired via `SendCustomPromptToLLM("fw_thinker", "fw_thinker", ctx, …)` ✅ PSC 252 | response capped at **750 chars** ✅ PSC docs — contract must stay compact | actor binding via context vars: AgencyEngine renders non-speaker identity with `render_character_profile(_, follower.UUID)` ✅; rendering *stock* components (`components\\event_history`) from an external prompt ⚠️ Q1 — fallback is building the history tail in the context like AgencyEngine does ✅ |
| **T3 C++ thinker** | `PublicSendCustomPromptToLLM` ✅ v8; callback is a `std::function` closure ✅ — capture per-NPC state natively | no documented cap ⚠️ Q9; full control of context | pair with `PublicGetRecentDialogue` ✅ for history assembly |

**Recommended:** T2 at P3 (structured intent, cheap overridable variant, no DLL); T1 as the zero-build fallback / first playable; T3 once the DLL exists or the 750-char cap hurts.

Intent JSON contract (~≤600 chars):

```json
{"actor": "Jenassa", "intent": "cast the ghost spell with the group", "confidence": 0.8, "action_hint": "GhostSpell", "speechworthy": false}
```

The worker correlates on `actor` (no request id in Papyrus callbacks ⚠️ Q8) or serializes calls.

## 5. Worker routes

| Route | Hearing | Ledger | Dispatch | Evidence |
|---|---|---|---|---|
| **W1 Papyrus-only (P1–P3)** | tick + gap-check LLM call (context = whatever the renderer accepts ⚠️ Q1/Q6) | StorageUtil board: `fw/note/<n>` rows with status, `fw/observation/<tick>` ring, `fw/lastrun/<uuid>`; cleanup pass every tick (schema carried from ancestor ✅) | executor: `ExecuteAction` / `ExecuteActionByUUID` + `SetActionCooldown` / `GetRemainingCooldown` ✅ PSC 59–63 (eligibility semantics ⚠️ Q3) or nudges via `GenerateNPCThought` ✅ / trigger | next-tick gap check vs `lastrun` rows; true event-evidence needs C++ (PSC has no recent-event read ✅ audited) |
| **W1.5 trigger-hybrid** | YAML triggers only (tick → `npc_thought`; group-address regex → `npc_thought` = D2) | board only | nudge-only | stock thought→memory pipeline carries intents into future dialogue organically |
| **W2 C++ (P4)** | `PublicGetRecentEvents` / `PublicGetRecentDialogue` ✅ + event callbacks | **own SQLite board** (§1.1, save+uuid-qualified) and/or **diary as ledger**: `PublicAddDiaryEntry` tagged `fw_note`/status → `DiaryQuery(order IdAsc, minId = lastId+1)` paging ✅ v11 (timeline-Clear tolerance ⚠️ Q12) | same executor via native-stub bridge | direct event-type filters (`spell_cast`, `dialogue`, `equip`, …) ✅ |

Mismatch rule (default policy): intent age > 1 tick ∧ no matching `lastrun` ∧ `is_follower` ∧ not in combat → queue execute-or-nudge. Detections of group addresses enqueue thinkers (cap, default 3).

## 6. Model variant wiring

`settings/FollowerLoops.yaml` — mechanism proven by AgencyEngine ✅: `variants:` names LLM-config profiles that `SendCustomPromptToLLM(prompt, variant, …)` resolves (base config + user overrides; **silent fallback to the default Dialogue LLM with no entry** ✅ settings header comment):

```yaml
plugin:
  name: FollowerLoops
  version: "0.1.0"
  description: "Follower-only background loops: an action-ensuring worker and a group thinker."
variants:
  - name: fw_gapcheck
    description: >-
      The worker's tick call — compares the ledger against the recent event tail and returns a tiny
      JSON diff. Non-latency-critical; cheapest model that keeps a JSON contract.
  - name: fw_thinker
    description: >-
      Per-follower intent pass. Dialogue-shaped input, JSON out, no TTS; defaults to the dialogue model.
schema:
  fields: []   # cadence, caps, toggles — same shape as AgencyEngine's LLM-override fields
```

Own knobs read via the `GetConfigString/Int/Bool/Float` family (✅ carried from the ancestor doc's verification).

## 7. Follower roster & eligibility

- Papyrus: follower-faction scan near the player (faction header ships ✅ `headers/Faction.psc`; exact EditorID ⚠️ Q7).
- Built-in `is_follower` decorator exists ✅ (`DecoratorLibrary` log line in `temp/SkyrimNet.log`) and is usable in eligibility rules ✅ `workflows/actions.md`.
- SeverActions ships its own follower management (`SeverActions_FollowerManager.pex` ✅ tree) — the action bridge can expose a richer roster decorator later, exactly like its `is_sever_follower` ✅ log line.

## 8. Build ladder

| Phase | Ships | Acceptance (each observable) |
|---|---|---|
| **P0 skeleton** | manifest + settings + placeholder prompts | content-layer scan line for our slug with `0 issues` in `temp/SkyrimNet.log` ✅ pattern; settings page appears ⚠️ |
| **P1 tick + board** | L1 quest, `fw_tick` event, nudge trigger, board code | `get_monitored_events` shows `fw_tick`; a manual tick produces a visible npc_thought; board keys readable by a debug decorator |
| **P2 worker** | gap-check prompt (cheap variant) + ledger statuses + executor on 2–3 benign follower actions | scripted "I'll wait at the inn" → note opens → executor fires & cools down → next tick verified → cleaned up |
| **P3 thinker** | T2 prompt + D1 dispatch + cap + serialization | ghost-spell replay: one line → Lydia speaks and casts; the other two cast from intent JSONs ⚠️ tuning (Q14) |
| **P4 C++** | W2 + T3 + event callbacks + **own SQLite board** (§1.1, with one-time import of the StorageUtil board rows) | only if the Papyrus cap (Q2/Q9), correlation (Q8), or a real relational board (uuid-qualified notes, cross-tick joins) is wanted |

Settings knobs (added per phase): tick cadence, worker-call cap/tick, auto-execute on/off (nudge-only mode), thinker cap/event, combat suppression, ring sizes.

---

Behavior & diagrams: [workflow-overview.md](./workflow-overview.md) · Verification queue: [open-questions.md](./open-questions.md) · Ancestor sketch: [`docs - plugin/looped-agent.md`](<../docs - plugin/looped-agent.md>)

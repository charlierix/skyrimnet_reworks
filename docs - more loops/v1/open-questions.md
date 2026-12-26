# Open questions — worker & thinker loops

Iteration doc. Everything listed here must be confirmed in-game or via the SkyrimNet MCP (`localhost:8889`) before the design relies on it. When a question resolves: write the answer into the owning doc (linked per row), mark the row **Resolved** with date + evidence, and remove stale guidance in the same pass.

Convention (from [`docs - plugin/README.md`](<../docs - plugin/README.md>)): ✅ already verified in a cited local source · ⚠️ open. Question numbers are stable — [workflow-overview.md](./workflow-overview.md) and [implementation-options.md](./implementation-options.md) reference them (Q1…Q18). Carried-over questions from the ancestor sketch are noted.

## Priority view

| Phase | Blocked by |
|---|---|
| P0 skeleton | Q13 |
| P1 tick + board | Q5, Q11, Q10 |
| P2 worker | Q1 (pivotal), Q6, Q2, Q3 (pivotal), Q8, Q14 |
| P3 thinker | Q4, Q7, Q14 |
| P4 C++ | Q9, Q12, Q16–Q18 |

---

## P0 — skeleton

| ID | Question | Why / where | How to verify | Status |
|---|---|---|---|---|
| Q13 | Does the dashboard render our plugin's settings page (`schema.fields`) and list our `variants:` for per-plugin LLM overrides? | Settings/knob wiring — implementation-options §6, §8 P0. AgencyEngine proves the file shape ✅; a *new* plugin id still needs one confirmation. | Install the skeleton; open dashboard Settings → our plugin; confirm `config/plugins/FollowerLoops/` is created on first save; variants visible | ⚠️ open |

## P1 — tick + board

| ID | Question | Why / where | How to verify | Status |
|---|---|---|---|---|
| Q5 | Which extraData field does Papyrus `RegisterEvent(eventType, content, …)` content land under for trigger `schemaConditions` (`description` vs `data`)? Does structured JSON survive, or description-string only? | The `fw_tick` nudge trigger's YAML — implementation-options §3 L1, ancestor open-Q2/Q5 (carried). | Manual tick → MCP `get_monitored_events`, read the `custom` event shape live; then `validate_custom_trigger` with the real field path | ⚠️ open |
| Q11 | Does the `WaitGameTime` tick loop behave across menu pause, fast travel, and sleep/wait time warp? Duplicate ticks on reload? | L1 driver is the only always-on surface — implementation-options §3 (carried from ancestor Q4). | Log one line per tick; play across menus, fast travel, a 10-h wait, save/reload; compare tick timestamps vs game clock | ⚠️ open |
| Q10 | `GenerateNPCThought` mechanics: which LLM config runs the produced thought (thought model?), any dedup/cooldown, and does the thought persist into the NPC's memory reliably? | The nudge channel's whole value is thought→memory→later dialogue — workflow-overview §1/§4. | POC tick calling it at varying intervals; check the dashboard log for the npc_thoughts render + model, and read the actor's memories via MCP | ⚠️ open |

## P2 — worker

| ID | Question | Why / where | How to verify | Status |
|---|---|---|---|---|
| Q1 | Render surface of a custom chat prompt (`SendCustomPromptToLLM` template) from an *external* plugin: can it call `render_subcomponent`, `render_template("components\\event_history")`, `render_character_profile` for arbitrary follower UUIDs? Which variables exist by default? | Pivotal: shapes the T2 thinker prompt AND the W1 gap-check context — implementation-options §4/§5, workflow-overview §1. Fallback if components are blocked: build the history tail in the context exactly like AgencyEngine ✅. | `validate_prompt` on a probe prompt that calls each construct; one in-game call; read any render-error banner + log line | ⚠️ open — pivotal |
| Q6 | Does the worker's view of the event tail include the player's raw line (input provenance)? | Group-address detection (D1) needs the player's words verbatim — workflow-overview §3. Depends on Q1; mooted by the P4 DLL route (`PublicGetRecentEvents` / `PublicGetRecentDialogue` ✅). | After the Q1 probe: render `event_history` from a custom prompt and confirm `dialogue_player_text` / `dialogue_player_stt` entries appear with `input.source` | ⚠️ open |
| Q2 | Papyrus response cap of 750 chars is documented ✅ (`SkyrimNetApi.psc`): is overflow a silent truncation or an error? Does the intent JSON + actor echo fit comfortably? | T2 thinker contract sizing — implementation-options §4. | Probe call asking for a >750-char reply; observe truncation vs failure | ⚠️ half-verified (cap documented, behavior not) |
| Q3 | Does `ExecuteAction` run the action's eligibility rules or bypass them? Does it work with YAML-plugin actions (incl. our bridge's), or only registered/Papyrus ones? | The executor's correctness — implementation-options §5 W1 (carried from ancestor Q1). Pivotal. | Pick one benign action with a known eligibility rule; execute for an eligible and an ineligible actor; watch the action log lines + world result; repeat with a YAML action | ⚠️ open — pivotal |
| Q8 | Papyrus callbacks carry no request id ✅ (signature is just `(response, success)`): do concurrent calls ever interleave out-of-order? Does serialize-after-callback chaining hold under rapid ticks? | Thinker dispatch correlation — workflow-overview §3, implementation-options §4. The JSON `actor` echo is the designed fallback; C++ closures ✅ moot it in P4. | Fire two calls back-to-back; log arrival order and match returned actor names to callers | ⚠️ open |
| Q14a | Gap-check JSON adherence at the cheap-model tier (parse-success rate per N ticks) | The worker is only as good as its diff JSON — workflow-overview §6 | 10-tick soak; count parse failures; tighten template or raise the variant's model if flaky | ⚠️ open |

## P3 — thinker

| ID | Question | Why / where | How to verify | Status |
|---|---|---|---|---|
| Q4 | What exactly does `npc_thought` with `targetScope: all_pinned_actors` cover — who counts as "pinned" (followers only? addressed NPC too?) and does the thought dedupe against the addressed follower's live dialogue_response call? | D2 strategy (regex trigger → fan-out thoughts) — workflow-overview §3, implementation-options §4 T1. Risk: the addressed NPC gets *both* a speech call and a thinker thought. | Craft the trigger; address one follower in a group; inspect which NPCs received thoughts (log) | ⚠️ open |
| Q7 | Follower roster enumeration: exact vanilla follower faction EditorID(s) to test, best Papyrus enumeration strategy (near-player scan + faction test), and behavior with custom follower frameworks (SeverActions roster decorator as the later path) | The loops' cost gate — implementation-options §7. | Dashboard decorator probe of `is_follower` per candidate; cross-check faction IDs; runtime scan test against a party | ⚠️ open |
| Q14b | Thinker tuning: intent-JSON quality/confidence calibration, cap sizing (default 3 per event), suppression during combat and during a live dialogue exchange (double-call avoidance when D2 timing collides with the real turn) | Acceptance of the ghost-spell replay — implementation-options §8 P3, workflow-overview §4/§6 | Replay the ghost-spell scene N times; tune prompt wording, caps, and suppression rules from observed misses | ⚠️ open |
| Q15 | D2 trigger wiring: on a `dialogue_player*` event, which field carries the raw line (`speaker`/`dialogue`/`listener` are documented ✅ — confirm live), does `validate_custom_trigger` accept the regex against it, and does the trigger fire in the same beat as the real dialogue processing? | Zero-code detection route — workflow-overview §3. | MCP `get_monitored_events` on a spoken group line; build + validate the trigger; time-stamp the resulting thought vs Lydia's reply | ⚠️ open |

## P4 — C++

| ID | Question | Why / where | How to verify | Status |
|---|---|---|---|---|
| Q9 | C++ `PublicSendCustomPromptToLLM` response limit — none documented ✅ (absence verified in `PublicAPI.h`); find the actual cap before designing long thinker outputs against it | Decides whether the DLL route can carry richer intent/briefs — implementation-options §4 T3, §8 P4 | Log the response length of a probe call asking for a very long output | ⚠️ open |
| Q12 | Diary-as-ledger behavior across a timeline Clear: writes refuse while `PublicGetTimelineState() == 1` ✅ documented, and `SkyrimNet_TimelineResolved` fires ✅ — confirm the ledger survives/respawns correctly and no duplicate notes appear post-Clear | The W2 ledger's durability policy — implementation-options §5 W2 | In a test save, force the Clear path; inspect diary ledger state before/after; confirm our pause-on-pending policy works | ⚠️ open (policy) |
| Q16 | Bundling feasibility: does the build setup accept the vendored sqlite3 amalgamation (MSVC v143, static `/MT` matching SkyrimNet), and does a hello-world SKSE plugin opening its own `.db` load clean? Local precedent check: SkyrimNet itself bundles SQLite ✅ (live log `SQLite version: 3.50.4`); OStimNet does **not** bundle its own (no sqlite in its vcpkg.json ✅) | Feasibility of the §1.1 own SQLite board — implementation-options §1.1 | Build the minimal plugin (SeverActions native-stub pattern), open a test db, write one row, confirm log lines + no content-layer issues | ⚠️ open |
| Q17 | Timeline-Clear policy for the SQLite board: on `SkyrimNet_TimelineResolved` state 3 (cleared — event live-verified ✅ in `temp/SkyrimNet.log` `ModEventSender.cpp:82`), delete our rows for that save (matching SkyrimNet's own deletion), keep them, or archive? | The §1.1 Lifecycle row's Clear policy; consistency with the W2 diary-ledger policy (Q12) | Force the Clear path in a test save; observe board contents before/after with each option; pick behavior | ⚠️ open (policy) |
| Q18 | Concurrency policy for the board: single connection behind a mutex vs a serialized write-queue thread, given SkyrimNet ThreadPool callbacks ✅ plus Papyrus-side stub access from the game thread | §1.1 Concurrency row — crash/lock freedom before the executor writes to the DB | Stress: continuous ticks + rapid dialogue while Papyrus natives hit the board; watch for SQLITE_BUSY, lockups or corruption in a full play session | ⚠️ open |

---

## Resolved log

*(empty — resolve ⇒ date + one-line evidence + the doc that absorbed the answer)*

| Date | ID | Outcome | Evidence | Absorbed into |
|---|---|---|---|---|
| | | | | |

## Cross-links

Behavior & diagrams: [workflow-overview.md](./workflow-overview.md) · Routes & storage: [implementation-options.md](./implementation-options.md) · Ancestor sketch: [`docs - plugin/looped-agent.md`](<../docs - plugin/looped-agent.md>)

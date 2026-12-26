# Follower Loops — v2 design index (restart pass)

Design phase — nothing is implemented yet. This folder is the **v2 redesign**: a ground-up pass after reflecting on v1. v1 stays as reference; its live-DB test cases and analyses are carried into v2 as requirements (coverage map in [design-overview.md](./design-overview.md), section 7).

Updated: 2026-12-26. Convention: ✅ verified in a cited local source · ⚠️ must be confirmed in-game / via the SkyrimNet MCP (tracked in [open-questions.md](./open-questions.md)).

## The design in one paragraph

A real-time **dispatcher** — mostly code, with one model call in flight at a time — watches for work (new player lines, intents due for verification, free interiority budget) and each pass fires exactly the **most-needed call next**, chosen under a call budget. Model work is split into three tiers: a **gate** (the decision model: cheap, frequent, typed answers — was the line for the party? which call is next? did X happen?), an **analyzer** (a cheap chat model returning small JSON, only when free text is unavoidable — intent intake and decomposition, failure classification) and the **thinker** (the dialogue-tier model, rare and budgeted — a per-follower intent plus one line of inner voice). Our own scraper parses those outputs: action calls go to a dispatch queue whose cooldowns and eligibility checks live in our ledger (the engine's `ExecuteAction` bypasses both ✅), and durable text is written back into SkyrimNet's event store through our own registered event type, so later dialogue can see it.

## What changed from v1, and why

| Topic | v1 | v2 | Why |
|---|---|---|---|
| Cadence | tick every in-game hour | real-time dispatcher: ~10 s code poll, adaptive heartbeat for the model 'eyes' | one in-game hour is only 2–3 real minutes in play, so the hourly tick waits minutes on a same-beat decision and still fires about 25 times per played hour |
| Worker | one chat 'gap check' call per tick doing everything | code dispatcher + three model tiers (gate / analyzer / thinker) | typed decision calls are the cheapest reliable frequent call; free text only where needed |
| Detection | assumed the worker sees the event tail | Papyrus cannot read events ✅, so detection is a call whose template reads events; adaptive backoff; C++ callbacks at P4 | measured load: ~3 LLM-backed rows per active minute already |
| Thinker trigger | enqueued at the next tick | authorized by a gate pass over everything since the last pass | latency; the thinker fires only when something demands it |
| Correlation | actor echo in JSON (callbacks carry no request id) | single in-flight slot — correlation by construction | simpler, and it enforces spacing |
| Execution | `ExecuteAction` + engine cooldowns | our ledger owns cooldowns **and** the eligibility pre-check | `ExecuteAction` runs irrespective of cooldowns or eligibility ✅ |
| Durable store | diary as the ledger at P4 | own registered event type at P1–P3 (visible to later prompts ⚠️), optional diary bridge; exact diary writes stay at P4 | no dialogue-facing prompt reads the diary ✅; Papyrus cannot write diary content ✅ |
| Backpressure | stagger informally | one call in flight, minimum spacing, rolling budgets, backlog merged by cursor | avoid bursts on top of existing traffic |

## Doc map

| Doc | Contents |
|---|---|
| [design-overview.md](./design-overview.md) | Measured call-volume baseline, architecture, the dispatcher loop, priority table, budgets, the three tiers, notes v2, ghost-spell walkthrough, test-case coverage map, build ladder |
| [worker-options.md](./worker-options.md) | The 'what is the worker' question as options with pros and cons: worker shapes, scheduler shapes, detection sources, and the verdict |
| [contracts.md](./contracts.md) | What each model call reads and returns: gate decision-template sketch, analyzer and thinker JSON contracts, scraper rules, ledger record, custom events, settings knobs |
| [storage-and-bridges.md](./storage-and-bridges.md) | Where outputs land and how they resurface: the diary-visibility finding, landing zones per phase, custom event schema, trigger-to-diary bridge, nudges |
| [open-questions.md](./open-questions.md) | v2 verification queue (new N-series plus carried v1 questions) and what v2 grounding already resolved |

## Terms added in v2

- **Dispatcher** — the code loop that owns the queue and fires one call at a time.
- **Gate** — the decision-model pass: eyes, address triage, next-call pick, batched verification.
- **Analyzer** — the cheap chat call that returns small JSON when free text is needed.
- **Heartbeat** — the adaptive interval between gate passes when nothing else is due.
- **Evidence class** — how a note is verified: `exact`, `claim`, `none`, or `state`.
- **Variation ladder** — bounded retries where every retry must change something.
- **Stand-down** — a player line that parks related notes ('I'll handle it').

## Sources of truth

Same roots as v1: kit docs `okf/skyrimnet-1.4.2-rc1/` (prompts, triggers, actions, API), game plugin `sources/SkyrimNet-GamePlugin-1.4.2-rc1/` and `okf/skyrimnet-gameplugin-1.4.2-rc1/`, Papyrus surface `docs - plugin/extra-follower-commands/papyrus-skyrimnetapi.md`, C++ API `sources/SkyrimNet-1.4.2-rc1-dev-tools/CppAPI/PublicAPI.h`, precedents AgencyEngine / OStimNet / SeverActions, and the live-DB evidence in `v1/test cases - live db/` plus `.stage/`. For anything live, the SkyrimNet MCP is the source of truth.

## Status

Rough v2 design for review. Next step: resolve the pivotal questions N1–N3 (template render surface, decisions route, custom-event rendering) with a small probe plugin, then confirm the worker shape verdict in worker-options.md with the user.
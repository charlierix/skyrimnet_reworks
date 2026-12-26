# Open questions — v2

Everything here must be confirmed in-game or via the SkyrimNet MCP before the design relies on it. When a question resolves: write the answer into the owning doc, add a row to the resolved table, and remove stale guidance in the same pass. ✅ verified in a cited local source · ⚠️ open. N-series ids are new in v2; v1 ids are referenced where carried (the full v1 list is in v1/open-questions.md).

## Priority view

| Phase | Blocked by |
|---|---|
| P1 eyes and ledger | N1, N2, N3, N9 (N4 and N5 gate only the optional diary bridges) |
| P2 executor | N6, N10, N11, N12 |
| P3 thinker | N7, N8, N12 |
| P4 C++ | v1 Q9, Q12, Q16, Q17, Q18 |

## P1 — eyes and ledger

| ID | Question | Why it matters | How to verify |
|---|---|---|---|
| N1 | Render surface for our templates (pivotal; carries v1 Q1). Can custom prompts and decision templates call `get_recent_events`, `decnpc`, `is_follower` and `is_in_combat`? What is the exact signature of `get_recent_events`, and how do its rows print? Which context variables exist by default? | Every gate, analyzer and thinker call reads the world through these. | Validate a probe template that calls each construct; make one live call; read the render errors and the log. |
| N2 | Decisions route. Is a decisions provider configured on the rig? Does the Papyrus callback of a custom decision template return every question's answer and probabilities, as documented? What exactly happens on the no-decisions-route error? | The gate tier depends on it; the analyzer-only worker shape is the fallback. | One probe call with two questions; log the callback arguments; repeat with the route removed. |
| N3 | Custom-event rendering. Does an event we register with our own schema render into that actor's later prompts, in the voice of our format template? | The durable store in P1–P3 is the event store. | Register a test type, emit one event, trigger a dialogue, inspect the rendered prompt or log. |
| N9 | Real-time poll loop (carries v1 Q11 in real-time form). Does a wait-based loop behave across menus, pause, fast travel and sleep? Do duplicate loop instances appear after save and reload? | The dispatcher's driver. | Log one line per poll; play across menus and a long wait; save and reload; compare counts. |
| N4 | Diary event visibility. Do the rows of the diary-creation event reach event history, and so later prompts? | Decides whether the stock diary flow already feeds dialogue context. | Force a diary generation, then inspect a later rendered prompt or the log for that row. |
| N5 | Trigger bridge eligibility (carries v1 Q5). Is a custom event type registered through our own schema trigger-eligible, and which field path exposes the intent text? | The optional zero-code diary bridge in storage-and-bridges.md section 3. | Register the schema, emit one event, write the trigger, validate it with the trigger validator, then read the written diary row. |

## P2 — executor

| ID | Question | Why it matters | How to verify |
|---|---|---|---|
| N6 | Response cap (carries v1 Q2). The Papyrus response cap of 750 characters is documented in the v1 audit; on overflow, is the reply truncated or does the call fail? | Sizes the analyzer and thinker JSON. | A probe call that asks for a long reply; observe truncation or failure. |
| N10 | Action scraping. Does the engine parse action lines inside custom-prompt responses? The design assumes it does not. | The scraper is ours by design; a yes would simplify it. | A probe reply containing an action line; watch the action log. |
| N11 | Eligibility pre-check without C++. Is there a decorator or prompt-side view that lists which actions an actor is currently eligible for? | The engine's execute call bypasses eligibility, so the ledger must check it first. | Query the decorator list for an actions listing; test it in a template. |
| N12 | Cheap-tier soak (carries v1 Q14). Analyzer JSON parse success per 100 calls, and measured extra calls per active hour against the budget defaults. | Sets the final budget knobs. | A 100-call soak; count parse failures and calls per hour. |

## P3 — thinker

| ID | Question | Why it matters | How to verify |
|---|---|---|---|
| N7 | Dynamic choice keys (pivotal for the gate). Our decision template's choice keys are rendered from caller context (roster names). Does the decisions route accept them? The game's own selectors use supplied pairs as keys. | The gate's address and next questions name followers. | A probe template with context-supplied keys; read the callback answers. |
| N8 | Fan-out scope (carries v1 Q4). What does the all-pinned-actors scope of a thought trigger cover, and does the addressed follower get a second, duplicate call? | The optional pattern-trigger complement. | Build the trigger; address one follower in a group; inspect which NPCs received thoughts. |

## P4 — C++

Carried unchanged from v1: the response limit of the C++ custom prompt call (Q9), the diary ledger across a timeline clear (Q12), SQLite bundling (Q16), the board's clear policy (Q17) and board concurrency (Q18).

## Resolved by v2 grounding

| Date | Item | Outcome | Evidence | Absorbed into |
|---|---|---|---|---|
| 2026-12-26 | v1 Q3 | The engine's execute call runs irrespective of cooldowns and eligibility, so the ledger owns both. | Papyrus API doc, the `ExecuteAction` row. | contracts.md section 6; README change table |
| 2026-12-26 | v1 Q8 | Mooted by design: one call in flight means each callback belongs to the current job. | The single-slot dispatcher. | design-overview.md section 2 |
| 2026-12-26 | v1 Q10 | Thought generation persists the thought to the actor's event history (asynchronous, model-generated). | Papyrus API doc, the `GenerateNPCThought` row. | storage-and-bridges.md section 4 |
| 2026-12-26 | v1 Q1 (partial) | A decorator-based read path exists: the stock thoughts prompt reads events through `get_recent_events` when no events are supplied. | v1 prompt comparison, section 3 (file read). | contracts.md section 1; N1 confirms it for our templates |
| 2026-12-26 | diary visibility | No stock prompt reads diary entries; only the diary prompt and the dynamic bio update prompt reference the diary data (the few other hits in the tree are prose mentions, not reads). | Search of the stock prompt tree. | storage-and-bridges.md section 0 |

## Cross-links

Behavior and diagrams: [design-overview.md](./design-overview.md) · Options: [worker-options.md](./worker-options.md) · Contracts: [contracts.md](./contracts.md) · Stores: [storage-and-bridges.md](./storage-and-bridges.md) · v1 queue: [v1/open-questions.md](../v1/open-questions.md)
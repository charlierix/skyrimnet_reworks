# Contracts — what each call reads and returns

Design doc; sketches, not final prompt text. ✅ verified in a cited local source · ⚠️ confirm in-game (open-questions.md). Chat prompts live under our plugin's `prompts/`; the decision template under `prompts/decisions/fw/`. Every template must pass `validate_prompt` through MCP before use.

## 1. Shared rules

- Our templates read game state through decorators directly. `get_recent_events`, `decnpc`, `is_follower`, `is_in_combat`, `location` and `gameTime` are documented decorator names. Whether our templates can also render the stock components is open ⚠️ N1; the design does not depend on it.
- Context passed from Papyrus in the context JSON: `cursor_note` (a game-time string for our last pass), `roster` (names and UUIDs), `notes_summary` (open notes, one line each), `due_notes` (ids due for verification), `candidates` (the legal next-call keys), `job`.
- Identity rule from the stock style guide: a person is named with pronouns taken from `decnpc()`, never a bare 'you'.
- Indentation is 4 spaces; section markers never appear in a decision template.

## 2. Gate — decision template `fw/gate` (one typed pass)

Purpose: eyes, address triage, next-call pick and batched verification in one decision call. Markers follow the decision format: a `[ state <field> ]` block per input, a `[ question <id> choice|noul ]` block per question, one criterion per line.

```
{# fw/gate - one typed pass over everything since the previous pass. #}

[ state beat ]
Most recent events, oldest first. Several player lines may have arrived
since the previous pass; treat them as one beat.
{% for e in get_recent_events(25, roster_uuids) %}
{{ e }}
{% endfor %}
[ end state ]

[ state roster ]
{% for f in roster %}
{{ f.name }}{% if is_follower(f.uuid) %} [COMPANION]{% endif %}{% if is_in_combat(f.uuid) %} [IN COMBAT]{% endif %}
{% endfor %}
[ end state ]

[ state notes ]
{% for n in notes_summary %}- #{{ n.id }} {{ n.line }}
{% endfor %}
[ end state ]

[ question address choice ]
[ criteria ]
none: The latest player line is not for a companion
{% for f in roster %}{{ f.key }}: The line is for {{ f.name }} alone
{% endfor %}party: The line is for the whole party or changes everyone's plans
[ end criteria ]
[ end question ]

[ question next choice ]
[ criteria ]
none: Nothing needs a model call now
{% for c in candidates %}{{ c.key }}: {{ c.description }}
{% endfor %}[ end criteria ]
[ end question ]

{% for d in due_notes %}
[ question done_{{ d.id }} noul ]
[ criteria ]
true: An event or {{ d.actor }}'s own words show that note #{{ d.id }} happened
false: There is no sign that it happened
[ end criteria ]
[ end question ]
{% endfor %}
```

Notes on the sketch:

- The exact signature of `get_recent_events` and the way its rows print are part of N1; the stock thoughts prompt uses it as a fallback, so the decorator exists.
- Choice keys come from the caller's context (`roster`, `candidates`); the code pre-filters candidates by budget, cooldown, combat and caps. Dynamic keys follow the game's own supplied-pairs precedent (target and speaker selectors); our context-supplied keys are unverified ⚠️ N7.
- Due verifications batch into the same pass, bounded by `max_verify_per_pass` (default 3).
- The game reads answers by question id and option key, so ids and keys are stable strings our code owns.
- Papyrus call: `SkyrimNetApi.SendCustomDecisionToLLM("fw/gate", contextJson, self, "FW_Main", "OnGate")`. The callback is `(String answer, String resultJson, int success)`; the JSON carries every question's answer and probabilities. On `success == 0` with the no-decisions-route error, fall back to a chat-shaped pass on the analyzer variant ⚠️ N2.
- If the whole roster is in combat, code skips the pass before rendering — no call is made.

## 3. Analyzer — `fw_intake` (cheap chat to JSON)

Reads: the beat (everything since the cursor), roster names, and the action names available to the actor. Instruction: output one JSON object and nothing else.

```
{
  "actor": "Maelia",
  "beat": "the player asked her to take the tome and read it",
  "party": false,
  "confidence": 0.8,
  "notes": [
    {"intent": "take the Spell Tome from the player", "action": "TakeItem",
     "args": {"item": "Spell Tome: Repel Undead"}, "evidence": "exact", "depends_on": 0},
    {"intent": "read it aloud", "action": "ReadBook",
     "args": {}, "evidence": "claim", "depends_on": 1}
  ]
}
```

Rules: total output stays near 600 characters (the Papyrus response cap is 750, documented in the v1 audit; overflow behavior is open ⚠️ N6). An unknown or uncertain action is reported as `action: null` and becomes a nudge. `evidence` is one of `exact`, `claim`, `none`, `state`. `depends_on` links a composite ask into a chain.

## 4. Analyzer — `fw_classify`

Reads: the failed note, the engine's failure text and a short tail. Returns:

```
{"class": "structural", "variation": "none", "reason": "no such item exists in the player's inventory"}
```

`class` is `structural` or `transient`; `variation` is `args`, `nudge` or `none`. Structural failures are never retried with the same action; they end loud and, when party-relevant, write a world-knowledge fact.

## 5. Thinker — `fw_thinker` (dialogue tier to JSON plus one inner line)

The scaffold follows the dialogue prompt's spine (identity, profile, recent tail, then the task with the eligible action names and parameters at the end) and replaces speech with a decision instruction — the reuse plan from v1's prompt comparison.

```
{
  "actor": "Jenassa",
  "intent": "cast the ghost spell with the group",
  "action": {"name": "GhostSpell", "args": {"target": "self"}},
  "confidence": 0.8,
  "speak": false,
  "thought": "Finally he asks us all at once - I have been ready for an hour."
}
```

- `thought`: one line, first person, inner voice. It is the durable interiority (case tc-10). Voice rules match the ones already proven in-game by the subliminal-thought action: no quotation marks, no narration markers, the thinker is 'I'.
- Total output stays near 600 characters.
- The thinker runs only for non-addressed companions (or party-relevant beats within budget), one follower per dispatcher pass, under the per-event and rolling caps.
- `speak` is false by default; a true value marks an intent worth bringing up in the follower's next real dialogue, which the worker delivers as a nudge — never as speech of its own.

## 6. Scraper rules (our code, inside the callbacks)

1. Accept an action only from the structured `action` field, never from free text. Engine-side scraping of custom-prompt responses is undocumented; assume none until a probe shows otherwise ⚠️ N10.
2. Validate the name against our allowlist (our action pack plus vetted verbs) and the argument keys against the action's parameters.
3. Below the confidence threshold (default 0.6) the disposition is a nudge, never auto-execution.
4. Our ledger records the last-fired time per actor and action. The engine's execute call bypasses cooldowns and eligibility, so the cooldown and the pre-check are ours.
5. Every dispatch, give-up and structural failure writes a loud one-liner as a persistent event — the player learns from the world instead of asking (case tc-08).
6. Any parse failure counts against the pass; repeated failures back the heartbeat off and double the spacing.

## 7. Ledger record

StorageUtil keys now; the same row shape becomes the SQLite board at P4.

| Field | Meaning |
|---|---|
| `id`, `kind` | identity; intent, composite child, maintenance (refresh) or failure |
| `actor_uuid` | owner |
| `intent`, `action`, `args` | what, and how (validated against the vocabulary) |
| `evidence` | `exact`, `claim`, `none` or `state` |
| `depends_on` | parent note id (composite chains, teaching plans) |
| `attempts`, `variations_left` | the retry ladder; every re-dispatch must be a variation |
| `status` | open, blocked, dispatched, verified, resolved, failed, stale, suppressed |
| `created_wall`, `updated_wall`, `created_game` | both clocks (spacing uses wall time, prompts read game time) |
| `last_result` | engine return or model verdict, one line |
| `suppress_until` | stand-down parking (case tc-08) |
| `refresh_every` | maintenance interval (case tc-01 buff upkeep) |

## 8. Events we emit

| Type | Written with | Content |
|---|---|---|
| `fw_intent` | `RegisterEventByUUID`, after our schema is registered with `RegisterEventSchema` | the actor's intent and inner line, first person |
| `fw_outcome` | `RegisterPersistentEventByUUID` | loud one-liners: done, gave up, structurally impossible |

Whether these render into later prompts is open ⚠️ N3; details in storage-and-bridges.md.

## 9. Settings (`settings/FollowerLoops.yaml`)

- `variants:` `fw_analyzer` (the cheapest model that keeps a JSON contract) and `fw_thinker` (defaults to the dialogue model; the variant mechanism falls back silently when no override is set).
- `schema.fields:` minimum spacing, rolling call cap, thinker caps, heartbeat intervals, evidence window, maximum open notes, auto-execute on or off (nudge-only mode), combat suppression.
- Values are read with the `GetConfig` family.
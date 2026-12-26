# Live-DB test cases — mining pass 1

Collected from a single playthrough DB per the brief: examples of **failures and misses that this (or a similar) loop architecture might solve**. Cases were mined, not tailored to the current design. Per instruction, **analysis/scrutiny of the design is out of scope for this pass** — every case doc carries an empty Analysis section for later.

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Method

- Deterministic SQLite mining over `events` (`memories` / `diary_entries` used for reference checks); text detectors over player-line JSON (`dialogue_player_stt`, `dialogue_player_text`, `dialogue_player`).
- Follow-through checks: presence/absence of item / sleep / book / spell event rows in stated game-time windows (window noted per case). Raw outputs: `.stage/verify_followthrough.txt`, `.stage/verify_failretry.txt`.
- All intermediate dumps live in `/a0/usr/projects/skyrimnet_reworks/.stage/` (per-topic files named in each case).

## Headline counts

| Signal | Value |
|---|---|
| party-directed group-address lines (detector) | 249 — 247 with no party reply in the same-window check |
| bed/sleep lines touching the party | 396; `sleep_start` rows: Sybil 11, followers **0** |
| explicit “take + read” composite asks | 8; `book_read` rows: Sybil 78, followers **0** |
| recorded action-failure rows | 148; 18 sampled across sub-classes, **0 retried** within ≤2 game-days |
| player no-op/retry lines to party | 38 |
| follower wait/follow/come commands logged | 22; `follower_stays` rows in DB: **1** |
| dangling `related_event_ids` (memory/diary → missing events) | 10 rows |
| `npc_thoughts` rows for the whole playthrough | 8 (Maelia 3, Laurel 3, Astra 2) |

## Caveats

- “No evidence row” ≠ proof nothing happened — some channels (follower sleep, follower book_read) never fire at all in this build; that absence is itself part of the case.
- Dialogue and memory text are claims (memories can hallucinate). Event rows are the closest ground truth here — and the dangling-reference case shows even those get removed underneath surviving memory/diary text.
- Follow-through windows are generous (up to ~1 game-day, same-location matching); a wider net would only strengthen the “nothing happened” readings.

> NOTE: the dialogue that gets written to the event table no longer has the `ACTION: XXX { "intent": ""}` block at the end, so is difficult to mine for after the fact.  evidence of spells being cast, items transferred may not survive long term in the db.  so this scan tried to find examples based on speech patterns and memories, but don't assume lack of evidence is the same as failure

## Case map

| Case | Phenomenon |
|---|---|
| [tc-01](tc-01-multicast-single-responder.md) | Group command → one responder; re-prompt each by name |
| [tc-02](tc-02-sequential-teaching.md) | Party-wide capability rollout only works one-on-one |
| [tc-03](tc-03-sleep-no-evidence-channel.md) | Sleep/bed promises with no evidence channel |
| [tc-04](tc-04-composite-take-read.md) | One line, two actions (take + read): second half evaporates |
| [tc-05](tc-05-transfer-asks-no-execution.md) | Single transfer asks (tomes, gold) with no execution |
| [tc-06](tc-06-wait-stay-hold.md) | Wait/stay/hold commands without compliance evidence |
| [tc-07](tc-07-failures-dead-ends.md) | Recorded action failures as dead ends (incl. cast fizzles) |
| [tc-08](tc-08-player-as-gap-checker.md) | Player manually plays the verify loop: no-op detection by eye |
| [tc-09](tc-09-self-reports-and-wash-away.md) | Self-reported history vs. missing event rows |
| [tc-10](tc-10-interiority-gaps.md) | Group lines with zero per-follower interiority |
| [tc-11](tc-11-combat-coordination.md) | Combat imperatives to two followers, follow-through untraceable |
| [tc-12](tc-12-state-interrogation.md) | “What actually happened?” stays unknown until the player asks |

## Analysis pass (2026-12-25)

Every case doc now carries a filled Analysis section (independent pass per doc). Verdicts:

| Case | Verdict | One line |
|---|---|---|
| [tc-01](tc-01-multicast-single-responder.md) | in scope | canonical case for both loops; event-driven fan-out + evidence map |
| [tc-02](tc-02-sequential-teaching.md) | partial | loops track/verify the rollout; lessons stay in dialogue (plan-children) |
| [tc-03](tc-03-sleep-no-evidence-channel.md) | partial | engine-side channel missing; loop stops unverifiable churn, ends loud |
| [tc-04](tc-04-composite-take-read.md) | in scope | action chaining: `depends_on` linkage + verify-then-dispatch |
| [tc-05](tc-05-transfer-asks-no-execution.md) | in scope | worker's purest case; state-over-absence, nudge-first requeue |
| [tc-06](tc-06-wait-stay-hold.md) | out | combat scripts + no evidence channel; thin state-query hook only |
| [tc-07](tc-07-failures-dead-ends.md) | in scope | variation ladder; structural vs transient intake classification |
| [tc-08](tc-08-player-as-gap-checker.md) | partial | worker absorbs the no-op/retry half; loud outcomes + player stand-down |
| [tc-09](tc-09-self-reports-and-wash-away.md) | partial | verification snapshot pattern; engine trimming unfixable, risk contained |
| [tc-10](tc-10-interiority-gaps.md) | in scope | the thinker's founding case; budget + party-relevant triggers |
| [tc-11](tc-11-combat-coordination.md) | out | combat scripts; no-cast-success nugget absorbed into evidence classes |
| [tc-12](tc-12-state-interrogation.md) | partial | loop-verified state becomes queryable via world-knowledge fact writes |

Cross-cutting design proposals recurring across the analyses (candidates for a future revision pass of the design docs; each is detailed and cited inside its originating case):

1. Evidence map keyed by action hint, with classes: `exact` / `claim` / `none` / `state` (tc-01, tc-03, tc-04, tc-05, tc-07, tc-11)
2. Failure variation ladder + structural-vs-transient intake classification (tc-07, tc-05)
3. Note linkage: `depends_on` and plan-children for multi-part intents (tc-04, tc-02)
4. Verify-then-dispatch tick ordering; same-beat fan-out preferred via D2 trigger / P4 callbacks (tc-01, tc-04, tc-10)
5. World-knowledge fact writes as a byproduct of the verify pass, with provenance wording (tc-12, tc-09)
6. Interiority budget per tick; thinker triggers extended from address-shaped to party-relevant lines (tc-10)
7. Loud outcomes (one-liner persistent events) universally; player stand-down instruction class (tc-08, tc-05, tc-07)
8. Refresh-annotation notes for maintenance-type intents such as buff reapplication (tc-01)

# TC-01 — Group command, single responder

Source DB: `SkyrimNet-1795565318742-693744.db` — 17,943 events, 18th of Last Seed to 12th of Sun's Dusk, 4E 201. Party: Sybil (player), Maelia, Astra, Laurel. `#NNNN` = row id in the `events` table. “No evidence” below means no matching event row within the stated window; evidence = event rows only; dialogue/narration text counts as claims, not verified action.

## Description

Player issues one line addressed to the whole party (or naming two followers). Only the follower the dialogue selector picked answers or acts; the rest are silent and nothing else happens. Getting every follower to actually fire the requested action required one-by-one re-prompts. The “Ghost Up” sequence at Wilhelm's inn is the cleanest instance; two in-combat group cast-asks show the same shape with zero casts from anyone; a group gold-split ask evaporates entirely.

## Examples

### “Ghost Up” at the inn (Middas, 12th of Sun's Dusk, 3:25–4:00 AM)

- `#17932` Sybil→Astra: “Alright, Ghost Up!” → `#17933` Astra alone: “Ghost squad, assembled — and apparently the disguise doesn't just make me look dead…” No trace from Maelia or Laurel.
- Player must re-prompt individually:
  - `#17934` Sybil→Laurel: “Laurel, you want to ghost up? Maelia, ghost up?” → `#17935` Laurel: “Sure, why not — three spirits walking into Wilhelm's at three in the morning…”
  - `#17936` Sybil→Maelia: “Maelia?” → `#17937` Maelia: “Aye, ghost me up — fair warning though, I learned this off you barely a day ago, same as Laurel…”
  - `#17938` Sybil→Astra: “Astra, you may want to reapply so it doesn't wear off early.” → `#17939` Astra: “Reapplying now…”
- Net: four commands plus a reapply nudge to get all three followers acting. No activation event rows exist for anyone — “acting” is only visible as NPC self-narration (e.g. `#17926` Astra: “*Half-transparent, Astra drifts a step toward the iron door.*…”).

### Group freeze-cast asks in the barrow (Tirdas, 11th of Sun's Dusk)

- `#17671` Sybil→Maelia: “Can you guys try Freeze Nearby Draugr?” → `#17672` Maelia alone: “Don't know that one — my Soothe's already got them drowsy, hit them now!” No cast row from anyone.
- `#17818` Sybil→Laurel: “Can you guys please try to freeze him? Like we spent all this time…” → `#17820` Laurel: “No frost in my pocket — it's fire and sun with me! Roasting it where it stands!” No cast rows; the miss is acknowledged later: `#17834` Laurel: “Crushed by a rockfall before anyone could frost it — the barrow heard your request and took it literally.”

### Group gold split (Tirdas, 9th of Hearthfire, 1:24 AM)

- `#4419` Sybil→Astra: “Well, let's solve the gold problem right now. I'm holding like 3,200 gold, so each of you take 1,000. You go ahead and start first, Astra. Take 1,000 gold off of me.”
- Checked +1 game-day: no `item_taken_from_player` / `gold_given` / related row by any party member. The ask evaporates (the `gold_given` channel does fire elsewhere in this DB, so it is not a logging gap).

## Observable notes

- Detector pass: 249 party-directed group-address lines this playthrough; 247 had no party reply inside the detector window (~4.8 game-hours, same location). Most hits are chatter; the command-shaped ones above are the sharp instances.
- Dumps: `.stage/multicast_party.txt`, `.stage/multicast_hits.txt`, `.stage/ghost_player_lines.txt`.

## Analysis

**Verdict:** In scope — the canonical case for both loops. It is the thinker's founding scenario (multicast fan-out) and the worker's (party commands that die outside the addressed follower).

**How the loops help**

- The gap-check sees the raw line (D1, ⚠️ Q1/Q6) and the note captures the party-wide intent; the thinker then runs for `roster − addressed` (cap 3). With T2, Maelia and Laurel return intent JSONs (`{"actor":"Laurel","intent":"cast Disguise Ghost","action_hint":"…"}`) which the worker executes (✅ `ExecuteAction` + cooldown, ⚠️ Q3) or nudges (T1 fallback). One line, three actors: the four-command fan in `#17932`–`#17939` becomes one line plus two cheap calls.
- The zero-cast freeze asks (`#17671`, `#17818`) are improved by the thinker's **eligible-actions tail**: followers lacking the spell return "don't know it"-shaped intents or none — no hopeful dispatching of impossible actions.

**Holes & proposed modifications**

1. **Beat latency vs. hourly tick.** The design queues thinker dispatch at the next tick (workflow §1/§4): up to an in-game hour after the line — but a group command is a same-beat decision. → Make fan-out **event-driven wherever possible** (D2 trigger, ⚠️ Q15; or a W2 C++ `dialogue_player*` callback ✅ v5) and demote the hourly tick to backstop (verification, cleanup, missed detections).
2. **No evidence class exists for this family.** No activation rows for anyone; "acting" is narration claims, and stored dialogue loses its `ACTION:` block (README note). → Add an **evidence map** (`action_hint → evidence kinds`) to the board; for evidence-less actions set a `claim`-class policy: one dispatch, verify-weak on the actor's contemporaneous claim (`#17939` "Reapplying now…"), then TTL-exit — no blind re-dispatching of casts the engine may already have made.
3. **Double-call risk.** Astra, the addressed follower, gets a real `dialogue_response`; if D2's `all_pinned_actors` also reaches her (⚠️ Q4) she gets a thinker thought on top. → Fan out to `roster − addressed` when we dispatch; for D2 accept the overlap (thought is memory-only) or restrict scope once Q4 resolves.
4. **Buff upkeep is another lifecycle.** `#17938` ("reapply so it doesn't wear off") is a *maintenance* intent the open→dispatched→verified chain cannot express. → Support a `refresh` annotation on notes (condition: N ticks / near expiry) checked each tick; the worker then keeps promised states up, not just one-shot executions.
5. **Correlation at P2/P3.** Same-beat fan-out makes interleaved callbacks likelier (no request id in Papyrus callbacks, ⚠️ Q8). → Serialize the fan-out or rely on the JSON `actor` echo (already in the T2 contract); T3 closures fix it natively at P4.

**Detailed flow — proposed design**

```mermaid
sequenceDiagram
    autonumber
    participant Pl as Player
    participant Ts as Target selector
    participant Dr as dialogue_response (Astra)
    participant Fx as Fan-out layer (trigger or callback)
    participant Tk as Thinker (Maelia, Laurel)
    participant Ld as Ledger plus executor
    participant Ws as Worker tick (hourly)
    Pl->>Ts: party line "Ghost Up"
    Ts->>Dr: Astra selected
    Dr-->>Pl: Astra speaks and casts (embedded action)
    Fx->>Fx: group address detected - roster minus Astra, cap 3
    Fx->>Tk: T2 thinker call (serialized, or actor echo per Q8)
    Tk-->>Ld: intent JSON per follower (eligible-actions tail consulted)
    Ld->>Ld: note open to dispatched (ExecuteAction plus cooldown, or nudge)
    Note over Ws: next hourly ticks
    Ws->>Ld: verify via evidence map (class claim for this spell family)
    Ws->>Ld: refresh check (reapply before expiry) and cleanup
```

D2 zero-code variant: the same fan-out emits stock `npc_thought`s (T1) — no dispatch code, but unstructured output the worker cannot execute from; a legitimate first-playable while Q1/Q15 are open.

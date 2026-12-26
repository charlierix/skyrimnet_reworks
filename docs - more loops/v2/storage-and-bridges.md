# Where outputs land — stores and bridges

Design doc. It answers: can thinker output 'go into the diary table'? Which store actually resurfaces in later dialogue? What can Papyrus write at all? ✅ verified in a cited local source · ⚠️ confirm in-game (open-questions.md).

## 0. The diary finding

- From Papyrus, diary writing is generation only: `GenerateDiaryEntry(actor)` asks the stock diary prompt to compose an entry from recent memories and events. There is no parameter for content.
- Exact-content diary writes exist only in C++: an add-with-tags call, update, delete and tag-filtered paging (public API v11). That is the P4 route, unchanged from v1.
- No dialogue-facing prompt reads the diary. A search of the stock prompt tree finds the diary referenced only by the diary prompt itself (the previous entry, for continuity) and by the dynamic bio update prompt (the latest entry, to shape profile updates); the few other hits are prose mentions inside character-bio files, not reads of diary data. Nothing in the dialogue prompt, the thoughts prompt or the event history components mentions the diary.
- Whether diary-creation event rows reach event history, and so later prompts, is unverified ⚠️ N4.

Consequence: in P1–P3 the store that actually resurfaces is the **event store**. Intents and outcomes are written as our own registered event type, plus persistent events and world knowledge. The diary stays a flavored long-form record — reached through a trigger bridge (section 3) or the C++ API — and it matters indirectly, because diary text steers dynamic profile updates.

## 1. Landing zones

| Output | P1–P3 write | P4 upgrade | Resurfaces in |
|---|---|---|---|
| intent and inner voice | `fw_intent` custom event | diary entry with our tag | the actor's later prompts through event history ⚠️ N3 |
| outcome one-liners | persistent event by UUID (informs actors without triggering dialogue reactions) | same | nearby actors' context |
| party facts (for example 'Maelia lacks Firebolt') | `AddWorldKnowledge` with a condition expression | same | prompts through world-knowledge injection |
| in-character nudge | `GenerateNPCThought` (persists to the actor's event history) | same | the actor's memory and event history |
| ledger, cooldowns, cursor | StorageUtil keys | own SQLite board (v1 §1.1: save and UUID qualified) | our code only |

## 2. Custom event schema (both calls are Papyrus)

Registration takes the event type, display name, description, a fields JSON, format templates JSON, an ephemeral flag, a default TTL in milliseconds and a short-lived flag. Emission is the by-UUID register call with originator and target UUIDs.

Sketch for `fw_intent`:

| Setting | Value |
|---|---|
| type | `fw_intent` |
| fields | actor, intent, action, confidence |
| format template | one first-person line in the actor's voice |
| ephemeral | false |
| originator and target | the actor (both), so the entry reads as the actor's own |
| TTL | default |

The schema is registered once at start; re-registering replaces our own type. Whether the row renders as intended is N3.

## 3. Trigger to diary bridge (optional; no loop code)

A YAML trigger can write a diary entry whose content is a template. Sketch:

```
name: fw_intent_to_diary
eventCriteria:
  eventType: fw_intent
response:
  type: diary_entry
  targetScope: triggering_actor
  content: {{ event_json.intent }}
```

Effect: every intent we log also becomes a real diary row containing our text. Unverified: whether a custom event type is trigger-eligible and which field path exposes the intent ⚠️ N5 (the custom-event shape question carried from v1). Keep the template simple — an unknown variable is a render error that posts the template verbatim.

## 4. Nudges

`GenerateNPCThought(actor, hint)` generates an unvoiced thought asynchronously and persists it to the actor's event history, respecting the per-NPC and global cooldowns from the thoughts settings. It is the in-character route when a direct action is unavailable or too risky: the intent enters the follower's head, memory carries it, and the next real dialogue picks it up.

## 5. What stays unchanged

Stock prompts are never edited. The thoughts prompt keeps its job (feelings) and the diary prompt keeps its job (reflection); the thinker's decision channel is additive. The division of labor from v1's prompt comparison stands: what I say, what I feel, what I would do.
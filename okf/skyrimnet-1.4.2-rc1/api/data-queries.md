---
type: API
title: "Memory, Diary & Data Query API"
description: "Read and write access to SkyrimNet state from a native plugin: memory and diary queries with typed filter structs, event/dialogue/engagement reads, memory and diary creation and edits, world-knowledge CRUD, timeline state and async text embeddings."
resource: "CppAPI/PublicAPI.h"
tags: [cppapi, native-api, memory, diary, world-knowledge, queries, embeddings]
timestamp: 2026-12-17T23:16:00Z
---

# Overview

This concept covers the query and write side of the SkyrimNet public C++ API in `CppAPI/PublicAPI.h` plus its two companion query headers (`CppAPI/PublicAPIMemoryQuery.h`, `CppAPI/PublicAPIDiaryQuery.h`): what a plugin can read from the running save, what it can write (memories, diary entries, world knowledge, events), and the text-embedding service it can reuse.

It documents 30 members: 26 exported function pointers plus the 4 typed struct/enum members of the companion headers. The registration/loading half of the API is in [core, action & event registration](/api/core-registration.md); actor-identity helpers used alongside these queries are in [actor, world & LLM services](/api/actor-world-services.md).

# Member Types

| # | Symbol | Since | Purpose |
|---|--------|-------|---------|
| 1 | `PublicGetMemoriesForActor` | v3 | Retrieve memories stored for an actor (maxCount, optional semantic context query). |
| 2 | `PublicQueryMemoriesForActor` | v10 | Explicit memory filtering/ordering via a JSON filter object (see `MemoryQuery`). |
| 3 | `PublicGetRecentEvents` | v3 | Recent world events, optionally filtered by event type. |
| 4 | `PublicGetRecentDialogue` | v3 | Recent player/NPC dialogue exchanges. |
| 5 | `PublicGetLatestDialogueInfo` | v3 | Info about the most recent NPC who spoke to the player. |
| 6 | `PublicIsMemorySystemReady` | v3 | Readiness gate: true only once a save is loaded or a new game starts. |
| 7 | `PublicGetActorEngagement` | v3 | Per-actor engagement statistics for scoring and prioritization. |
| 8 | `PublicGetRelatedActors` | v3 | Actors related to one actor via shared event history. |
| 9 | `PublicGetPlayerContext` | v3 | Player context: current time, recent interactions (game-hours window). |
| 10 | `PublicGetEventPairCounts` | v3 | NPC-to-NPC event pair counts within a candidate pool. |
| 11 | `PublicGetDiaryEntries` | v4 | An actor's diary entries by count and game-time window. |
| 12 | `PublicAddMemory` | v5 | Create a first-class memory (vector-embedded) with type, emotion, location, tags. |
| 13 | `PublicAddWorldKnowledge` | v7 | Create a shared fact whose Inja condition decides which NPCs receive it. |
| 14 | `PublicGetWorldKnowledge` | v7 | List world knowledge entries (maxCount). |
| 15 | `PublicGetWorldKnowledgeForActor` | v7 | Entries applicable to one actor — the C++ side of the `get_world_knowledge()` decorator. |
| 16 | `PublicRemoveWorldKnowledge` | v7 | Remove a world-knowledge entry by id (refuses per-actor memories). |
| 17 | `PublicGetTimelineState` | v11 | Outcome of the keep/clear timeline check run after a save load (0-3). |
| 18 | `PublicQueryDiaryEntries` | v11 | Explicit diary filtering/ordering via a JSON filter object (see `DiaryQuery`). |
| 19 | `PublicAddDiaryEntry` | v11 | Write a diary entry with an explicit game-time entry date and tags. |
| 20 | `PublicUpdateDiaryEntry` | v11 | Edit a diary entry's content and tags (keeps its id). |
| 21 | `PublicDeleteDiaryEntry` | v11 | Delete a diary entry by id. |
| 22 | `PublicUpdateMemory` | v11 | Edit a memory with a JSON changes object. |
| 23 | `PublicDeleteMemory` | v11 | Delete a memory by id. |
| 24 | `PublicSearchActors` | v11 | Find actors by name substring (maxCount). |
| 25 | `PublicGetEmbeddingProducerInfo` | v16 | Producer fingerprint and embedding dimension; readiness probe. |
| 26 | `PublicEmbedTextsAsync` | v16 | Async batch embedding into L2-normalized float32 unit vectors. |
| 27 | `MemoryQuery` | v10+ | Typed memory filter struct, serialized inline to the JSON the DLL export expects. |
| 28 | `MemoryOrder` | v10+ | Memory sort enum (GameTime/Importance/Id asc-desc modes plus Relevance). |
| 29 | `DiaryQuery` | v11+ | Typed diary filter struct with id-window paging for write-order reads. |
| 30 | `DiaryOrder` | v11+ | Diary sort enum (EntryDate/Importance/Id asc-desc modes). |

# Readiness gate

All data query functions (v3+) are thread-safe and return empty results gracefully if called before the database is ready. `PublicIsMemorySystemReady()` returns true once a save is loaded or a new game starts — call `if (!PublicIsMemorySystemReady || !PublicIsMemorySystemReady()) return;` before trusting any query result.

# Data queries (v3+)

| Function | Signature (abridged) | Returns |
|----------|----------------------|---------|
| `PublicGetMemoriesForActor` | (formId, maxCount, contextQuery) | JSON array of memory objects; context query adds semantic recall |
| `PublicQueryMemoriesForActor` | (formId, queryJSON) | Same memory-array shape; filters apply in SQL before truncation; `[]` on error or malformed JSON |
| `PublicGetRecentEvents` | (formId, maxCount, eventTypeFilter) | JSON array of event objects; content sits in `data`, parsed as JSON when possible |
| `PublicGetRecentDialogue` | (formId, maxExchanges) | JSON array in chronological order (oldest first); `speaker` is given as a role |
| `PublicGetLatestDialogueInfo` | () | JSON object describing the most recent NPC who spoke to the player |
| `PublicIsMemorySystemReady` | () | true if the database is ready |
| `PublicGetActorEngagement` | (maxCount, excludePlayer, playerEventsOnly, shortWindowSeconds, mediumWindowSeconds) | JSON array of per-actor statistics |
| `PublicGetRelatedActors` | (formId, maxCount, shortWindowSeconds, mediumWindowSeconds) | JSON array of actors sharing event history |
| `PublicGetPlayerContext` | (withinGameHours) | JSON object: current time, recent interactions |
| `PublicGetEventPairCounts` | (formIdListCSV, minSharedEvents) | JSON array of NPC-to-NPC pair counts |

# Diary reads and writes (v4 / v11)

`PublicGetDiaryEntries(formId, maxCount, startTime, endTime)` reads by window; `PublicQueryDiaryEntries(formId, queryJSON)` is the filtered counterpart — filters apply in SQL before truncation, and the header prefers the typed `QueryDiaryEntries()` wrapper. Writes: `PublicAddDiaryEntry(formId, content, entryDate, tagsCSV, ...)` returns the new id, `PublicUpdateDiaryEntry(entryId, content, tagsCSV)` and `PublicDeleteDiaryEntry(entryId)` maintain it.

Diary id semantics (from the header's `PublicQueryDiaryEntries` documentation):

- Ids are AUTOINCREMENT within one save's database — each playthrough has its own; ids from different playthroughs are not comparable.
- Write order is `orderBy: "IdAsc"` with `minId: lastId + 1` — a new entry always gets a higher id than every existing one, and no path inserts an explicit id.
- Ids are never reused, whether after a delete or after a timeline Clear; editing an entry keeps its id.
- Ids come from one counter for the whole table, so one actor's ids have gaps (12, 15, 31...).
- The actor's co-identities (renames, identity links, drifted UUIDs) are merged in; if that set grows later, older entries can appear with ids below ones already read.

While the timeline check is pending (`PublicGetTimelineState()` returns 1), diary and event queries may still return history a Clear is about to delete, and the diary write functions refuse (return 0/false) until it resolves.

# Memory creation and edits (v5 / v11)

`PublicAddMemory(formId, contentText, importance, memoryType, emotion, location, tagsJSON, relatedActorsJSON)` returns a memory id (>0) or 0. `importance` is clamped to 0.0-1.0; `memoryType` is one of "EXPERIENCE", "RELATIONSHIP", "KNOWLEDGE", "LOCATION", "SKILL", "TRAUMA", "JOY"; `tagsJSON`/`relatedActorsJSON` are optional JSON arrays. `PublicUpdateMemory(memoryId, changesJSON)` edits and `PublicDeleteMemory(memoryId)` deletes.

# World knowledge (v7)

- `PublicAddWorldKnowledge(content, conditionExpr, alwaysInject, importance, displayName)` returns the entry id. `alwaysInject` true = always included when the condition passes (deterministic); false = only surfaces via semantic search (probabilistic). Condition examples documented in the header:
  - `""` (empty = applies to all NPCs)
  - `is_in_faction(actorUUID, "CompanionsFaction")`
  - `decnpc(actorUUID).race == "Nord"`
  - `is_in_npc_group(actorUUID, "MyGroup")`
  - `get_quest_stage("MQ101") >= 50`
- `PublicGetWorldKnowledge(maxCount)` lists entries.
- `PublicGetWorldKnowledgeForActor(formId, maxResults, searchQuery)` returns a JSON array of `{content, always_inject, importance, display_name}` objects, `[]` if none. FormID 0 returns `[]`; `maxResults <= 0` defaults to 5. An empty `searchQuery` returns always-inject entries only (cheap, no HNSW); a non-empty one adds semantic search.
- `PublicRemoveWorldKnowledge(memoryId)` refuses to delete per-actor memories (`actor_uuid != 0`).

# Timeline state (v11)

`PublicGetTimelineState()` returns the outcome of the keep/clear timeline check run after a save load: 0 = none (no load yet, new game, or the save had no future history), 1 = pending (check running, prompt open, or a Clear still deleting), 2 = kept, 3 = cleared (all future events, memories and diary entries deleted). When the check finishes, SkyrimNet fires the ModEvent `SkyrimNet_TimelineResolved` (numArg = state, JSON `{"state", "stateName"}`); poll only if you may miss it.

# Text embeddings (v16)

- `PublicGetEmbeddingProducerInfo(outFingerprint, fingerprintBufSize, outDimension)` is true when SkyrimNet's embedding service is initialized and healthy (after a save is loaded and the configured model finished coming up). Consumers persisting vectors should record the fingerprint and rebuild their cache whenever it changes (model switch, pooling/prefix change, updated weights). Pass null buffer to probe readiness/dimension only; 256 bytes is ample for the fingerprint.
- `PublicEmbedTextsAsync(texts, count, isQuery, callback)` embeds 1..1024 UTF-8 texts on a background worker (null entries are treated as ""); inputs are copied before the call returns. Each input yields one `dim`-dimensional L2-normalized float32 unit vector, contiguous in `flatVectors` — so cosine similarity between a query and a stored passage is their dot product.
- The callback runs once on a ThreadPool worker: on success `flatVectors` points to `outCount * dim` floats and `fingerprint` to the producer fingerprint, valid only for the duration of the callback — copy immediately; on failure (`success == 0`) the pointers are null (model switched or shut down while queued, or inference failed). Do not call game-thread-only `RE::` functions from it.
- Asymmetric models (default `bekko-embedding-v1-a25m`, or custom E5/BGE) use distinct prefixes: `isQuery = false` when indexing passages to store, `true` for runtime search queries.

# Typed query structs

Both companion headers serialize typed structs inline to the JSON exports expect (stable ABI keeps raw JSON on the wire). Include all three headers in your plugin.

**Filter semantics (both structs):** include lists are OR; exclude lists drop any match and win over include; an empty list is no constraint; ranges are inclusive;unset = unbounded. `matchAllIncludeTags = true` requires ALL includeTags. Defaults behave like the plain reads: `MemoryQuery` like `PublicGetMemoriesForActor(formId, 50, "")`, `DiaryQuery` like `PublicGetDiaryEntries(formId, 50, 0, 0)`.

| Member | Fields / values |
|--------|-----------------|
| `MemoryQuery` | `maxCount` (50); include/exclude `Tags`, `MemoryTypes` ("EXPERIENCE", "KNOWLEDGE", ...), `Emotions`, `Locations`; `matchAllIncludeTags`; optional `minImportance` / `maxImportance`; optional `gameTimeAfter` / `gameTimeBefore` (game-seconds); `isActive` optional-bool defaulting true (explicit null = no constraint); `contextQuery` (empty = non-semantic); `orderBy` |
| `MemoryOrder` | `GameTimeDesc` (0, newest first), `GameTimeAsc`, `ImportanceDesc`, `ImportanceAsc`, `IdDesc`, `IdAsc`, `Relevance` |
| `DiaryQuery` | `maxCount` (50); include/exclude Tags, Emotions, Locations; optional `minImportance` / `maxImportance`; optional `entryDateAfter` / `entryDateBefore`; optional `minId` / `maxId` (pass `lastId + 1` to read entries after one you have); `orderBy` |
| `DiaryOrder` | `EntryDateDesc` (0, newest in-game date first), `EntryDateAsc`, `ImportanceDesc`, `ImportanceAsc`, `IdDesc` (most recently written first), `IdAsc` (write order; ties break on id) |

`Relevance` ordering needs a non-empty `contextQuery` (otherwise it falls back to `GameTimeDesc`) and only sees memories already in the vector index; the other orders run in SQL and see every eligible row. Serializers (`MemoryQueryToJSON`, `DiaryQueryToJSON`) omit fields left at their defaults; `isActive` is always emitted. Inline typed wrappers at the bottom of `PublicAPI.h` (`QueryMemoriesForActor`, `QueryDiaryEntries`) call the raw JSON exports with the struct serialization.

# Cross-links

- Registration/loading and ABI context these queries assume: [core, action & event registration](/api/core-registration.md).
- UUID/FormID identity and related actor services: [actor, world & LLM services](/api/actor-world-services.md).
- Kit overview: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).

# Examples

Typed memory query (header quick start):

```cpp
MemoryQuery q;
q.excludeTags        = {"mymod_writeback"};
q.excludeMemoryTypes = {"KNOWLEDGE"};
q.minImportance      = 0.4f;
q.orderBy            = MemoryOrder::ImportanceDesc;
q.maxCount           = 10;
std::string json = QueryMemoriesForActor(formId, q);
```

Write-order diary read:

```cpp
DiaryQuery q;
q.minId    = lastIdIHave + 1;      // ids are AUTOINCREMENT
q.orderBy  = DiaryOrder::IdAsc;
q.maxCount = 20;
std::string json = QueryDiaryEntries(formId, q);
```

World knowledge everyone learns:

```cpp
PublicAddWorldKnowledge("A dragon was slain at the Western Watchtower.",
                        "", true, 0.9, "Dragon Attack");
```

Async embedding of a search query:

```cpp
if (PublicEmbedTextsAsync) {
    const char* query = "kneeling beside the alchemy table";
    PublicEmbedTextsAsync(&query, 1, true,
        [](const float* vecs, size_t count, size_t d, const char* fp, int ok) {
            if (ok && count == 1) { /* vecs[0..d) unit vector; fp = producer fingerprint */ }
        });
}
```

# Citations

[1] `CppAPI/PublicAPI.h` — Data Queries (v3+) L178-402; Diary Queries (v4+) L403-422; Memory Creation (v5+) L423-444; World Knowledge (v7+) L608-675; Timeline State, Diary Writes, Memory Edits and Actor Search (v11+) L706-877; Text Embeddings (v16+) L1065-1142; typed wrappers L1663-1691.
[2] `CppAPI/PublicAPIMemoryQuery.h` — MemoryQuery, MemoryOrder, inline JSON serialization.
[3] `CppAPI/PublicAPIDiaryQuery.h` — DiaryQuery, DiaryOrder.

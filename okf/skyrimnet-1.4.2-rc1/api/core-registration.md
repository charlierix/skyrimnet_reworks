---
type: API
title: "Core, Action & Event Registration API (v2+)"
description: "Native C++ entry points for binding an SKSE plugin to SkyrimNet: loading, version probing, C++ action and subcategory registration, decorators (value, UUID and multi-argument), event schemas and event callbacks, and the two event emitters."
resource: "CppAPI/PublicAPI.h"
tags: [cppapi, native-api, actions, decorators, events, registration]
timestamp: 2026-12-17T23:12:00Z
---

# Overview

This concept covers the registration half of the SkyrimNet public C++ API (headers `CppAPI/PublicAPI.h`): everything a second SKSE plugin does to make itself known to SkyrimNet at startup — resolving the function-pointer table, registering native C++ actions and subcategories, extending the decorator and event surface, and subscribing to or emitting events.

It documents 14 exported symbols drawn from the header sections Core (v2+), Decorator Registration (v5+), Event Callbacks (v5+), Virtual participants (v17+, decorator/event emitters), Plugin registrations (v18+) and Initialization. The read/query half of the API is covered by [memory, diary & data queries](/api/data-queries.md).

# Member Types

| # | Symbol | Since | Purpose |
|---|--------|-------|---------|
| 1 | `FindFunctions` | pre-v2 | Resolves the whole function-pointer table via `LoadLibraryA` + `GetProcAddress`; call once at `kDataLoaded`. |
| 2 | `PublicGetVersion` | v2 | Returns the runtime API version (currently **19**). |
| 3 | `PublicRegisterCPPAction` | v2 | Register a custom action NPCs can perform via the LLM action system. |
| 4 | `PublicRegisterCPPSubCategory` | v2 | Register an action subcategory folder; never executes on its own. |
| 5 | `PublicRegisterDecorator` | v5 | Register an actor decorator for Inja templates and eligibility rules. |
| 6 | `PublicHasDecorator` | v5 | Check whether a decorator name exists (built-in or external). |
| 7 | `PublicRegisterEventCallback` | v5 | Subscribe to an event type; returns a callback ID. |
| 8 | `PublicUnregisterEventCallback` | v5 | Remove a previously registered event callback. |
| 9 | `PublicRegisterUuidDecorator` | v17 | Decorator keyed by entity UUID — works for real and virtual participants. |
| 10 | `PublicSetDecoratorVolatile` | v17 | Mark a plugin decorator as never cache-served; always called live. |
| 11 | `PublicRegisterEventByUUID` | v17 | Emit an event with entity UUIDs, so virtual NPCs can originate, target or be audience. |
| 12 | `PublicRegisterDecoratorArgs` | v18 | Decorator called with several arguments, delivered as one JSON array. |
| 13 | `PublicRegisterEventSchema` | v18 | Register an event type's fields, format templates and behaviour flags. |
| 14 | `PublicRegisterEvent` | v11 | Emit a stored event; the FormID-based counterpart of `PublicRegisterEventByUUID`. |

# ABI & Loading

- Loaded at runtime via `LoadLibraryA` + `GetProcAddress`; drop the header into an SKSE plugin project and call `FindFunctions()` once during `kDataLoaded`.
- `std::string` and `std::function` cross the DLL boundary: build with the same MSVC toolset as SkyrimNet (Visual Studio 2022, v143); SkyrimNet links the static CRT (`/MT`), matching it is the safe choice.
- The function pointers are **inline variables**: the header can be included from any number of `.cpp` files. Copies from SkyrimNet 0.29 and earlier are not inline — include those from one `.cpp` only.
- Data query functions (v3+) are thread-safe and return empty results gracefully before the database is ready; action registration belongs to plugin initialization only. Queries stay empty until a save is loaded — gate on `PublicIsMemorySystemReady()` (see [data queries](/api/data-queries.md)).
- Callbacks fire on SkyrimNet's ThreadPool: do not call `RE::` functions from them, and copy any `const char*` — it is valid only for the duration of the call.

# Version History (from `PublicGetVersion` doc)

| API | Added |
|-----|-------|
| 2 | Action registration |
| 3 | Data queries, UUID resolution, config |
| 4 | Diary queries |
| 5 | Decorator registration, event callbacks, memory creation |
| 6 | Actor busy state |
| 7 | Save unique ID, world knowledge CRUD |
| 8 | Custom prompt to LLM |
| 9 | Per-actor world knowledge for prompt enrichment |
| 10 | Filtered memory queries |
| 11 | Timeline state, filtered diary queries, diary add/edit/delete, memory edit/delete, actor search, event registration with an audience |
| 12 | Custom decision request to the decision model |
| 13 | Named places (add, remove, sync, list, place at) |
| 14 | Dynamic profile update request with instructions and updatable block overrides |
| 15 | Runtime actor succession (identity migration across FormIDs/UUIDs) |
| 16 | Text embedding producer info, async batch/query embedding |
| 17 | Virtual participants: UUID decorators, events by UUID, virtual originator speech, speech modes, per-entity subtitle reading, player input provenance, volatile external decorators |
| 18 | Event schemas with behaviour flags; decorators with several arguments |
| 19 | Quest leads: a place's NPCs that would start an unstarted quest |

# Registration Semantics

## Actions (v2)

`PublicRegisterCPPAction(name, description, eligibleCallback(RE::Actor*), executeCallback(RE::Actor*, json_params), triggeringEventTypesCSV, categoryStr, priority, parameterSchemaJSON, customCategory, customParentCategory, tagsCSV) → bool`

- `categoryStr` picks placement: `"CPP"` top-level action, or `"CPP_NESTED_ACTION"` inside the category named by `customCategory` (any other value is treated as `"CPP"`).
- `parameterSchemaJSON` is a JSON Schema the LLM uses to generate params; pass `"{}"` when there are none.
- `priority` higher is checked first; 50 is a reasonable default. Eligibility is cached and pre-warmed while the player speaks.
- `PublicRegisterCPPSubCategory` folders organize related actions; visibility is controlled by an eligibility callback; `parameterSchemaJSON` is reserved (`"{}"`).

## Decorators (v5 / v17 / v18)

- `PublicRegisterDecorator(name, description, callback(RE::Actor*) → string)`: name must not conflict with built-ins; return `""` for invalid actors; usable in Inja as `{{ name(actor_uuid) }}` and in action YAML eligibility rules (`decoratorName`, `arguments`, `comparisonOperator`, `expectedValue`).
- `PublicRegisterUuidDecorator`: callback receives the entity UUID (real or virtual, loaded or not); appears in the External category with one `actorUUID` argument.
- `PublicRegisterDecoratorArgs`: callback receives every template argument as one typed JSON array; a result containing `{` is parsed as JSON; variadic `...args` entry in the dashboard's eligibility editor. A template call must pass at least one argument.
- Results are cached for the turn (keyed by the arguments); `PublicSetDecoratorVolatile(name)` opts a plugin decorator out of every cache, including the ~15 s warm-cache reuse, for values the player's own line changes.
- `PublicHasDecorator(name)` checks existence before registering.

## Event schemas (v18)

`PublicRegisterEventSchema(eventType, displayName, description, fieldsJson, formatsJson, flagsJson) → bool`

- Fields JSON: `{"name", "type" (0=String, 1=Integer, 2=Boolean, 3=Double, 4=Object, 5=Array), "required", "description", optional "defaultValue"}`; plain-text content types declare one String field named `data`.
- Formats JSON: Inja templates per mode `recent_events`, `raw`, `compact`, `verbose`.
- Flags JSON (all optional): `audienceStrict` (audience-only history visibility; incompatible with `ephemeral`), `ephemeral` (not stored), `ttlMs` (default 30000), `shortLived` (scene-context entry), `interrupt`, `allowReaction`. Once a row for the type is saved in the player's `Events.yaml`, that row wins for `ephemeral`, `shortLived`, `interrupt`, `allowReaction`; `audienceStrict` has no row.
- Re-registering replaces your own type's schema; SkyrimNet built-in types (`dialogue`, `direct_narration`, …) are refused. Call at `kDataLoaded` before registering events of the type; callable from any thread.

## Event callbacks (v5)

- `PublicRegisterEventCallback(eventType, callback)`: JSON payload with `type`, `data`, UUIDs/FormIDs of originator and target, and event `id`; common types include `dialogue`, `dialogue_player_text`, `dialogue_player_stt`, `combat`, `death`, `hit`, `activation`, `spell_cast`, `equip`.
- Player input provenance (v17): player dialogue events carry `input`: `source` typed/speech/generated, `raw` (the untransformed input), `transformed` flag. A missing `input` means the line is not the player's verified words.
- `PublicUnregisterEventCallback(callbackId)` removes a subscription.

## Event emission (v11 / v17)

- `PublicRegisterEvent` (v11, FormID-based) stores an event and returns its id, or 0 when nothing was stored. `PublicRegisterEventByUUID` is the same emission with entity UUIDs, so virtual NPCs can originate, target or join the audience; audiences follow the v11 rules — `audienceCount` 0 means everyone near the originator plus the player, otherwise exactly the listed entities plus originator and target, never widened. A `direct_narration` whose originator is an addressable virtual NPC makes it speak.

# Cross-links

- Readiness and the query surface these registrations feed: [memory, diary & data queries](/api/data-queries.md).
- Authoring the same actions as YAML instead of native code: [action creation workflow](/workflows/actions.md).
- Kit overview and licensing: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).

# Examples

From the header's quick-start:

```cpp
PublicRegisterCPPAction("MyMod_Wave", "Wave at someone",
    [](RE::Actor* a) { return a != nullptr; },
    [](RE::Actor* a, std::string params) { return true; },
    "", "CPP", 50, "{}", "", "", "");
```

Audience-strict stored event type:

```cpp
PublicRegisterEventSchema("mymod_whisper", "My Mod Whisper", "A line only its listeners heard",
    R"json([{"name":"data","type":0,"required":true,"description":"What the listener heard"}])json",
    R"json({"recent_events":"{{data}} ({{time_desc}})","raw":"{{data}}","compact":"{{data}}","verbose":"{{data}}"})json",
    R"json({"audienceStrict":true})json");
```

Multi-argument decorator:

```cpp
PublicRegisterDecoratorArgs("mymod_trade_offer", "What the speaker would trade the target",
    [](const char* argsJson) -> std::string { /* args = [speakerUuid, targetUuid, "gold"] */ });
// {{ mymod_trade_offer(npc.UUID, responseTarget.UUID, "gold") }}
```

# Citations

[1] `CppAPI/PublicAPI.h` — Core (v2+) L57-143; Decorator Registration (v5+) L469-516; Event Callbacks (v5+) L517-574; Timeline/… (v11+, `PublicRegisterEvent`) L706-877; Virtual participants (v17+) L1143-1265; Plugin registrations (v18+) L1266-1345; Initialization L1402-1683.

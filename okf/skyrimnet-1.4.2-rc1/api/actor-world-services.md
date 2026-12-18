---
type: API
title: "Actor, World & LLM Services API"
description: "Identity and world services around the query API: FormID/UUID mapping, actor names and bios, busy state, save identity, plugin configuration, custom LLM prompts and decision requests, named places, the package-contract probe, dynamic profile updates, actor succession, virtual-participant speech control and quest leads."
resource: "CppAPI/PublicAPI.h"
tags: [cppapi, native-api, actors, uuid, virtual-npcs, places, llm, quest-leads]
timestamp: 2026-12-17T23:16:00Z
---

# Overview

This concept covers the actor-, world- and LLM-service half of the SkyrimNet public C++ API in `CppAPI/PublicAPI.h`: everything a plugin needs to identify actors, influence how SkyrimNet treats them, ask the language and decision models questions on its own templates, attach named places to locations, migrate identities, and look up quest leads. It documents 28 exported function pointers from the header sections UUID Resolution, Bio Template, Plugin Configuration (v3+), Actor Busy State (v6+), Current save UUID (v7+), Custom LLM Prompts (v8+), Custom Decision Requests (v12+), Named places (v13), Package manager probe, Dynamic Character Profile Updates (v14+), Runtime Actor Succession (v15+), Virtual participants (v17+, speech and subtitle parts), and Quest leads (v19+).

The query surface is in [memory, diary & data queries](/api/data-queries.md); registration/loading is in [core, action & event registration](/api/core-registration.md).

# Member Types

| # | Symbol | Since | Purpose |
|---|--------|-------|---------|
| 1 | `PublicFormIDToUUID` | v3 | Convert a Skyrim FormID to SkyrimNet's internal entity UUID (0 when unknown). |
| 2 | `PublicUUIDToFormID` | v3 | Convert a SkyrimNet UUID back to a FormID (0 when unknown). |
| 3 | `PublicGetActorNameByUUID` | v3 | Actor's display name from UUID ("" when unknown). |
| 4 | `PublicGetBioTemplateName` | v3 | The bio template name assigned to an actor ("" when none). |
| 5 | `PublicGetPluginConfig` | v3 | Full JSON configuration of a registered plugin ("{}" when not found). |
| 6 | `PublicGetPluginConfigValue` | v3 | One config value by dot-path with a default fallback, as a string. |
| 7 | `PublicSetActorBusy` | v6 | Mark an actor busy with a reason so eligibility rules see `is_busy()`. |
| 8 | `PublicClearActorBusy` | v6 | Clear an actor's busy state (the plugin's responsibility when done). |
| 9 | `PublicIsActorBusy` | v6 | Check whether an actor is currently busy. |
| 10 | `PublicGetSaveUniqueID` | v7 | Unique save ID of the current save (empty when none loaded). |
| 11 | `PublicSendCustomPromptToLLM` | v8 | Render a named prompt template and send it to the LLM; callback on a worker. |
| 12 | `PublicSendCustomDecisionToLLM` | v12 | Run a typed decision template on the decision model; callback with answer + JSON. |
| 13 | `PublicAddPlace` | v13 | Add or update one of your mod's named places by key. |
| 14 | `PublicRemovePlace` | v13 | Remove one of your places by key. |
| 15 | `PublicSyncPlaces` | v13 | Make your places exactly a supplied list (upsert + prune). |
| 16 | `PublicListPlaces` | v13 | List places of a source ("" = every source, "library" = content library). |
| 17 | `PublicGetPlaceAt` | v13 | The named place an actor stands in (or "" for none). |
| 18 | `PublicGetPackageApiVersion` | probe | Version of the AI-package contract (Papyrus-side), by name. |
| 19 | `PublicRequestProfileUpdate` | v14 | Async dynamic bio (profile) update for an actor with optional block limits. |
| 20 | `PublicRecordActorSuccession` | v15 | Record that one FormID is the successor of another (identity migration). |
| 21 | `PublicRecordActorSuccessionByUUID` | v15 | Succession by UUID, including despawned or virtual earlier selves. |
| 22 | `PublicGetVirtualNPCUUID` | v17 | UUID of the enabled virtual NPC by registration name (0 when none). |
| 23 | `PublicGetVirtualNPCList` | v17 | Registered virtual NPCs with voice, conversation and speech mode. |
| 24 | `PublicSetVirtualNPCSpeech` | v17 | Set a virtual NPC's session speech mode: free / addressed / never. |
| 25 | `PublicGetVirtualNPCSpeech` | v17 | A virtual NPC's current speech mode (-1 unknown). |
| 26 | `PublicSetSubtitleReading` | v17 | Override one speaker's subtitle reading for this session. |
| 27 | `PublicGetQuestLeads` | v19 | Quest leads of a place (NPCs whose dialogue would open an unstarted quest). |
| 28 | `PublicRefreshQuestLeads` | v19 | Re-scan a place in the background. |

# Actor identity (v3)

`PublicFormIDToUUID(formId)` maps a FormID to SkyrimNet's entity UUID (the player is `0x00000014`); `PublicUUIDToFormID` maps back; both return 0 when the actor is unknown. `PublicGetActorNameByUUID` returns the display name or "". `PublicGetBioTemplateName(formId)` names the assigned bio template or "".

# Actor busy state (v6)

`PublicSetActorBusy(formId, reason)` marks a multi-step action: while busy, the decorator `is_busy()` is true and `busy_reason()` yields the reason string for eligibility rules. The plugin must call `PublicClearActorBusy(formId)` when done. `PublicIsActorBusy` checks the state. Returns false when the FormID cannot be resolved.

# Save identity (v7)

`PublicGetSaveUniqueID()` returns the unique save ID (per-playthrough identity used by the save-scoped stores) or "" before a save is loaded.

# Plugin configuration (v3)

Plugins register YAML config files under `Plugin_<name>` in ConfigManager. `PublicGetPluginConfig(pluginName)` returns the whole config as a JSON object ("{}" when missing); `PublicGetPluginConfigValue(pluginName, path, defaultValue)` walks a dot-path (e.g. `feature.enabled`) and returns the value as a string or the default. The name is without the `Plugin_` prefix.

# Custom LLM prompts (v8) and decision requests (v12)

- `PublicSendCustomPromptToLLM(promptName, variant, contextJson, callback)`: renders the named template (registered with ContextEngine), sends it to the LLM and calls `callback(response, success)` once on a ThreadPool worker. `variant` selects an OpenRouter variant ("" = default); `contextJson` injects variables before rendering. Returns true when queued. The callback must be thread-safe; no `RE::` calls; `response` is only valid for the call — copy it.
- `PublicSendCustomDecisionToLLM(templateName, contextJson, maxProbabilities, callback)`: template is a **decision** template (`[ state ]` / `[ question <id> choice|score|noul ]` / `[ criteria ]` blocks, not chat sections) under `prompts/decisions/` — path without `.prompt`, a leading `decisions/` accepted. There is **no chat fallback**: without a decision provider the callback gets `no_decisions_route`; fall back to `PublicSendCustomPromptToLLM` yourself if you need an answer anyway. `maxProbabilities <= 0` keeps all options. The callback is called exactly once with `answer` (chosen key for choice, `"true"`/`"false"` for noul with yes at p >= 0.5, the score, or "" on failure), `json` (`{"model":...,"answers":{"<id>":{"type","choice"/"noul"/"score","confidence","probabilities"}}}` on success; `{"error","message"}` on failure) and `success`. Error codes: `ai_disabled`, `no_decisions_route`, `template_failed`, `interface_failed`, `request_failed`, `cancelled`, `exception`.

# Named places (v13)

Named spots inside a location ("the kitchen") that append to an actor's location string after its first part while the actor stands in one. A place is a position in a space (an interior cell's FormID, or the worldspace outdoors) and matches within its radius (`<= 0` = the default: 350 indoors, 1500 outdoors, clamped to 50-5000) and 200 units up or down; the smallest containing place wins.

- The player's and content-library places are `places/` records. **Plugin places live in memory only**: send them after every load (`PublicSyncPlaces`) — a load or new game forgets them.
- Every place belongs to your source: your mod's id (required, never `"player"` or `"library"`), keyed by your own key, unique within it. All mods together hold at most **256** places.
- `PublicAddPlace(source, key, name, spaceFormId, x, y, z, radius, ownerLocationFormId)` upserts (false on reserved/missing source, empty key or name, space 0, or 256 held).
- `PublicSyncPlaces(source, placesJson)` takes a JSON array of `{key,name,space,x,y,z,radius,ownerLocation}` (key, name, space required), upserts by key and removes every other place of your source; returns the count kept or -1 (no reservation match, non-array text; nothing changes).
- `PublicListPlaces(sourceFilter)` returns `{id, key, name, source, space, ownerLocation, x, y, z, radius}` objects; `id` is a library record's file stem, `key` a mod's.
- `PublicGetPlaceAt(actorFormId)` returns `{id,key,name,source}` or "" (none, or the setting off).

# Package manager probe

`PublicGetPackageApiVersion()` resolves the AI-package contract version by name, independent of `PublicGetVersion` (nullptr on a SkyrimNet predating it). Version 1 = the Papyrus natives `RegisterPackageEx` / `UnregisterPackageEx` / `GetPackageOwner` / `ListPackage` / `HoldPackages` / `ReleaseHeldPackages` / `IsHoldingPackages` on `SkyrimNetApi` plus the `SkyrimNet_OnPackageAdded` / `Removed` / `OnPackagesHeld` / `Released` ModEvents (contract: `SkyrimNetApi.psc`). There are no C++ package functions — a DLL uses this to know the Papyrus contract is present.

# Dynamic profile updates (v14)

`PublicRequestProfileUpdate(formId, additionalInstructions, updatableBlocksCSV)` queues an asynchronous dynamic bio update on the `dynamic_bio_update` pipeline (internal worker pool; returns immediately, never blocks the game thread). The updated bio persists to the playthrough content layer as `prompts/characters/dynamic/<name>.dynamic.prompt`; if no bio file exists yet, an initial profile is generated automatically.

- Valid block names: `summary`, `interject_summary`, `background`, `personality`, `appearance`, `aspirations`, `relationships`, `occupation`, `skills`, `speech_style`, or `all` (`*`); empty uses the user's configured `updatable_blocks` default.
- One update per actor in flight: concurrent calls for the same actor return false. Returns false also for an unresolvable FormID or an uninitialized dynamic bio manager.

# Runtime actor succession (v15)

`PublicRecordActorSuccession(fromFormId, toFormId)` and `PublicRecordActorSuccessionByUUID(fromUuid, toUuid)` record that one identity is the successor of another — the same person across a record swap or dynamic `0xFF` actor respawn (e.g. young child → adult). Both identities are unioned in the per-save `identity_aliases` table so memories, recent events, diaries and profiles (static and dynamic bios) carry over, persisting across save/reload and timeline reverts. Chains are allowed (`A -> B`, then `B -> C`).

- Use the UUID variant when the earlier actor has already despawned (cache its UUID via `PublicFormIDToUUID` while alive) or was a Virtual NPC.
- Idempotent on repeat calls; re-recording an earlier link in a chain does not rewind the live self. Non-player identities only.

# Virtual participants (v17)

Speech modes are session overrides, never written to the entity file or the save; SkyrimNet clears them in its `kPreLoadGame` handler and SKSE serialization Revert callback. Re-apply from a task queued in your `kPostLoadGame` / `kNewGame` handlers (`SKSE::GetTaskInterface()->AddTask`), never from the handlers directly — two listeners of one message run in no set order.

| Mode | Value | Behaviour |
|------|-------|-----------|
| free | 0 | Speaks as it always has (default). |
| addressed | 1 | Speaks only when turned to: named in chat (`@Name`), the target of the player's line, speaker of a GameMaster cue or of a direct narration it originates, or answering the player's next line within 30 s of its own line to the player ending, with no one's line said since. Still listed in presence descriptions and the chat audience; never reacts to events on its own. |
| never | 2 | Perceives and remembers, never speaks (as the entity file's `muted: true`). |

The override wins over the file's `muted`; with none set, `muted: true` reads as never. Names are exact, else case-insensitive; display names are not consulted. `PublicSetVirtualNPCSpeech` refuses unknown names, fixed entities (Narrator, Player Thoughts, System Voice, Game Master) and modes outside 0-2. `PublicGetVirtualNPCList` returns system entities excluded, as objects `{name, displayName, uuid, voiceId, conversationMode, speech}` (uuid as number; Papyrus gives hex text).

`PublicSetSubtitleReading(entityUuid, subtitleLines, translationLines)` overrides one speaker's subtitle reading (real or virtual) for this session, used whatever Universal Translator rule matches and when none does (as for every virtual NPC). Values: `"spoken"`, `"furigana"`, `"spoken, romanized"`, `"romanized"`; `""` clears the override. Returns false for UUID 0, an invalid reading, or when 1024 speakers already hold an override. Only the reading changes — no other language behaviour.

# Quest leads (v19)

A quest lead is an NPC who, were the player to talk to them now, has a line that opens a quest the player has not begun: no journal objective shown and not completed. SkyrimNet finds them by reading each NPC's available dialogue as the game would offer it — nothing is fired and no quest is touched. A lead is a pointer to a conversation, for a notice board, a rumour or a guild's request list. Leads are scanned per place in the background (half a minute for a hold) and kept until the next load; one lead per quest; main quest lines are left out; requires SkyrimNet's Dialogue Actions on, otherwise the state is `"unavailable"`. Not every lead is a help request — a craft lesson, a rumour or a guild pointer also opens a journal entry; read the pitch and reply to tell them apart.

- `PublicGetQuestLeads(locationFormId, maxCount)` never blocks: the first call for a place starts a scan and answers `"scanning"` with no leads; call again later. `locationFormId` 0 = the hold the player is in; an NPC counts when the place they live in, or failing that the one they are in, lies inside it. `maxCount <= 0` = all; `total` counts all either way. Callable from any thread.
- Result JSON: `{"state": "ready" | "scanning" | "unavailable", "reason", "locationFormId", "locationName", "scannedAtGameHours", "npcsScanned", "total", "leads": [...]}` with each lead `{npcFormId, npcName, locationFormId, locationName, questFormId, questName, questIsMisc, infoFormId, line, via, pitch[], reply[], alsoFrom[]}`. All text is UTF-8; a lead is as of its scan — check the quest yourself before acting.
- `PublicRefreshQuestLeads(locationFormId)` re-scans in the background (waits while the game is paused); true when queued or already running.

# Cross-links

- The query surface these services complement: [memory, diary & data queries](/api/data-queries.md).
- Registration/loading, ABI and thread-safety rules: [core, action & event registration](/api/core-registration.md).
- Kit overview: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).

# Citations

[1] `CppAPI/PublicAPI.h` — UUID Resolution (v3+) L144-165; Bio Template (v3+) L167-176; Plugin Configuration (v3+) L445-468; Actor Busy State (v6+) L575-597; Current save UUID (v7+) L598-607; Custom LLM Prompts (v8+) L676-705; Custom Decision Requests (v12+) L878-919; Named places (v13) L920-943; Package manager probe L961-972; Dynamic Character Profile Updates (v14+) L974-1026; Runtime Actor Succession (v15+) L1027-1063; Virtual participants (v17+, speech/subtitle subset) L1204-1265; Quest leads (v19+) L1346-1401.

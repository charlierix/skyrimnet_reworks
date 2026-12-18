# OStimNet — Papyrus Reference (2.10.2 and 2.5.7 merged)

> Sources: `sources/OStimNet_v2.10.2/Scripts/Source/` and `sources/OStimNet-2.5.7/Scripts/Source/` — 17 scripts compared byte-for-byte.

> Siblings: [papyrus-vanilla-api.md](./papyrus-vanilla-api.md) · [papyrus-skyrimnetapi.md](./papyrus-skyrimnetapi.md) · [papyrus-severactions.md](./papyrus-severactions.md) · [papyrus-ostimnet.md](./papyrus-ostimnet.md) · [skyrim-console-commands.md](./skyrim-console-commands.md)
> Parents: [../extra-follower-commands.md](../extra-follower-commands.md) · [../looped-agent.md](../looped-agent.md) · [../README.md](../README.md)

**Merge decision (near-identical rule): the two OStimNet versions are two releases of one API, so this single doc merges them with per-version annotations — 10 scripts byte-identical, 6 differ between versions, `TTON_SceneSearch` ships only in 2.5.7. The other three Papyrus surfaces stay in separate docs because they are different APIs, not versions of one.**

## Script status

| Script | Status |
|---|---|
| OStimNet | differs between 2.10.2 and 2.5.7 |
| TTON_Actions | differs between 2.10.2 and 2.5.7 |
| TTON_Debug | identical in both versions |
| TTON_DeclineEffect | identical in both versions |
| TTON_Events | identical in both versions |
| TTON_GameMaster | identical in both versions |
| TTON_JData | identical in both versions |
| TTON_MCM | identical in both versions |
| TTON_MainController | differs between 2.10.2 and 2.5.7 |
| TTON_OStimIntegration | differs between 2.10.2 and 2.5.7 |
| TTON_OStimOptions | differs between 2.10.2 and 2.5.7 |
| TTON_PlayerRef | identical in both versions |
| TTON_SceneSearch | 2.5.7 only |
| TTON_Spectators | identical in both versions |
| TTON_Storage | identical in both versions |
| TTON_Undress | differs between 2.10.2 and 2.5.7 |
| TTON_Utils | identical in both versions |

## Scripts identical in both versions

### TTON_Debug (5 functions)

| Signature | Flags | Doc |
|---|---|---|
| `trace(string msg)` | global |  |
| `debug(string msg)` | global |  |
| `info(string msg)` | global |  |
| `warn(string msg)` | global |  |
| `err(string msg)` | global |  |

### TTON_DeclineEffect (0 functions)

| Signature | Flags | Doc |
|---|---|---|

### TTON_Events (6 functions)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterEvents()` | global |  |
| `ClearStorage()` | global |  |
| `string GetSkipKey(int ThreadID)` | global |  |
| `string GetIgnoreKey(int ThreadID)` | global |  |
| `RegisterEventSchema()` | global |  |
| `SendSkyrimNetEvent(string msg, Form akSpeaker, Form akTarget = none, string eventType = "tton_event")` | global |  |

### TTON_GameMaster (1 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ClearStorage()` | global | Leftover to clean users PapyrusUtil storage |

### TTON_JData (10 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Actor GetPlayer()` | global |  |
| `Keyword GetSpectatorMarkerKeyword()` | global |  |
| `Keyword GetParticipantFurnitureKeyword()` | global |  |
| `Package GetParticipantFollowPackage()` | global |  |
| `Package GetSpectatorFollowPackage()` | global |  |
| `Package GetSpectatorFleeEditorLocPackage()` | global |  |
| `Package GetSpectatorFleeFarPackage()` | global |  |
| `Faction GetSpectatorFaction()` | global |  |
| `Faction GetSpectatorFleeFaction()` | global |  |
| `Faction GetOStimPendingFaction()` | global |  |

### TTON_MCM (0 functions)

| Signature | Flags | Doc |
|---|---|---|

### TTON_PlayerRef (0 functions)

| Signature | Flags | Doc |
|---|---|---|

### TTON_Spectators (6 functions)

| Signature | Flags | Doc |
|---|---|---|
| `TryMakeSpectator(Actor spectator, Actor target)` | global |  |
| `LinkSpectatorToOStimParticipant(Actor spectator, Actor target)` | global |  |
| `MakeSpectatorFlee(Actor spectator)` | global |  |
| `RemoveSpectator(Actor spectator)` | global |  |
| `CleanAllSpectatorsStorage()` | global |  |
| `Package GetFleePackageForSpectator(Actor spectator)` | global |  |

### TTON_Storage (1 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ClearOnLoad()` | global |  |

### TTON_Utils (14 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string GetActorName(actor akActor)` | global | ========================================================================== Actor Utility Functions ==========================================================... |
| `Faction GetSexLabAnimatingFaction()` | global |  |
| `bool IsInSexLab(Actor npc)` | global |  |
| `bool IsActorBusyWithScenes(Actor npc, bool includePending = true)` | global |  |
| `GlobalVariable GetSexLabOStimPlayerGlobal()` | global |  |
| `int GetSexLabOStimPlayerMode()` | global |  |
| `bool IsSexLabInCharge()` | global |  |
| `MakeParticipantsWalkToFurniture(Actor[] participants, ObjectReference furn)` | global |  |
| `FreeParticipants(Actor[] participants)` | global |  |
| `FreeParticipant(Actor participant)` | global |  |
| `SetActorsPending(Actor[] actors, bool pending)` | global |  |
| `SetActorPending(Actor npc, bool pending)` | global |  |
| `bool IsActorPending(Actor npc)` | global |  |
| `ClearPendingActorsOnLoad()` | global |  |

## Scripts shipped only in 2.5.7

### TTON_SceneSearch (4 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string BlacklistOtherIntents(string intent)` | global | Returns blacklisted intents for selected thread intent. For example: If intent romantic we don't want to show aggressive or dom scenes. |
| `string SceneSexSearch(Actor[] actors, bool forceFurn = false, string furnType = "", string actionType = "", string sexualPositions = "", string threadIntent = "", bool isStart = false, bool isFemDom = false, bool isPlayerThread = false, bool usePhase = false)` | global | actors - array of actors to search for scene forceFurn - if true, will only search for scenes with the specified furniture type, never relax furniture filter... |
| `string SearchCareScene(Actor[] actors, string intent = "", string originalActivity = "", Actor initiator = none, string actionfallback = "")` | global |  |
| `string SearchCareSceneBase(Actor[] actors, string ActionWhitelistActors = "", string AnyActionType = "", string AllSceneTags = "", string SceneTagBlacklist = "", string AllActorTagsForAll = "", string ActionBlacklistTypes = "", string ActorTagWhitelistForAny = "")` | global |  |

## Scripts that differ between versions

### OStimNet (differs: 42 funcs in 2.10.2, 44 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `bool ToggleMute()` | native/global | ========================================================================== Native functions (implemented in OStimNet SKSE plugin) ===========================... |
| `bool IsMuted()` | native/global | Returns true if NPC comments/triggers are currently muted. |
| `SetMuted(bool akMuted)` | native/global | Explicitly sets the session mute state for NPC comments/triggers. |
| `int GetLocationGeneration()` | native/global | Returns the current location generation counter for async evaluation invalidation |
| `string GetSceneDescription(int ThreadID)` | native/global | Returns the scene description for the given thread ID |
| `string GetActorListString(Actor[] akActors, Actor akExclude = None)` | native/global | Returns actor names joined naturally: "Lydia", "Lydia and Farengar", "Lydia, Farengar and Ulfric". Pass akExclude to omit one actor (e.g. the player). Pass N... |
| `Log(string msg, int level = 2)` | native/global | Logs a message via the SKSE logger. level: 0=trace, 1=debug, 2=info, 3=warn, 4=error |
| `string GetThreadIntent(int ThreadID)` | native/global | Returns the intent string stored for the thread. Returns "" if no intent has been set for that thread. |
| `SetPulloutDecision(Actor akActor, string decision)` | native/global | Sets the pullout decision ("request_pullout", "allow_finish_inside", "doesnt_care") for the actor's thread |
| `bool IsThreadUndressing(int ThreadID)` | native/global | Returns true if the thread is currently in its opening undressing sequence. |
| `Actor[] GetMainActors(int ThreadID)` | native/global | Returns the main-actor array stored for the given thread. Returns an empty array if the thread is not found or has no main actors set. |
| `Actor[] GetSecondaryActors(int ThreadID)` | native/global | Returns the secondary-actor array stored for the given thread. Returns an empty array if the thread is not found or has no secondary actors set. |
| `SetThreadIntent(int ThreadID, string intent, Actor[] mainActors)` | native/global | Updates the stored intent and reshuffles main/secondary actors for a running thread. mainActors: actors to assign as the primary role for the new intent. Sec... |
| `ShowThreadRolesModal(int ThreadID, string newIntent = "")` | native/global | Opens the Magelight UI modal to reassign primary/secondary actor roles (and optionally change intent) for an active thread. Pass newIntent = "" to keep the c... |
| `int ClaimThread(string intent, bool isSexual, Actor[] mainActors, Actor[] secondaryActors)` | native/global | Call BEFORE OThreadBuilder.Start() when you already know intent, sexual flag, and actor roles (e.g. after receiving ostimnet_sexual_evaluation_finished). All... |
| `ConfirmThread(int claimToken, int threadID)` | native/global | Call AFTER OThreadBuilder.Start() returns the real threadID. Binds the claim token to the thread. If HandleStart already fired, the thread is activated immed... |
| `SetThreadContinuation(int ThreadID, bool isContinuation)` | native/global | Call before triggering an add-actor operation that causes OStim to stop/restart the thread. When true, ostimnet_sex_stop is suppressed for that thread end. C... |
| `SetContinuationOverride(int ThreadID, string newIntent, Actor[] main, Actor[] secondary)` | native/global | Call before SetThreadContinuation + the hot-swap for actor-add scenarios. Provides LLM-evaluated intent and actor roles so the continuation uses fresh data i... |
| `OcumApplied(int ThreadID, Actor Orgasmer, Actor Target, float AmountML, string Area, string SceneID)` | native/global | Called from the Papyrus listener for ocum_applied_cum / ocum_applied_cum_npc_scene. Appends cum-applied data to the thread's pending climax batch and resets ... |
| `OcumSquirt(int ThreadID, Actor akActor, string SceneID, string Type)` | native/global | Called from the Papyrus listener for ocum_squirt. Appends a squirt entry to the thread's pending climax batch and resets the debounce timer. Type: "spurt" or... |
| `Actor GetSpectatorTarget(Actor akSpectator)` | native/global | Returns the actor in an active OStim thread that the given spectator has a romantic/marital relationship with, or None if the actor is not currently tracked ... |
| `AddSpectator(Actor akSpectator, int ThreadID, Actor akTarget = None)` | native/global | Manually registers akSpectator as watching the given OStim thread. akTarget: the actor in the thread the spectator is focused on. Pass None to use the first ... |
| `RemoveSpectator(Actor akSpectator)` | native/global | Removes akSpectator from spectator tracking and fires ostimnet_remove_spectator. Does nothing if the actor is not currently tracked as a spectator. |
| `string BuildSpectatorFledEventJson(Actor akSpectator)` | native/global | Builds the tton_event JSON payload for a spectator_fled event. Pass ThreadID = -1 if the thread has already ended. |
| `int EvaluatePreStartSexualScene(Actor[] akParticipants, string evalId = "", string asReason = "")` | native/global | Sends the "ostimnet_evaluate_prestart_sexual" prompt to the LLM to evaluate roles for the given participants before an OStim scene is created. Returns 1 if t... |
| `int EvaluateNonSexualScene(Actor[] akParticipants, string asActivity = "", string asIntent = "", Actor akInitiator = None, string evalId = "", string asReason = "")` | native/global | Sends the "ostimnet_evaluate_nonsexual_scene" prompt to the LLM to evaluate whether a non-sexual scene should start with the given participants. asActivity: ... |
| `int EvaluateJoinOngoingSex(Actor akJoiner, int threadID, string evalId = "", string asReason = "")` | native/global | Sends the "ostimnet_evaluate_join_ongoing_sex" prompt to the LLM to evaluate whether akJoiner should be allowed to join an existing running thread. threadID:... |
| `int EvaluateInviteToSex(Actor akInviter, Actor[] akInvitees, int threadID, string evalId = "", string asReason = "")` | native/global | Sends the "ostimnet_evaluate_invite_to_sex" prompt to the LLM to evaluate whether akInvitees should be invited into an existing running thread by akInviter. ... |
| `int ShowConfirmationModal(string actionType, Actor[] mainActors, Actor[] secondaryActors, string paramsJson)` | native/global | Shows a 3-button confirmation dialog for an LLM-initiated action. Checks per-action cooldowns before showing. Blocks until the player responds. Cooldown is a... |
| `int CheckAndSetActionCooldown(string actionType, Actor[] actors)` | native/global | Checks if the action is on cooldown for any of the given actors. If not on cooldown, sets the normal cooldown for all actors immediately and returns 0. Call ... |
| `string BuildSpectatorAddedEventJson(Actor spectator)` | native/global | Builds a tton_event JSON payload for a spectator_added event. threadID is resolved from the spectator's tracked entry; msg is built from actor display names;... |
| `string SearchSceneRAG(Actor[] akActors, Actor[] akMainActors, Actor akInitiator, string asParamsJson, string asReasoning = "")` | native/global | ========================================================================== Scene RAG Search Natives (Latent + Post-Undress Prefetch) ========================... |
| `PrefetchPostUndressScene(int aiThreadID, Actor[] akActors, string asIntent)` | native/global | Pre-fires the post-undress RAG query + embedding in the background while undressing plays so ConsumePostUndressScene resolves with zero wait when undressing ... |
| `string ConsumePostUndressScene(int aiThreadID, Actor[] akSortedActors, string asIntent)` | native/global | Consumes the prefetched post-undress RAG query (or awaits it if still in flight) and returns the chosen post-undress scene ID, or "" on fallback. |
| `ClearPrefetchedPostUndressScene(int aiThreadID)` | native/global | Clears any pending post-undress prefetch for a thread (e.g. if undressing was interrupted). |
| `string JsonGetString(string akJson, string akPath, string akDefault = "")` | native/global | ========================================================================== JSON utility natives — dot-notated path access into any JSON string  Path examples... |
| `int JsonGetInt(string akJson, string akPath, int akDefault = 0)` | native/global | Returns the int value at akPath, or akDefault if missing / wrong type. Float values in JSON are truncated to int. |
| `float JsonGetFloat(string akJson, string akPath, float akDefault = 0.0)` | native/global | Returns the float value at akPath, or akDefault if missing / wrong type. |
| `bool JsonGetBool(string akJson, string akPath, bool akDefault = false)` | native/global | Returns the bool value at akPath, or akDefault if missing / wrong type. |
| `int JsonArrayLength(string akJson, string akPath = "")` | native/global | Returns the length of the JSON array at akPath, or -1 if not found / not an array. Pass akPath = "" to query the root value itself. |
| `Actor JsonGetActor(string akJson, string akPath = "")` | native/global | Resolves a single uint32 FormID at akPath to a live Actor reference. Returns None if the value is missing, zero, or doesn't resolve to an Actor. |
| `Actor[] JsonGetActorArray(string akJson, string akPath = "")` | native/global | Resolves a JSON array of uint32 FormIDs at akPath to live Actor references. Elements that don't resolve to an Actor are omitted from the result. Pass akPath ... |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `bool ToggleMute()` | native/global | ========================================================================== Native functions (implemented in OStimNet SKSE plugin) ===========================... |
| `bool IsMuted()` | native/global | Returns true if NPC comments/triggers are currently muted. |
| `SetMuted(bool akMuted)` | native/global | Explicitly sets the session mute state for NPC comments/triggers. |
| `int GetLocationGeneration()` | native/global | Returns the current location generation counter for async evaluation invalidation |
| `string GetSceneDescription(int ThreadID)` | native/global | Returns the scene description for the given thread ID |
| `string GetActorListString(Actor[] akActors, Actor akExclude = None)` | native/global | Returns actor names joined naturally: "Lydia", "Lydia and Farengar", "Lydia, Farengar and Ulfric". Pass akExclude to omit one actor (e.g. the player). Pass N... |
| `Log(string msg, int level = 2)` | native/global | Logs a message via the SKSE logger. level: 0=trace, 1=debug, 2=info, 3=warn, 4=error |
| `string GetThreadIntent(int ThreadID)` | native/global | Returns the intent string stored for the thread. Returns "" if no intent has been set for that thread. |
| `SetPulloutDecision(Actor akActor, string decision)` | native/global | Sets the pullout decision ("request_pullout", "allow_finish_inside", "doesnt_care") for the actor's thread |
| `string GetThreadPhase(int ThreadID)` | native/global | Returns the current sexual phase name for a thread: "undressing", "foreplay", "oral", or "sex". Returns "" if phase tracking is disabled for this thread (e.g... |
| `string GetThreadPhaseActivityKeywords(int ThreadID)` | native/global | Returns a comma-separated list of OStim activity keywords for the thread's current phase, suitable for passing as the activity filter in TTON_SceneSearch.Sce... |
| `string GetInitialPhaseByIntent(string intent, bool isPlayerThread)` | native/global | Returns the first phase name for the given intent ("undressing", "foreplay", "oral", or "sex"), applying the EnableUndressingPlayer / EnableUndressingNpc con... |
| `Actor[] GetMainActors(int ThreadID)` | native/global | Returns the main-actor array stored for the given thread. Returns an empty array if the thread is not found or has no main actors set. |
| `Actor[] GetSecondaryActors(int ThreadID)` | native/global | Returns the secondary-actor array stored for the given thread. Returns an empty array if the thread is not found or has no secondary actors set. |
| `SetThreadIntent(int ThreadID, string intent, Actor[] mainActors)` | native/global | Updates the stored intent and reshuffles main/secondary actors for a running thread. mainActors: actors to assign as the primary role for the new intent. Sec... |
| `ClaimExternalThread(int ThreadID, string intent, Actor[] mainActors, bool isSexual = true)` | native/global | Claims an external (pending) OStim thread with player-selected intent, roles, and sexual flag. |
| `EvaluateExternalSexualThread(int ThreadID, Actor[] actors)` | native/global | Fallback: invokes SkyrimNet LLM evaluation to determine intent and roles for a pending thread. |
| `CancelExternalThread(int ThreadID)` | native/global | Discards an external thread if setup was cancelled. |
| `int ClaimThread(string intent, bool isSexual, Actor[] mainActors, Actor[] secondaryActors)` | native/global | Call BEFORE OThreadBuilder.Start() when you already know intent, sexual flag, and actor roles (e.g. after receiving ostimnet_sexual_evaluation_finished). All... |
| `ConfirmThread(int claimToken, int threadID)` | native/global | Call AFTER OThreadBuilder.Start() returns the real threadID. Binds the claim token to the thread. If HandleStart already fired, the thread is activated immed... |
| `SetThreadContinuation(int ThreadID, bool isContinuation)` | native/global | Call before triggering an add-actor operation that causes OStim to stop/restart the thread. When true, ostimnet_sex_stop is suppressed for that thread end. C... |
| `SetContinuationOverride(int ThreadID, string newIntent, Actor[] main, Actor[] secondary)` | native/global | Call before SetThreadContinuation + the hot-swap for actor-add scenarios. Provides LLM-evaluated intent and actor roles so the continuation uses fresh data i... |
| `OcumApplied(int ThreadID, Actor Orgasmer, Actor Target, float AmountML, string Area, string SceneID)` | native/global | Called from the Papyrus listener for ocum_applied_cum / ocum_applied_cum_npc_scene. Appends cum-applied data to the thread's pending climax batch and resets ... |
| `OcumSquirt(int ThreadID, Actor akActor, string SceneID, string Type)` | native/global | Called from the Papyrus listener for ocum_squirt. Appends a squirt entry to the thread's pending climax batch and resets the debounce timer. Type: "spurt" or... |
| `Actor GetSpectatorTarget(Actor akSpectator)` | native/global | Returns the actor in an active OStim thread that the given spectator has a romantic/marital relationship with, or None if the actor is not currently tracked ... |
| `AddSpectator(Actor akSpectator, int ThreadID, Actor akTarget = None)` | native/global | Manually registers akSpectator as watching the given OStim thread. akTarget: the actor in the thread the spectator is focused on. Pass None to use the first ... |
| `RemoveSpectator(Actor akSpectator)` | native/global | Removes akSpectator from spectator tracking and fires ostimnet_remove_spectator. Does nothing if the actor is not currently tracked as a spectator. |
| `string BuildSpectatorFledEventJson(Actor akSpectator)` | native/global | Builds the tton_event JSON payload for a spectator_fled event. Pass ThreadID = -1 if the thread has already ended. |
| `int EvaluatePreStartSexualScene(Actor[] akParticipants, string asIntent = "", string evalId = "")` | native/global | Sends the "ostimnet_evaluate_prestart_sexual" prompt to the LLM to evaluate roles for the given participants before an OStim scene is created. Returns 1 if t... |
| `int EvaluateNonSexualScene(Actor[] akParticipants, string asActivity = "", string asIntent = "", Actor akInitiator = None, string evalId = "")` | native/global | Sends the "ostimnet_evaluate_nonsexual_scene" prompt to the LLM to evaluate whether a non-sexual scene should start with the given participants. asActivity: ... |
| `int EvaluateJoinOngoingSex(Actor akJoiner, int threadID, string evalId = "")` | native/global | Sends the "ostimnet_evaluate_join_ongoing_sex" prompt to the LLM to evaluate whether akJoiner should be allowed to join an existing running thread. threadID:... |
| `int EvaluateInviteToSex(Actor akInviter, Actor[] akInvitees, int threadID, string evalId = "")` | native/global | Sends the "ostimnet_evaluate_invite_to_sex" prompt to the LLM to evaluate whether akInvitees should be invited into an existing running thread by akInviter. ... |
| `int ShowConfirmationModal(string actionType, Actor[] mainActors, Actor[] secondaryActors, string paramsJson)` | native/global | Shows a 3-button confirmation dialog for an LLM-initiated action. Checks per-action cooldowns before showing. Blocks until the player responds. Cooldown is a... |
| `int CheckAndSetActionCooldown(string actionType, Actor[] actors)` | native/global | Checks if the action is on cooldown for any of the given actors. If not on cooldown, sets the normal cooldown for all actors immediately and returns 0. Call ... |
| `bool IsValidPosition(string asPosition)` | native/global | Returns true if asPosition is a canonical position name or a known alias (case-insensitive). Use this to validate user/LLM-supplied position strings before p... |
| `string GetSexualPositionFromTags(string[] tags)` | native/global | Scans the provided scene-tag array and returns the first canonical sexual-position string found (e.g. "missionary", "doggystyle"). Returns "" if no position ... |
| `string BuildSpectatorAddedEventJson(Actor spectator)` | native/global | Builds a tton_event JSON payload for a spectator_added event. threadID is resolved from the spectator's tracked entry; msg is built from actor display names;... |
| `string JsonGetString(string akJson, string akPath, string akDefault = "")` | native/global | ========================================================================== JSON utility natives — dot-notated path access into any JSON string  Path examples... |
| `int JsonGetInt(string akJson, string akPath, int akDefault = 0)` | native/global | Returns the int value at akPath, or akDefault if missing / wrong type. Float values in JSON are truncated to int. |
| `float JsonGetFloat(string akJson, string akPath, float akDefault = 0.0)` | native/global | Returns the float value at akPath, or akDefault if missing / wrong type. |
| `bool JsonGetBool(string akJson, string akPath, bool akDefault = false)` | native/global | Returns the bool value at akPath, or akDefault if missing / wrong type. |
| `int JsonArrayLength(string akJson, string akPath = "")` | native/global | Returns the length of the JSON array at akPath, or -1 if not found / not an array. Pass akPath = "" to query the root value itself. |
| `Actor JsonGetActor(string akJson, string akPath = "")` | native/global | Resolves a single uint32 FormID at akPath to a live Actor reference. Returns None if the value is missing, zero, or doesn't resolve to an Actor. |
| `Actor[] JsonGetActorArray(string akJson, string akPath = "")` | native/global | Resolves a JSON array of uint32 FormIDs at akPath to live Actor references. Elements that don't resolve to an Actor are omitted from the result. Pass akPath ... |

### TTON_Actions (differs: 13 funcs in 2.10.2, 13 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `RegisterActions()` | - | ========================================================================== Main Registration ================================================================... |
| `string GetTags()` | - | ------------------------------------------------- Body Animation Tag ------------------------------------------------- |
| `StartCareSceneExecute(Actor akActor, Actor participant1, string activity, string intent, Actor initiator, string reasoning)` | - | ========================================================================== Start Care Scene Action This action initiates a strictly non-sexual intimacy scene... |
| `StartSexActionExecute(Actor akActor, Actor participant1, Actor participant2, Actor participant3, Actor participant4, string reason)` | - | ========================================================================== Start New Sex Action This action allows NPCs to initiate new sexual encounters wit... |
| `ChangeSexSceneRagExecute(Actor akActor, Actor initiator, string reasoning)` | - | ========================================================================== Change Scene Action (RAG) This action allows NPCs to transition to a new sexual sc... |
| `ChangeSexSceneIntentExecute(Actor akActor, Actor initiator, string intent, string reasoning)` | - | ========================================================================== Change Intent Action This action allows NPCs to change their current sexual intent... |
| `Bool InviteToYourSexExecute(Actor akActor, Actor participant1, Actor participant2, Actor participant3, string reason)` | - | ========================================================================== Invite Others Action This action allows NPCs to invite others to join their ongoin... |
| `Bool JoinOngoingSexActionExecute(Actor akActor, Actor participant1, string intent, string reasoning)` | - | ========================================================================== Join Sex Action This action allows NPCs to join an ongoing sexual encounter they a... |
| `ChangeSexScenePaceActionExecute(Actor akActor, string speed)` | - | ========================================================================== Change Pace Action This action allows NPCs to change the speed and intensity of th... |
| `StopSexActionExecute(Actor akActor)` | - | ========================================================================== Stop Sex Action This action allows NPCs to end their current sexual encounter ====... |
| `SpectatorOfSexActionExecute(Actor akActor, Actor target)` | - |  |
| `SpectatorOfSexFleeActionExecute(Actor akActor)` | - |  |
| `PulloutDecisionExecute(Actor akActor, string decision, string reasoning)` | - | ========================================================================== Pullout Decision Action Receiver or giver indicates whether to pull out or finish ... |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `RegisterActions()` | - | ========================================================================== Main Registration ================================================================... |
| `string GetTags()` | - | ------------------------------------------------- Body Animation Tag ------------------------------------------------- |
| `StartCareSceneExecute(Actor akActor, Actor participant1, string activity, string intent, Actor initiator, string reasoning)` | - | ========================================================================== Start Care Scene Action This action initiates a strictly non-sexual intimacy scene... |
| `StartSexActionExecute(Actor akActor, Actor participant1, Actor participant2, Actor participant3, Actor participant4, string furnitureType, string intent, string reason)` | - | ========================================================================== Start New Sex Action This action allows NPCs to initiate new sexual encounters wit... |
| `ChangeSexScenePositionExecute(Actor akActor, Actor initiator, string activity, string sexualPosition, string reasoning)` | - | ========================================================================== Change Position Action This action allows NPCs to change their current sexual acti... |
| `ChangeSexSceneIntentExecute(Actor akActor, Actor initiator, string intent, string reasoning)` | - | ========================================================================== Change Intent Action This action allows NPCs to change their current sexual intent... |
| `Bool InviteToYourSexExecute(Actor akActor, Actor participant1, Actor participant2, Actor participant3, string reason)` | - | ========================================================================== Invite Others Action This action allows NPCs to invite others to join their ongoin... |
| `Bool JoinOngoingSexActionExecute(Actor akActor, Actor participant1, string intent, string reasoning)` | - | ========================================================================== Join Sex Action This action allows NPCs to join an ongoing sexual encounter they a... |
| `ChangeSexScenePaceActionExecute(Actor akActor, string speed)` | - | ========================================================================== Change Pace Action This action allows NPCs to change the speed and intensity of th... |
| `StopSexActionExecute(Actor akActor)` | - | ========================================================================== Stop Sex Action This action allows NPCs to end their current sexual encounter ====... |
| `SpectatorOfSexActionExecute(Actor akActor, Actor target)` | - |  |
| `SpectatorOfSexFleeActionExecute(Actor akActor)` | - |  |
| `PulloutDecisionExecute(Actor akActor, string decision, string reasoning)` | - | ========================================================================== Pullout Decision Action Receiver or giver indicates whether to pull out or finish ... |

### TTON_MainController (differs: 2 funcs in 2.10.2, 2 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `FreeParticipantsOnCancelOrReject(string json, string jsonKey = "originalParticipants")` | - |  |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `FreeParticipantsOnCancelOrReject(string json, string jsonKey = "originalParticipants")` | - |  |

### TTON_OStimIntegration (differs: 11 funcs in 2.10.2, 9 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `string BoolToJson(bool val)` | global |  |
| `string BuildRagParamsJson(string mode, string furn, bool forceFurn, string activity, string intent, bool alreadySorted, bool isStart, bool isGroupJoin, int threadID)` | global |  |
| `int StartOstimSex(Actor[] dom = none, Actor[] sub = none, string intent = "", Actor[] initiator = none, string reasoning = "", string undressMode = "")` | global | Starts a new OStim sexual scene using RAG scene search @returns Thread ID of the new scene, or -1 if failed |
| `int StartOStimCaring(Actor initiator, Actor participant, string actions = "", string intent = "", Actor mainActor = none, Actor secondaryActor = none, string reasoning = "")` | global |  |
| `StopOStim(Actor initiator)` | global | Stops ongoing OStim thread @param actors Array of actors to include in the scene @returns Thread ID of the new scene, or -1 if failed |
| `OStimChangeIntent(Actor akActor, string newIntent, Actor[] newMainActors, string reasoning = "")` | global | Changes the intent of an ongoing OStim thread, reshuffles actor roles, and warps the scene to one appropriate for the new intent. @param akActor       Any ac... |
| `OStimChangeScene(Actor akActor, string intent, Actor requestor = none, string reasoning = "")` | global | Changes the animation scene of an ongoing OStim scene via RAG |
| `OStimChangeSpeed(int ThreadId, string speed)` | global | Changes the animation speed of an ongoing OStim scene @param ThreadId The ID of the thread to modify @param speed Direction to change speed ("increase" or "d... |
| `AddActorsToActiveThread(int ThreadID, actor[] newActors, string newIntent, Actor[] main = none, Actor[] secondary = none, Actor requestor = none, string reasoning = "")` | global | Adds new actors to an ongoing OStim scene @param ThreadID The ID of the thread to modify @param newActors Array of actors to add to the scene @param newInten... |
| `ObjectReference ScanBestBeds(ObjectReference centerRef, float radius = 1200.0)` | global |  |
| `ObjectReference FindSuitableFurniture(Actor akActor, string furnitureType, float radius = 1200.0)` | global |  |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `int StartOstimSex(Actor[] dom = none, Actor[] sub = none, string actions = "", string sexualPosition = "", string intent = "", Actor[] initiator = none)` | global | Starts a new OStim scene with the given actors and actions @param actors Array of actors to include in the scene @param actions Optional scene actions or act... |
| `int StartOStimCaring(Actor initiator, Actor participant, string actions = "", string intent = "")` | global |  |
| `StopOStim(Actor initiator)` | global | Stops ongoing OStim thread @param actors Array of actors to include in the scene @returns Thread ID of the new scene, or -1 if failed |
| `OStimChangeIntent(Actor akActor, string newIntent, Actor[] newMainActors)` | global | Changes the intent of an ongoing OStim thread, reshuffles actor roles, and warps the scene to one appropriate for the new intent. @param akActor       Any ac... |
| `OStimChangeScene(Actor akActor, string activity, string sexualPosition, string intent)` | global | Changes the animation scene of an ongoing OStim scene @param ThreadId The ID of the thread to modify |
| `OStimChangeSpeed(int ThreadId, string speed)` | global | Changes the animation speed of an ongoing OStim scene @param ThreadId The ID of the thread to modify @param speed Direction to change speed ("increase" or "d... |
| `AddActorsToActiveThread(int ThreadID, actor[] newActors, string newIntent, Actor[] main = none, Actor[] secondary = none)` | global | Adds new actors to an ongoing OStim scene @param ThreadID The ID of the thread to modify @param newActors Array of actors to add to the scene @param newInten... |
| `ObjectReference ScanBestBeds(ObjectReference centerRef, float radius = 1200.0)` | global |  |
| `ObjectReference FindSuitableFurniture(Actor akActor, string furnitureType, float radius = 1200.0)` | global |  |

### TTON_OStimOptions (differs: 7 funcs in 2.10.2, 19 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `ChangeIntentRomantic(string stateVal)` | global |  |
| `ChangeIntentLustful(string stateVal)` | global |  |
| `ChangeIntentTransactional(string stateVal)` | global |  |
| `ChangeIntentDom(string stateVal)` | global |  |
| `ChangeIntentAggressive(string stateVal)` | global |  |
| `ChangeIntent(string intent)` | global |  |
| `ChangeActorsRoles(string stateVal)` | global |  |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `ChangeIntentRomantic(string stateVal)` | global |  |
| `ChangeIntentLustful(string stateVal)` | global |  |
| `ChangeIntentTransactional(string stateVal)` | global |  |
| `ChangeIntentDom(string stateVal)` | global |  |
| `ChangeIntentAggressive(string stateVal)` | global |  |
| `ChangeIntent(string intent)` | global |  |
| `ChangeActorsRoles(string stateVal)` | global |  |
| `Actor[] SelectMainActors(string intent, int maxMainActors, int threadID = 0)` | global |  |
| `int ShowOptionsmenu(bool firstTime, string intent, int maxMainActors, int threadID = 0)` | global | Returns: -1 = cancelled, 0 = header clicked (re-show), 1 = keep current, 2 = finish, 3 = actor selected |
| `int SelectThreadType()` | global | Returns: 1 = Sexual, 2 = Non-Sexual, -1 = Cancelled |
| `string SelectSexualIntent()` | global |  |
| `string SelectNonSexualIntent()` | global |  |
| `string SelectIntent()` | global |  |
| `SetupExternalThread(int threadID)` | global |  |
| `ExternalThreadSelectMainActors(Actor[] actors, string intent, bool isSexual, int threadID)` | global |  |
| `AddSelectedMainActor(Actor selectedActor, int threadID = 0)` | global |  |
| `Actor[] GetSelectedMainActors(int threadID = 0)` | global |  |
| `int CountNewMainActors(int threadID = 0)` | global |  |
| `ClearSelectedMainActors(int threadID = 0)` | global |  |

### TTON_Undress (differs: 13 funcs in 2.10.2, 13 in 2.5.7)

#### v2.10.2

| Signature | Flags | Doc |
|---|---|---|
| `SetupData()` | global | ;head int headHelmet = 0x00000001 int hair = 0x00000002 int circlet = 0x00001000 int faceMouth = 0x00004000 int faceGlassesJewelry = 0x02000000 ; top int bod... |
| `GoToScene(int ThreadID, string SceneID, float await = 0.0, bool isWarp = true)` | global |  |
| `SmartUndress(int ThreadID, Actor[] actors)` | global |  |
| `SmartUndressingMain(int ThreadID, Actor target)` | global |  |
| `SmartUndressingSub(int ThreadID, Actor target)` | global |  |
| `SmartUndressing(int ThreadID, Actor target, string approach, bool isMain = false)` | global |  |
| `bool CheckCanUndress(Armor[] items,string approach, string stage, bool isMain)` | global |  |
| `bool CanUndress(Armor item, int slotMask)` | global |  |
| `bool IsOSAAttireLoaded()` | global |  |
| `bool IsOARELoaded()` | global |  |
| `string GetApproach(int ThreadID)` | global |  |
| `SetupSlotsArrays()` | global |  |
| `SetupTimings()` | global |  |

#### v2.5.7

| Signature | Flags | Doc |
|---|---|---|
| `SetupData()` | global | ;head int headHelmet = 0x00000001 int hair = 0x00000002 int circlet = 0x00001000 int faceMouth = 0x00004000 int faceGlassesJewelry = 0x02000000 ; top int bod... |
| `GoToScene(int ThreadID, string SceneID, float await = 0.0, bool isWarp = true)` | global |  |
| `SmartUndress(int ThreadID, Actor[] actors)` | global |  |
| `SmartUndressingMain(int ThreadID, Actor target)` | global |  |
| `SmartUndressingSub(int ThreadID, Actor target)` | global |  |
| `SmartUndressing(int ThreadID, Actor target, string approach, bool isMain = false)` | global |  |
| `bool CheckCanUndress(Armor[] items,string approach, string stage, bool isMain)` | global |  |
| `bool CanUndress(Armor item, int slotMask)` | global |  |
| `bool IsOSAAttireLoaded()` | global |  |
| `bool IsOARELoaded()` | global |  |
| `string GetApproach(int ThreadID)` | global |  |
| `SetupSlotsArrays()` | global |  |
| `SetupTimings()` | global |  |

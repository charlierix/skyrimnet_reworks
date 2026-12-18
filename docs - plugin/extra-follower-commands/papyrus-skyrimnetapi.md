# SkyrimNetApi — Papyrus Bridge (138 functions)

> Source: `sources/SkyrimNet-GamePlugin-1.3.1-rc1/Source/Scripts/SkyrimNetApi.psc` — **138 functions** in source order, with doc comments and native/Global flags.
> Siblings: [papyrus-vanilla-api.md](./papyrus-vanilla-api.md) · [papyrus-severactions.md](./papyrus-severactions.md) · [papyrus-ostimnet.md](./papyrus-ostimnet.md) · [skyrim-console-commands.md](./skyrim-console-commands.md)
> Parents: [../extra-follower-commands.md](../extra-follower-commands.md) · [../looped-agent.md](../looped-agent.md) · [../README.md](../README.md)

The modder-facing surface of SkyrimNet itself — separate from the vanilla headers because it is a different API. The file covers: action registry and cooldowns, event/narration/dialogue registration, package overrides, LLM calls with callbacks, decorator registration, JSON helpers, entity and UUID resolution, and plugin config access. Key ties: `ExecuteAction` and `ExecuteActionByUUID` are the looped-agent queue bridge (see [../looped-agent.md](../looped-agent.md)); `RegisterAction` and `RegisterSubCategory` are Route 3 in [../extra-follower-commands.md](../extra-follower-commands.md). The `skynet_*` scripts beside it are framework internals, not a stable API, and are out of scope.

## All functions

| Signature | Flags | Doc |
|---|---|---|
| `int RegisterDecorator(String decoratorID, String sourceScript, String functionName)` | native/global | ----------------------------------------------------------------------------- --- Decorator Management --- --------------------------------------------------... |
| `int RegisterAction(String actionName, String description, String eligibilityScriptName, String eligibilityFunctionName, String executionScriptName, String executionFunctionName, String triggeringEventTypesCsv, String categoryStr, int defaultPriority, String parameterSchemaJson, String customCategory="", String tags="")` | native/global | ----------------------------------------------------------------------------- --- Action Management --- -----------------------------------------------------... |
| `int RegisterSubCategory(String actionName, String description, String eligibilityScriptName, String eligibilityFunctionName, String triggeringEventTypesCsv, int defaultPriority,String customParentCategory, String customCategory)` | native/global | Register a sub-category which can contain other actions and categories - actionName: What the LLM uses to select a category.  Will be visible to the LLM. Tak... |
| `int RegisterTag(String tagName, String eligibilityScriptName, String eligibilityFunctionName)` | native/global | Register a tag with its associated eligibility function |
| `bool IsActionRegistered(String actionName)` | native/global | Check if an action is registered in the action library Returns true if the action exists, false otherwise |
| `int UnregisterAction(String actionName)` | native/global | Unregister an action from the action library Returns 0 on success, 1 on failure (action not found) |
| `int ExecuteAction(string actionName, Actor akOriginator, string argsJson)` | native/global | Makes the specified actor run the specified action. Arguments can be supplied as a json string. Runs the action irrespective of cooldowns or eligibility. |
| `int ExecuteActionByUUID(string actionName, string originatorUuid, string argsJson)` | native/global |  |
| `int SetActionCooldown(string actionName, int cooldownTimeSeconds)` | native/global | Sets the cooldown for the specified action |
| `int GetRemainingCooldown(string actionName)` | native/global | Gets the remaining cooldown time for the specified action in seconds. Returns -1 if no cooldown is set. |
| `int RegisterShortLivedEvent(String eventId, String eventType, String description, String data, int ttlMs, Actor sourceActor, Actor targetActor)` | native/global | ----------------------------------------------------------------------------- --- Event Management --- ------------------------------------------------------... |
| `int RegisterShortLivedEventByUUID(String eventId, String eventType, String description, String data, int ttlMs, String sourceUuid = "", String targetUuid = "")` | native/global |  |
| `int RegisterEvent(String eventType, String content, Actor originatorActor, Actor targetActor)` | native/global | Register a persistent event for historical tracking and analysis Returns 0 on success, 1 on failure |
| `int RegisterEventByUUID(String eventType, String content, String originatorUuid = "", String targetUuid = "")` | native/global |  |
| `int RegisterDialogue(Actor speaker, String dialogue)` | native/global | ----------------------------------------------------------------------------- --- Dialogue Management --- ---------------------------------------------------... |
| `int RegisterDialogueByUUID(String speakerUuid, String dialogue)` | native/global |  |
| `int RegisterDialogueToListener(Actor speaker, Actor listener, String dialogue)` | native/global | Register dialogue from a speaker to a specific listener Returns 0 on success, 1 on failure |
| `int RegisterDialogueToListenerByUUID(String speakerUuid, String listenerUuid, String dialogue)` | native/global |  |
| `int PurgeDialogue(bool abDeferToCurrentFinished = false)` | native/global | Immediately purge all ongoing NPC dialogue This function stops all dialogue processing: - Clears the speech/TTS generation queue - Clears streaming text buff... |
| `int RegisterPackage(Actor akActor, String packageName, int priority, int flags, bool isPersistent)` | native/global | ----------------------------------------------------------------------------- --- Package Management --- ----------------------------------------------------... |
| `int RegisterPackageEx(Actor akActor, String packageName, int priority, bool isPersistent, String owner, String displayName, bool checkConditions)` | native/global | Register a package with an owner, a display name and, optionally, the package's own conditions. - owner: your mod's name (max 64 bytes, '\|' becomes '_'). If ... |
| `int UnregisterPackage(Actor akActor, String packageName)` | native/global | Remove a package from an actor (any owner; not a listed row whose owner set removable false). Returns 0, or -1 for a None actor. |
| `int UnregisterPackageEx(Actor akActor, String packageName, String owner)` | native/global | Remove a package only if its row belongs to owner (case-insensitive; "" matches only a row without an owner). Returns 1 removed, 0 not found or owned by some... |
| `int ListPackage(Actor akActor, String packageName, String owner, String displayName, bool removable, bool isPersistent)` | native/global | List a package your mod runs itself (a quest alias package, a scene) on the SkyrimNet Package Manager page. SkyrimNet never applies or stops it; it only show... |
| `String GetPackageOwner(Actor akActor, String packageName)` | native/global | The owner of the actor's row for packageName; "" when the row has no owner or there is no row. |
| `int HoldPackages(Actor akActor, String owner)` | native/global | Hold an actor's SkyrimNet packages for owner (your mod's name, required), e.g. for the length of your own scene: every row SkyrimNet tracks for the actor sto... |
| `int ReleaseHeldPackages(Actor akActor, String owner)` | native/global | End owner's hold. When no other mod holds the actor, every held package is re-applied. Sends SkyrimNet_OnPackagesReleased when owner was a holder. Returns th... |
| `bool IsHoldingPackages(Actor akActor, String owner = "")` | native/global | True while any mod holds the actor (owner ""), or while owner does. |
| `int ScheduleDelayedPackageRemoval(Actor akActor, String packageName, int delaySeconds)` | native/global | Schedule a delayed package removal |
| `int ClearAllPackages(Actor akActor)` | native/global | Clear all packages applied to an actor (any owner; not a listed row whose owner set removable false). A hold stays in place. |
| `int ClearAllPackagesGlobally()` | native/global | Clear all packages that SkyrimNet is managing. Holds stay in place. |
| `int CancelPendingPackageTasks(Actor akActor)` | native/global | Cancel any pending package removal tasks for an actor |
| `int HasPackage(Actor akActor, String packageName)` | native/global | Check if an actor currently has a specific skyrimnet package registered (1 / 0); held packages count |
| `int ReinforcePackages(Actor akActor)` | native/global | Re-apply all SkyrimNet packages to an actor, except held ones. Returns the number re-applied, -1 on error. |
| `int SendCustomPromptToLLM(String promptName, String variant, String contextJson, Quest callbackQuest, String callbackScriptName, String callbackFunctionName)` | native/global | ----------------------------------------------------------------------------- --- LLM Interaction --- -------------------------------------------------------... |
| `int SendCustomDecisionToLLM(String templateName, String contextJson, Quest callbackQuest, String callbackScriptName, String callbackFunctionName)` | native/global | Ask the decision model a typed question and receive a callback with the answer  Use this instead of SendCustomPromptToLLM when the answer is a pick from fixe... |
| `int DirectNarration(String content, Actor originatorActor = None, Actor targetActor = None)` | native/global | Register a direct narration event that forces the LLM to respond to a factual event This function creates an event that NPCs will respond to as established f... |
| `int DirectNarrationByUUID(String content, String originatorUuid, String targetUuid = "")` | native/global |  |
| `int RegisterPersistentEvent(String content, Actor originatorActor = None, Actor targetActor = None)` | native/global | Register a persistent event that informs actors without triggering dialogue reactions This function creates an event that NPCs will be aware of for context, ... |
| `int RegisterPersistentEventByUUID(String content, String originatorUuid = "", String targetUuid = "")` | native/global |  |
| `int TransformDialogue(String dialogueText)` | native/global | Transform freeform text into player dialogue using the LLM dialogue pipeline This is the API equivalent of the "Transform Dialogue" hotkey feature. The text ... |
| `int GenerateNPCThought(Actor npcActor, String promptHint)` | native/global | Generate an unvoiced NPC thought and persist it to the NPC's event history. The thought is generated asynchronously via the LLM and stored as an EVENT_NPC_TH... |
| `String GetJsonString(String jsonString, String key, String defaultValue)` | native/global | ----------------------------------------------------------------------------- --- Utility Functions --- -----------------------------------------------------... |
| `int GetJsonInt(String jsonString, String key, int defaultValue)` | native/global |  |
| `bool GetJsonBool(String jsonString, String key, bool defaultValue)` | native/global |  |
| `float GetJsonFloat(String jsonString, String key, float defaultValue)` | native/global |  |
| `Actor GetJsonActor(String jsonString, String key, Actor defaultValue)` | native/global |  |
| `Actor FindActorByName(String actorName)` | native/global | Find an actor by name among nearby actors (within 4000 units of the player) - actorName: The display name of the actor to find (case-insensitive) Returns: Th... |
| `String GetEntityUUID(Actor akActor)` | native/global | SkyrimNet entity UUID for a loaded actor (uppercase hex). Empty string if actor is invalid. Use with Register*ByUUID / ExecuteActionByUUID. |
| `String GetEntityDisplayNameByUUID(String entityUuid)` | native/global | Resolve entity metadata from UUID. |
| `Bool IsVirtualEntity(String entityUuid)` | native/global |  |
| `Actor GetActorByUUID(String entityUuid)` | native/global |  |
| `String JoinStrings(String[] strings, String[] noun)` | native/global | Joins a list of strings into a comma/and-separated list with optional noun phrase - strings: The array of strings to join (e.g., ["apple", "orange", "banana"... |
| `String GetConfigString(String configName, String path, String defaultValue)` | native/global | Utility functions to access configuration values |
| `int GetConfigInt(String configName, String path, int defaultValue)` | native/global |  |
| `bool GetConfigBool(String configName, String path, bool defaultValue)` | native/global |  |
| `float GetConfigFloat(String configName, String path, float defaultValue)` | native/global |  |
| `bool PatchConfig(String name, String jsonPatch)` | native/global | Utility functions to set configuration values - name: The name of the configuration section to modify. Options: game, OpenRouter, XTTS, Zonos, PocketTTS, STT... |
| `String GetBuildVersion()` | native/global | Utility functions to get build information Returns the SkyrimNet version string (e.g., "0.0.1.0") |
| `String GetBuildType()` | native/global | Returns the build configuration type (e.g., "Debug", "Release", etc.) |
| `string GetSaveUniqueID()` | native/global | Get the unique identifier for the current game playthrough This ID is generated per playthrough and persists across save files within the same playthrough Re... |
| `bool IsRecordingInput()` | native/global | Check if currently recording voice input Returns true if voice recording is active, false otherwise |
| `bool IsRunningVR()` | native/global | Check if the game is running in VR mode Returns true if running in VR, false otherwise |
| `int GetSpeechQueueSize()` | native/global | Get the current number of tasks in the speech generation queue Returns the number of speech tasks currently queued for processing |
| `int GetTimeSinceLastAudioEnded()` | native/global | Get the time in milliseconds since the last audio finished playing Returns the number of milliseconds since the last audio ended, or 0 if no audio has played... |
| `String RenderTemplate(String templateName, String variableName, String variableValue)` | native/global | Render a prompt template with a custom variable - templateName: The name of the template file to render (e.g., "my_custom_template") - variableName: The name... |
| `String ParseString(String inputStr, String variableName, String variableValue)` | native/global | Parse a string with variable substitution using the PromptEngine - inputStr: The string to parse, containing variable placeholders (e.g., "Hello {{mydata.nam... |
| `String UpdateActorDynamicBio(Actor actor)` | native/global | Update the dynamic biography for an actor using the DynamicBioManager - actor: The actor whose dynamic bio should be updated Returns a summary of changes mad... |
| `String GenerateDiaryEntry(Actor actor)` | native/global | Generate a diary entry for an actor using the DiaryManager - actor: The actor who should write a diary entry Returns a status message indicating whether the ... |
| `String GenerateDiaryEntryByUUID(String entityUuid)` | native/global |  |
| `int RegisterEventSchema(String eventType, String displayName, String description, String fieldsJson, String formatTemplatesJson, bool isEphemeral, int defaultTTLMs, bool shortLivedEnabled = true, bool interrupt = false)` | native/global | ----------------------------------------------------------------------------- --- Event Schema Registry Functions --- ---------------------------------------... |
| `bool ValidateEventData(String eventType, String dataJson)` | native/global | Validate event data against a registered schema - eventType: The event type to validate against - dataJson: JSON string containing the event data to validate... |
| `String FormatEvent(String eventJson, String mode)` | native/global | Format an event using its registered schema - eventJson: Complete event JSON string (must include "type" field and event data) - mode: Format mode to use ("r... |
| `String GetSchemaInfo(String eventType)` | native/global | Get schema information for a specific event type - eventType: The event type to get information for Returns JSON string containing schema details (fields, te... |
| `String GetAllEventTypes()` | native/global | Get all registered event types Returns JSON array of strings containing all registered event type names |
| `bool IsEventTypeRegistered(String eventType)` | native/global | Check if a specific event type has a registered schema - eventType: The event type to check Returns true if the event type is registered, false otherwise |
| `String GetAllSchemasInfo()` | native/global | Get information about all registered schemas Returns JSON object where keys are event types and values are schema information objects |
| `int RegisterVirtualNPC(String name, String displayName, String voiceId, String conversationMode, String language)` | native/global | ----------------------------------------------------------------------------- --- Virtual NPC Functions --- -------------------------------------------------... |
| `int UpdateVirtualNPC(String name, String displayName, String voiceId, String conversationMode, String language)` | native/global | Update an existing virtual NPC's properties Name is required, other parameters will be updated if not empty - name: Unique identifier of the virtual NPC to u... |
| `int EnableVirtualNPC(String name)` | native/global | Enable a virtual NPC - name: Unique identifier of the virtual NPC to enable Returns 0 on success, 1 on failure |
| `int DisableVirtualNPC(String name)` | native/global | Disable a virtual NPC - name: Unique identifier of the virtual NPC to disable Returns 0 on success, 1 on failure |
| `String GetVirtualNPCUUID(String name)` | native/global | Get the SkyrimNet entity UUID of a registered virtual NPC (uppercase hex, no "0x" prefix) Virtual NPCs have no Actor, so GetEntityUUID cannot resolve them - ... |
| `String GetVirtualNPCList()` | native/global | List every currently registered (enabled) virtual NPC Returns: A JSON array string of {"name","displayName","uuid","voiceId","conversationMode"} objects, or ... |
| `int OpenSkyrimNetUI()` | native/global | ----------------------------------------------------------------------------- --- Web Interface --- ---------------------------------------------------------... |
| `int TriggerRecordSpeechPressed()` | native/global | ----------------------------------------------------------------------------- --- Hotkey Trigger Functions --- ----------------------------------------------... |
| `int TriggerRecordSpeechReleased(float duration)` | native/global | Simulates releasing the voice recording hotkey - Plays input end sound effect or shows notification - Stops voice recording and processes the recorded audio ... |
| `int TriggerToggleOpenMic()` | native/global | Simulates pressing the open mic toggle hotkey - Shows notification - Toggles open mic mode Functions identically to pressing the configured open mic toggle key |
| `int TriggerTextInput()` | native/global | --- Text Input Functions --- Simulates pressing the text input hotkey - Prepares search query cache for player input - Opens text input dialog for the player... |
| `int TriggerToggleGlobalAI()` | native/global | --- Master Switch --- Simulates pressing the SkyrimNet master toggle hotkey - Turns all of SkyrimNet's AI on or off - Shows a notification (SkyrimNet Enabled... |
| `int TriggerToggleGameMaster()` | native/global | --- GameMaster Control Functions --- Simulates pressing the GameMaster toggle hotkey - Toggles the GameMaster agent on/off - Updates configuration and shows ... |
| `int TriggerToggleContinuousMode()` | native/global | Simulates pressing the continuous mode toggle hotkey - Toggles continuous scene mode on/off (requires GameMaster to be enabled) - Shows notification with cur... |
| `int TriggerToggleWorldEventReactions()` | native/global | Simulates pressing the world event reactions toggle hotkey - Toggles whether NPCs react to world events (dialogue (Including AI dialogue), combat, death, que... |
| `int TriggerToggleActions()` | native/global | Toggles the runtime master switch for NPC action execution - Disables BOTH embedded-in-dialogue actions and the separate-call action evaluation flow - Shows ... |
| `int TriggerToggleWhisperMode()` | native/global | --- Interaction Control Functions --- Simulates pressing the whisper mode toggle hotkey - Toggles interaction.maxDistance between interaction.whisperMaxDista... |
| `int TriggerToggleDashboard()` | native/global | Toggles the in-game PrismaUI dashboard overlay (open if closed, close if open) - Honors the same guards as the C++ dashboard hotkey: no-op while the chat ove... |
| `int SetDashboardToggleKey(int keyCode)` | native/global | Tell the dashboard's input sink which key/button currently toggles the dashboard (the in-game hotkey's keycode), so it can close the dashboard while it's ope... |
| `int TriggerTextThought()` | native/global | --- Thought System Functions --- Simulates pressing the text thought hotkey - Shows "Enter your thought..." notification - Prepares search query cache for pl... |
| `int TriggerVoiceThoughtPressed()` | native/global | Simulates pressing the voice thought recording hotkey - Plays input start sound effect or shows notification - Prepares search query cache for player input -... |
| `int TriggerVoiceThoughtReleased(float duration)` | native/global | Simulates releasing the voice thought recording hotkey - Stops voice recording and processes the recorded audio for thoughts - If duration < 0.3 seconds, pro... |
| `int TriggerTextDialogueTransform()` | native/global | --- Dialogue Transformation Functions --- Simulates pressing the text dialogue transformation hotkey - Shows "Enter text to transform into dialogue..." notif... |
| `int TriggerVoiceDialogueTransformPressed()` | native/global | Simulates pressing the voice dialogue transformation hotkey - Plays input start sound effect or shows notification - Prepares search query cache for player i... |
| `int TriggerVoiceDialogueTransformReleased(float duration)` | native/global | Simulates releasing the voice dialogue transformation hotkey - Stops voice recording and processes the recorded audio for dialogue transformation - If durati... |
| `int TriggerDirectInput()` | native/global | --- Direct Input Functions --- Simulates pressing the direct input hotkey - Shows "Enter custom event text..." notification - Prepares search query cache for... |
| `int TriggerVoiceDirectInputPressed()` | native/global | Simulates pressing the voice direct input hotkey - Plays input start sound effect or shows notification - Prepares search query cache for player input - Star... |
| `int TriggerVoiceDirectInputReleased(float duration)` | native/global | Simulates releasing the voice direct input hotkey - Plays input end sound effect or shows notification - Stops voice recording and processes the recorded aud... |
| `int TriggerContinueNarration()` | native/global | --- Narration Control Functions --- Simulates pressing the continue narration hotkey - Shows "Continuing narration..." notification - Registers an ephemeral ... |
| `int TriggerPlayerThought()` | native/global | --- Player Dialogue and Thought Functions --- Triggers an autonomous thought from the player based on current circumstances and contex Returns 0 on success, ... |
| `int TriggerPlayerDialogue()` | native/global | Triggers an autonomous dialogue from the player based on current circumstances and context Returns 0 on success, 1 on failure |
| `int TriggerPlayerTTS(String dialogue)` | native/global | Sends a line of player dialogue directly to TTS, without prompting the LLM or saving to context |
| `bool IsPlayerTTSFinished()` | native/global | True when no player line from TriggerPlayerTTS is queued or playing |
| `int PrepareNPCDialogue(String playerDialogueText)` | native/global | Prepares the silent NPC reply to the open dialogue menu entry with this text Returns 0 on success, 1 on error |
| `bool IsNPCDialogueReady()` | native/global | Check if NPC dialogue (vanilla or TTS-generated) is ready to play |
| `int SetCppHotkeysEnabled(bool enabled)` | native/global | ----------------------------------------------------------------------------- --- C++ Hotkey Manager Control --- --------------------------------------------... |
| `bool IsCppHotkeysEnabled()` | native/global | Check if C++ hotkey manager is currently enabled Returns true if C++ hotkeys are enabled, false otherwise |
| `bool ToggleTelepathyEavesdropping()` | native/global | ----------------------------------------------------------------------------- --- Telepathy --- -------------------------------------------------------------... |
| `bool IsTelepathyEavesdroppingEnabled()` | native/global | Returns the current eavesdrop state. |
| `SetTelepathyEavesdroppingEnabled(bool enabled)` | native/global | Set the eavesdrop state explicitly. |
| `bool IsContinuousModeEnabled()` | native/global | ----------------------------------------------------------------------------- --- GameMaster State Queries --- ----------------------------------------------... |
| `int TriggerCaptureCrosshairPressed()` | native/global | ----------------------------------------------------------------------------- --- Crosshair Capture Hotkey (OmniSight) --- ----------------------------------... |
| `int TriggerCaptureCrosshairReleased(float holdDuration)` | native/global | Simulates releasing the crosshair capture hotkey (OmniSight) - holdDuration: How long the key was held in seconds - Quick press (< 1.0s): Captures crosshair ... |
| `int TriggerGenerateDiaryBio()` | native/global | ----------------------------------------------------------------------------- --- Diary and Bio Generation Hotkey --- ---------------------------------------... |
| `int TriggerInterruptDialogue(bool abDeferToCurrentFinished = false)` | native/global | ----------------------------------------------------------------------------- --- Interrupt Dialogue Hotkey --- ---------------------------------------------... |
| `int TriggerSilentNarration()` | native/global | Simulates pressing the silent narration hotkey - Shows "Enter silent narration text..." notification - Opens text input dialog for silent event registration ... |
| `int AddWorldKnowledge(String content, String conditionExpr, bool alwaysInject, float importance, String displayName)` | native/global | ----------------------------------------------------------------------------- --- Events --- ----------------------------------------------------------------... |
| `bool MarkPlace(String name, float radius = 0.0)` | native/global | ----------------------------------------------------------------------------- --- Named Places --- ----------------------------------------------------------... |
| `String GetPlaceId(Actor akActor)` | native/global | The id of the library place akActor stands in, "" for none (or a place another mod sent). |
| `bool RenamePlace(String placeId, String name)` | native/global | Rename a place. Returns false for an empty name or an id the library does not have. |
| `bool SetPlaceRadius(String placeId, float radius)` | native/global | Change a place's radius (<= 0 = the default). Returns false for an id the library does not have. |
| `bool RemovePlace(String placeId)` | native/global | Remove a place: the player's own is deleted, a plugin's is switched off. Returns false for an id the library does not have. |
| `String GetPlaceName(Actor akActor)` | native/global | The name of the place akActor stands in, "" for none (or locationAnalysis.namedPlaces off). |
| `int SetVoiceEffect(Actor akActor, String asEffectId)` | native/global | ----------------------------------------------------------------------------- --- Voice Effect Management --- -----------------------------------------------... |
| `int ClearVoiceEffect(Actor akActor)` | native/global | Clear the active voice effect for an actor (equivalent to SetVoiceEffect with ""). Returns 0 on success, 1 on failure. |
| `String GetVoiceEffect(Actor akActor)` | native/global | Get the current voice effect id assigned to an actor. Returns "" if none. |
| `int SetVoiceEffectByUUID(String asEntityUUID, String asEffectId)` | native/global | UUID variants (for virtual entities or when you already have the UUID). |
| `int ClearVoiceEffectByUUID(String asEntityUUID)` | native/global |  |
| `String GetVoiceEffectByUUID(String asEntityUUID)` | native/global |  |
| `int RecordActorSuccession(Actor akFromActor, Actor akToActor)` | native/global | ----------------------------------------------------------------------------- --- Actor Succession / Identity Migration --- ---------------------------------... |
| `int RecordActorSuccessionByUUID(String asFromUuid, String asToUuid)` | native/global | Record that asToUuid is the successor of asFromUuid (uppercase hex UUIDs from GetEntityUUID or GetVirtualNPCUUID). Works even when the earlier actor referenc... |

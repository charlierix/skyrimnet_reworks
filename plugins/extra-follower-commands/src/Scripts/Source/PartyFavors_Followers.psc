Scriptname PartyFavors_Followers extends Quest
{Extra Follower Commands (PerfNormBeast) - quest script backing the SkyrimNet YAML actions.
Route 2, Papyrus only: no DLL of our own, no other-mod coupling.
Attach to quest PartyFavors_QST; build steps in BUILD.md, compile kit in compile/.

Actions shipped:
  SpawnRabbit_Execute(Actor akActor)               - action SpawnRabbit
  SetNPCScale_Execute(Actor, Actor, float)         - action SetNPCScale
  SetNearbyNPCScale_Execute(Actor, float, string)  - action SetNearbyNPCScale (group sweep, optional name filter)
  SendSubliminalThought_Execute(Actor, Actor, string) - action SendSubliminalThought
SetNPCScale's target guard (TargetForbiddenReason) hard-refuses the player,
player teammates, and the caster - with one exception: SetNPCScale passes
abAllowCasterSelf=true so the caster may reshape their own body; the sweep
keeps the default and skips the caster as before. Combat targets are allowed
on purpose - shrinking what you fight is a desired use. The sweep runs the
same guard per actor and additionally skips dead, disabled, out-of-range and
(when a filter is given) name-mismatched actors. SendSubliminalThought ships
WITHOUT target safeguards by user directive (v0.5.0 test phase): anyone may
receive a planted thought - add a TargetForbiddenReason-style gate at the
call site once testing ends. "Never another empowered companion" is
enforced by the action text - Papyrus cannot read SkyrimNet NPC groups (no
group query exists on the SkyrimNetApi Papyrus bridge; the bridge itself is
linked for SendSubliminalThought's RegisterEvent call).}

; ---------------------------------------------------------------------------
; FORM RESOLUTION - no hardcoded form IDs, cache-first
; ---------------------------------------------------------------------------
; Project rule (PerfNormBeast): modded load orders shift vanilla IDs, so nothing
; here may pin a numeric form ID. Pattern: check cache -> on miss lookup -> store.
;   cache : StorageUtil global storage (ObjKey = none), per-save co-save,
;           key = CACHE_PREFIX + editorID
;           (PapyrusUtil - verified SkyrimNet GamePlugin requirement per its README;
;            declaration verified in the headers/ archive)
;   lookup: PO3_SKSEFunctions.GetFormFromEditorID(editorID) - editor-ID scan of the
;           live load order, resolving whichever plugin currently wins
;           (po3's Papyrus Extender - verified SkyrimNet GamePlugin requirement;
;            declaration verified: headers/PO3_SKSEFunctions.psc L189)

string Property CACHE_PREFIX = "PartyFavors_Form_" AutoReadOnly
float Property SWEEP_RADIUS = 3000.0 AutoReadOnly

; Cache-first form resolution by editor ID. Returns None only when the editor ID
; matches nothing in the current load order.
Form Function ResolveForm(string asEditorID)
    string cacheKey = CACHE_PREFIX + asEditorID
    Form cached = StorageUtil.GetFormValue(none, cacheKey, none)
    If cached != None
        Debug.Trace("PartyFavors_Followers.ResolveForm: cache hit for " + asEditorID)
        Return cached
    EndIf
    Debug.Trace("PartyFavors_Followers.ResolveForm: cache miss, live editor-ID lookup for " + asEditorID)
    Form found = PO3_SKSEFunctions.GetFormFromEditorID(asEditorID)
    If found != None
        Debug.Trace("PartyFavors_Followers.ResolveForm: resolved " + asEditorID + " and cached it for this save")
        StorageUtil.SetFormValue(none, cacheKey, found)
    Else
        Debug.Trace("PartyFavors_Followers.ResolveForm: NOTHING in the load order matches editor ID " + asEditorID)
    EndIf
    Return found
EndFunction

; Drop one cached form so the next lookup re-resolves. Call after load-order changes.
; MCP-callable for maintenance: quest PartyFavors_QST, script PartyFavors_Followers,
; function InvalidateForm, arguments ["EncHare"].
bool Function InvalidateForm(string asEditorID)
    Return StorageUtil.UnsetFormValue(none, CACHE_PREFIX + asEditorID)
EndFunction

; ---------------------------------------------------------------------------
; TARGET GUARD - the powers never touch the player or the player's crew
; ---------------------------------------------------------------------------
; Returns "" = allowed, otherwise a fixed reason string (papyrus-log friendly,
; no actor names). Hard script-side refusals: the player, and player teammates.
; The caster refuses too UNLESS abAllowCasterSelf is set - SetNPCScale passes
; true so the caster may reshape their own body (the self case returns allowed
; BEFORE the teammate check: the caster is normally a teammate, and without the
; early return the teammate refusal would eat every self-scale). The sweep
; keeps the default (false) and skips the caster as before. Enemies and combat
; targets are allowed on purpose. The sweep uses this per candidate and skips
; instead of refusing. The whitelist rule "never another empowered companion"
; stays with the action text - SkyrimNet NPC groups are not readable from
; Papyrus.
string Function TargetForbiddenReason(Actor akCaster, Actor akTarget, bool abAllowCasterSelf = false)
    If akCaster == None || akTarget == None
        Return "actor missing"
    EndIf
    If akTarget == Game.GetPlayer()
        Return "target is the player"
    EndIf
    If akTarget == akCaster
        If abAllowCasterSelf
            Return ""
        EndIf
        Return "target is the caster"
    EndIf
    If akTarget.IsPlayerTeammate()
        Return "target is a player teammate"
    EndIf
    Return ""
EndFunction

; ---------------------------------------------------------------------------
; SHARED APPLY - one size policy for every resize the pack performs
; ---------------------------------------------------------------------------
; Pre-clamps the caller-facing input to 0..4.0 first (negatives historically made
; the console scale misbehave, so nothing below 0 survives), then remaps the
; band 0..1 proportionally onto 0.4..1.0 real scale with damage riding the same
; straight line (0 -> 0.4 / 0.05x, 1 -> 1.0 / 1.0x). Input >= 1 is literal: the
; size is the size and the damage multiplier equals it. Damage lands on actor
; value AttackDamageMult, set fresh every call, never cached.
; Sets scale + damage on one actor. Returns true when applied - the callers own
; the traces around it, and both shipped resize actions share this code path.
bool Function ApplyScaleToActor(Actor akTarget, float afScale)
    If akTarget == None
        Return false
    EndIf
    float input = afScale
    If input < 0.0
        input = 0.0
        Debug.Trace("PartyFavors_Followers.ApplyScaleToActor: input clamped up to the 0 bottom")
    EndIf
    If input > 4.0
        input = 4.0
        Debug.Trace("PartyFavors_Followers.ApplyScaleToActor: input clamped down to the 4.0 top")
    EndIf
    float finalScale = input
    float damageMult = input
    If input < 1.0
        finalScale = 0.4 + input * 0.6
        damageMult = 0.05 + input * 0.95
    EndIf
    akTarget.SetScale(finalScale)
    akTarget.SetActorValue("AttackDamageMult", damageMult)
    Return true
EndFunction

; ---------------------------------------------------------------------------
; NAME FILTER - literal, case-insensitive contains on the base name
; ---------------------------------------------------------------------------
; The sweep's nameFilter is literal text: a dynamic param whose Papyrus type is
; a string is passed through word-for-word by the engine (the GiveItem 'item'
; precedent) and is never resolved into a person. Matching is a contains check
; on the actor's BASE name via GetLeveledActorBase().GetName() - an SKSE-era
; native declared by the kit's Form.psc shadow (ActorBase extends Form, so the
; call resolves on Form - the headers archive itself models it that way, and
; SKSE ships the native at runtime); display-name getters outside this kit stay
; banned by the kit rule. Case
; insensitivity is done here, ASCII-folded through StringUtil, so the behavior
; does not depend on how the runtime StringUtil.Find treats letter case
; (non-ASCII letters pass through unchanged - rare in Skyrim names, harmless).
string Function FoldAscii(string asText)
    string out = ""
    int n = StringUtil.GetLength(asText)
    int i = 0
    While i < n
        int o = StringUtil.AsOrd(StringUtil.GetNthChar(asText, i))
        If o >= 65 && o <= 90
            o += 32
        EndIf
        out += StringUtil.AsChar(o)
        i += 1
    EndWhile
    Return out
EndFunction

; Returns true when the name contains the filter fragment (case-insensitive).
; An empty or whitespace-free filter matches everyone.
bool Function NameMatchesFilter(string asName, string asFilter)
    string filter = FoldAscii(asFilter)
    If filter == ""
        Return true
    EndIf
    Return StringUtil.Find(FoldAscii(asName), filter) >= 0
EndFunction

; ---------------------------------------------------------------------------
; ACTION 1 - SpawnRabbit
; ---------------------------------------------------------------------------
; Spawns one live rabbit at the follower's position. Called by action SpawnRabbit (YAML).
; akActor = speaker (the follower).
; Every step traces to papyrus.0.log (Logs\Script, search "PartyFavors") so a run that did
; nothing visible can be told apart from one that never ran. Traces use fixed strings only:
; they compile against the vanilla source + kit stubs without extra headers; the follower's
; name comes from the action's eventString in dialogue history, not from the script.
Function SpawnRabbit_Execute(Actor akActor)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SpawnRabbit_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SpawnRabbit_Execute: called")

    ; "EncHare" is the vanilla rabbit base editor ID - "Rabbit" is only the
    ; display name and never matches an editor-ID lookup.
    Form rabbitBase = ResolveForm("EncHare")
    If rabbitBase == None
        Debug.Trace("PartyFavors_Followers.SpawnRabbit_Execute: editor-ID lookup found no 'EncHare' base in current load order")
        Debug.Notification("PartyFavors: rabbit base missing - see papyrus log")
        Return
    EndIf

    ; PlaceAtMe drops the new instance at akActor's position.
    ; abForcePersist = false on purpose: the rabbit unloads with its cell instead of lingering in the save.
    ObjectReference rabbit = akActor.PlaceAtMe(rabbitBase, 1, false, false)
    If rabbit == None
        Debug.Trace("PartyFavors_Followers.SpawnRabbit_Execute: PlaceAtMe returned None")
        Debug.Notification("PartyFavors: PlaceAtMe failed - see papyrus log")
        Return
    EndIf

    Debug.Trace("PartyFavors_Followers.SpawnRabbit_Execute: OK - rabbit placed")
    Debug.Notification("PartyFavors: rabbit spawned")
EndFunction

; ---------------------------------------------------------------------------
; ACTION 2 - SetNPCScale
; ---------------------------------------------------------------------------
; Rescales one NPC and leans their damage output to the new size. Called by
; action SetNPCScale (YAML). The size policy lives in ApplyScaleToActor above
; so the group sweep shares it.
; akActor  = speaker (the empowered NPC doing it)
; akTarget = the NPC being resized - the engine binds the announced name to one
;            actor (the same SeverActions GiveItem/TeachSpellTo pattern); one
;            resize per firing, one target. Same-named critters cannot be told
;            apart by name alone - see BUILD.md for the rename workaround.
Function SetNPCScale_Execute(Actor akActor, Actor akTarget, float afScale)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SetNPCScale_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SetNPCScale_Execute: called")
    If akTarget == None
        Debug.Trace("PartyFavors_Followers.SetNPCScale_Execute: aborted - akTarget is None")
        Debug.Notification("PartyFavors: no target - see papyrus log")
        Return
    EndIf
    string forbidden = TargetForbiddenReason(akActor, akTarget, true)
    If forbidden != ""
        Debug.Trace("PartyFavors_Followers.SetNPCScale_Execute: refused - " + forbidden)
        Debug.Notification("PartyFavors: target not allowed - see papyrus log")
        Return
    EndIf

    bool applied = ApplyScaleToActor(akTarget, afScale)
    If applied
        Debug.Trace("PartyFavors_Followers.SetNPCScale_Execute: OK - scale and damage multiplier set")
        Debug.Notification("PartyFavors: scale and damage set")
    EndIf
EndFunction

; ---------------------------------------------------------------------------
; ACTION 3 - SetNearbyNPCScale (group sweep, optional name filter)
; ---------------------------------------------------------------------------
; Resizes living NPCs around the caster in one call. Called by action
; SetNearbyNPCScale (YAML). The engine binds announced names to ONE actor, so a
; group can never be a parameter - the sweep is script-side:
; Cell.GetNumRefs(43) / GetNthRef(i, 43) as Actor (43 = NPC base form type).
; SKSE-era natives the vanilla CK sources do not declare, so the kit ships
; compile shadows for them (Compile\Stubs\Cell.psc and Compile\Stubs\Form.psc);
; SeverActions calls the same functions live in shipped scripts - runtime proof,
; though its own compiles ride its extended headers, not this kit's import set.
; Within SWEEP_RADIUS of the
; caster, through the shared ApplyScaleToActor. The optional name filter is
; literal text passed through by the engine (dynamic param -> string type, the
; GiveItem 'item' precedent) - never entity-bound to a person. Matching is a
; case-insensitive contains check on the base name (see FoldAscii above).
; Empty filter = everyone. Skipped: the caster, the player, player teammates,
; dead/disabled, out of range, name mismatch - each skip traces its reason;
; the run ends with a counted/scaled summary. Empowered companions nearby
; cannot be excluded - no group query.
; akActor = speaker; afScale = one size for all; asNameFilter = optional fragment.
Function SetNearbyNPCScale_Execute(Actor akActor, float afScale, string asNameFilter = "")
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: called")

    Cell here = akActor.GetParentCell()
    If here == None
        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: aborted - no parent cell")
        Debug.Notification("PartyFavors: sweep failed - see papyrus log")
        Return
    EndIf

    int sweepCount = 0
    int scaledCount = 0
    int refCount = here.GetNumRefs(43)
    int i = 0
    While i < refCount
        Actor candidate = here.GetNthRef(i, 43) as Actor
        i += 1
        If candidate != None
            sweepCount += 1
            If !candidate.IsDead() && !candidate.IsDisabled() && candidate.GetDistance(akActor) <= SWEEP_RADIUS
                string skipReason = TargetForbiddenReason(akActor, candidate)
                If skipReason != ""
                    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: skipped - " + skipReason)
                Else
                    ActorBase candBase = candidate.GetLeveledActorBase()
                    string candidateName = ""
                    If candBase != None
                        candidateName = candBase.GetName()
                    EndIf
                    If NameMatchesFilter(candidateName, asNameFilter)
                        If ApplyScaleToActor(candidate, afScale)
                            scaledCount += 1
                        EndIf
                    Else
                        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: skipped by name filter - " + candidateName)
                    EndIf
                EndIf
            EndIf
        EndIf
    EndWhile

    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScale_Execute: sweep done - counted " + (sweepCount as string) + ", scaled " + (scaledCount as string))
    Debug.Notification("PartyFavors: sweep resized " + (scaledCount as string))
EndFunction

; ---------------------------------------------------------------------------
; JSON HELP - the subliminal thought rides SkyrimNet's npc_thoughts payload
; ---------------------------------------------------------------------------
; Build the JSON string value safely with the same StringUtil surface FoldAscii
; already proves (GetLength / GetNthChar / AsOrd / AsChar). No Papyrus escape
; literals anywhere, so this compiles on the same vanilla-source + stub surface
; as the rest of the kit. Only " (34) and backslash (92) change; every other
; character passes through byte for byte - the thought text is the caller's
; plain words, not data of ours.
string Function JsonEscape(string asText)
    string out = ""
    int n = StringUtil.GetLength(asText)
    int i = 0
    While i < n
        string c = StringUtil.GetNthChar(asText, i)
        int o = StringUtil.AsOrd(c)
        If o == 92
            out += StringUtil.AsChar(92) + StringUtil.AsChar(92)
        ElseIf o == 34
            out += StringUtil.AsChar(92) + StringUtil.AsChar(34)
        Else
            out += c
        EndIf
        i += 1
    EndWhile
    Return out
EndFunction

; ---------------------------------------------------------------------------
; ACTION 4 - SendSubliminalThought
; ---------------------------------------------------------------------------
; Plants a thought in another mind through SkyrimNet's own internal-thought
; event so the target will believe the thought is theirs. Called by action
; SendSubliminalThought (YAML).
; akActor   = speaker (the empowered NPC planting it). Deliberately absent
;             from the event below: originator AND target are both akTarget,
;             so the sender's name never enters the event - the target reads
;             it as their own silent thinking (SkyrimNet renders npc_thoughts
;             from the thinker as their private thought in their own prompts).
; akTarget  = whose mind receives it. NO target safeguards in this first
;             version, on purpose (user directive, test phase): the player,
;             the caster, followers, anyone. Add a TargetForbiddenReason-style
;             gate here when testing ends.
; asThought = the plain text to plant. The contract from the action text is
;             plain first-person words - no json, nothing fancy; the JSON
;             wrapping below is transport only. The payload is the built-in
;             npc_thoughts schema's data object: its REQUIRED npc_name field
;             (the thinker's name - the engine refuses registration without
;             it, logged live 2026-12-22 as "Missing required field
;             'npc_name'", EventSchemaRegistry::ValidateEventData) plus the
;             text in its "thoughts" field (the shipped event_history.prompt
;             renders npc_thoughts through {{ thoughts }}). GenerateNPCThought
;             was rejected: it sends the text to the LLM as a promptHint and
;             stores a rewritten thought, not our exact words.
Function SendSubliminalThought_Execute(Actor akActor, Actor akTarget, string asThought)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: called")

    If akTarget == None
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: aborted - akTarget is None")
        Debug.Notification("PartyFavors: no target - see papyrus log")
        Return
    EndIf
    If asThought == ""
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: aborted - empty thought")
        Debug.Notification("PartyFavors: empty thought - see papyrus log")
        Return
    EndIf

    ; npc_name is a REQUIRED field of the built-in npc_thoughts schema - the
    ; engine refuses registration without it (caught live 2026-12-22:
    ; "Missing required field 'npc_name'", EventSchemaRegistry::ValidateEventData).
    ; The name rides the same proven surface as the sweep's name filter:
    ; GetLeveledActorBase().GetName(). An empty base name aborts - a blank
    ; npc_name would only trade validation errors for corrupt history.
    ActorBase targetBase = akTarget.GetLeveledActorBase()
    string thinkerName = ""
    If targetBase != None
        thinkerName = targetBase.GetName()
    EndIf
    If thinkerName == ""
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: aborted - target has no base name to fill the required npc_name field")
        Debug.Notification("PartyFavors: target name missing - see papyrus log")
        Return
    EndIf

    ; {"npc_name": "<name>", "thoughts": "<escaped thought>"} - quotes built
    ; with AsChar(34) so no escape literals are needed in Papyrus source.
    string q = StringUtil.AsChar(34)
    string payload = "{" + q + "npc_name" + q + ": " + q + JsonEscape(thinkerName) + q + ", " + q + "thoughts" + q + ": " + q + JsonEscape(asThought) + q + "}"
    int result = SkyrimNetApi.RegisterEvent("npc_thoughts", payload, akTarget, akTarget)
    If result == 0
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: OK - npc_thoughts registered, target is originator and receiver, planted thought: " + asThought)
        Debug.Notification("PartyFavors: thought planted")
    Else
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: RegisterEvent failed with code " + (result as string) + " - see SkyrimNet.log")
        Debug.Notification("PartyFavors: planting failed - see papyrus log")
    EndIf
EndFunction

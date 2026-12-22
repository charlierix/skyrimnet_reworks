Scriptname PartyFavors_Followers extends Quest
{Extra Follower Commands (PerfNormBeast) - quest script backing the SkyrimNet YAML actions.
Route 2, Papyrus only: no DLL of our own, no other-mod coupling.
Attach to quest PartyFavors_QST; build steps in BUILD.md, compile kit in compile/.

Actions shipped:
  SpawnRabbit_Execute(Actor akActor)               - action SpawnRabbit
  SetNPCScale_Execute(Actor, Actor, float)         - action SetNPCScale
  SetNearbyNPCScale_Execute(Actor, float, string)  - action SetNearbyNPCScale (group sweep, optional name filter)
SetNPCScale's target guard (TargetForbiddenReason) hard-refuses the player,
the caster and player teammates. Combat targets are allowed on purpose -
shrinking what you fight is a desired use. The sweep runs the same guard per
actor and additionally skips dead, disabled, out-of-range and (when a filter
is given) name-mismatched actors. "Never another empowered companion" is
enforced by the action text - Papyrus cannot read SkyrimNet NPC groups (no
group query exists on the SkyrimNetApi Papyrus bridge).}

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
; no actor names). Hard script-side refusals: the player, the caster, and player
; teammates. Enemies and combat targets are allowed on purpose. The sweep uses
; this per candidate and skips instead of refusing. The whitelist rule "never
; another empowered companion" stays with the action text - SkyrimNet NPC
; groups are not readable from Papyrus.
string Function TargetForbiddenReason(Actor akCaster, Actor akTarget)
    If akCaster == None || akTarget == None
        Return "actor missing"
    EndIf
    If akTarget == Game.GetPlayer()
        Return "target is the player"
    EndIf
    If akTarget == akCaster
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
; on the actor's BASE name via GetLeveledActorBase().GetName() - the vanilla
; surface; display-name getters outside this kit stay banned by the kit rule. Case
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
    string forbidden = TargetForbiddenReason(akActor, akTarget)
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
; Cell.GetNumRefs(43) / GetNthRef(i, 43) as Actor (43 = NPC base form type, the
; scan pattern shipped Papyrus already proves), within SWEEP_RADIUS of the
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

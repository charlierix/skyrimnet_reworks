Scriptname PartyFavors_Followers extends Quest
{Extra Follower Commands (PerfNormBeast) - quest script backing the SkyrimNet YAML actions.
Route 2, Papyrus only: no DLL of our own, no other-mod coupling.
Attach to quest PartyFavors_QST; build steps in BUILD.md, compile kit in compile/.

Actions shipped:
  SpawnRabbit_Execute(Actor akActor)               - action SpawnRabbit
  SpawnCreature_Execute(Actor, string)             - action SpawnCreature (word -> base ladder)  SpawnPerson_Execute(Actor, string)               - action SpawnPerson (second copy of a person, same ladder)

  SetNPCScale_Execute(Actor, Actor, float)         - action SetNPCScale
  SetNearbyNPCScales_Execute(Actor, float, string) - action SetNearbyNPCScales (group sweep, optional name filter)
  FreezeNPC_Execute(Actor, Actor)                  - action FreezeNPC (crawl pace + out of every fight)
  ResumeNPC_Execute(Actor, Actor)                  - action ResumeNPC (own pace back; hostility untouched)
  FreezeNearbyNPCs_Execute(Actor, string) - action FreezeNearbyNPCs (group sweep, optional name filter)
  ResumeNearbyNPCs_Execute(Actor, string) - action ResumeNearbyNPCs (group sweep, optional name filter)
  SendSubliminalThought_Execute(Actor, Actor, string) - action SendSubliminalThought
SetNPCScale's target guard (TargetForbiddenReason) hard-refuses the player,
player teammates, and the caster - with one exception: SetNPCScale passes
abAllowCasterSelf=true so the caster may reshape their own body; the sweep
keeps the default and skips the caster as before. Combat targets are allowed
on purpose - shrinking what you fight is a desired use. The sweep runs the
same guard per actor and additionally skips dead, disabled, out-of-range and
(when a filter is given) name-mismatched actors. SendSubliminalThought carries the standard target guard since 0.9.0
(user directive, guards phase): TargetForbiddenReason refuses the player,
the caster and player teammates - no planting in yourself, in fellow
followers or in the player; strangers stay allowed. The teammate refusal
keeps the crew safe; "never another empowered companion" stays in the
action text for an empowered NPC outside the party - Papyrus cannot read
SkyrimNet NPC groups (no group query exists on the SkyrimNetApi Papyrus
bridge; the bridge itself is linked for SendSubliminalThought's
RegisterEvent call).}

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
; generic spawner word cache: SPAWN_PREFIX + folded word -> resolved base
string Property SPAWN_PREFIX = "PartyFavors_Spawn_" AutoReadOnly
; remembered ladder miss: SPAWN_MISS_PREFIX + folded word -> 1 once the
; whole ladder missed a word; cleared by InvalidateSpawnWord (see below)
string Property SPAWN_MISS_PREFIX = "PartyFavors_SpawnMiss_" AutoReadOnly

; The frozen crawl for the freeze powers: FROZEN_SPEED_FRACTION of the
; actor's OWN base SpeedMult is what a freeze writes. SpeedMult is stored
; by the engine as percent of normal pace (100 = normal), so a typical
; actor freezes to 5; resume writes the base back, never a hardcoded 100
; (see ApplySpeedToActor).
float Property FROZEN_SPEED_FRACTION = 0.05 AutoReadOnly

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

; Drop the generic spawner memory for one name: the resolved base of the
; word cache AND the remembered ladder miss. Call after load-order changes
; so the next SpawnCreature word re-walks the ladder on the fresh order.
; The word is folded here too, so Horker and horker clear the same keys.
; MCP-callable for maintenance: quest PartyFavors_QST, script
; PartyFavors_Followers, function InvalidateSpawnWord, arguments ["horker"].
bool Function InvalidateSpawnWord(string asWord)
    string foldedWord = FoldAscii(asWord)
    bool formCleared = StorageUtil.UnsetFormValue(none, SPAWN_PREFIX + foldedWord)
    bool missCleared = StorageUtil.UnsetIntValue(none, SPAWN_MISS_PREFIX + foldedWord)
    Return formCleared || missCleared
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
; SHARED APPLY (SPEED) - one pace policy for every freeze/resume the pack performs
; ---------------------------------------------------------------------------
; SpeedMult is stored by the engine as percent of the actor's own pace
; (100 = normal), so the caller-facing fraction of normal lands as
; base * fraction: the 0.05 freeze writes 5 on a typical actor, resume
; writes the actor's own base back (GetBaseActorValue, never a hardcoded
; 100 - a creature whose base differs resumes at its own pace). No state is
; stored anywhere: freezing twice writes the same crawl again, resuming an
; unfrozen actor writes their own base back - both harmless, nothing to undo.
; abEndCombat: freeze passes true - the frozen body drops out of every fight
; it was in (StopCombat + StopCombatAlarm on that one body), so combat no
; longer holds it as a hostile; resume always passes false - hostility is
; NEVER touched, staying calm or going hostile again is the target's own
; choice. A zero-or-less base SpeedMult is refused with a trace: fraction
; math would permanently pin such an actor at 0.
; Sets the pace (and, on freeze, ends that body's combat). Returns true when
; applied - the callers own the traces around it; both speed powers, single
; and sweep, share this code path.
bool Function ApplySpeedToActor(Actor akTarget, float afFraction, bool abEndCombat)
    If akTarget == None
        Return false
    EndIf
    float base = akTarget.GetBaseActorValue("SpeedMult")
    If base <= 0.0
        Debug.Trace("PartyFavors_Followers.ApplySpeedToActor: refused - base SpeedMult is not above zero")
        Return false
    EndIf
    akTarget.SetActorValue("SpeedMult", base * afFraction)
    If abEndCombat
        akTarget.StopCombat()
        akTarget.StopCombatAlarm()
        Debug.Trace("PartyFavors_Followers.ApplySpeedToActor: crawl set and the body dropped out of every fight it was in")
    Else
        Debug.Trace("PartyFavors_Followers.ApplySpeedToActor: own normal pace restored, hostility untouched")
    EndIf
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
; ACTION 3 - SetNearbyNPCScales (group sweep, optional name filter)
; ---------------------------------------------------------------------------
; Resizes living NPCs around the caster in one call. Called by action
; SetNearbyNPCScales (YAML). The engine binds announced names to ONE actor, so a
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
Function SetNearbyNPCScales_Execute(Actor akActor, float afScale, string asNameFilter = "")
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: called")

    Cell here = akActor.GetParentCell()
    If here == None
        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: aborted - no parent cell")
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
                    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: skipped - " + skipReason)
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
                        Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: skipped by name filter - " + candidateName)
                    EndIf
                EndIf
            EndIf
        EndIf
    EndWhile

    Debug.Trace("PartyFavors_Followers.SetNearbyNPCScales_Execute: sweep done - counted " + (sweepCount as string) + ", scaled " + (scaledCount as string))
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
; akTarget  = whose mind receives it. The standard TargetForbiddenReason
;             guard applies (user directive, guards phase): the player, the
;             caster and player teammates are refused - no planting in
;             yourself, in fellow followers or in the player; strangers
;             stay allowed.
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
    string forbidden = TargetForbiddenReason(akActor, akTarget)
    If forbidden != ""
        Debug.Trace("PartyFavors_Followers.SendSubliminalThought_Execute: refused - " + forbidden)
        Debug.Notification("PartyFavors: target not allowed - see papyrus log")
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

; ---------------------------------------------------------------------------
; ACTION 5 - SpawnCreature (the generic sibling of SpawnRabbit)
; ---------------------------------------------------------------------------
; Conjure one ordinary living thing beside the follower by a plain word.
; Called by action SpawnCreature (YAML). SpawnRabbit stays untouched.
; akActor = speaker (the follower doing the conjuring).
; asName  = one plain word, e.g. "horker"; an exact editor ID ("EncHorker")
;           is accepted and wins on the first rung of the ladder below.
; Papyrus has no form-ID database and the pack rule forbids hardcoding any,
; so the word walks a ladder rung by rung. Every hit is cached per save
; under SPAWN_PREFIX + folded word, so the expensive rungs truly run once:
;   1. word cache - this save already resolved the folded word: done.
;   2. editor-ID ladder through ResolveForm (nothing hardcoded; every
;      candidate resolves cache-first): the word verbatim first, so an
;      exact editor ID from dialogue wins immediately and is honored
;      as-is, above the safeguard; then "Enc" + Capitalized word (the
;      vanilla creature naming pattern - the same pattern the rabbit
;      action hardcodes to EncHare), returned ONLY when its origin
;      plugin is vanilla Skyrim.esm - a mod record at that name never
;      shortcuts past the scan rung.
;   3. ONE load-order scan - PO3 GetAllForms over base types 43 (NPC_, the
;      actor base type every Skyrim-era plugin gives actors) and 61
;      (CREA, legacy creature bases) - case-folded tiered match on each
;      editor ID: starts with "enc"+word, then starts with word, then
;      ends with word, then contains word. NO early exit: within ONE
;      tier, records whose origin is vanilla Skyrim.esm (PO3
;      GetFormModName) beat mod records - tier stays primary, origin
;      only breaks ties.
;   4. loaded-cell fallback - the sweep pattern (Cell.GetNumRefs(43) /
;      GetNthRef as Actor) within SWEEP_RADIUS, matching base names
;      (GetLeveledActorBase().GetName() folded): starts-with beats
;      contains; the player and player teammates are skipped, so no word
;      can conjure a clone of a person. Catches what no editor ID spells.
; A full miss is remembered per word (SPAWN_MISS_PREFIX flag) so unknown
; words fail fast on later summons instead of rescanning the whole order;
; the cell rung still runs every call, and InvalidateSpawnWord clears both
; remembered keys after load-order changes.
; Every rung traces to papyrus.0.log (search "PartyFavors"); the no-match
; notification names the word, so the player sees what was looked for.
Function SpawnCreature_Execute(Actor akActor, string asName)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: aborted - akActor is None")
        Return
    EndIf
    If asName == ""
        Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: aborted - empty creature name")
        Debug.Notification("PartyFavors: no creature named - see papyrus log")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: called for " + asName)

    Form creatureBase = ResolveCreatureBase(akActor, asName)
    If creatureBase == None
        Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: no match on the ladder for " + asName)
        Debug.Notification("PartyFavors: no match for " + asName + " - see papyrus log")
        Return
    EndIf

    ; PlaceAtMe drops the new instance at the akActor position; abForcePersist
    ; = false exactly like SpawnRabbit - the critter unloads with its cell.
    ObjectReference spawnedRef = akActor.PlaceAtMe(creatureBase, 1, false, false)
    If spawnedRef == None
        Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: PlaceAtMe returned None")
        Debug.Notification("PartyFavors: PlaceAtMe failed - see papyrus log")
        Return
    EndIf

    Debug.Trace("PartyFavors_Followers.SpawnCreature_Execute: OK - creature placed for " + asName)
    Debug.Notification("PartyFavors: " + asName + " spawned")
EndFunction

; The word -> base ladder (rungs in call order; helpers follow).
Form Function ResolveCreatureBase(Actor akActor, string asName)
    ; light space trim, then one fold - the cache key and every rung match
    ; on the same folded word, so Horker and horker share one cache slot.
    int n = StringUtil.GetLength(asName)
    int startI = 0
    While startI < n && StringUtil.AsOrd(StringUtil.GetNthChar(asName, startI)) == 32
        startI += 1
    EndWhile
    int endI = n
    While endI > startI && StringUtil.AsOrd(StringUtil.GetNthChar(asName, endI - 1)) == 32
        endI -= 1
    EndWhile
    string trimmed = ""
    int ti = startI
    While ti < endI
        trimmed += StringUtil.GetNthChar(asName, ti)
        ti += 1
    EndWhile
    string folded = FoldAscii(trimmed)
    If folded == ""
        Debug.Trace("PartyFavors_Followers.ResolveCreatureBase: word folds to nothing")
        Return None
    EndIf
    string cacheKey = SPAWN_PREFIX + folded

    Form cached = StorageUtil.GetFormValue(none, cacheKey, none)
    If cached != None
        Debug.Trace("PartyFavors_Followers.ResolveCreatureBase: cache hit for " + folded)
        Return cached
    EndIf

    ; Rung 2 - editor-ID candidates through the proven ResolveForm: verbatim
    ; first, then the Enc+Pascal guess behind its vanilla-origin gate.
    Form rung = ResolveCreatureEditorIdLadder(trimmed, folded)
    If rung != None
        StorageUtil.SetFormValue(none, cacheKey, rung)
        Return rung
    EndIf

    ; Rung 3 - the one-time load-order scan. A remembered miss skips it,
    ; unknown words fall straight through to the cell rung.
    int scanMissed = StorageUtil.GetIntValue(none, SPAWN_MISS_PREFIX + folded, 0)
    If scanMissed == 0
        rung = ResolveCreatureScan(folded)
        If rung != None
            StorageUtil.SetFormValue(none, cacheKey, rung)
            Return rung
        EndIf
    Else
        Debug.Trace("PartyFavors_Followers.ResolveCreatureBase: remembered miss - scan skipped for " + folded)
    EndIf

    ; Rung 4 - whatever the loaded cell can offer by name.
    rung = ResolveCreatureCellBase(akActor, folded)
    If rung != None
        StorageUtil.SetFormValue(none, cacheKey, rung)
        Return rung
    EndIf

    ; The whole ladder missed once - remember it so later summons with the
    ; same word skip the scan. The cell rung keeps running every call and
    ; InvalidateSpawnWord clears both remembered keys.
    StorageUtil.SetIntValue(none, SPAWN_MISS_PREFIX + folded, 1)
    Debug.Trace("PartyFavors_Followers.ResolveCreatureBase: NOTHING on the ladder matches " + folded)
    Return None
EndFunction

; Rung 2. Verbatim editor ID first - an explicit request from dialogue wins
; immediately and is honored as-is, above every safeguard. Then the vanilla
; naming-pattern guess (horker -> EncHorker via FoldAsciiPascal): accepted
; ONLY when its origin plugin is vanilla Skyrim.esm (PO3 GetFormModName,
; folded compare) - the package safeguard the user asked for. A mod-owned
; record at that name never shortcuts past the scan, where the same tie
; rule runs against every candidate in the load order.
Form Function ResolveCreatureEditorIdLadder(string asOriginal, string asFoldedWord)
    Form exact = ResolveForm(asOriginal)
    If exact != None
        Debug.Trace("PartyFavors_Followers.ResolveCreatureEditorIdLadder: verbatim editor ID hit " + asOriginal)
        Return exact
    EndIf
    string guess = "Enc" + FoldAsciiPascal(asFoldedWord)
    Form guessed = ResolveForm(guess)
    If guessed != None
        If FoldAscii(PO3_SKSEFunctions.GetFormModName(guessed, false)) == FoldAscii("Skyrim.esm")
            Debug.Trace("PartyFavors_Followers.ResolveCreatureEditorIdLadder: vanilla Skyrim.esm guess hit on editor ID " + guess)
            Return guessed
        EndIf
        Debug.Trace("PartyFavors_Followers.ResolveCreatureEditorIdLadder: editor ID " + guess + " exists but its origin is not Skyrim.esm - left to the scan rung")
    EndIf
    Return None
EndFunction

; Rung 3. One pass over every actor base in the load order. The tiered
; folded match keeps the scan honest: Enc-prefixed creature names win
; before word prefixes, word prefixes before suffixes, suffixes before a
; loose contains - so "horker" picks the plain EncHorker family first.
; Rung 3. One pass over every actor base in the load order - NO early exit:
; the package safeguard compares ties within one tier, so every candidate
; must be seen. The tie-break: records whose ORIGIN plugin is vanilla
; Skyrim.esm (PO3 GetFormModName, folded compare) beat mod records at the
; same tier. Tier stays primary - an Enc-prefixed mod record still outranks
; a looser vanilla contains-match; origin only breaks ties. This is what
; lands plain words like "horker" on Skyrim.esm EncHorker even when another
; mod ships its own Enc-prefixed variant.
Form Function ResolveCreatureScan(string asFoldedWord)
    string encWord = "enc" + asFoldedWord
    int[] baseTypes = new int[2]
    baseTypes[0] = 43   ; NPC_ - every actor base in Skyrim-era plugins
    baseTypes[1] = 61   ; CREA - legacy creature bases
    Form best = None
    int bestTier = 5
    bool bestVanilla = false
    int typeIndex = 0
    While typeIndex < 2
        Form[] forms = PO3_SKSEFunctions.GetAllForms(baseTypes[typeIndex])
        typeIndex += 1
        int count = forms.Length
        int i = 0
        While i < count
            Form candidate = forms[i]
            i += 1
            If candidate != None
                string eid = PO3_SKSEFunctions.GetFormEditorID(candidate)
                If eid != ""
                    int tier = CreatureMatchTier(eid, encWord, asFoldedWord)
                    If tier > 0
                        bool candidateVanilla = FoldAscii(PO3_SKSEFunctions.GetFormModName(candidate, false)) == FoldAscii("Skyrim.esm")
                        If best == None || tier < bestTier
                            bestTier = tier
                            best = candidate
                            bestVanilla = candidateVanilla
                            Debug.Trace("PartyFavors_Followers.ResolveCreatureScan: tier " + (tier as string) + " match on editor ID " + eid)
                        ElseIf tier == bestTier && candidateVanilla && !bestVanilla
                            best = candidate
                            bestVanilla = true
                            Debug.Trace("PartyFavors_Followers.ResolveCreatureScan: Skyrim.esm preferred over a mod record at tier " + (tier as string) + ", editor ID " + eid)
                        EndIf
                    EndIf
                EndIf
            EndIf
        EndWhile
    EndWhile
    If best != None
        Debug.Trace("PartyFavors_Followers.ResolveCreatureScan: scan winner at tier " + (bestTier as string))
    EndIf
    Return best
EndFunction

; The tier of one folded haystack against the folded word: 0 = no match,
; 1 = "enc"+word prefix, 2 = word prefix, 3 = word suffix, 4 = contains.
; Shared by rungs 3 and 4 so editor IDs and base names match by one rule.
int Function CreatureMatchTier(string asHaystack, string asEncWord, string asWord)
    string folded = FoldAscii(asHaystack)
    If folded == ""
        Return 0
    EndIf
    If asEncWord != "" && StringUtil.Find(folded, asEncWord) == 0
        Return 1
    EndIf
    If StringUtil.Find(folded, asWord) == 0
        Return 2
    EndIf
    int at = StringUtil.Find(folded, asWord)
    If at < 0
        Return 0
    EndIf
    If at + StringUtil.GetLength(asWord) == StringUtil.GetLength(folded)
        Return 3
    EndIf
    Return 4
EndFunction

; Rung 4. The loaded cell decides - the sweep scan, matching base names
; instead of filtering by one. Skips: the player, player teammates, dead
; and disabled actors, anything beyond SWEEP_RADIUS. Starts-with beats
; contains; names carry no enc prefix, so tier 1 cannot happen here.
; No package safeguard on this rung - the loaded cell is what the game
; itself chose to load, so first best-match wins and ties are not broken.
Form Function ResolveCreatureCellBase(Actor akActor, string asWord)
    Cell here = akActor.GetParentCell()
    If here == None
        Debug.Trace("PartyFavors_Followers.ResolveCreatureCellBase: no parent cell")
        Return None
    EndIf
    Form best = None
    int bestTier = 5
    int refCount = here.GetNumRefs(43)
    int i = 0
    While i < refCount && bestTier > 1
        Actor candidate = here.GetNthRef(i, 43) as Actor
        i += 1
        If candidate != None && candidate != Game.GetPlayer() && !candidate.IsPlayerTeammate() && !candidate.IsDead() && !candidate.IsDisabled() && candidate.GetDistance(akActor) <= SWEEP_RADIUS
            ActorBase candBase = candidate.GetLeveledActorBase()
            If candBase != None
                string candName = candBase.GetName()
                If candName != ""
                    int tier = CreatureMatchTier(candName, "", asWord)
                    If tier > 0 && tier < bestTier
                        bestTier = tier
                        best = candBase
                        Debug.Trace("PartyFavors_Followers.ResolveCreatureCellBase: tier " + (tier as string) + " match on name " + candName)
                    EndIf
                EndIf
            EndIf
        EndIf
    EndWhile
    If best != None
        Debug.Trace("PartyFavors_Followers.ResolveCreatureCellBase: cell winner at tier " + (bestTier as string))
    EndIf
    Return best
EndFunction

; The Pascal candidate builder for rung 2: horker -> Horker, so
; "Enc" + "Horker" forms "EncHorker". Pure ASCII work on the FoldAscii
; surface: first ASCII letter up, the rest down.
string Function FoldAsciiPascal(string asText)
    string out = ""
    int n = StringUtil.GetLength(asText)
    int i = 0
    While i < n
        int o = StringUtil.AsOrd(StringUtil.GetNthChar(asText, i))
        If i == 0 && o >= 97 && o <= 122
            o -= 32
        ElseIf i > 0 && o >= 65 && o <= 90
            o += 32
        EndIf
        out += StringUtil.AsChar(o)
        i += 1
    EndWhile
    Return out
EndFunction

; ---------------------------------------------------------------------------
; ACTION 6 - FreezeNPC
; ---------------------------------------------------------------------------
; Slows one NPC to a near-stop crawl and takes their body out of every fight
; it was in. Called by action FreezeNPC (YAML). The pace policy lives in
; ApplySpeedToActor so the sweep shares it: the crawl is 0.05 of the target's
; OWN base SpeedMult (SpeedMult is stored as percent of normal pace, 100 =
; normal, so a typical actor is written a 5 - never a literal 0, no animation
; wedge), plus StopCombat + StopCombatAlarm on that one body so combat no
; longer holds it as a hostile. No restrained flag, no headtracking change,
; no state is kept: re-freezing writes the same crawl again, the sibling
; ResumeNPC needs no bookkeeping. A corpse accepts the write harmlessly -
; the sweeps are where the dead are skipped.
; akActor  = speaker (the empowered NPC doing the freezing)
; akTarget = the NPC being frozen - the engine binds the announced name to
;            one actor (the same SeverActions GiveItem pattern as
;            SetNPCScale); one freeze per firing, one target.
; Guard: the default TargetForbiddenReason, NO self exception - the caster
; may not freeze themselves (a self-frozen caster could never be freed,
; since ResumeNPC refuses the caster too).
Function FreezeNPC_Execute(Actor akActor, Actor akTarget)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.FreezeNPC_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.FreezeNPC_Execute: called")
    If akTarget == None
        Debug.Trace("PartyFavors_Followers.FreezeNPC_Execute: aborted - akTarget is None")
        Debug.Notification("PartyFavors: no target - see papyrus log")
        Return
    EndIf
    string forbidden = TargetForbiddenReason(akActor, akTarget)
    If forbidden != ""
        Debug.Trace("PartyFavors_Followers.FreezeNPC_Execute: refused - " + forbidden)
        Debug.Notification("PartyFavors: target not allowed - see papyrus log")
        Return
    EndIf

    bool applied = ApplySpeedToActor(akTarget, FROZEN_SPEED_FRACTION, true)
    If applied
        Debug.Trace("PartyFavors_Followers.FreezeNPC_Execute: OK - crawl pace set, body taken out of combat")
        Debug.Notification("PartyFavors: target frozen to a crawl")
    EndIf
EndFunction

; ---------------------------------------------------------------------------
; ACTION 7 - ResumeNPC
; ---------------------------------------------------------------------------
; Sets one NPC's pace back to their OWN normal speed. Called by action
; ResumeNPC (YAML). Through the shared ApplySpeedToActor with fraction 1.0:
; the actor's base SpeedMult is written back (GetBaseActorValue, never a
; hardcoded 100 - a creature whose base differs resumes at its own pace),
; and abEndCombat stays false: NO hostility writes, by user decision - the
; target's temper is their own, they may stay calm or go hostile again on
; their own. Resuming an actor that was never frozen is harmless: it writes
; their base pace back. Guard: the default TargetForbiddenReason, no self
; exception - symmetric with FreezeNPC (the caster was never freezable).
Function ResumeNPC_Execute(Actor akActor, Actor akTarget)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.ResumeNPC_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.ResumeNPC_Execute: called")
    If akTarget == None
        Debug.Trace("PartyFavors_Followers.ResumeNPC_Execute: aborted - akTarget is None")
        Debug.Notification("PartyFavors: no target - see papyrus log")
        Return
    EndIf
    string forbidden = TargetForbiddenReason(akActor, akTarget)
    If forbidden != ""
        Debug.Trace("PartyFavors_Followers.ResumeNPC_Execute: refused - " + forbidden)
        Debug.Notification("PartyFavors: target not allowed - see papyrus log")
        Return
    EndIf

    bool applied = ApplySpeedToActor(akTarget, 1.0, false)
    If applied
        Debug.Trace("PartyFavors_Followers.ResumeNPC_Execute: OK - own normal pace restored, hostility untouched")
        Debug.Notification("PartyFavors: target resumed to own pace")
    EndIf
EndFunction

; ---------------------------------------------------------------------------
; ACTION 8 - FreezeNearbyNPCs (group sweep, optional name filter)
; ---------------------------------------------------------------------------
; Freezes living NPCs around the caster in one call. Called by action
; FreezeNearbyNPCs (YAML). The same script-side sweep as SetNearbyNPCScales:
; Cell.GetNumRefs(43) / GetNthRef(i, 43) as Actor within SWEEP_RADIUS, every
; living in-range candidate through ApplySpeedToActor with the freeze
; fraction AND the drop-out-of-combat pair, so every swept body falls out of
; its fights. The optional nameFilter is literal pass-through text (the
; GiveItem 'item' precedent, never entity-bound to a person), matched as a
; case-insensitive contains on the base name (NameMatchesFilter); empty =
; everyone. Skipped per candidate: the caster, the player, player teammates,
; dead, disabled, out of range, name mismatch - each skip traces; the run
; ends with a counted/frozen summary. Empowered companions nearby cannot be
; excluded (no group query). No combat gate - freezing mid-fight is the use.
; akActor = speaker; asNameFilter = optional fragment.
Function FreezeNearbyNPCs_Execute(Actor akActor, string asNameFilter = "")
    If akActor == None
        Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: called")

    Cell here = akActor.GetParentCell()
    If here == None
        Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: aborted - no parent cell")
        Debug.Notification("PartyFavors: sweep failed - see papyrus log")
        Return
    EndIf

    int sweepCount = 0
    int frozenCount = 0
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
                    Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: skipped - " + skipReason)
                Else
                    ActorBase candBase = candidate.GetLeveledActorBase()
                    string candidateName = ""
                    If candBase != None
                        candidateName = candBase.GetName()
                    EndIf
                    If NameMatchesFilter(candidateName, asNameFilter)
                        If ApplySpeedToActor(candidate, FROZEN_SPEED_FRACTION, true)
                            frozenCount += 1
                        EndIf
                    Else
                        Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: skipped by name filter - " + candidateName)
                    EndIf
                EndIf
            EndIf
        EndIf
    EndWhile

    Debug.Trace("PartyFavors_Followers.FreezeNearbyNPCs_Execute: sweep done - counted " + (sweepCount as string) + ", frozen " + (frozenCount as string))
    Debug.Notification("PartyFavors: sweep froze " + (frozenCount as string))
EndFunction

; ---------------------------------------------------------------------------
; ACTION 9 - ResumeNearbyNPCs (group sweep, optional name filter)
; ---------------------------------------------------------------------------
; The sweep sibling of ResumeNPC: every living in-range candidate gets their
; OWN base SpeedMult written back (fraction 1.0, abEndCombat false). Called
; by action ResumeNearbyNPCs (YAML). The same scan, guard and filter as
; FreezeNearbyNPCs; NO hostility is touched for any candidate, by the same
; user decision the single resume carries. Harmless on bodies that were
; never frozen.
Function ResumeNearbyNPCs_Execute(Actor akActor, string asNameFilter = "")
    If akActor == None
        Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: aborted - akActor is None")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: called")

    Cell here = akActor.GetParentCell()
    If here == None
        Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: aborted - no parent cell")
        Debug.Notification("PartyFavors: sweep failed - see papyrus log")
        Return
    EndIf

    int sweepCount = 0
    int resumedCount = 0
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
                    Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: skipped - " + skipReason)
                Else
                    ActorBase candBase = candidate.GetLeveledActorBase()
                    string candidateName = ""
                    If candBase != None
                        candidateName = candBase.GetName()
                    EndIf
                    If NameMatchesFilter(candidateName, asNameFilter)
                        If ApplySpeedToActor(candidate, 1.0, false)
                            resumedCount += 1
                        EndIf
                    Else
                        Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: skipped by name filter - " + candidateName)
                    EndIf
                EndIf
            EndIf
        EndIf
    EndWhile

    Debug.Trace("PartyFavors_Followers.ResumeNearbyNPCs_Execute: sweep done - counted " + (sweepCount as string) + ", resumed " + (resumedCount as string))
    Debug.Notification("PartyFavors: sweep resumed " + (resumedCount as string))
EndFunction

; ---------------------------------------------------------------------------
; ACTION 10 - SpawnPerson (the person sibling of SpawnCreature)
; ---------------------------------------------------------------------------
; Conjure a second copy of a person beside the follower. Called by action
; SpawnPerson (YAML). The word walks the SAME four-rung ladder SpawnCreature
; proven (shared ResolveCreatureBase: per-save word cache -> editor-ID
; candidates -> one-time load-order scan over NPC_/CREA -> loaded-cell name
; fallback). No separate people logic to maintain - the scan rung already
; covers NPC_ bases - only the contract and ONE extra guard differ:
;   - a resolved base that IS the player's own base is refused (folded
;     editor-ID compare through the proven PO3 GetFormEditorID), so a
;     literal "player" word can never clone the player;
;   - the loaded-cell rung already skips the player and player teammates.
; Overlap is harmless: SpawnPerson fed a beast word simply spawns that beast -
; the teaching (SpawnCreature = beasts, SpawnPerson = people) is what routes
; the model, and live play 2026-12-23 proved the split works (the model chose
; None over violating SpawnCreature's beasts-only contract).
; akActor = speaker (the follower conjuring the copy)
; asName  = one plain word or a base name, e.g. "bandit".
; Same persistence rule as SpawnRabbit/SpawnCreature: abForcePersist = false;
; the copy is an ordinary stranger and unloads with its cell.
Function SpawnPerson_Execute(Actor akActor, string asName)
    If akActor == None
        Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: aborted - akActor is None")
        Return
    EndIf
    If asName == ""
        Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: aborted - empty person name")
        Debug.Notification("PartyFavors: no person named - see papyrus log")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: called for " + asName)
    Form personBase = ResolveCreatureBase(akActor, asName)
    If personBase == None
        Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: no match on the ladder for " + asName)
        Debug.Notification("PartyFavors: no match for " + asName + " - see papyrus log")
        Return
    EndIf
    If FoldAscii(PO3_SKSEFunctions.GetFormEditorID(personBase)) == "player"
        Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: refused - resolved base is the player base")
        Debug.Notification("PartyFavors: that one may not be copied - see papyrus log")
        Return
    EndIf
    ObjectReference copyRef = akActor.PlaceAtMe(personBase, 1, false, false)
    If copyRef == None
        Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: PlaceAtMe returned None")
        Debug.Notification("PartyFavors: PlaceAtMe failed - see papyrus log")
        Return
    EndIf
    Debug.Trace("PartyFavors_Followers.SpawnPerson_Execute: OK - copy placed for " + asName)
    Debug.Notification("PartyFavors: " + asName + " walks in")
EndFunction

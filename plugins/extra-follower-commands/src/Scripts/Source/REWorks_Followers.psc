Scriptname REWorks_Followers extends Quest
{Extra Follower Commands (PerfNormBeast) - quest script backing the SkyrimNet YAML actions.
Route 2, Papyrus only: no DLL of our own, no other-mod coupling.
Attach to quest REWorks_QST; build steps in src/BUILD.md, compile kit in src/compile/.}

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

string Property CACHE_PREFIX = "REWorks_Form_" AutoReadOnly

; Cache-first form resolution by editor ID. Returns None only when the editor ID
; matches nothing in the current load order.
Form Function ResolveForm(string asEditorID)
    string cacheKey = CACHE_PREFIX + asEditorID
    Form cached = StorageUtil.GetFormValue(none, cacheKey, none)
    If cached != None
        Return cached
    EndIf
    Form found = PO3_SKSEFunctions.GetFormFromEditorID(asEditorID)
    If found != None
        StorageUtil.SetFormValue(none, cacheKey, found)
    EndIf
    Return found
EndFunction

; Drop one cached form so the next lookup re-resolves. Call after load-order changes.
; MCP-callable for maintenance: quest REWorks_QST, script REWorks_Followers,
; function InvalidateForm, arguments ["Rabbit"].
bool Function InvalidateForm(string asEditorID)
    Return StorageUtil.UnsetFormValue(none, CACHE_PREFIX + asEditorID)
EndFunction

; Spawns one live rabbit at the follower's position. Called by action SpawnRabbit (YAML).
; akActor = speaker (the follower).
Function SpawnRabbit_Execute(Actor akActor)
    If akActor == None
        Return
    EndIf

    Form rabbitBase = ResolveForm("Rabbit")
    If rabbitBase == None
        Debug.Trace("REWorks_Followers.SpawnRabbit_Execute: editor-ID lookup found no 'Rabbit' base in current load order")
        Return
    EndIf

    ; PlaceAtMe drops the new instance at akActor's position.
    ; abForcePersist = false on purpose: the rabbit unloads with its cell instead of lingering in the save.
    ObjectReference rabbit = akActor.PlaceAtMe(rabbitBase, 1, false, false)
    If rabbit == None
        Debug.Trace("REWorks_Followers.SpawnRabbit_Execute: PlaceAtMe returned None")
        Return
    EndIf

    ; Optional dev feedback, commented out for release:
    ; Debug.Notification("REWorks: rabbit spawned")
EndFunction

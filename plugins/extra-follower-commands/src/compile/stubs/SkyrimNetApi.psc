; Kit stub - verbatim declaration copy of the SkyrimNetApi surface (GamePlugin
; sources Source/Scripts/SkyrimNetApi.psc, MIT-licensed). Compile-time only:
; at runtime the natives come from the SkyrimNet SKSE plugin itself - already
; required by this pack (it ships as a SkyrimNet external content bundle) and
; proven live in shipped scripts (SeverActions_Arrest.psc RegisterPersistentEvent,
; OStimNet TTON_Events.psc RegisterEvent). Only the functions this kit calls are
; listed; the full bridge is far larger.
Scriptname SkyrimNetApi

int function RegisterEvent(String eventType, String content, Actor originatorActor, Actor targetActor) Global Native

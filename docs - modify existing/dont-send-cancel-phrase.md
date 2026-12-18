# Voice input: cancel-phrase for half-sentences ("don't send")

Handoff doc for a voice-pipeline behavior we want in SkyrimNet. Authored 2026-11-03; evidence re-verified same day against `sources/SkyrimNet-GamePlugin-vbeta29.2` (same anchors held in vbeta28 and vbeta29.1).

## Problem

Flow today (open mic or push-to-talk):

1. Player starts speaking; an NPC starts talking (or was already talking).
2. Player stops mid-sentence to avoid talking over the NPC.
3. Release → STT → processing. When the transcript lands, the engine **stops the NPC's TTS queue** (barge-in) and **dispatches the truncated utterance** as player input.
4. The NPC "hears" the half-sentence and complains the player isn't speaking clearly.

Net effect: the player's attempt to *defer* to the NPC produces an interruption made of garbage input.

## Wanted behavior

If the **final transcription ends with the phrase `don't send`** (case-insensitive), the utterance is **cancelled**: nothing is dispatched, and the NPC's speech queue is **not interrupted** — they simply keep talking. The transcribed text, phrase included, must never reach the prompt/conversation layer.

## Where the change belongs

Everything after "release" lives inside the engine. The game-plugin repo ships only thin triggers — the transcript is never visible to Papyrus or the chat WebUI — so the phrase check must go into the engine's **post-STT handler in `SkyrimNet.dll`**, in the same step that already discards empty transcripts. Since the DLL is closed source, this is an upstream feature request, not a local edit.

### Evidence

| Anchor | Finding |
|---|---|
| `Source/Scripts/SkyrimNetApi.psc` (lines 620, 627) | `TriggerRecordSpeechPressed` / `TriggerRecordSpeechReleased` are `Global Native` — record → STT → submit is native |
| `Source/Scripts/skynet_VoiceInput{Normal,Direct,Thought,Transform}.psc`, `Source/Scripts/skynet_Library.psc` | Spells, MCM hotkeys, and VRIK events funnel into native record triggers only — `TriggerRecordSpeech*` for normal speech (lines 620, 627) plus per-mode pairs `TriggerVoiceThought*` (726, 734), `TriggerVoiceDialogueTransform*` (752, 760), `TriggerVoiceDirectInput*` (778, 785); all `Global Native`, so no script ever sees transcript text |
| `Source/Scripts/SkyrimNetInternal.psc` (line 75) | `GetPlayerInput()` is a stub: "Papyrus text input removed, use PrismaUI" |
| `SKSE/Plugins/SkyrimNet/chat/input.js` | Chat overlay is text-only; zero mic/STT code in editable JS |
| `SKSE/Plugins/SkyrimNet/assets/no_transcription.wav` | Engine already has a post-STT branch that discards an empty transcript (cue, no send) — the sibling slot for the phrase check |
| `plugins/skyrimnet/base/prompts/stt_hints.prompt` | Documents `STT.yaml name_hints` (per-backend overrides like `whisper.name_hints`) — proving an engine STT config surface exists |
| Upstream issues [#548](https://github.com/MinLL/SkyrimNet-GamePlugin/issues/548), [#691](https://github.com/MinLL/SkyrimNet-GamePlugin/issues/691), [#702](https://github.com/MinLL/SkyrimNet-GamePlugin/issues/702) | Barge-in/queue-clearing decisions are engine-side and actively worked |

### Proposed insertion point

```text
text = trim(stt_result)
if text ends with any configured cancel phrase (case-insensitive):
    play optional cancel cue; return        # NEW: no dispatch, no barge-in
if text is empty:
    play no_transcription.wav; return       # ships today
stop NPC speech queue; dispatch text        # existing barge-in + submit path
```

The check must run **before** the queue-clear/barge-in and dispatch. Config home: the engine's `STT.yaml` (same surface as `name_hints`), e.g. a `cancel_phrases` list, with optional per-backend overrides matching the `whisper.*` pattern.

### Caveats

- **Interrupt On Voice Start.** When ON, the NPC is cut off the moment the mic opens — before any transcription exists — so a post-STT phrase check can't un-interrupt that. It can still prevent the garbage *dispatch* (no complaint about unclear speech). In the interrupt-OFF ordering (what the user observes: NPC keeps talking until the transcript lands), the feature prevents both, fully.
- **Issue #548** (closed) reported PTT *release* itself clearing the queued TTS even with interrupt OFF. The user's current observed behavior (NPC keeps talking until dispatch) is the ordering the feature depends on; worth confirming upstream before actioning.
- **Prompts/overlay can't help.** Prompt edits run after dispatch, so they can soften the NPC's reaction but never prevent the interruption — which also rules out the Content Store overlay surface for this.

## Suggested issue ticket

Ready to paste into a new GitHub issue on [MinLL/SkyrimNet-GamePlugin](https://github.com/MinLL/SkyrimNet-GamePlugin). Fill the Environment bullets before submitting.

````markdown
**Title:** Voice input: configurable cancel phrase (e.g. "don't send") that discards the utterance without barge-in

**What happens**

- Player is mid-sentence when an NPC begins talking.
- Player stops to avoid talking over them.
- When the release → STT → processing pipeline produces the transcript, SkyrimNet interrupts the NPC's speech queue and submits the truncated utterance anyway.
- The NPC hears a half-sentence, then complains the player isn't speaking clearly — a deferral gesture turns into an interruption made of junk input.

**What I'd like**

A configurable cancel phrase checked on the final transcription: if the text **ends with** the phrase (case-insensitive), the whole utterance is dropped — nothing dispatched, and (in the Interrupt-On-Voice-Start-OFF ordering, where barge-in only happens at submit) the NPC's speech is never interrupted.

**Where it should hook in**

The same post-STT step that already discards empty transcripts (that branch plays `assets/no_transcription.wav` and sends nothing). Proposed check, as a sibling before interrupt/dispatch:

```text
text = trim(stt_result)
if text ends with any cancel phrase  → optional cue, return (no dispatch, no barge-in)
if text is empty                     → no_transcription.wav, return
... existing interrupt + dispatch
```

**Config**

Expose the phrase list in `STT.yaml`, e.g.:

```yaml
cancel_phrases:
  - "don't send"
  - "do not send"
  - "don't send that"
```

Per-backend overrides (`whisper.cancel_phrases`) would match the `name_hints` pattern documented in `stt_hints.prompt`.

**Extra value**

- With Interrupt On Voice Start ON the phrase can't undo the early barge-in, but it would still suppress the garbage dispatch (and the NPC's "speak clearly" complaint).
- If the record pipeline is shared across speak/thought/direct-input modes, the same check covers all of them.

**Related issues**

- #548 — PTT release vs queued TTS (ordering this feature depends on)
- #691 — banter not cancelled on PTT (engine-side barge-in family)
- #702 — deferred interrupt (the NPC-side complement; this is the player-utterance one)

**Environment** (please fill)

- SkyrimNet version: beta29.2
- STT Provider: Local Whisper (whisper.cpp) / External Whisper (OpenAI API) / Fateless / other — matching the 29.2 bug-report template's dropdown
- Interrupt On Voice Start: OFF
- Mic mode: open mic / push-to-talk
````

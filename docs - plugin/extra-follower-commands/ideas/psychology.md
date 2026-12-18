# Psychology — ideas for messing with NPC minds

Ideas for follower-callable actions that gaslight, charm, terrify, and otherwise *edit* the minds of other NPCs. Aimed at the extra-follower-commands plugin: the follower is the caster, some poor NPC is the target.

All function names below are verified against the docs in this folder:
- **[vanilla]** = `../papyrus-vanilla-api.md`
- **[sever]** = `../papyrus-severactions.md`
- **[skyrimnet]** = `../papyrus-skyrimnetapi.md`

Cheat levels: 🟢 flavored (mostly narration/state), 🟡 spicy (bends normal gameplay), 🔴 cursed (full reality-editor, save-scum energy).

---

## 1. Mood surgery — direct emotion edits

*The engine keeps real emotion knobs. Reach in and turn them.*

Native actor values carry the mind's thermostat: **Aggression**, **Confidence**, **Morale**. Vanilla gives per-actor read/write:

| Need | Function |
| --- | --- |
| Read a feeling | `GetActorValue(string asValueName)` [vanilla] |
| Change a feeling | `ModActorValue(string, float)` / `DamageActorValue(string, float)` / `RestoreActorValue(string, float)` [vanilla] |
| Hard-set a feeling | `SetActorValue(string, float)` / `ForceActorValue(string, float)` [vanilla] |

The mod itself proves these matter: SeverActions captures and restores pre-arrest Aggression/Confidence for its own restore logic (`Native_ArrestSession_CaptureAVs`, `Native_Kidnap_CaptureAVs`, `CombatUndo_Set`) [sever]. So actions that touch them should capture-and-restore the same way — politeness inside the mind-rape.

Idea functions this unlocks:

1. **`TinyViolin`** 🟢 — follower does a mock sob; target's effective bravery drops (`DamageActorValue("Confidence", ...)`). Combat-AI becomes cowardly *without* a spell resist roll. No cooldown excuse needed — it's just a really good impression.
2. **`Sedition`** 🟡 — whisper hate speech; bump **Aggression** up on a target and watch them pick fights with their own allies.
3. **`PanicBroadcast`** 🟡 — follower screams "IT'S BEHIND YOU"; mass-confidence damage in a radius, entire dungeon breaks into fleeing packs.
4. **`DutchCourage`** 🟢 — restore Morale/Confidence on allies after a wipe; the *support-class* version of the same knob.

> Tip: pair AV edits with an idle so the state change reads as caused-by-something. See §6 theater.

---

## 2. Love potions, hate beams — relationship rewriting

Two relationship systems exist and both are writable:

**Vanilla rank** (–4 archnemesis … +4 ally):
- `SetRelationshipRank(Actor akOther, int aiRank)` [vanilla]
- `GetRelationshipRank`, `GetHighestRelationshipRank`, `GetLowestRelationshipRank`, `HasFamilyRelationship` [vanilla]
- `GetRelationshipString(Actor1, Actor2)` [vanilla] — engine text like "Rival", great for narration

**Sever deep model** (rapport / trust / loyalty / mood, clamped −100..100):
- `Native_SetRelationship(Actor akActor, Float rapport, Float trust, Float loyalty, Float mood)` [sever]
- Per-field: `Native_SetRapport`, `Native_ModifyRapport` (atomic delta, returns value) [sever]
- `AdjustRelationship(Actor akActor, Int rapportChange, Int trustChange, Int loyaltyChange, Int moodChange)` [sever] — *this is already the SkyrimNet YAML member-action entry point*, i.e. built for exactly this plugin

Idea functions:

1. **`Charm Offensive`** 🟡 — instant friendship: `SetRelationshipRank(target, 3)` + `Native_ModifyRapport(target, 40)`. A formerly hostile bandit now "remembers" you fondly. Slightly cheats because hostility bypasses usually needs faction work, not vibes.
2. **`Love Triangle Bomb`** 🔴 — `Native_SetPairRelationship(npcA, npcB, affinity: +80, respect: −60, blurb: "secretly in love and furious about it")` between two *non-follower* NPCs. `Native_GetPairBlurb` reads it back for narration fuel [sever].
3. **`Breakup Crew`** 🟡 — follower performs fake flirtation with NPC's partner; then `Native_ModifyRapport` on the partner toward the NPC. Drama without a drop of combat.
4. **`Enemy of My Enemy`** 🟡 — `SetRelationshipRank(enemyA, -4)` **with `enemyA.SetRelationshipRank(enemyB, ...)` style cross-setting**: set both NPCs' rank toward each other to archnemesis → they fight each other, not you. Classic mind-game, zero damage dealt by follower.
5. **`Amnesia Kiss`** 🔴 — wipe the relationship history clean: `RelationshipStartOver(akActor)` [sever] resets everything, or `Native_RemoveFollowerData` for the full lobotomy [sever]. "Have we met?"

---

## 3. Terror management — fear as a service

Fear is just Confidence with better marketing.

1. **`Nightmare Whisper`** 🟡 — `SetActorValue("Confidence", 0)` + `ModActorValue("Aggression", -...)`: target refuses to engage anything. Pair with the follower's `StartSneaking()` + `SetLookAt(target)` [vanilla] so the NPC *sees* being watched but can't bring themselves to do anything.
2. **`Rattled`** 🟢 — temporary: Damage Confidence (recoverable), not Force. The bandit lives on but tells the tale for years. Cheap flavor, cheap to restore (`RestoreActorValue`).
3. **`Mass Hysteria`** 🔴 — sweep nearby refs, confidence-damage every non-essential actor. Use `GetCombatTargets(Actor akActor)` [vanilla] to *exclude* actors the follower is already fighting so the panic feels like cause, not cheat.
4. **Spell route** for purists: `AddSpell(Spell akSpell)` / `RemoveSpell` [vanilla] with a Fear/Calm/Demoralize spell form = vanilla-balanced, resistible mind magic, instead of raw AV surgery. Two philosophies — pick per action.

---

## 4. Berserk button — flipping the fight switch

1. **`Stir The Hornet's Nest`** 🟡 — pick a peaceful NPC, `SetActorValue("Aggression", 3)` (max) + force a combat target. Engine has the read side for finding targets: `GetCombatTarget()` per actor [vanilla], `GetCombatTargets(Actor akActor)` global [vanilla].
2. **`Grudge Seeding`** 🔴 — make two neutral NPCs hate each other over weeks: schedule small `ModActorValue("Aggression")` bumps + rank decay... or just do it all now because we're cheaters.
3. **`The Duelist`** 🟡 — force a 1v1: set mutual archnemesis (`SetRelationshipRank -4`) between target and *one specific* NPC while confidence-flooring everyone else nearby. Choreographed fights for free.

The surrender/ceasefire machinery [sever] is the natural *undo*: `Yield_ForceBreak` / `Yield_ReturnToCrime` restore aggression, factions and rank — use the same cleanup path for berserk actions so nothing is permanently broken. (Their `RegisterYieldedActor` captures `originalAggression` — copy that pattern.)

---

## 5. Court intrigue — framing, bounties, fake witnesses

SeverActions has an entire crime engine that trusts its inputs. Beautiful.

1. **`Frame Job`** 🔴🟡 — `PlantEvidenceInContainer(ObjectReference akContainer, Form akItem, Int count)` + `GenerateContextualEvidence(Actor akTargetNPC)` / `ScoreEvidenceQuality` [sever]: follower plants stolen goods in an innocent NPC's chest, guard investigates NPC instead of you. The mind game here is on the *guards*.
2. **`Anonymous Tip`** 🟡 — `Native_Bounty_Set` / `Native_Bounty_ModFor(Actor akOffender, Faction crimeFaction, Int delta)` [sever] supports **per-NPC offender bounties**. Give an NPC a fake bounty in a hold and the law does your dirty work. `Native_Bounty_AddEventFor` even writes a crime-type + hold event into the log.
3. **`Rumor Mill`** 🟢 — `Native_OffScreen_AddEvent(Actor akActor, String summary, String eventType, ...)` + `Native_OffScreen_IncrementBounty` [sever]: **fabricate life events for NPCs that happened off-screen.** Tell the store that Jarl's steward "was robbed" and consequences ripple without anyone being present. This is literal gaslighting of the simulation.
4. **`Persuasion Gambit`** 🟢 — `Native_Persuasion_Begin(Actor akGuard, Actor akPlayer, Float afTimeLimitSec, ...)` [sever] opens the engine's persuasion window against *your follower's target* — a follower-talks-the-guard-down scenario using real mechanics.
5. **`Whisper Campaign`** 🟡 — bounty propaganda: `Native_Bounty_Mod` on your *own* current hold, then watch guards chase ghosts while you walk free. Cheaty, hilarious.

---

## 6. Puppet theater — hallucinations and forced behavior

The body obeys, even if the mind objects.

- `PlayIdle(Idle akIdle)` / `PlayIdleWithTarget(Idle akIdle, ObjectReference akTarget)` [vanilla]
- `Say(Topic akTopicToSay, Actor akActorToSpeakAs, bool abSpeakInPlayersHead)` [vanilla]
- `SetLookAt(ObjectReference akTarget, bool abPathingLookAt)` [vanilla]
- `SetRestrained(bool)` / `SetUnconscious(bool)` / `StartSneaking()` [vanilla]
- `PathToReference(ObjectReference aTarget, float afWalkRunPercent)` / `KeepOffsetFromActor(...)` / `EvaluatePackage()` [vanilla]

Idea functions:

1. **`Talking To Nobody`** 🟢 — `PlayIdleWithTarget(drunkIdle, emptyChairRef)` + `Say(cheerTopic)`: NPC visibly socializes with thin air. Follower narrates "he does this every night, apparently."
2. **`Sleepwalker`** 🟡 — `SetRestrained` + `PathToReference(player, 1.5)` + blank idle: target *walks* toward you against their will, eyes open. Un-set when close.
3. **`Catatonia`** 🔴 — `SetUnconscious` mid-sentence. The hard cheat: conversation just stops. Great for skipping boring NPCs; restore by toggling back.
4. **`Stage Fight`** 🔴 — two restrained NPCs, `PlayIdleWithTarget(attackStart, eachOther)` + max aggression: a fight that never ends because both are restrained. Puppets.
5. **`Look At The Light`** 🟢 — `SetLookAt(akTarget, true)` on random NPCs at the follower's whim: everyone keeps staring at one pebble. Comedic, zero-harm mental illness.

SeverActions has production-grade wrappers worth borrowing instead of raw idles: `PlayAnimationAndWait(Actor akActor, Idle akIdle, float waitTime)`, `ResetToDefaultIdle`, `RestoreBoundPose` [sever].

---

## 7. Gaslight the LLM layer — psychological warfare via narration

SkyrimNet/Sever assessments *derive feelings from events*. Events are writable. Ergo feelings are writable.

1. **`Therapy Session`** 🟢 — `Native_LLM_DispatchRelationshipAssess(Actor akActor, String modEventName)` [sever] forces an NPC to *re-evaluate* their current relationships right now. Trigger after your follower does something outrageous — the NPC's own brain talks itself into new feelings.
2. **`Assessment Injection`** 🔴 — `Bond_ApplyAssessment(Actor akActor, Int aiRapport, Int aiTrust, Int aiLoyalty, Int aiMood, String asBlurb, String asCause)` [sever]: write the assessment result directly, including the blurb and **cause string**. You are literally authoring what an NPC believes happened between them and the player. Highest mind-fuck potential in the whole codebase. Handle with gloves: deltas land inside bond ranges (clamped), so abuse the *blurb* for narrative horror rather than huge numbers.
3. **`Trespass Gaslight`** 🟡 — `Native_Trespass_SetLLMMode(enabled)` [sever]: followers walking into homes get LLM-narrated trespass reactions — enable it as an *ambience toggle* action so followers can sneak with drama attached.
4. **`Karma Theater`** 🟢 — SeverActions' temper ladder (`Venture_*`) already models morale consequences (raises, grievances, `Venture_BrushOff`, `Venture_GrantRaiseInPerson`, `Venture_SetLevyEnabled`) [sever]. An action-set that toggles levy cruelty on/off is the follower playing *HR department* with someone's psyche.

---

## 8. Combo plays — multi-system mind games

| Combo | Recipe |
| --- | --- |
| **The Interrogator** | `Native_Persuasion_Begin` + confidence-damage → guard becomes very agreeable |
| **The Matchmaker** | `Native_SetPairRelationship(+affinity)` on two strangers + `SetLookAt` each other + idle → instant romance scene |
| **The Scapegoat** | Frame Job + Anonymous Tip + player exits region → NPCs handle a crime you authored |
| **The Ghost** | Mass Hysteria + `StartSneaking()` + restored Confidence on allies → whole bandit camp flees from one follower |
| **The Matchmaker's Funeral** | Charm Offensive during combat — one bandit per fight switches sides mid-battle |

---

## Implementation notes

- **Capture-and-restore is sacred.** SeverActions' own restore patterns (`CombatUndo_Set` originals, `Native_ArrestSession_GetOrigAggression`) exist because hard-set AVs leak. Every mind-edit action should save originals the same way, with a revert verb for the follower.
- **Rank vs. rapport are different systems.** Vanilla rank drives hostility/assist checks; Sever's rapport/trust/loyalty/mood drive LLM narrative. Charm actions should touch *both* for consistency.
- **Spell-based fear/calm is resistible and vanilla-honest; AV surgery is not.** Offer both tiers as separate actions so the fun stays tunable.
- `AdjustRelationship` [sever] is already exposed as a SkyrimNet member action — the plugin's YAML actions can call it directly; new natives only needed where this doc's combos go beyond it.
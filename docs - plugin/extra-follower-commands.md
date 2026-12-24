# Extra Follower Commands — extending the action bridge

Companion docs: [README.md](./README.md) (shared formats and verification convention) · [looped-agent.md](./looped-agent.md).

## The concept

SeverActions demonstrates what an "action pack" is: an MCP-server-like bridge between **LLM desires** and **in-game commands**. The dialogue model states an intent in natural language; SkyrimNet's action-evaluation model picks a concrete action; eligibility is checked; a script function executes it in-game. The user-facing gap: followers still can't *do* a bunch of things they plausibly could. This doc is the plan for exposing more.

Chain being extended (✅ verified from `WORKFLOW_ACTIONS.md` + live SeverActions YAMLs):

```text
LLM dialogue → action-evaluation model → YAML action (description + eligibility)
            → quest script function (Papyrus, or native stub → SKSE DLL) → game state
```

## Route 1 — YAML action wrapping an existing Papyrus function

Cheapest path. If a quest script in any installed mod already exposes the needed function, write one YAML file in **our own plugin** — no code compiled:

```yaml
customCategory: partyfavors_followers
name: SetCombatStyle
description: "Change how you fight when {{ player.name }} asks: 'aggressive', 'defensive' or 'ranged'."
questEditorId: "FollowerModQuest"     # the quest owning the script
scriptName: "FollowerScript"
executionFunctionName: "SetCombatStyle"
parameterMapping:
  - type: speaker
  - type: dynamic
    name: style
    description: "aggressive | defensive | ranged"
eligibilityRules:
  - conditions:
      - decoratorName: "is_follower"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: true
    logicalOperator: "AND"
    required: true
eventString: "{{ actor.name }} adjusted to {{ style }} combat style"
isShortLived: true
enabled: true
defaultPriority: 5
```

Filename must equal `name` (stem, case-insensitive). Eligibility `required:false` rules are ignored entirely — never rely on them.

**Coupling warning:** pointing at another mod's quest (SeverActions', or a follower framework's) makes our YAML break when that mod updates. Acceptable for a personal install; note the dependency in the manifest description.

## Route 2 — new functions, then YAML on top

When no existing function does the thing:

1. **Papyrus-only** (no DLL): write a quest script `PartyFavors_Followers.psc` with global or quest-attached functions composing existing Papyrus APIs (vanilla + SkyrimNetApi + other mods' exposed functions). Ship compiled `.pex` in `Scripts/`.
2. **Native stub + DLL** (SeverActions pattern, ✅ verified in `00 Core/Source/Scripts/`): a Papyrus script declaring `native` functions (`SeverActionsNativeExt2.psc` style) implemented by an SKSE DLL (`SeverActionsNative.dll`). Only needed when Papyrus can't reach it — engine internals, performance, or reading SkyrimNet's C++ API (`PublicGetRecentEvents` etc.). Cost: VS 2022 v143, `/MT`, matching SkyrimNet's toolchain; starter repo: SkyrimNet-ExamplePlugin.
3. Then author YAML actions pointing at `questEditorId: PartyFavors_QST`, `scriptName: PartyFavors_Followers`.

**If a custom decorator is used in eligibility rules, it is DLL-coupled:** an unregistered decorator fails *closed* (verified in SeverActions' `StartFollowing.yaml` commentary) — ship YAML and DLL together, never alone.

## Route 3 — runtime registration without YAML

`SkyrimNetApi.RegisterAction(actionName, description, eligibleQuest, eligibleFn, executeQuest, executeFn, paramsJson, priority, isShortLived, category, eventTypesCSV, customCategory, customParentCategory)` and `RegisterSubCategory` (✅ `SkyrimNetApi.psc`). Same for C++ via `PublicRegisterCPPAction`. Use when the action should appear/disappear dynamically or carry binary logic. Downsides: not editable on the dashboard Actions page, not Hub-shareable as content — prefer YAML for anything static.

## Verified inventory of follower-relevant actions (SeverActions 4.9.2)

From the shipped action YAMLs (`sources/SeverActions-4.9.2/Actions/**/actions/*.yaml`), the bridge already covers:

| Domain | Actions |
|---|---|
| Follow / travel | `Companionship`, `SetCompanion`, `DeclineCompanionRequest`, `DismissFollower`, `FollowerLeaves`, `StartFollowing`, `StopFollowing`, `TagAlong`, `ResumeFollowing`, `WaitForPlayerHere`, `TravelToPlace`, `ChangeTravelSpeed`, `AttendSomeone`, `StopAttending`, `AssignHome`, `CampChallenge`, `MusterCamp` |
| Items / outfit | `GiveItem`, `TakeItem`, `EquipArmor`, `UnequipArmor`, `DropTheCharge`, `Outfit`, `SaveOutfitPreset`, `ApplyOutfitPreset`, `GetDressed`, `LootContainer`, `PickUpItem`, `UseItem` |
| Life / comfort | `SitOrLayDown` (furniture), `RestrainNPC` family under Kidnap, `TendWound`, `CookMeal`, `BrewPotion`, `CraftItem`, `ReadBook`, `StopReading` |
| Magic / learning | `CastSpell`, `LearnSpell`, `TeachSpell`, `TeachSpellTo`, `TeachShout`, `StudySpellTome` |
| Social / economy | `GiveGold`, `Employment`, `HireSteward`/`HireRetainer`, debt/loan/tax sets, `Compliment`-type dialogue-adjacent ones via prompts |

⚠️ Live-install note: the in-game SeverActions version may differ from this local 4.9.2 snapshot — confirm the live action list from the dashboard **Actions** page (toggle/cooldown UI) or the MCP action query before assuming a name exists or is missing.

## Gap candidates (⚠️ ideas to verify — not verified gaps)

Candidate commands a follower could plausibly take that I did **not** find in the verified inventory. Each needs: (a) live-list check, (b) a feasible Papyrus implementation path, (c) an eligibility story:

- **Combat behavior** — set combat style / aggressiveness (vanilla `SetCombatStyle`, AV `Aggression`/`Confidence`), draw/undraw weapon orders, skirmish vs. hold position.
- **Mount / riding** — mount/dismount, summon player's horse for both (vanilla rider API or framework helper).
- **Watch / scout** — move to a vantage point and wait (compose `TravelToPlace`-like package + wait state).
- **Carry / hold** — hold this item for me, hand item to a third NPC (item transfer between non-player actors).
- **Idle / emote** — sit specific furniture, lean, warm hands, play idle (animation event API).
- **Rest cycle** — sleep in bedroll at camp until dawn (package-based).
- **Loot rules** — loot only what I mark; auto-equip better gear (careful: inventories, weight).
- **Support casting** — heal/buff the player or each other out of combat (condition: knows spell + target hurt).

For each: the description text is the LLM contract — write *when to use / when not*, not the eligibility (already enforced).

## Authoring checklist per action

- [ ] Function signature confirmed via MCP `get_quest_script_functions` (MCP is truth over `.psc` source).
- [ ] `validate_custom_action` passes.
- [ ] Parameters mapped correctly: first Actor → `speaker`; target → `dynamic`; Form → `static` hex; LLM-chosen scalars → `dynamic` with helpful `description`.
- [ ] Eligibility uses only `currentActor`/`player`; every decorator name confirmed via `get_decorators` (⚠️ no `has_keyword`/`is_dead`/`is_following_player` — don't invent).
- [ ] `eventString` uses only documented variables (`actor.name`, `player.name`, `param_name`, `decnpc(...)` pronouns).
- [ ] `isShortLived: true` for stateless moments (style change, emote), `false` only when the action leaves persistent activity worth remembering (e.g. following).
- [ ] Avoided: quest-stage functions, internal/state setters, complex object parameters, debug functions — per `WORKFLOW_ACTIONS.md`.
- [ ] Test cautiously: `execute_quest_function` mutates live game state.
- [ ] Actions in a published plugin get **human review** (they call other mods' functions).

## File layout (own plugin, no SeverActions edits)

```text
SKSE/Plugins/SkyrimNet/external/partyfavors.followers/
    manifest.json                 (id: partyfavors.followers, min_skyrimnet_version per roots used)
    actions/*.yaml                (one file per command, name = filename stem)
    settings/PartyFavorsFollowers.yaml (optional: exposure toggles, LLM variant if a decision prompt is added)
Scripts/PartyFavors_Followers.psc + .pex   (Route 2 wrapper functions)
SKSE/Plugins/PartyFavors.dll               (only if native stubs are required)
```

Actions-only plugins need only the `actions/` root — prompts/triggers optional. Keep custom actions in a `customCategory: partyfavors_*` so they nest cleanly in the picker.

### Status (2026-12-06)

First Route-2 action authored in `plugins/extra-follower-commands/src/`: `manifest.json` (author PerfNormBeast), `actions/spawnrabbit.yaml` (SpawnRabbit: `REWorksEmpowered` NPC-group gate + not-in-combat eligibility; first-authored with an `is_follower` gate, replaced by the group gate on 2026-12-20 before the first CK build shipped), and `Scripts/Source/REWorks_Followers.psc` with `SpawnRabbit_Execute(Actor)` plus shared `ResolveForm`/`InvalidateForm` — form-ID policy (2026-12-06, PerfNormBeast directive, applies to this whole pack): **no hardcoded form IDs**; modded load orders shift vanilla IDs, and MCP lookups exist only at authoring time, not gameplay runtime. Runtime resolves by editor ID cache-first: per-save `StorageUtil.GetFormValue`/`SetFormValue` global cache (ObjKey `none`, key `REWorks_Form_<EditorID>`) → on miss `PO3_SKSEFunctions.GetFormFromEditorID` (declaration verified in `headers/PO3_SKSEFunctions.psc`; po3's Papyrus Extender + PapyrusUtil are both SkyrimNet GamePlugin README requirements, VR builds exist) → store; `InvalidateForm` re-resolves after load-order changes (MCP-callable). Then `PlaceAtMe(rabbitBase, 1, false, false)` at the follower, `abForcePersist=false` so it unloads with the cell. 2026-12-20 status: shipped through the compile kit (CK-authored esp, pex via 0_compile). Spawn bug fixed the same day: the first script resolved display name `"Rabbit"`, which never matches an editor-ID lookup - `ResolveForm` returned None and the function bailed silently before `PlaceAtMe`; the vanilla rabbit base editor ID is `EncHare` (0x0006DC9D). Ability teaching is SkyrimNet's native `0750_embedded_actions` cache block (lists eligible actions, mirrors each YAML description): keep descriptions second person, tight, single-source. Category registered 2026-12-20 evening: shipped `actions/reworks.yaml` (SUB_CATEGORY declarative pattern, proven by SeverActions Furniture/Items in the engine log) so SpawnRabbit nests under our own `REWorks` category - registering our own beats piggybacking; the hand dialogue block stays meanwhile. Offer-list contract proven 21:37 the same evening: the footer lists categories only, never their nested leaf children (whole SeverActions action armies are absent while Furniture/Items/REWorks are listed) - the category is fired with intent (ACTION: REWorks PARAMS:{...}, one line) and the engine drills down into it, then the child; a direct ACTION: SpawnRabbit was refused as not in the eligible list. Full steps: plugins/extra-follower-commands/src/BUILD.md. Note: the user's sample YAMLs in `extra-follower-commands/sample yaml attempts/` predate this — `console_command` steps and the `openlock.yaml` schema do not exist in SkyrimNet; Papyrus quest functions are the only execution bridge.

## Status (2026-12-22)

Renamed `REWorks` -> `PartyFavors` (user directive): shipped esp `PartyFavors.esp`, quest `PartyFavors_QST` (the kit's `Starter.esp` shell was re-EDIDed byte-wise), script `PartyFavors_Followers`, category yaml `actions/partyfavors.yaml` (`PartyFavors`, `customCategory: partyfavors_followers`), bio prompt `0350_partyfavors_empowered.prompt`, manifest `0.2.0`. The whitelist group is `PartyFavorsEmpowered` - the old `REWorksEmpowered` membership does not migrate, and BUILD.md gained the group-creation step (Quick build step 6).

New action `SetNPCScale` (`actions/setnpcscale.yaml`): one NPC resizes right now via `ObjectReference.SetScale`. Caller-facing size range 0..4.0 (0 = shin-height bottom); the input is pre-clamped to 0..4.0 first, then the band 0..1 shrinks proportionally onto 0.4..1.0 real scale (no floor clamp - third pass after play feedback 2026-12-22), and the target's damage output rides the same straight line on actor value `AttackDamageMult` (0 -> 0.05x, 1 -> 1.0x, above 1.0 the multiplier equals the literal size). Script-side target guard `TargetForbiddenReason` refuses the player, the caster and player teammates (`IsPlayerTeammate`); combat targets are allowed on purpose - after user feedback 2026-12-22 the psc refusal AND the caster-side `is_in_combat` eligibility gate were removed, so the action is offered and fires mid-fight (SpawnRabbit keeps its gate); SkyrimNet exposes no NPC-group query to Papyrus, so "never another empowered companion" stays carried by the action text. Targeting: dynamic `targetName` is engine-bound to one Actor param (the proven SeverActions GiveItem/TeachSpellTo pattern); duplicate display names cannot be told apart by name - see BUILD.md for the `prid` + `setactorfullname` rename workaround. Both actions stay nested under the category so the group whitelist gates them. Fourth pass (same day, user use case "scale all bandits in range"): shipped the group sweep as its own action `SetNearbyNPCScale` (`actions/setnearbynpcscale.yaml`) - the engine's name-to-one-actor binding cannot express a group as a parameter, so the sweep is script-side: `Cell.GetNumRefs(43)` / `GetNthRef(i, 43) as Actor` within the `SWEEP_RADIUS` property (1800 units), skipping caster/player/teammates/dead/disabled/out-of-range per candidate, logging guard skips and a counted/scaled summary. Both resize actions share ONE size policy through `ApplyScaleToActor`, so the 0..2.5 range and the proportional 0..1 shrink behave identically for the single target and the sweep; no combat gate (sweeps are expected mid-fight), and empowered companions nearby are swept too (no group query). Type-targeted sweeps (only bandits) are deliberately not feasible without pinning a faction form - the pack's no-hardcoded-form-ID rule forbids that. Manifest 0.3.0 at that point. Fifth pass (same day, user tweaks): scale cap raised 2.5 -> 4.0, sweep radius 1800 -> 3000, and the sweep gained an optional name filter - a literal string param (`dynamic` with a Papyrus string type; the engine passes the words through unchanged and never entity-binds them, the GiveItem 'item' transport precedent), checked as a case-insensitive contains on each candidate's base name (`GetLeveledActorBase().GetName()` - vanilla surface, `GetDisplayName` stays banned), both foldings done in-script via `FoldAscii` + `StringUtil.Find`, so case behavior never depends on the runtime fork. The kit ships a third stub, `compile/stubs/StringUtil.psc` (verbatim GamePlugin-platform declarations; natives come from SKSE itself at runtime, proven live in shipped scripts). Faction-targeted sweeps remain out of reach by the no-form-ID rule; the name fragment is the precise carve-out. Manifest 0.4.0.

Sixth pass (2026-12-22, user request): shipped `SendSubliminalThought` (`actions/sendsubliminalthought.yaml`) and caster self-scale. The action plants a thought in another mind purely through SkyrimNet: `PartyFavors_Followers.SendSubliminalThought_Execute` calls `SkyrimNetApi.RegisterEvent("npc_thoughts", payload, akTarget, akTarget)` - the receiver is set as BOTH originator and target, so the target's event history reads the thought as their own silent thinking (declaration verified against `sources/SkyrimNet-GamePlugin-1.4.2-rc1/Source/Scripts/SkyrimNetApi.psc` L86; the built-in event type is `npc_thoughts`, rendered by the shipped `plugins/skyrimnet/base/prompts/components/event_history.prompt` as the thinker's own private thought - the L170 comment names the schema's `{{ thoughts }}` field, so the payload is `{"thoughts": "<text>"}`, JSON-built in-script by a `JsonEscape` walker: quotes/backslashes escaped, everything else verbatim, no Papyrus escape literals needed). Papyrus call-site precedent: OStimNet `TTON_Events.psc` `SendSkyrimNetEvent` calls `SkyrimNetApi.RegisterEvent(eventType, msg, ...)`; the runtime natives ship in the SkyrimNet SKSE plugin, proven live in `SeverActions_Arrest.psc` (`RegisterPersistentEvent`). `GenerateNPCThought` was rejected on purpose: it hands the text to the LLM as a promptHint and stores a rewritten thought - the user contract is verbatim plain text. No target safeguards in this version (user directive, test phase): the target may be the player, the caster, followers, anyone - add a `TargetForbiddenReason`-style gate when testing ends; the action `eventString` is deliberately vague (`{{ actor.name }} went quiet for a moment, as if listening to something far away`) so the action event never names the target and cannot give the trick away in the target's own history. Kit ships a fourth stub `compile/stubs/SkyrimNetApi.psc` (verbatim single-declaration copy). Same pass, `SetNPCScale`: `TargetForbiddenReason` gained `abAllowCasterSelf` (default `false` keeps the sweep behavior identical; only `SetNPCScale` passes `true`), and the self case returns allowed BEFORE the player-teammate check - the caster is normally a teammate, so without the early return the teammate refusal would eat every self-scale; the player refusal always wins. Manifest 0.5.0, kit re-certified (26 entries). Open live-test points: whether the payload must be unwrapped plain text on some builds (empty-thought symptom, switch documented in BUILD.md troubleshooting), and whether bystander histories also pick the thought up as telepathically observed (SkyrimNet-side audience handling, not ours).

Seventh pass (2026-12-22, real-machine compile catch): kit 0.5.1. The CK build machine's `0_compile` failed with exactly three errors - `Cell.GetNumRefs`, `Cell.GetNthRef` and `ActorBase.GetName` is not a function: SKSE-era Papyrus natives the vanilla CK sources never declare. The fifth pass's claim that shipped Papyrus (SeverActions) proves the cell-scan on this compile surface dies here - SeverActions compiles against its own extended headers, not this kit's vanilla-source import set. The same log proves the entire sixth-pass surface type-checks clean on the true vanilla compiler (only the three old sweep lines failed). Fix: full compile shadows `compile/stubs/Cell.psc` (808 bytes) and `compile/stubs/Form.psc` (3152 bytes), byte-verbatim from the GamePlugin headers archive - same provenance as StringUtil/SkyrimNetApi; no ActorBase stub is needed because the archive declares GetName on Form and ActorBase inherits it (the exact shape the archive's own skynet_ExampleScript.psc compiles against). 0_compile imports `%STUBS%` first so shadows beat the machine's vanilla copies; 1_ck_setup installs both marker-guarded (findstr checks for GetNumRefs / GetName; a copy lacking the function, or missing entirely, is replaced/installed; an already-extended file is never overwritten). Runtime natives ride SKSE itself - SkyrimNet requires it, and SeverActions' cell scans plus GamePlugin's RealNamesChange.psc call these functions live. Kit zip now 28 entries (manifest 0.5.1). Updating an install: re-extract the kit, rerun 0_compile -> 1_ck_setup -> 2_build_partyfavors; no CK re-save needed while the script attach is unchanged. One documented, kit-untestable assumption: the Papyrus compiler resolves imports first-directory-wins (the community-wide pattern) - if a machine ever disagrees, copy the two stubs over the machine's `Data\Scripts\Source\Cell.psc` / `Form.psc` by hand (fallback row in BUILD.md troubleshooting).

Eighth pass (2026-12-22, live-run catch, user logs): kit 0.5.2. First in-game results: scale tests clean (self-scale included), subliminal delivery verbatim, and every planting logged two SkyrimNet-side errors - `RegisterEventImpl: Validation failed for event type 'npc_thoughts'` and `EventSchemaRegistry: Missing required field 'npc_name' for event type 'npc_thoughts'`. Diagnosis: the built-in npc_thoughts schema requires `npc_name` (the thinker's name) next to `thoughts`; the sixth pass's `{"thoughts": ...}`-only payload failed schema validation, even though the event row still surfaced on the dashboard with the scripted originator/target values (target as both) - delivery worked, payload was incomplete; the seventh pass's bare-content fallback hypothesis dies the other way (the schema wants more structure, not less). The stripped, unsigned run errored identically, ruling the naming out as the cause. Fix: payload now `{"npc_name": "<target base name via GetLeveledActorBase().GetName()>", "thoughts": "<text>"}` with an empty-name abort before the call. Same pass, description tightened on user request after log 1: the model's intent had named both target and sender and the planted thought itself opened with the sender's name ("Astra's left hook is faster..."), i.e. the sender showed up inside the receiver's own head; the thought parameter now teaches first-person thinker-voice text that never carries the sender's name, is never addressed to anyone, is never framed as a message, whisper or reply; written from the thinker's side of it - inside the thought the thinker is I and the sender is never 'you', never a boast about themselves (their fear of your left hook reads 'her left hook is faster than my guard admits', never '...than her guard admits') - and the only name the sender contributes to the whole action is the target's (targetName): they never sign, address or speak inside the thought. Also proven in these runs: the seventh-pass compile shadows work on the real CK machine (kit compiled clean, both actions dispatch at runtime). Manifest 0.5.2, kit re-certified (28 entries). Open: whether any further `Missing required field '<x>'` line appears for another npc_thoughts schema field (the BUILD.md troubleshooting row documents the pattern for riding it along), and whether bystander histories show Papyrus-registered npc_thoughts as telepathically observed Open: despite the validation errors the planted texts still landed (dialogue picked them up; the dashboard surfaced rows with the target as both sides) - whether the engine stores schema-failing npc_thoughts or those rows came from the dashboard Edit view is a question for the in-game agent, as is the schema's full required-field list (dashboard event-type page)..

Ninth pass (2026-12-22, user request): generic spawner shipped - `SpawnCreature` (kit 0.6.0, `actions/spawncreature.yaml`, SpawnRabbit kept as-is byte-for-byte). The plain word (e.g. horker) is resolved in-script with no hardcoded form IDs: per-save word cache -> editor-ID candidates through ResolveForm (word verbatim; Enc + Capitalized word, the EncHare/EncHorker vanilla pattern) -> a one-time PO3 GetAllForms load-order scan over NPC_/CREA with a case-folded tiered editor-ID match (Enc-prefix > word prefix > word suffix > contains) -> the loaded-cell base-name fallback (sweep pattern, player/teammates excluded). Per-save hit cache + miss remembering; `InvalidateSpawnWord [word]` clears both after load-order changes. Ladder detail in BUILD.md and the ACTION 5 header of PartyFavors_Followers.psc.

Tenth pass (2026-12-22, user suggestion): vanilla safeguard on the generic spawner - SpawnCreature prefers Skyrim.esm-origin records (PO3 GetFormModName, folded compare) whenever several records tie at the same editor-ID match tier (tier stays primary: Enc-prefix > word prefix > word suffix > contains). The Enc+Capitalized editor-ID guess is kept but gated: it returns only vanilla-origin hits, so a mod-owned record can never shortcut past the scan; the scan lost its early exit to compare every same-tier candidate. Explicit verbatim editor IDs from dialogue stay above the safeguard by design; the loaded-cell rung stays first-best-match (no origin check - the loaded instance is what the game itself chose).

Eleventh pass (2026-12-23, user decision): the offer surface was reshaped - the single `PartyFavors` umbrella sub-category (`partyfavors.yaml`, customCategory `partyfavors_followers`) was retired and replaced by three user-named sub-categories: `pf_spawn` (SpawnRabbit + SpawnCreature), `pf_modify` (SetNPCScale + SetNearbyNPCScale) and `pf_send` (SendSubliminalThought). The five leaves kept description, params and gates byte-for-byte and only re-keyed `customCategory`; the three category yamls carry the group gate (each leaf still self-gates). Category descriptions are concrete-verb enumerations because the 0750 dialogue offer footer shows only the category entry (name + description) before the drill-down - the lore-only umbrella description was the missed-in-play failure this fixes (session diagnosis compared it against the SeverActions Camping/Arousal pattern). Kit plumbing: the build bat yaml checks swapped from the retired file to the three new ones (CRLF kept), manifest 0.7.0, kit zip 31 entries; kept copies in temp/ (`partyfavors-umbrella-yaml-retired.yaml`, `extra-follower-commands-kit-0.6.1.zip.bak`).

Twelfth pass (2026-12-23, user decision): the speed powers shipped into `pf_modify` (kit 0.8.0) - `FreezeNPC` (`actions/freezenpc.yaml`), `ResumeNPC` (`actions/resumenpc.yaml`) and the sweeps `FreezeNearbyNPC` / `ResumeNearbyNPC` (`actions/freezenearbynpc.yaml` / `actions/resumenearbynpc.yaml`), all four sharing one pace policy in `ApplySpeedToActor`. Basis: Papyrus stores the `SpeedMult` actor value as percent-of-normal (100 = normal), so the user-approved freeze writes `base x 0.05` (5 on a typical actor, never a literal 0) and resume writes the actor's own base back (`GetBaseActorValue`, never a hardcoded 100). Freeze additionally drops that one body out of every fight (`StopCombat` + `StopCombatAlarm`) so the LLM crew stops swinging at a body their mind no longer wants to fight; resume touches no hostility by user decision - the target's temper is their own. Guard unchanged on all four (the player, teammates and the caster refused; no self case - a self-frozen caster could never be resumed). No new stubs - `SetActorValue`, `GetBaseActorValue`, `StopCombat` and `StopCombatAlarm` are vanilla Actor natives on the kit's proven surface. Manifest 0.8.0, kit zip 35 entries.

Thirteenth pass (2026-12-23, user directives): the sweep actions were renamed plural - `SetNearbyNPCScales`, `FreezeNearbyNPCs`, `ResumeNearbyNPCs` (files `actions/setnearbynpcscales.yaml`, `actions/freezenearbynpcs.yaml`, `actions/resumenearbynpcs.yaml`; yaml name + executionFunctionName, the Papyrus function and trace names and the build-bat checks all followed). Same pass the SendSubliminalThought test phase ended (the user called the send path proven): the standard `TargetForbiddenReason` gate went in at the ACTION 4 call site - the guard the 0.5.0 directive queued for exactly this moment. It refuses the player, the caster and player teammates, so no planting in yourself, in fellow followers or in the player; strangers stay allowed, and the player refusal rides the pack-standard guard deliberately (one place to flip if a player-thought is ever wanted). `sendsubliminalthought.yaml` teaches the new limit everywhere the anyone-may-receive wording stood, the queued thought-param duplicate phrase is removed, and the `pf_send` category description carries the same limit. Manifest 0.9.0, kit zip 35 entries.

Fourteenth pass (2026-12-23, real-machine compile catch): the first real-CK compile since SpawnCreature shipped caught the SpawnCreature local `critter` colliding with the vanilla `Critter.psc` script name - `cannot name a variable or property the same as a known type or script` at the declaration, `critter is not a variable` cascading at the None check, and the logged `Critter.psc(249)` line being that vanilla script's own pre-existing quirk, surfaced only because the collision made the compiler load it. Script-only fix: local renamed `spawnedRef` in `Scripts/Source/PartyFavors_Followers.psc` (actions untouched). The same run type-checked the whole file with no other our-file errors - freeze/resume, the plural sweep renames and the subliminal thought guard all resolved on the real compiler. BUILD.md gained the compile-collision troubleshooting row and a naming-rule bullet. Manifest 0.9.1, kit zip 35 entries.

Fifteenth pass (2026-12-23, user decision): new action `SpawnPerson` (kit 0.10.0, `actions/spawnperson.yaml`) - the person sibling of SpawnCreature. Live play proved the contract split: the model chose None for a bandit through SpawnCreature (beasts-only), so people get their own spawner instead of loosening that text. The word->base logic is identical - `SpawnPerson_Execute` reuses the SAME four-rung ladder, gated like SpawnCreature, with one extra script-side guard refusing a resolved copy of the player base itself (folded editor-ID compare via the proven PO3 `GetFormEditorID`); the loaded-cell rung already skips the player and teammates. pf_spawn's category footer enumerates the third verb. Manifest 0.10.0, kit zip 36 entries.

## Verification plan

1. Live-list audit: dashboard Actions page + MCP, diff against the gap candidates above.
2. Prototype 2–3 Route-1 YAMLs against existing functions; validate and exercise in-game.
3. Only build Route-2 code for commands with no existing function.
4. Regression: after SeverActions or SkyrimNet updates, re-validate our YAMLs (function names may drift).

## Open questions (⚠️)

1. Does `SkyrimNetApi.ExecuteAction` (used by the looped-agent queue) reach these YAML actions? Determines whether queue-follow-through works without the LLM picker.
2. Exact vanilla/framework Papyrus functions available per installed follower framework (AFT/EFM/NFF coverage differs).
3. Whether `customCategory` values need prior registration (`RegisterSubCategory`) to display grouped, or appear as leaf categories automatically.

Sources: `WORKFLOW_ACTIONS.md`, `CONTENT_ROOTS.md`, `SkyrimNetApi.psc`, SeverActions 4.9.2 YAMLs, AgencyEngine external plugin — paths in `README.md`.


## Reference library (sibling folder)

Function-level references live in `extra-follower-commands/`:

- [skyrim-console-commands.md](./extra-follower-commands/skyrim-console-commands.md) — all Skyrim console commands (UESP conversion); console is not reachable from YAML actions without an external SKSE bridge
- [papyrus-vanilla-api.md](./extra-follower-commands/papyrus-vanilla-api.md) — vanilla + SKSE platform headers (the layer follower commands actually compose)
- [papyrus-skyrimnetapi.md](./extra-follower-commands/papyrus-skyrimnetapi.md) — the SkyrimNetApi bridge (registry, events, packages, LLM calls)
- [papyrus-severactions.md](./extra-follower-commands/papyrus-severactions.md) — SeverActions scripts plus the YAML action to script/function cross-reference
- [papyrus-ostimnet.md](./extra-follower-commands/papyrus-ostimnet.md) — OStimNet 2.10.2 and 2.5.7 merged into one annotated reference

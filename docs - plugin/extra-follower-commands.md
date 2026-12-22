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

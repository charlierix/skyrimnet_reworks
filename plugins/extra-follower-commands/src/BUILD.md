# BUILD - extra-follower-commands

Kit -> CK machine (Skyrim SE) -> VR PC (MO2). All bats live in compile\ and pause at the end, so their output stays readable.

## Quick build

Copy the `extra-follower-commands-kit` folder out of the zip onto ck build machine

Run from compile\, in order:

1. `0_compile.bat`
   ends: `[OK] wrote ...out\PartyFavors_Followers.pex`
2. `1_ck_setup.bat`
   ends: `[OK] deployed into the SE install` - it also deletes the previous name's script copies so CK's Add list offers only `PartyFavors_Followers`; an older `Data\Starter.esp` that still carries the old script is replaced with the fresh kit shell - redo Quick build step 3 once
3. `CreationKit.exe`
   - File > Data... > click `Starter.esp` - it sits below the cc* / _ResourcePack.esl block, its status is not Master File - > **Set as Active File** > OK - it loads with no prompts, quest `PartyFavors_QST` is already inside
   - if the list has no Starter.esp row: close CK, run `1_ck_setup.bat`, open CK again - the Data list is built once at launch
   - Object Window > Character > Quest > double-click `PartyFavors_QST` - it already exists, never create a new one
   - Scripts tab > **Add** > `PartyFavors_Followers` > OK - no properties to fill
   - Quest Data tab: **Start Game Enabled** is already ticked - leave it as is
   - File > **Save** - this CK build has no Save As; Save writes your work into `Data\Starter.esp` in place, and `2_build_partyfavors.bat` ships it as `PartyFavors.esp`
4. `2_build_partyfavors.bat`
   ends: `[OK] built ...PartyFavors\`
5. Copy the whole `PartyFavors\` folder to the VR PC into MO2 `mods\` - tick `PartyFavors` + `PartyFavors.esp`
6. In game: create the SkyrimNet NPC group `PartyFavorsEmpowered` and put your people in it - it is the whitelist of which NPCs can see and use these actions (see the next section)
7. In game: dashboard shows `SpawnRabbit` - ask a follower to summon the rabbit

Any red output or crash: send the full output or screenshot back unchanged.

## The PartyFavorsEmpowered group

`PartyFavorsEmpowered` is a SkyrimNet **NPC group** - the whitelist deciding which NPCs ever get offered these powers. SpawnRabbit, SetNPCScale, SetNearbyNPCScale and the `PartyFavors` category itself all gate on `is_in_npc_group(currentActor, "PartyFavorsEmpowered")`, and the bio flavor line checks the same name. No group membership means the actions simply never appear - nothing to configure in game beyond this.

1. On the VR PC open the dashboard (`localhost:8080`) > **NPC Groups**. Create a group named exactly `PartyFavorsEmpowered` - the name is checked verbatim by every yaml and the prompt line, no aliases.
2. Add the NPCs who should carry the powers. Membership is kept per playthrough - re-add people after a new game. Without the dashboard you can also right-click an actor's name in the in-game chat and add them to the group.
3. Coming from the pack's previous name: `REWorksEmpowered` membership does not carry to the new name - create `PartyFavorsEmpowered` and re-add.

## How SetNPCScale targets

The model announces **one person by name** in the action line (`targetName`); the engine binds that name to **a single actor** - the same registry that lists Nearby Actors and resolves dialogue targets. This is engine behavior, proven by SeverActions shipping the identical pattern (`GiveItem_Execute(Actor, Actor, String, Int)` and `TeachSpellTo(Actor, Actor, String)` - dynamic name params bound to Actor script params). Exactly one target per firing - not "everything named that", not a random pick our code controls.

- A camp of twenty rabbits all named `Rabbit`: the engine picks one of them. Which one is engine-internal and undocumented (not ours) - if the wrong critter grows, rename them first: console `prid <ref ID>` then `setactorfullname "Big Bunny"`, and have the model use the names from Nearby Actors.
- Distinct descriptions only help when the display names actually differ - resolution is by name.

## The group sweep (SetNearbyNPCScale)

The engine's name-to-one-actor binding can never express a group as a parameter (see **How SetNPCScale targets**), so the pack ships the sweep as its own power: the caster resizes living NPCs around them in one call - the whole ambush, the tavern crowd, the circling pack.

- Fixed range: the script scans the caster's current cell within the `SWEEP_RADIUS = 3000.0` property (game units, roughly 40 paces - edit the value in `Scripts\Source\PartyFavors_Followers.psc` and rerun the compile to change it). The scan is `Cell.GetNumRefs(43)` / `GetNthRef(i, 43) as Actor` - the exact pattern shipped Papyrus (SeverActions) already proves on this compile surface.
- Optional name filter: give the model one word fragment and only people whose **base name contains it** resize. Matching is a case-insensitive contains check on `GetLeveledActorBase().GetName()` - `'bandit'` catches `Bandit Outlaw`, `Bandit Chief`, `Bandit Thug`. The filter is a plain string param the engine passes through literally (the GiveItem `'item'` precedent, same transport, never entity-bound to a person), so it cannot be mis-resolved; a wrongly worded filter simply matches nobody - every mismatch traces as `skipped by name filter - <name>` in the papyrus log, which makes wording mistakes easy to see. Empty or omitted filter sweeps everyone.
- The base name is checked, not whatever a UI overlay shows; actors whose base name is empty never match a non-empty fragment.
- Skipped by the script: the caster, the player, player teammates, dead or disabled actors, and anyone out of range or failing the name filter. Guard skips log `skipped - <reason>`; the run ends with a `sweep done - counted <N>, scaled <M>` summary (counted = actor refs seen in the cell, scaled = actually resized).
- Same size policy as the single power - both resize actions call one shared `ApplyScaleToActor`, so the 0..4.0 range and the proportional 0..1 shrink behave identically per actor.
- Cannot skip empowered companions by group: Papyrus cannot read SkyrimNet NPC groups, so fellow `PartyFavorsEmpowered` members in range are swept too - the name filter is the only precise carve-out (name your companions so a fragment sweep misses them), otherwise distance. The action text keeps the caster careful.
- Mid-fight is allowed and expected (no combat gate - same decision as the single power).

## Why Starter.esp

AE-era CK refuses base-game masters as the active file - the Data dialog preselects `Skyrim.esm` at the top - and it does not reliably list empty plugins: an earlier empty Starter produced the `Form counts don't match` prompt, then vanished from the list. So the kit ships a complete, known-good file to activate instead: `Starter.esp` is the quest shell CK itself saved in the first build - quest `PartyFavors_QST` (the shell was re-EDIDed from the pack's previous name on 2026-12-22; identical otherwise), Start Game Enabled already ticked, script not attached, zero masters. It lists reliably and loads with no prompts, so step 3 is only: set active, add the script, File > Save - CK 1.7.x has no Save As, Save writes `Data\Starter.esp` in place and the build bat ships it as `PartyFavors.esp`. The kit never ships the final esp - it is CK-authored every build.

## What the bats do

| bat | job |
|---|---|
| `0_compile.bat` | offline Papyrus compile; auto-locates vanilla sources + flags anywhere under the SE folder; sanity-checks the 9 vanilla sources and the 11 kit stubs (incl. `StringUtil.psc`); prints `[OK]` only when the .pex really exists |
| `1_ck_setup.bat` | deploys the compiled pex, the script source + the StorageUtil, StringUtil and PO3 stubs into BOTH candidate source folders, installs or refreshes Starter.esp - refresh is skipped only when your Data copy already carries the attached script - and clears the previous name's script copies; warns if CK is running, the Data list is built once at launch |
| `2_build_partyfavors.bat` | takes your step-3 save - `Data\Starter.esp` (what File > Save writes) or `Data\PartyFavors.esp` - and ships it as `PartyFavors.esp`; validates quest + script and every kit piece BEFORE deleting anything, then wipes and rebuilds `kit\PartyFavors\` from whole branches |

## Verify - step 7

- Dashboard > Actions shows `SpawnRabbit`, `SetNPCScale` and `SetNearbyNPCScale` under the `PartyFavors` sub-category, and `PartyFavors` itself as an entry of its own - all gated to the group.
- The rabbit unloads when its cell unloads - no save bloat.
- SetNPCScale: ask a follower to enlarge or shrink someone - **including whatever is currently fighting them** (combat targets are allowed on purpose; the caster may be mid-fight too). Caller-facing sizes run **0 (shin-height bottom) .. 4.0 (colossal)** and are pre-clamped to that range first. The band 0..1 shrinks **proportionally**: 0 is 0.4 real scale hitting for 0.05x, 1 is normal (1.0 / 1.0x), and both scale and damage ride one straight line in between - no floor clamp, in-between sizes stay meaningful. Above 1 the size is literal and the damage multiplier equals it.
- SetNearbyNPCScale: ask a follower to resize everyone around them - mid-fight fine, one size for all, same proportional policy per actor. With a fragment (`bandit`) only matching names resize. The papyrus log names the outcome (`sweep done - counted <N>, scaled <M>`) and every name-filter miss; the caster's crew is only spared by standing apart or by being filtered out (the sweep cannot read SkyrimNet groups).
- Target resolution: one named actor per firing for the single power - see **How SetNPCScale targets** above for the rabbit-camp case and the rename workaround.
- The target guard is script-side: naming the player, the caster or a player teammate is refused - papyrus log `PartyFavors_Followers.SetNPCScale_Execute: refused - <reason>`. "Never another empowered companion" lives in the action text (Papyrus cannot read SkyrimNet NPC groups).
- After any load-order change: SkyrimNet MCP - quest `PartyFavors_QST`, script `PartyFavors_Followers`, function `InvalidateForm`, args `["EncHare"]` - then spawn again.

## Adding future actions

- Script change: edit the `.psc` in kit `Scripts\Source\` -> `0_compile.bat` -> rerun the other bats.
- New action: YAML into kit `SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\`; `executionFunctionName` and the `parameterMapping` count must match the function exactly. Three shipped examples: `spawnrabbit.yaml` (speaker only), `setnpcscale.yaml` (speaker + dynamic target actor + optional dynamic float with a default) and `setnearbynpcscale.yaml` (speaker + two optional dynamics - the script-side cell sweep with the optional name filter).
- Hard rule: no hardcoded form IDs anywhere - everything resolves through `ResolveForm` (per-save cache -> po3 editor-ID lookup).
- Compile-surface rule: script code may only use functions already proven by a previous compile - vanilla basics (Quest, Game, Cell, Actor, ActorBase, ObjectReference, Form, Debug, ...) plus the kit shipped stubs (StorageUtil, PO3_SKSEFunctions, StringUtil, ...). Anything else (e.g. GetDisplayName from other mods' extended headers) fails the vanilla-source compile with "not a function or does not exist".
- Category: shipped and registered - `partyfavors.yaml` in the kit actions folder defines the `PartyFavors` sub-category (customCategory `partyfavors_followers`), the same declarative pattern SeverActions uses for its Furniture/Items folders. SpawnRabbit, SetNPCScale and SetNearbyNPCScale nest there. A sibling action: same yaml shape, same customCategory, joins the category automatically. Never aim customCategory at a category no yaml defines.
- Ability teaching is automatic - see "How followers learn their powers" below.
- The YAML description is the only ability text - write it second person and tight.

## How followers learn their powers

Nothing to author per action: SkyrimNet embeds eligible actions into the dialogue prompt itself. The teaching block lives in the cached system message (`0750_embedded_actions` inside `[ cache ]`) - format rules plus every eligible action, its name and its description - and each prompt ends with the names available right now. It grows with every new action YAML and reads descriptions from those YAMLs. Eligibility applies before rendering, so a `PartyFavorsEmpowered` member sees the PartyFavors abilities and nobody else does.

Keep YAML descriptions teachable:
- address the follower - "you conjure...", never "the follower conjures..."
- tight - no wall of text, context is already full
- situational limits like "not mid-combat" live in eligibilityRules, never in text

Members also get one flavor line in their bio, shipped by this kit:
`SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\prompts\submodules\character_bio\0350_partyfavors_empowered.prompt`
- gate: `is_in_npc_group(npc.UUID, "PartyFavorsEmpowered")` - `npc.UUID` is case-sensitive
- shows under dashboard > Prompts after loading in game

No custom `[ cache ]` block in dialogue_response.prompt:
- the engine parses only `ACTION:` lines - a `[SpawnRabbit]` token would never fire, and square brackets in speech are reserved for voice-performance tags
- hand prompt edits keep the old uncached layout and die on the next SkyrimNet update; SkyrimNet's own 0750 also beats any plugin override of it
- if editing your overlay copy anyway: the closer `[ end cache ]` is correct, the variable is `npc.UUID` - lowercase `npc.uuid` is an unknown-variable render error - and after the rename the category fires as `ACTION: PartyFavors PARAMS: {...}`, never the old name

With the `PartyFavors` category registered (see Adding future actions), the category enters the dialogue offer list natively - fire the category with intent - `ACTION: PartyFavors PARAMS: {"intent": "summon a rabbit beside you"}` - and the engine drills down into the category where SpawnRabbit, SetNPCScale or SetNearbyNPCScale is chosen, the same two-step flow SeverActions uses (Furniture -> SA_FURNITURE). A hand cache block must teach the category invocation, not the child, or the parser refuses the reply with 'not found in eligible actions list'. A child yaml without the customCategory line becomes a top-level action that fires directly; all three shipped actions are deliberately nested so the group whitelist gates them.

## Troubleshooting

| symptom | fix |
|---|---|
| bat window closes instantly | open `compile\` in a cmd window and run it there; current bats pause, so this only happens mid-crash |
| `Starter.esp` missing from the Data list | rerun `1_ck_setup.bat` - it installs the shell fresh unless your copy already carries the attached script - then fully close and reopen CK; the Data list is built once at launch |
| CK shows a `Form counts don't match` prompt on Starter.esp | that was the old empty Starter - re-extract the current zip, rerun `1_ck_setup.bat`, relaunch CK; this shell loads clean |
| Data dialog: `Base game master files cannot be set as the active file.` | a Master File row had the click or focus - the dialog preselects `Skyrim.esm` at the top; click the exact `Starter.esp` row below the cc* block |
| Add shows `unknown type Form` / `Quest` errors when saving | rerun `1_ck_setup.bat` - it bridges the vanilla sources into `Data\Scripts\Source` when they live only in `Data\Source\Scripts` - still failing, screenshot back |
| Add list still offers `REWorks_Followers` or the old quest name | rerun `1_ck_setup.bat` - it deletes the previous name's script copies; a stray file surviving, delete `Data\Scripts\Source\REWorks_Followers.psc` by hand |
| build: `no esp with the script attached in the SE Data folder` | if you upgraded from the pack's previous name: rerun `1_ck_setup.bat` (it replaces an old `Data\Starter.esp`), then redo Quick build step 3 and Save; otherwise the Add was skipped - finish step 3 and rerun |
| no Save As in the File menu | normal in CK 1.7.x - File > Save writes your work into `Data\Starter.esp` in place, and the build bat ships it as `PartyFavors.esp` |
| Save and Push Plugin to PC | an online-publishing feature (Bethesda.net) - not needed; plain File > Save is all this kit needs |
| compile: `no .flg flags file found` | extract the flags file from the CK package, drop anywhere under the SE folder |
| compile: `no Quest.psc ... found` | the CK sources archive (e.g. `Scripts.rar`) is not extracted - unpack into the SE folder, rerun |
| compile: `PapyrusCompiler.exe not found` | install moved - edit `CKROOT` at the top of each bat |
| compile: `StringUtil does not exist` / the pex misses its functions | the kit ships the `StringUtil` stub now - re-extract the current zip and rerun `0_compile.bat`; `1_ck_setup.bat` deploys it with the other stubs |
| `1_ck_setup.bat` / `2_build_partyfavors.bat`: `[FAIL] missing pieces` | usually `compile\out\` missing - run `0_compile.bat` first |
| `1_ck_setup.bat`: `[FAIL] SE Data folder not found` | edit `CKROOT` at the top of the bat |
| build: esp has no `PartyFavors_QST` / script | you saved a blank or skipped the Add - redo step 3 |
| Add list has no `PartyFavors_Followers` | rerun `1_ck_setup.bat`; still missing -> screenshot back |
| Add-OK crashes | relaunch CK and retry the Add once; if it keeps crashing, Save the quest without the script and send that `Data\Starter.esp` back - A0 has a byte-level attach as a last resort |
| nothing in the dashboard | `PartyFavors\` copied to VR `mods\`? `PartyFavors` + `PartyFavors.esp` ticked? `PartyFavorsEmpowered` group exists and has members (step 6)? |
| action used, no rabbit (engine side) | search `SkyrimNet.log` in `Documents\My Games\Skyrim VR\SKSE\` for `SpawnRabbit` / `SetNPCScale` / `SetNearbyNPCScale` and `ActionSelectorEmbedded` - `Successfully parsed action` = dispatched, `Filtered out action line` = a line the parser dropped, `not found in eligible actions list` = the offer list never contained it; the `Actions you can take now:` footer in the rendered prompt is that list |
| action parsed but nothing happened (script side) | papyrus log `Documents\My Games\Skyrim VR\Logs\Script\papyrus.0.log` (needs `[Papyrus] bEnableLogging=1` in Skyrim.ini), search `PartyFavors_Followers` - `called` = dispatch reached the script, the next trace names the stop point, `OK - ...` / `sweep done - ...` = it worked |
| sweep resized fewer than expected | expected skips: the caster, the player, player teammates, dead/disabled, out-of-range (radius is `SWEEP_RADIUS = 3000.0`, ~40 paces) and - with a fragment given - names not containing it; every skip (incl. `skipped by name filter - <name>`) traces in the log; the counted-vs-scaled summary covers the rest |
| sweep hit someone by surprise (no filter given) | empty or omitted nameFilter matches everyone in range by design - name the fragment (`bandit`) for targeted sweeps |
| filter matched nobody / the wrong people | it is literal text: check the exact wording the model sent (the `skipped by name filter - <name>` traces show the names it saw); the filter matches on the BASE name, not dashboard display strings |
| SetNPCScale refused with a log reason | working as designed: the script refuses the player, the caster and player teammates; combat targets are allowed on purpose |
| scaled the wrong critter (camp of rabbits, same-named actors) | the engine binds announced names to one actor - see **How SetNPCScale targets**; rename with console `prid` + `setactorfullname` and use the new names |
| scale looked wrong, no error | the input is pre-clamped to 0..4.0 first (negatives land on 0 = shin height), then 0..1 remaps proportionally onto 0.4..1.0 real scale with 0.05..1.0x damage; over 4.0 clamps to 4.0 - the papyrus log names the clamp |
| never offered to anyone | at startup `SkyrimNet.log` must list `Cached action 'PartyFavors' from actions/partyfavors.yaml`, `Cached action 'SpawnRabbit' from actions/spawnrabbit.yaml`, `Cached action 'SetNPCScale' from actions/setnpcscale.yaml` and `Cached action 'SetNearbyNPCScale' from actions/setnearbynpcscale.yaml` - a missing line means that file did not deploy; also check the group gate - no `PartyFavorsEmpowered` membership, no offer |
| wrong critter after load-order change | `InvalidateForm ["EncHare"]`, then respawn |
| compile: `GetDisplayName is not a function or does not exist` | a script line used a function outside the vanilla sources + kit stubs - it belongs to another mod's extended headers, so cut it and re-run 0_compile.bat - a fixed-string trace is fine |

## History

The original `BUILD.md` / `BUILD2.md` guides (the retired VR-CK flow, before this guide took the `BUILD.md` name) are superseded and were deleted 2026-12-20. The byte-attached esp shipped in earlier kits never worked in game - 2026-12-19 - so the esp is CK-authored from now on; the attach tool stays in the repo as history only.

2026-12-22: the pack is renamed `REWorks` -> `PartyFavors` (shipped esp `PartyFavors.esp`, quest `PartyFavors_QST` - the Starter shell re-EDIDed - script `PartyFavors_Followers`, category `PartyFavors` / customCategory `partyfavors_followers`, whitelist group `PartyFavorsEmpowered`, bio prompt `0350_partyfavors_empowered.prompt`). New action `SetNPCScale`: rescales one NPC with `ObjectReference.SetScale` and leans the target's damage output on actor value `AttackDamageMult` - 0.4 -> a 0.05x multiplier, a straight line up to 1.0 -> 1.0, above 1.0 the multiplier equals the scale. Script-side target guard `TargetForbiddenReason` refuses the player, the caster and player teammates; `BUILD.md` gained the `PartyFavorsEmpowered` whitelist step (step 6).

2026-12-22 (second pass, after play feedback): SetNPCScale allows combat targets on purpose - the script-side `IsInCombat` refusal AND the caster-side `is_in_combat` eligibility gate were both removed (shrinking what you fight is a desired use; SpawnRabbit keeps its no-combat gate). Caller-facing scale range restated as 0..2.5, with 0 meaning the script's 0.4 applied floor - the caller never sees the floor. Targeting documented: the engine binds the announced name to a single actor (`targetName` -> Actor, the GiveItem/TeachSpellTo pattern); same-named critters cannot be told apart by name - `prid` + `setactorfullname` rename workaround. Manifest 0.2.1, kit re-certified.

2026-12-22 (third pass, after play feedback): the 0.4 floor clamp is gone - the caller-facing input is pre-clamped to 0..2.5 first (negatives land on 0; the console's negative-scale weirdness stays unreachable), and the band 0..1 shrinks proportionally onto 0.4..1.0 real scale with damage riding the same straight line (0 -> 0.4 / 0.05x, 1 -> 1.0 / 1.0x); above 1 unchanged - literal size, damage equals it. Manifest 0.2.2, kit re-certified.

2026-12-22 (fourth pass, user use case "scale all bandits in range"): shipped the group sweep as its own action instead of extra params on SetNPCScale - the engine binds announced names to one actor, so a group can never be a name parameter, and the pack now has two crisp resize contracts that share ONE size policy (`ApplyScaleToActor`). `SetNearbyNPCScale_Execute` scans the caster's cell (`Cell.GetNumRefs(43)` / `GetNthRef(i, 43) as Actor`, the SeverActions-proven pattern) within a fixed `SWEEP_RADIUS` property (1800 game units), skips caster/player/player teammates/dead/disabled/out-of-range per candidate, logs guard skips and a counted/scaled summary (first numeric trace concat via `as string` casts - if 0_compile flags the cast, cut it and keep the fixed summary line). Empowered companions nearby cannot be excluded (no group query); no combat gate - sweeps are expected mid-fight. New yaml `actions/setnearbynpcscale.yaml`, build bat wired for it, manifest 0.3.0, kit re-certified (23 entries).

2026-12-22 (fifth pass, user tweaks): scale cap raised 2.5 -> 4.0 (colossal; input pre-clamped to 0..4.0 first), sweep radius 1800 -> 3000 (`SWEEP_RADIUS = 3000.0` - better for a full bandit camp), and the sweep gained an optional name filter: a literal string param (`dynamic` with a Papyrus string type - the GiveItem 'item' transport precedent, the engine passes the words through unchanged and never entity-binds them) that the script checks as a case-insensitive contains on each candidate's BASE name (`GetLeveledActorBase().GetName()` - the vanilla surface; `GetDisplayName` stays banned), with both strings ASCII-folded in-script before `StringUtil.Find`, so case behavior never depends on the runtime fork. Kit ships a third stub, `compile\stubs\StringUtil.psc` (verbatim GamePlugin-platform declarations; the natives come from SKSE itself at runtime, proven live in shipped scripts) - `0_compile` sanity-checks it and `1_ck_setup` deploys it. Manifest 0.4.0, kit re-certified (24 entries).

# BUILD - extra-follower-commands

Kit -> CK machine (Skyrim SE) -> VR PC (MO2). All bats live in compile\ and pause at the end, so their output stays readable.

## Quick build

Copy the `extra-follower-commands-kit` folder out of the zip onto ck build machine

Run from compile\, in order:

1. `0_compile.bat`
   ends: `[OK] wrote ...out\REWorks_Followers.pex`
2. `1_ck_setup.bat`
   ends: `[OK] deployed into the SE install`
3. `CreationKit.exe`
   - File > Data... > click `Starter.esp` - it sits below the cc* / _ResourcePack.esl block, its status is not Master File - > **Set as Active File** > OK - it loads with no prompts, quest `REWorks_QST` is already inside
   - if the list has no Starter.esp row: close CK, run `1_ck_setup.bat`, open CK again - the Data list is built once at launch
   - Object Window > Character > Quest > double-click `REWorks_QST` - it already exists, never create a new one
   - Scripts tab > **Add** > `REWorks_Followers` > OK - no properties to fill
   - Quest Data tab: **Start Game Enabled** is already ticked - leave it as is
   - File > **Save** - this CK build has no Save As; Save writes your work into `Data\Starter.esp` in place, and `2_build_reworks.bat` ships it as `REWorks.esp`
4. `2_build_reworks.bat`
   ends: `[OK] built ...REWorks\`
5. Copy the whole `REWorks\` folder to the VR PC into MO2 `mods\` - tick `REWorks` + `REWorks.esp`
6. In game: dashboard shows `SpawnRabbit` - ask a follower to summon the rabbit

Any red output or crash: send the full output or screenshot back unchanged.

## Why Starter.esp

AE-era CK refuses base-game masters as the active file - the Data dialog preselects `Skyrim.esm` at the top - and it does not reliably list empty plugins: an earlier empty Starter produced the `Form counts don't match` prompt, then vanished from the list. So the kit ships a complete, known-good file to activate instead: `Starter.esp` is the quest shell CK itself saved in the first build - quest `REWorks_QST`, Start Game Enabled already ticked, script not attached, zero masters. It lists reliably and loads with no prompts, so step 3 is only: set active, add the script, File > Save - CK 1.7.x has no Save As, Save writes `Data\Starter.esp` in place and the build bat ships it as `REWorks.esp`. The kit never ships the final esp - it is CK-authored every build.

## What the bats do

| bat | job |
|---|---|
| `0_compile.bat` | offline Papyrus compile; auto-locates vanilla sources + flags anywhere under the SE folder; prints `[OK]` only when the .pex really exists |
| `1_ck_setup.bat` | deploys the compiled pex, the script source + the StorageUtil and PO3 stubs into BOTH candidate source folders, and installs or refreshes Starter.esp - refresh is skipped only when your Data copy already carries the attached script; warns if CK is running, the Data list is built once at launch |
| `2_build_reworks.bat` | takes your step-3 save - `Data\Starter.esp` (what File > Save writes) or `Data\REWorks.esp` - and ships it as `REWorks.esp`; validates quest + script and every kit piece BEFORE deleting anything, then wipes and rebuilds `kit\REWorks\` from whole branches |

## Verify - step 6

- Dashboard > Actions shows `SpawnRabbit` under the `REWorks` sub-category, and `REWorks` itself as an entry of its own - both gated to the group.
- The rabbit unloads when its cell unloads - no save bloat.
- After any load-order change: SkyrimNet MCP - quest `REWorks_QST`, script `REWorks_Followers`, function `InvalidateForm`, args `["EncHare"]` - then spawn again.

## Adding future actions

- Script change: edit the `.psc` in kit `Scripts\Source\` -> `0_compile.bat` -> rerun the other bats.
- New action: YAML into kit `SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\actions\`; `executionFunctionName` and the `parameterMapping` count must match the function exactly.
- Hard rule: no hardcoded form IDs anywhere - everything resolves through `ResolveForm` (per-save cache -> po3 editor-ID lookup).
- Compile-surface rule: script code may only use functions already proven by a previous compile - vanilla basics (Quest, Actor, ObjectReference, Form, Debug, Game, ...) plus the kit shipped stubs (StorageUtil, PO3_SKSEFunctions, ...). Anything else (e.g. GetDisplayName from other mods' extended headers) fails the vanilla-source compile with "not a function or does not exist".
- Category: shipped and registered - the category yaml `reworks.yaml` in the kit actions folder defines the `REWorks` sub-category (customCategory `reworks_followers`), the same declarative pattern SeverActions uses for its Furniture/Items folders. SpawnRabbit nests there. A sibling action: same yaml shape, same customCategory, joins the category automatically. Never aim customCategory at a category no yaml defines.
- Ability teaching is automatic - see "How followers learn their powers" below.
- The YAML description is the only ability text - write it second person and tight.

## How followers learn their powers

Nothing to author per action: SkyrimNet embeds eligible actions into the dialogue prompt itself. The teaching block lives in the cached system message (`0750_embedded_actions` inside `[ cache ]`) - format rules plus every eligible action, its name and its description - and each prompt ends with the names available right now. It grows with every new action YAML and reads descriptions from those YAMLs. Eligibility applies before rendering, so a `REWorksEmpowered` member sees the REWorks abilities and nobody else does.

Keep YAML descriptions teachable:
- address the follower - "you conjure...", never "the follower conjures..."
- tight - no wall of text, context is already full
- situational limits like "not mid-combat" live in eligibilityRules, never in text

Members also get one flavor line in their bio, shipped by this kit:
`SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\prompts\submodules\character_bio\0350_reworks_empowered.prompt`
- gate: `is_in_npc_group(npc.UUID, "REWorksEmpowered")` - `npc.UUID` is case-sensitive
- shows under dashboard > Prompts after loading in game

No custom `[ cache ]` block in dialogue_response.prompt:
- the engine parses only `ACTION:` lines - a `[SpawnRabbit]` token would never fire, and square brackets in speech are reserved for voice-performance tags
- hand prompt edits keep the old uncached layout and die on the next SkyrimNet update; SkyrimNet's own 0750 also beats any plugin override of it
- if editing your overlay copy anyway: the closer `[ end cache ]` is correct, and the variable is `npc.UUID` - lowercase `npc.uuid` is an unknown-variable render error

With the `REWorks` category registered (see Adding future actions), the category enters the dialogue offer list natively - proven 2026-12-20 21:34: `Cached action 'REWorks' from actions/reworks.yaml` at startup and `REWorks` in the footer between Items and Magic. Nested child actions are never listed or fired directly - the offer list carries the category only (hundreds of eligible SeverActions children never appear in the footer; their categories do), so fire the category with intent - `ACTION: REWorks PARAMS: {"intent": "summon a rabbit beside you"}` - and the engine drills down into the category where SpawnRabbit is chosen, the same two-step flow SeverActions uses (Furniture -> SA_FURNITURE). A hand cache block must teach the category invocation, not the child, or the parser refuses the reply with 'not found in eligible actions list'. A child yaml without the customCategory line becomes a top-level action that fires directly, like SetNPCScale does.

## Troubleshooting

| symptom | fix |
|---|---|
| bat window closes instantly | open `compile\` in a cmd window and run it there; current bats pause, so this only happens mid-crash |
| `Starter.esp` missing from the Data list | rerun `1_ck_setup.bat` - it installs the shell fresh unless your copy already carries the attached script - then fully close and reopen CK; the Data list is built once at launch |
| CK shows a `Form counts don't match` prompt on Starter.esp | that was the old empty Starter - re-extract the current zip, rerun `1_ck_setup.bat`, relaunch CK; this shell loads clean |
| Data dialog: `Base game master files cannot be set as the active file.` | a Master File row had the click or focus - the dialog preselects `Skyrim.esm` at the top; click the exact `Starter.esp` row below the cc* block |
| Add shows `unknown type Form` / `Quest` errors when saving | rerun `1_ck_setup.bat` - it bridges the vanilla sources into `Data\Scripts\Source` when they live only in `Data\Source\Scripts` - still failing, screenshot back |
| build: `no esp with the script attached in the SE Data folder` | the Add was not saved yet - in CK: set `Starter.esp` active, check the quest Scripts tab lists `REWorks_Followers`, File > Save, rerun |
| no Save As in the File menu | normal in CK 1.7.x - File > Save writes your work into `Data\Starter.esp` in place, and the build bat ships it as `REWorks.esp` |
| Save and Push Plugin to PC | an online-publishing feature (Bethesda.net) - not needed; plain File > Save is all this kit needs |
| compile: `no .flg flags file found` | extract the flags file from the CK package, drop anywhere under the SE folder |
| compile: `no Quest.psc ... found` | the CK sources archive (e.g. `Scripts.rar`) is not extracted - unpack into the SE folder, rerun |
| compile: `PapyrusCompiler.exe not found` | install moved - edit `CKROOT` at the top of each bat |
| `1_ck_setup.bat` / `2_build_reworks.bat`: `[FAIL] missing pieces` | usually `compile\out\` missing - run `0_compile.bat` first |
| `1_ck_setup.bat`: `[FAIL] SE Data folder not found` | edit `CKROOT` at the top of the bat |
| build: esp has no `REWorks_QST` / script | you saved a blank or skipped the Add - redo step 3 |
| Add list has no `REWorks_Followers` | rerun `1_ck_setup.bat`; still missing -> screenshot back |
| Add-OK crashes | relaunch CK and retry the Add once; if it keeps crashing, Save the quest without the script and send that `Data\Starter.esp` back - A0 has a byte-level attach as a last resort |
| nothing in the dashboard | `REWorks\` copied to VR `mods\`? `REWorks` + `REWorks.esp` ticked? |
| action used, no rabbit (engine side) | search `SkyrimNet.log` in `Documents\My Games\Skyrim VR\SKSE\` for `SpawnRabbit` and `ActionSelectorEmbedded` - `Successfully parsed action` = dispatched, `Filtered out action line` = a line the parser dropped, `not found in eligible actions list` = the offer list never contained it; the `Actions you can take now:` footer in the rendered prompt is that list |
| action parsed but no rabbit (script side) | papyrus log `Documents\My Games\Skyrim VR\Logs\Script\papyrus.0.log` (needs `[Papyrus] bEnableLogging=1` in Skyrim.ini), search `REWorks_Followers` - `called for follower ...` = dispatch reached the script, the next trace names the stop point, `OK - placed ...` = it worked |
| never offered to anyone | at startup `SkyrimNet.log` must list `Cached action 'REWorks' from actions/reworks.yaml` and `Cached action 'SpawnRabbit' from actions/spawnrabbit.yaml` - a missing line means that file did not deploy |
| wrong critter after load-order change | `InvalidateForm ["EncHare"]`, then respawn |
| compile: `GetDisplayName is not a function or does not exist` | a script line used a function outside the vanilla sources + kit stubs - it belongs to another mod's extended headers, so cut it and re-run 0_compile.bat - a fixed-string trace is fine |

## History

The original `BUILD.md` / `BUILD2.md` guides (the retired VR-CK flow, before this guide took the `BUILD.md` name) are superseded and were deleted 2026-12-20. The byte-attached esp shipped in earlier kits never worked in game - 2026-12-19 - so the esp is CK-authored from now on; the attach tool stays in the repo as history only.

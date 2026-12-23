# Compile kit - what this folder does

`0_compile.bat` compiles `..\Scripts\Source\PartyFavors_Followers.psc` without opening Creation Kit, targeting the Skyrim SE install on the Creation Kit machine:

    CKROOT=D:\SteamLibrary\steamapps\common\Skyrim Special Edition   (edit the top of the bat if moved)

For a Steam SE install the standalone compiler lives in the game root. The vanilla Papyrus sources and the flags file are **auto-located** - typical spots `Data\Scripts\Source` and `Data\Source\Scripts`, otherwise a full `Quest.psc` search under the SE folder - and the bat prints what it picked (`vanilla src : ...`).

Renamed with the pack, 2026-12-22: everything compiles and deploys under the `PartyFavors` names now; `1_ck_setup.bat` removes the previous name's script copies so CK's Add dialog stays unambiguous.

## Why stubs/ exists

| stub declaration | runtime implementation (VR PC) |
|---|---|
| `StorageUtil.psc` | PapyrusUtil |
| `PO3_SKSEFunctions.psc` | powerofthree's Papyrus Extender |
| `StringUtil.psc` | SKSE itself |
| `SkyrimNetApi.psc` | SkyrimNet (this pack ships as a SkyrimNet content bundle, so the SKSE plugin is already installed) |
| `Cell.psc` | SKSE itself - full compile shadow: GetNumRefs / GetNthRef on Cell |
| `Form.psc` | SKSE itself - full compile shadow: GetName on Form (ActorBase inherits it) |

Compile-time only: the compiler just needs the signatures. At runtime the real implementations come from the SKSE plugins on the VR PC (the `StringUtil` natives ship inside SKSE and are proven live in shipped scripts - SeverActions and OStimNet call them in game), and these are requirements SkyrimNet itself already carries - nothing new to install for this mod.

The other 8 stubs (ColorForm, ArmorAddon, FootstepSet, LightingTemplate, MaterialObject, SoundDescriptor, Art, Debris) are vanilla type declarations. A full SE install already ships real sources for them; they are kept so the kit also compiles against bare CK installs, and identical signatures shadow nothing.

Two stubs are FULL compile shadows, not bare declarations: `Cell.psc` and `Form.psc` are verbatim copies of the GamePlugin headers archive (the SKSE-era script set). The vanilla CK sources never declared the SKSE-era natives this pack uses - `Cell.GetNumRefs`, `Cell.GetNthRef`, `Form.GetName` (caught by the first real-machine compile, 2026-12-22) - so `0_compile.bat` imports the stub folder FIRST (shadows beat the machine's vanilla copies) and `1_ck_setup.bat` copies them into the machine's source folders only when the machine copy lacks the function (findstr marker checks for `GetNumRefs` / `GetName`; an already-extended or hand-customized file is never overwritten, a missing file is installed). At runtime the natives come from SKSE itself - the same provenance as StringUtil - proven live in shipped scripts (SeverActions' cell scans, SkyrimNet's own RealNamesChange.psc).

## How the bat works

1. checks `%CKROOT%\Papyrus Compiler\PapyrusCompiler.exe` exists
2. locates the vanilla Papyrus source folder (known SE CK layouts first, then a full `Quest.psc` search under the SE install)
3. locates the flags file (beside the sources first, then either `TESV_Papyrus_Flags.flg` or `TESV_PapyrusFlags.flg` anywhere under the SE install)
4. sanity-checks the 9 vanilla sources in the located folder (incl. `Cell.psc` - the group sweep scans the caster's cell, also shipped as a compile shadow below) and the 14 stubs
5. compiles to `out\PartyFavors_Followers.pex` and prints `[OK]` only when the .pex really exists - `PapyrusCompiler.exe` exits with code 0 even on failure
6. any `[FAIL]` names the exact problem - send the full output back unchanged

(The sanity list now includes `Game.psc` - the SetNPCScale target guard uses `Game.GetPlayer()`.)

## Flags file

Steam's Creation Kit package ships `TESV_Papyrus_Flags.flg` (some installs spell it `TESV_PapyrusFlags.flg`; both accepted). If no `.flg` exists anywhere under CKROOT, extract one from the CK package.

## After a successful compile

1. `1_ck_setup.bat` - deploys the pex, script source, stubs and Starter.esp into the SE install (and clears the previous name's script copies)
2. author `PartyFavors.esp` in CK - see `..\BUILD.md` Quick build step 3
3. `2_build_partyfavors.bat` - assembles `..\PartyFavors\` into the complete MO2 mod folder

## CK's script source

`1_ck_setup.bat` already deploys the script source plus the StorageUtil / StringUtil / PO3 / SkyrimNetApi stubs plus the Cell / Form compile shadows (marker-guarded) into both candidate source folders - `Data\Scripts\Source` and `Data\Source\Scripts` - so CK's Add dialog can find and compile without manual copying.

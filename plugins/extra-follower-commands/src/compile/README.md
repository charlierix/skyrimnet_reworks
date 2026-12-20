# Compile kit - what this folder does

`0_compile.bat` compiles `..\Scripts\Source\REWorks_Followers.psc` without opening Creation Kit, targeting the Skyrim SE install on the Creation Kit machine:

    CKROOT=D:\SteamLibrary\steamapps\common\Skyrim Special Edition   (edit the top of the bat if moved)

For a Steam SE install the standalone compiler lives in the game root. The vanilla Papyrus sources and the flags file are **auto-located** - typical spots `Data\Scripts\Source` and `Data\Source\Scripts`, otherwise a full `Quest.psc` search under the SE folder - and the bat prints what it picked (`vanilla src : ...`).

## Why stubs/ exists

| stub declaration | runtime implementation (VR PC) |
|---|---|
| `StorageUtil.psc` | PapyrusUtil |
| `PO3_SKSEFunctions.psc` | powerofthree's Papyrus Extender |

Compile-time only: the compiler just needs the signatures. At runtime the real implementations come from the two SKSE plugins on the VR PC, and both are already required by SkyrimNet itself - nothing new to install for this mod.

The other 8 stubs (ColorForm, ArmorAddon, FootstepSet, LightingTemplate, MaterialObject, SoundDescriptor, Art, Debris) are vanilla type declarations. A full SE install already ships real sources for them; they are kept so the kit also compiles against bare CK installs, and identical signatures shadow nothing.

## How the bat works

1. checks `%CKROOT%\Papyrus Compiler\PapyrusCompiler.exe` exists
2. locates the vanilla Papyrus source folder (known SE CK layouts first, then a full `Quest.psc` search under the SE install)
3. locates the flags file (beside the sources first, then either `TESV_Papyrus_Flags.flg` or `TESV_PapyrusFlags.flg` anywhere under the SE install)
4. sanity-checks the 7 vanilla sources in the located folder and the 10 stubs
5. compiles to `out\REWorks_Followers.pex` and prints `[OK]` only when the .pex really exists - `PapyrusCompiler.exe` exits with code 0 even on failure
6. any `[FAIL]` names the exact problem - send the full output back unchanged

## Flags file

Steam's Creation Kit package ships `TESV_Papyrus_Flags.flg` (some installs spell it `TESV_PapyrusFlags.flg`; both accepted). If no `.flg` exists anywhere under CKROOT, extract one from the CK package.

## After a successful compile

1. `1_ck_setup.bat` - deploys the pex, script source, stubs and Starter.esp into the SE install
2. author `REWorks.esp` in CK - see `..\BUILD3.md` Quick build step 3
3. `2_build_reworks.bat` - assembles `..\REWorks\` into the complete MO2 mod folder

## CK's script source

`1_ck_setup.bat` already deploys the script source plus the StorageUtil / PO3 stubs into both candidate source folders - `Data\Scripts\Source` and `Data\Source\Scripts` - so CK's Add dialog can find and compile without manual copying.

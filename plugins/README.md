# plugins — workspace overview + machine setup

How custom plugin work (starting with `extra-follower-commands`) moves from idea
to running SkyrimVR content across three machines.

## The three machines

| machine | role | specifics |
|---|---|---|
| Dev machine (this one) | build + knowledge | Agent Zero in a docker container; this repo (`okf/` knowledge bundles, `sources/`, plugin `src/` trees, release zips). Files move in/out through the container's host-mounted folders. |
| Creation Kit machine (old computer) | Papyrus + CK authoring | Skyrim SE + Creation Kit + CKPE (the only mod there). SE at `D:\SteamLibrary\steamapps\common\Skyrim Special Edition`. Receives kit zips; three bats in `compile\` (0_compile, 1_ck_setup, 2_build_partyfavors);
  the PartyFavors.esp is authored in CK here every build - Starter.esp trick, since
  AE-era CK refuses base-game masters as active. |
| VR game PC | runtime only | SkyrimVR + SkyrimNet VR under MO2 (profile root `C:\WabJk MGO 4RC4.1\`). Receives finished MO2 mod folders; never runs CK. |

Why the CK machine exists: pointing the SE Creation Kit at Skyrim VR (CKPE
0.6.821 against VR data) kept crashing CK's script-attach step — twice-verified,
identical dumps, no profile/load-order fix. Instead of fighting it, Skyrim SE +
CK + CKPE were installed on the old computer; all CK work happens there now, and
the VR PC only deploys and plays.

## The pipeline (current)

```
dev machine                    CK machine                      VR PC
-----------                    ----------                      -----
kit zip in                     0_compile.bat -> pex               mods\PartyFavors\
plugins/extra-follower-        1_ck_setup.bat -> SE Data          MO2
commands/releases/             CK: author on Starter.esp  ->       tick + play
--- copied/unzipped --->       2_build_partyfavors.bat stages kit\PartyFavors\
                               (build guide inside the zip)
```

- Build guide for the kit: `extra-follower-commands/src/BUILD.md` (also inside
  every release zip, so the CK machine is self-sufficient).
- Build-guide history: the original `BUILD.md` / `BUILD2.md` docs (the retired
  VR-CK-under-MO2 flow) were deleted 2026-12-20; the current `src/BUILD.md`
  (renamed from `BUILD3.md`) is the CK-machine flow above.
- Earlier-flow artifacts under `from game machine/`: the byte-attached
  REWorks.scripted.esp never worked in game (2026-12-19); the esp is
  CK-authored per BUILD.md now - these files stay as history.
- Runtime deps the VR PC must keep (SkyrimNet already requires both):
  PapyrusUtil and powerofthree's Papyrus Extender.

## Repo layout

| path | what |
|---|---|
| `extra-follower-commands/src/BUILD.md` | current build guide (CK machine flow) |
| `extra-follower-commands/src/Scripts/Source/` | Papyrus sources |
| `extra-follower-commands/src/compile/` | build kit: 0_compile.bat, 1_ck_setup.bat, 2_build_partyfavors.bat, stubs |
| `extra-follower-commands/src/SKSE/` | SkyrimNet plugin manifest + action YAMLs + prompts |
| `extra-follower-commands/tools/` | byte-surgery attach tool - retired 2026-12-19, repo history only |
| `extra-follower-commands/releases/` | kit zips for the CK machine |
| `from game machine/` | artifacts received from the older flow |
| `../docs - plugin/` | research notes (papyrus APIs, console commands, ideas) |
| `../okf/` | knowledge bundles: SkyrimNet, GamePlugin, SeverActions, OStimNet, AgencyEngine |

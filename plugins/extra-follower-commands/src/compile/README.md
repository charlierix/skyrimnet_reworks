# Compile kit — why this folder exists

## The diagnosis (verified from the game machine's directory dumps, 2026-12-06)

Your Creation Kit is a **bare internet CK** inside MO2:

```text
C:\WabJk MGO 4RC4.1\mods\Creation Kit
    root\                    CreationKit.exe, CreationKit.ini  (CKPE loads this root)
    root\Papyrus Compiler\   PapyrusCompiler.exe + PCompiler.dll  <- standalone compiler!
    Source\Scripts\          13,910 vanilla .psc sources (vanilla scripts ONLY)
    Scripts.zip              vanilla compiled .pex set
```

What it has **none** of: skse.psc, StorageUtil.psc (PapyrusUtil), PO3_SKSEFunctions.psc
(po3's Papyrus Extender), and no `TESV_PapyrusFlags.flg` anywhere in the dump.

`REWorks_Followers.psc` compiles against two non-vanilla declaration files, both supplied here.

## What's in stubs/

| Stub | Source of the copy |
|---|---|
| `StorageUtil.psc` | Verbatim copy from the SkyrimNet GamePlugin headers archive (PapyrusUtil declarations) |
| `PO3_SKSEFunctions.psc` | Verbatim copy from the same archive (po3's Papyrus Extender declarations) |
| `ColorForm.psc`, `ArmorAddon.psc`, `FootstepSet.psc`, `LightingTemplate.psc`, `MaterialObject.psc`, `SoundDescriptor.psc`, `Art.psc`, `Debris.psc` | Vanilla type declarations from the same archive (added 2026-12-11: the bare CK pack lacks them; PO3 signatures reference them) |

These are **compile-time only** text declarations — the compiler just needs the signatures.
At runtime the real implementations come from two SKSE plugins, both already required by
SkyrimNet itself (verified in the SkyrimNet GamePlugin README requirements list), both with
VR builds on their mod pages. Since SkyrimNet is running in your game, both plugins are
almost certainly already installed — nothing new to install for this mod:

| Declaration | Runtime implementation |
|---|---|
| `StorageUtil.psc` | PapyrusUtil (SE / VR) |
| `PO3_SKSEFunctions.psc` | powerofthree's Papyrus Extender (SE / VR) |

## Update 2026-12-11 — first live compile run

1. Flags file found: the game PC already had `TESV_Papyrus_Flags.flg` (with underscores) in Source\Scripts — the tiered search accepts both spellings.
2. Compile then failed with `unknown type` errors for 8 vanilla types referenced by the PO3 stub signatures (ColorForm, ArmorAddon, FootstepSet, LightingTemplate, Debris, SoundDescriptor, Art, MaterialObject): the bare CK pack does not declare them. All 8 declarations now ship in stubs/.
3. The old bat printed [OK] despite "0 succeeded, 1 failed": PapyrusCompiler.exe exits with code 0 even on failure. The bat now deletes any stale .pex first and prints [OK] only when out\REWorks_Followers.pex exists after compiling.

## Option A (recommended): make the CK UI work too

Copy all 10 `.psc` files from `stubs/` into your CK's `Source\Scripts\` folder. Then the Papyrus
Script Manager inside CK can compile `REWorks_Followers.psc` like any vanilla script.

## Option B (no CK open needed): compile.bat

Run `compile.bat` in cmd. It:

1. checks `root\Papyrus Compiler\PapyrusCompiler.exe` exists (paths pre-filled from your dumps — edit `CKMOD` at the top if the folder moved),
2. **searches the whole CK mod folder for any `*PapyrusFlags*.flg`** — the compiler's required flags file,
3. sanity-checks the five vanilla sources our script uses (Quest, ObjectReference, Actor, Debug, Form),
4. compiles `..\Scripts\Source\REWorks_Followers.psc` → `out\REWorks_Followers.pex`, printing every resolved path and stopping with a specific message on any missing piece.

CKPE and the CK UI are not involved in a CLI compile at all.

## The flags file caveat

The Papyrus compiler needs one `.flg` flags file. The official CK package
ships `TESV_Papyrus_Flags.flg` (with underscores; some installs show
`TESV_PapyrusFlags.flg` — same file, both spellings accepted).

Update 2026-12-11: the game PC already has it at
C:\WabJk MGO 4RC4.1\mods\Creation Kit\Source\Scripts\TESV_Papyrus_Flags.flg
The original directory dumps missed the underscore spelling. The search in
`compile.bat` now checks known exact paths first (including that one), then
any `*Papyrus*Flags*.flg`, then any `.flg` at all, so the file is found
wherever it sits under the CK mod folder. Extract one from the CK package
only if no `.flg` exists anywhere under CKMOD.

## After a successful compile

```text
out\REWorks_Followers.pex  ->  Data\Scripts\REWorks_Followers.pex
   (in the MO2 mod folder that will also hold REWorks.esp)
```

Then create `REWorks.esp` + quest `REWorks_QST` per `../BUILD.md`.

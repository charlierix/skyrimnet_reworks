# BUILD2.md — build guide (extra-follower-commands)
> **SUPERSEDED 2026-12-17** - the SkyrimVR CK-under-MO2 flow described here is retired; CK work moved to the dedicated Creation Kit machine with Skyrim SE. Current flow: **BUILD3.md**. Kept as history until BUILD3 is proven in game.


Builds and installs the PerfNormBeast follower-commands plugin: one compiled Papyrus script, one CK plugin (REWorks.esp with quest REWorks_QST), and two SkyrimNet action files — assembled into a single MO2 mod.

## Background in brief

- The script compiles against vanilla sources plus 10 declaration stubs; the kit carries the stubs and compiles fully offline (`compile.bat`).
- Nothing from SkyrimNet or SeverActions goes into Creation Kit. SkyrimNet is runtime glue: in the live game it reads the kit's YAML and calls the quest's function. The runtime libs behind the stubs (PapyrusUtil, po3's Papyrus Extender) are already installed because SkyrimNet itself requires them.
- MO2 owns all file placement — nothing ever goes into the real game folder. A mod folder under `C:\WabJk MGO 4RC4.1\mods\` **is** the Data root (flat layout; a nested `Data\` subfolder would become `Data\Data` and stay invisible).

# Do these on the Windows game PC, in order

## Part 0 — get the kit onto this PC

1. Download one zip from the A0 computer:
   `/a0/usr/projects/skyrimnet_reworks/plugins/extra-follower-commands/releases/extra-follower-commands-kit.zip`
2. Extract it anywhere, e.g. `D:\skyrim\custom plugins\`. You get one folder: this guide, both docs, script sources, `compile\`, and the `SKSE\` action files.
3. ⚠️ Never move `compile.bat` out of `compile\` — it resolves `stubs\` and `..\Scripts\Source\` relative to its own location.

## Part 1 — flags file: already done on your PC

The Papyrus compiler needs `TESV_Papyrus_Flags.flg`. Yours is verified at:

```text
C:\WabJk MGO 4RC4.1\mods\Creation Kit\Source\Scripts\TESV_Papyrus_Flags.flg
```

Nothing to do — `compile.bat` finds it automatically (both spellings, anywhere under the CK folder).

## Part 2 — compile the script

1. In the extracted kit, open `compile\` and double-click `compile.bat`.
2. Success ends with:

```text
flags file    : ...\TESV_Papyrus_Flags.flg
vanilla ok    : Quest.psc   (then ObjectReference, Actor, Debug, Form, TextureSet, Race)
stub ok       : StorageUtil.psc, PO3_SKSEFunctions.psc, plus 8 vanilla-type declarations
compiling REWorks_Followers.psc ...
[OK] wrote ...\compile\out\REWorks_Followers.pex
```

   `[OK]` only prints when the `.pex` really exists — the compiler exits with code 0 even on failure, so the bat checks the file instead of trusting the exit code.
3. `[FAIL]` names the exact problem — send the full output back to A0 unchanged.

## Part 3 — create REWorks.esp in Creation Kit (the script is added by A0, not CK)

Why CK is not attaching the script: pressing OK on the Add script dialog crashes CK on this install — twice-verified, and the two crash dumps are byte-identical. The full profile and the vanilla-only `CK-clean` profile die at the same instruction: a null-pointer read inside CK's own script-bind step (`BSScriptObjectBindPolicy`) while binding onto the still-unsaved quest record. The attach is broken in this CK build (SE CK 1.5.73 + CKPE 0.6.821 running against Skyrim VR) — no profile or load-order change fixes it. Quest authoring and File → Save work normally: CK builds the quest shell, A0 writes the script into the esp afterwards (step 3.5).

### 3.1 — fill the REWorks mod folder once

Create `mods\REWorks\` with exactly this tree:

```text
mods\REWorks\
├─ REWorks.esp        ← added by CK in step 3.4
├─ Scripts\
│  ├─ REWorks_Followers.pex   ← kit compile\out\
│  └─ Source\
│     ├─ REWorks_Followers.psc    ← kit Scripts\Source\
│     └─ (the 10 stub .psc)       ← kit compile\stubs\
└─ SKSE\Plugins\SkyrimNet\external\perfnormbeast.extra-follower-commands\
   ├─ manifest.json
   └─ actions\spawnrabbit.yaml
```

No nested `Data\` folder. Copy the kit's whole `SKSE\` over (folder branches merge). Already done on your machine — nothing to redo.

### 3.2 — register and tick the mod in MO2

If REWorks was created while MO2 was running, press refresh (circular-arrows icon above the left pane, or F5) so it appears, then **tick REWorks**. Keep it ticked.

### 3.3 — launch CK through MO2

Use the `CK-clean` profile (Creation Kit + REWorks ticked, five vanilla esms in the plugin pane). MO2 executable dropdown → **Creation Kit** → **Run**. Missing from the dropdown: **Modify Executables** (gears icon) → `+` → add from path → `mods\Creation Kit\root\CreationKit.exe`.

If CK is already open, quit fully first — its file lists rebuild per launch.

### 3.4 — author the quest shell (scriptless)

1. Object Window → expand **Character** → **Quest** → right-click the quest list → **New**.
2. **ID:** `REWorks_QST` — exactly this; SkyrimNet dispatches to this ID.
3. **Skip the Scripts tab entirely** — its OK is what crashes; A0 adds the script in 3.5.
4. **Quest Data** tab → tick **Start Game Enabled**. That is the only flag. No stages, no aliases, no objectives.
5. **File → Save** → plugin name `REWorks.esp`. Through MO2's VFS the save is captured into the **Overwrite** mod.

### 3.5 — hand the esp to A0, then finish

1. Right-click **Overwrite** (bottom of the left pane) → **Open in Explorer**:
   - Move `REWorks.esp` into `mods\REWorks\` (top level, next to `Scripts\`).
   - Delete any `REWorks_Followers.pex` / `REWorks_Followers.psc` / `Scripts` strays in Overwrite — CK's save-time compile can leave shadow copies, and the mod already carries the bat-compiled pex.
2. **Upload `REWorks.esp` to the A0 chat** (attach the file like the logs you sent). A0 writes the quest script into the plugin byte-level — the exact script record CK itself would serialize, no CK involved — and returns the finished esp.
3. Replace `mods\REWorks\REWorks.esp` with A0's file. Switch back to your normal MO2 profile and enable **REWorks** (mod tick in the left pane + `REWorks.esp` ticked in the plugin pane). Keep `CK-clean` for any future CK work.
4. Final check — `mods\REWorks\REWorks.esp` added on top of the 3.1 tree, nothing else missing.

For any CK crash: every launch overwrites the log — fresh copy right afterwards at `C:\Games\Steam\steamapps\common\SkyrimVR\ckpe.log` (duplicate at `...Logs\CKPE\CreationKitPlatformExtended.log`); the greeting line carries the session time.
## Part 4 — verify in game

Launch SkyrimVR through MO2, then in order:

1. **Safe first check (no game mutation):** run the YAML through SkyrimNet MCP `validate_custom_action`.
2. **Dashboard → Actions:** `SpawnRabbit` is listed (category `reworks_followers`).
3. **Spawn:** in game, ask a follower to summon the rabbit. First call resolves `Rabbit` by editor ID and caches it; later calls hit the cache.
4. **After any load-order change:** SkyrimNet MCP `execute_quest_function` → quest `REWorks_QST`, script `REWorks_Followers`, function `InvalidateForm`, args `["Rabbit"]`, then spawn again to confirm re-resolution.
5. The rabbit unloads when its cell unloads (`abForcePersist = false` — no save bloat).

## Troubleshooting

| Symptom | Fix |
|---|---|
| compile.bat: `no .flg flags file found` | no flags file under `mods\Creation Kit\` — extract one from your CK archive (Part 1) |
| compile.bat: `PapyrusCompiler.exe not found` | CK folder moved — edit `CKMOD` at the top of compile.bat |
| compile.bat: `[FAIL] missing stub ...` | run compile.bat in place — kit tree must be intact |
| compile errors saying `unknown type ...` | re-extract the newest kit zip — `compile\stubs\` must hold 10 `.psc` files |
| OK in the Add script dialog crashes CK (access violation) | the script-bind is broken in this CK build — twice-verified, identical crash in the full profile and the vanilla-only `CK-clean` profile. Do not retry the attach: author the quest shell only (3.4) and hand the esp to A0 (3.5) |
| CK opens then instantly closes (drops back to MO2) | a fresh profile starts with **every** mod unticked — including the **Creation Kit** mod itself (it carries CK's own files). Tick **Creation Kit** + **REWorks** in the left pane, the five vanilla esms in the plugin pane, then Run |
| No rabbit in game | REWorks enabled? SpawnRabbit in dashboard? Quest has script + Start Game Enabled? |
| Wrong critter after load-order change | MCP `InvalidateForm ["Rabbit"]`, then respawn |

---

Deeper background (bare-CK diagnosis, why the stubs exist) stays in `BUILD.md` and `compile\README.md` inside the kit.

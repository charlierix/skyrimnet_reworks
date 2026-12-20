# Build & install — extra-follower-commands (PerfNormBeast)
> **SUPERSEDED 2026-12-17** - this guide covered the retired SkyrimVR Creation-Kit-under-MO2 flow and its diagnosis. The current flow is **BUILD3.md** (dedicated Creation Kit machine with Skyrim SE). Kept for background (form-ID policy, verify steps) until BUILD3 is proven in game.


Route-2 plugin: own quest + Papyrus script, no DLL of our own, no other-mod coupling. The `src/` tree mirrors the final install layout; the two Windows-side steps (compile + quest) remain.

## Form-ID policy (project rule)

**No hardcoded form IDs anywhere.** Modded load orders shift vanilla IDs, so every form resolves by **editor ID at runtime**, cache-first:

1. **check cache** — per-save `StorageUtil.GetFormValue` (global storage, key `REWorks_Form_<EditorID>`)
2. **on miss, lookup** — `PO3_SKSEFunctions.GetFormFromEditorID("<EditorID>")` scans the live load order and resolves whichever plugin currently wins
3. **store** — `StorageUtil.SetFormValue` writes the resolved form back

After changing load order, drop stale entries via MCP `execute_quest_function` (`REWorks_QST` / `REWorks_Followers` / `InvalidateForm`, arguments `["Rabbit"]`) — the next use re-resolves and re-caches.

`ResolveForm(asEditorID)` / `InvalidateForm(asEditorID)` in `Scripts/Source/REWorks_Followers.psc` are the shared primitives for every future action in this pack — never add numeric IDs to new actions or scripts.

Runtime dependencies — both are verified entries on SkyrimNet GamePlugin's own README requirements list and both have VR builds; your running SkyrimNet install already needs them:

| Papyrus call | Provided by |
|---|---|
| `StorageUtil.*` | PapyrusUtil (SE / VR) |
| `PO3_SKSEFunctions.GetFormFromEditorID` | powerofthree's Papyrus Extender (SE / VR) |

Note on the two lookup worlds: the SkyrimNet agent/MCP can look up form IDs while *authoring*; at *gameplay runtime* actions run without MCP, which is why resolution lives in the Papyrus cache+lookup pattern above.

## What exists here

| Path | Role |
|---|---|
| `SKSE/Plugins/SkyrimNet/external/perfnormbeast.extra-follower-commands/manifest.json` | SkyrimNet plugin manifest (`id` = `{author}.{slug}` = folder name) |
| `SKSE/.../external/perfnormbeast.extra-follower-commands/actions/spawnrabbit.yaml` | Action 1: SpawnRabbit (filename stem must equal `name`, case-insensitive) |
| `Scripts/Source/REWorks_Followers.psc` | Quest script source: cache-first form resolution + `SpawnRabbit_Execute` |
| `compile/` | Self-contained compile kit: `compile.bat`, `stubs/` declarations, `README.md` — full bare-CK diagnosis there |

## Build on the game machine (Windows)

1. **Compile the script** — use `compile\compile.bat` (paths pre-filled from your MO2 layout: compiler at `mods\Creation Kit\root\Papyrus Compiler\`, vanilla sources at `Source\Scripts`). It reports any missing piece; the most likely one is `TESV_PapyrusFlags.flg`, which must come from the CK package itself (see `compile/README.md`). Alternative: copy `compile\stubs\*.psc` into the CK's `Source\Scripts\` and use the CK Papyrus Script Manager as normal.
   - Expected output: `compile\out\REWorks_Followers.pex` → copy to your mod's `Data\Scripts\`.
2. **Create the host plugin in CK.** New plugin `REWorks.esp`, Quest Editor ID `REWorks_QST`. Quest Scripts tab: add `REWorks_Followers` (no properties to fill — resolution is editor-ID based). Flags: **Start Game Enabled** (the action dispatch targets this quest). No stages or aliases. Save.
3. **Assemble** into your mod folder (MO2, above left-priority conflicts):

```text
Data/
    REWorks.esp
    Scripts/REWorks_Followers.pex            (Source .psc optional in Scripts/Source/)
    SKSE/Plugins/SkyrimNet/external/perfnormbeast.extra-follower-commands/
        manifest.json
        actions/spawnrabbit.yaml
```

## Verify in-game

1. **Pre-install check (safe, non-mutating):** run the YAML content through SkyrimNet MCP `validate_custom_action`.
2. **Dashboard → Actions:** SpawnRabbit visible (custom category `reworks_followers`), not shadowed by per-save/overlay copies.
3. **First live spawn:** ask a follower in dialogue to summon the rabbit (or MCP `execute_quest_function` `SpawnRabbit_Execute` — mutates game state). First call resolves + caches; later calls hit the cache.
4. **Cache hygiene:** after any load-order change, run MCP `execute_quest_function` `InvalidateForm` with `["Rabbit"]`, then spawn again to confirm re-resolution.
5. Confirm the event string lands ("… summoned a rabbit") and the critter unloads when its cell unloads (`abForcePersist = false`, no save bloat).

## Notes

- Eligibility uses `is_follower` and `is_in_combat` — verified decorator names in `WORKFLOW_ACTIONS.md`; if the dashboard ever rejects the YAML, re-check the registry via MCP `get_decorators`.
- Actions in published (Hub) plugins get human review; for personal use the external-layer route above needs no account.
- Scaling up: new action = new `Function *_Execute` member + YAML file; keep parameterMapping count exactly equal to the function's parameters, and resolve all forms through `ResolveForm`.

# SkyrimNet Plugin Authoring — General Guide

How to build custom SkyrimNet content plugins and runtime integrations in this project.

Idea-specific plans live next to this file:

- [looped-agent.md](./looped-agent.md) — ticking bulletin-board agent with an intent→action queue (superseded by the two-loop design below)
- [extra-follower-commands.md](./extra-follower-commands.md) — exposing more follower actions through the action bridge
- [`docs - more loops/README.md`](<../docs - more loops/README.md>) — follower-only background loops: cheap worker (action ensurer with its own note ledger) + thinker (dialogue-shaped intent pass for group addresses); current design home

**Verification convention:** ✅ = verified in a listed local source. ⚠️ = must be confirmed in-game via the SkyrimNet MCP (`localhost:8889`) before relying on it.

---

## Sources of truth

| What | Where |
|---|---|
| Authoritative modding docs | `sources/SkyrimNet-1.3.1-rc1-dev-tools/docs/modding/` (`CONTENT_ROOTS.md`, `WORKFLOW_ACTIONS.md`, `WORKFLOW_TRIGGERS.md`, `WORKFLOW_PROMPTS.md`, `WORKFLOW_MOD_INTEGRATION.md`, `MIGRATING_TO_BETA25.md`, `prompt-file-syntax.md`, `prompts-and-decorators.md`) |
| Feature tour | `sources/SkyrimNet-1.3.1-rc1-dev-tools/docs/FEATURES.md` |
| C++ API | `sources/SkyrimNet-1.3.1-rc1-dev-tools/CppAPI/` (`PublicAPI.h`, `PublicAPIMemoryQuery.h`, `PublicAPIDiaryQuery.h`) |
| Papyrus API | `sources/SkyrimNet-GamePlugin-1.3.1-rc1/Source/Scripts/SkyrimNetApi.psc` |
| Shipped base content plugin (manifest example) | `sources/SkyrimNet-GamePlugin-1.3.1-rc1/plugins/skyrimnet/base/manifest.json` |
| External-plugin example | `sources/AgencyEngine-v0.11.1/SKSE/Plugins/SkyrimNet/external/cleanestpoison.agencyengine/` |
| Large real-world pack | `sources/SeverActions-4.9.2/` |
| Community docs (online) | goncalo22.github.io Sky docs, fateless.ai/plugins hub |
| Buildable starter | github.com/MinLL/SkyrimNet-ExamplePlugin (Papyrus + C++) |

MCP is the source of truth for anything live: EditorIDs, function signatures, event shapes. Source files may be stale.

---

## What a SkyrimNet "plugin" is

A **plugin** is one folder: `manifest.json` plus content roots. It reaches players two ways (✅ `MIGRATING_TO_BETA25.md`):

1. **Plugin Hub** — published from the in-game dashboard (needs a fateless.ai account). Players install/update with one click.
2. **External layer** — you ship the folder inside your mod archive at `Data/SKSE/Plugins/SkyrimNet/external/{author}.{slug}/`.

Both can be used at once. A **listing** (Hub entry with no files, linking your mod page) is an option when content ships inside the mod.

Review on the Hub: prompts/bios/triggers/knowledge are auto-reviewed; **actions get human review** because they call script functions in other mods.

Player-side layers (highest priority first): per-save files → `overlay/` (player's dashboard edits) → installed Hub plugins + `external/` plugins in the user's chosen order → shipped defaults (`library/skyrimnet.base`). Never ship into `library/` — folders there that SkyrimNet did not install are ignored.

## manifest.json

✅ Real examples: `skyrimnet.base` and `cleanestpoison.agencyengine`.

```json
{
  "id": "cleanestpoison.agencyengine",
  "type": "bundle",
  "title": "AgencyEngine",
  "tagline": "one-line hook",
  "description": "longer description",
  "author": "cleanestpoison",
  "tags": ["followers", "dialogue"],
  "nsfw": false,
  "icon": "sparkles",
  "version": "0.11.1",
  "min_skyrimnet_version": "0.25.0"
}
```

- `id` is `{author}.{slug}` (matches folder name). Base also uses `supersedes` and `pins`.
- Version scheme note: manifests use the engine `0.x` scheme (`0.25.0` = beta 25); `1.3.1-rc1` is the GamePlugin/dev-tools package version in these archives. The base manifest requires `min_skyrimnet_version: 0.30.0`.
- Any plugin shipping a config-system root (see table below) must declare `min_skyrimnet_version` ≥ the release that reads it; the Hub refuses otherwise, an old engine's external-layer load logs a warning and skips the folder.

## Content roots

✅ Condensed from `CONTENT_ROOTS.md`. One directory per root inside the plugin folder:

| Root | File | Filename identity | Hub-gated |
|---|---|---|---|
| `prompts/` | `.prompt` template | path is the identity | no |
| `triggers/` | `.yaml` trigger | `name` | no |
| `actions/` | `.yaml` action | `name` | no |
| `knowledge/` | `.sknpack` pack | `key` entries | no |
| `entities/` | `.entity.yaml` | `entityName` | no |
| `voice_effects/` | `.yaml` recipe | `id` | yes |
| `items/`, `spells/`, `furniture/` | `.yaml` customization | form stem | yes |
| `identity/` | `.yaml` link/succession | slug of `name` | yes |
| `filters/`, `translator/`, `dialogue_actions/` | `.yaml` rules/contributions | per-kind (`id` or free) | yes |
| `settings/` | `{Name}.yaml` schema | whole stem = config name | yes |

**Identity rule:** the filename stem (up to first dot) must equal the in-file `name`/`id`, compared case-insensitively. Only letters, digits, `_`, `-`. Form-keyed filenames (`items/` etc.) are generated by the dashboard — do not hand-rename. Record size caps: 64 KB voice effects, 32 KB other records, 1 MB knowledge packs.

`settings/{Name}.yaml` is the plugin's own Settings page schema (replaces legacy `config/plugins/{Name}/manifest.yaml`; player values live separately in `config/plugins/{Name}/settings.yaml`; usable from Papyrus via `PublicGetPluginConfig("{Name}")` and the `SkyrimNet_OnPluginConfigSaved` ModEvent).

---

## Actions (actions/*.yaml)

The LLM-facing bridge: description tells the model **when** to pick it; the engine checks eligibility, then calls a Papyrus function. ✅ Full workflow: `WORKFLOW_ACTIONS.md`.

```yaml
name: "MyAction"                     # filename stem must match
description: "what it does + when the NPC should use it, {{ player.name }} refs allowed"

questEditorId: "SomeQuest"
scriptName: "some_script"
executionFunctionName: "Some_Execute"

customCategory: some_category         # optional; nest via sub-categories
parameterMapping:                     # positional, mirrors Papyrus params
  - type: "speaker"                  # first Actor = the acting NPC
  - type: "dynamic"                  # LLM fills it
    name: "target_name"
    description: "what the LLM should provide"
  - type: "static"                   # fixed value
    value: "fixed_thing"

eligibilityRules:                     # rules AND together; conditions within a rule use logicalOperator
  - conditions:
      - decoratorName: "is_follower"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: true
    logicalOperator: "AND"
    required: true                    # required:false rules are IGNORED entirely

eventString: "{{ actor.name }} did the thing for {{ player.name }}"
isShortLived: false                  # true = one-shot, no persistent state shown
enabled: true
defaultPriority: 5
tags: []
```

Key rules:

- **Parameter mapping table:** Actor(self)→`speaker`, Actor(target)→`dynamic`, fixed Int/Float→`static`, LLM-chosen values→`dynamic` (Int/Float/Bool/String), Form→`static` hex string.
- **Eligibility actor tokens:** only `currentActor` and `player`. Never `actor.UUID`.
- **Common decorators:** `is_follower`, `is_in_faction`, `get_faction_rank`, `get_actor_value`, `is_in_combat`, `is_hostile_to_actor`, `distance_between`, `actor_has_keyword`, `is_unconscious`/`is_knocked_down`, `has_magic_effect`, `get_relationship_rank`, `get_global_value`. ⚠️ There is **no** `is_following_player`/`has_keyword`/`is_dead`/`is_essential`; confirm every name with `get_decorators`.
- **Fail-closed:** an unregistered decorator makes the rule false for everyone (SeverActions' `StartFollowing.yaml` relies on this deliberately). Custom decorators are DLL-coupled: ship YAML + DLL together.
- **eventString variables:** `{{ actor.name/UUID }}`, `{{ player.name/UUID }}`, `{{ action_name }}`, any `{{ param_name }}`, plus `{{ decnpc(...).possessivePronoun }}` etc. for pronouns.

## Triggers (triggers/*.yaml)

"when X happens, do Y" — no scripting needed. ✅ `WORKFLOW_TRIGGERS.md`.

```yaml
name: "my_event_reaction"
description: "..."
eventCriteria:
  eventType: "mod_event"               # or a list of rule objects, OR-ed
  schemaConditions:
    - fieldPath: "event_name"
      operator: "equals"
      value: "FT-Tick"
      caseSensitive: true
response:
  type: "persistent_generic"           # see table
  content: "template text"             # Inja
  # targetScope/nearbyRadius for diary/bio/thought/voice types
audience: "nearby_npcs"
enabled: true
probability: 1.0
cooldownSeconds: 60
priority: 5
```

**Response types:** `player_thought`, `player_dialogue`, `direct_narration`, `persistent_generic`, `diary_entry`, `dynamic_bio_update`, `npc_thought`, `enable/disable_virtual_npc`, `activate/deactivate_voice_effect`. **Audiences:** `player`, `originator`, `target`, `originator_or_target`, `everyone`, `nearby_npcs`, `enabled_virtual_npcs`. Template vars include `originator/target(+uuid)`, `event_json.*`, `player.name`, `location`, `gameTime`. Unknown var = rendered verbatim + log error, so only use known names. Event types include `mod_event`, `custom` (from Papyrus `RegisterEvent`), `dialogue*` variants, `package_apply/remove`, `diary_entry_created`, `scene*`, `trade_*`, `crime`, `location_change`, and wildcard `*` — full table in `WORKFLOW_TRIGGERS.md`.

## Prompts (prompts/**.prompt)

Inja templates, hot-reloaded. ✅ `prompt-file-syntax.md`, `prompts-and-decorators.md`.

- Most useful targets: `prompts/submodules/character_bio/` (concatenated into every bio in filename order) and `prompts/submodules/system_head/`.
- Character-bio numbering ranges: `0000-0099` core, `0100-0299` basic data, `0300-0499` mod integrations, `0500-0699` advanced state, `0700+` special conditions.
- **Load-bearing render_mode guard:** SkyrimNet validates every `character_bio` submodule and requires `render_mode` and an `{% if %}` within the **first five lines** (AgencyEngine's `7200_pending_impulse.prompt` documents this after being burned — the guard must be line 1, before any comment block).
- Character bios render into **other NPCs' prompts too** (`scene_context`, speaker selector) — without the guard, private state leaks scene-wide.
- Custom decorators: register via `SkyrimNetApi.RegisterDecorator(id, scriptName, functionName)`, implement `String Function Fn(Actor akActor) Global` returning JSON, call as `{{ my_decorator(npc.UUID).field }}`. ⚠️ Calling a mod-added decorator on an NPC that is neither speaker nor target errors.

## settings/{Name}.yaml

✅ AgencyEngine's file is the working reference. Two purposes:

- `schema.fields:` — settings shown on `Plugin_{Name}` in SkyrimNet's UI (name, path, type, description, defaultValue, min/max, category).
- `variants:` — named LLM-config profiles. A plugin calling `SendCustomPromptToLLM(promptName, variant, ctx, cb)` / `SendCustomDecisionToLLM(...)` gets base config + user overrides for that variant; missing variant silently falls back to the default dialogue LLM.

---

## Runtime registration APIs

### Papyrus — `SkyrimNetApi` (global native)

✅ Names from `SkyrimNetApi.psc` (lines noted in file):

| Group | Functions |
|---|---|
| Actions | `RegisterAction`, `RegisterSubCategory`, `RegisterTag`, `IsActionRegistered`, `UnregisterAction`, `ExecuteAction(name, originator, argsJson)`, `ExecuteActionByUUID`, `SetActionCooldown`, `GetRemainingCooldown` |
| Events / narration | `RegisterEvent(ByUUID)`, `RegisterShortLivedEvent(ByUUID)`, `RegisterPersistentEvent(ByUUID)`, `DirectNarration(ByUUID)`, `RegisterDialogue(...)` variants, `PurgeDialogue`, `TransformDialogue`, `GenerateNPCThought` |
| Packages | `RegisterPackage(Ex)`, `UnregisterPackage(Ex)`, `ListPackage`, `HoldPackages`, `ReleaseHeldPackages`, `HasPackage`, `ScheduleDelayedPackageRemoval`, `ClearAllPackages(Globally)` |
| LLM calls | `SendCustomPromptToLLM` (callback `OnLLMResponse(response, success)`), `SendCustomDecisionToLLM` (callback `OnDecision(answer, resultJson, success)`) |
| Misc | `RegisterDecorator`, `GetJson*` helpers, `FindActorByName`, `GetEntityUUID`, `GetActorByUUID`, `GetConfigString/Int/Bool/Float`, `PatchConfig`, `RenderTemplate`, `GetBuildVersion` |

### C++ — CppAPI/`PublicAPI.h`

Call `FindFunctions()` once during `kDataLoaded`; guard with `PublicIsMemorySystemReady()`. Highlights: `PublicGetVersion()` (check at runtime), `PublicRegisterCPPAction` (name, description, eligible/execute `std::function` callbacks, priority ≈ default 50, event-type CSV, nested-category fields), `PublicRegisterCPPSubCategory`, UUID resolution (`PublicFormIDToUUID`/`PublicUUIDToFormID`/`PublicGetActorNameByUUID`), data queries (`PublicGetMemoriesForActor`, `PublicGetRecentEvents`, plus `PublicAPIMemoryQuery.h`/`PublicAPIDiaryQuery.h`). Query functions are thread-safe. Toolchain: VS 2022 v143, static CRT `/MT`. Starter: SkyrimNet-ExamplePlugin.

### MCP server — port 8889 (dashboard at 8080)

| Kind | Tools |
|---|---|
| Discovery | `get_plugins`, `get_quests`, `get_quest_script_functions`, `get_decorators`, `get_factions`, `get_globals`, `get_keywords`, `get_monitored_events` |
| Validation | `validate_custom_action`, `validate_custom_trigger`, `validate_prompt` |
| Testing | `execute_quest_function` (mutates state!), `get_nearby_actors`, `get_player_info` |

Also in dev-tools: `tools/content-convert.exe`, `tools/content-validate.exe`.

## Authoring workflow (short form)

1. Understand the target mod (source first, then verify everything via MCP).
2. Pick integration points (actions vs triggers vs prompts vs knowledge).
3. Build files into a plugin folder with manifest.
4. Validate every file with the matching `validate_*` MCP tool.
5. Test carefully (`execute_quest_function` is live), watch `get_monitored_events`.
6. Ship via `external/` or publish (human review if it contains actions).
7. Keep `min_skyrimnet_version` honest; dashboard names form-keyed files.


## Reference library (under `extra-follower-commands/`)

- `papyrus-vanilla-api.md` — vanilla + SKSE headers, function-level
- `papyrus-skyrimnetapi.md` — SkyrimNetApi bridge
- `papyrus-severactions.md` — SeverActions scripts + YAML action cross-reference
- `papyrus-ostimnet.md` — OStimNet both versions, merged
- `skyrim-console-commands.md` — full console command list (UESP)

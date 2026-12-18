---
type: Workflow
title: "Prompt Creation Workflow"
description: "Interactive seven-phase workflow for creating or modifying SkyrimNet prompt templates: Inja-syntax .prompt files that control how AI generates dialogue, thoughts and other content, with decorator access to live game state."
resource: "docs/modding/WORKFLOW_PROMPTS.md"
tags: [workflow, prompts, inja, decorators, submodules, decision-templates]
timestamp: 2026-12-17T23:26:00Z
---

# Overview

Prompts are `.prompt` files that define instructions sent to the AI language models, use Inja template syntax (similar to Jinja2) for dynamic content, access game state through decorator functions, and are organized into main prompts and submodule components. This concept documents the kit's prompt-creation workflow for AI assistants — seven phases from goal discovery through validation.

This concept documents 1 member source file. The full Inja token reference lives in [prompt file syntax & decorators](/references/prompt-syntax.md); decision templates pair with [actor, world & LLM services](/api/actor-world-services.md) (`PublicSendCustomDecisionToLLM`, API v12).

# Member Files

| File | Role |
|---|---|
| `docs/modding/WORKFLOW_PROMPTS.md` | Seven-phase interactive prompt-creation workflow |

# Key Directories

| Directory | Contents |
|---|---|
| `prompts/` | Main prompt files (dialogue_response, player_thoughts, ...) |
| `prompts/submodules/character_bio/` | Character biography components |
| `prompts/submodules/system_head/` | System prompt components |
| `prompts/submodules/guidelines/` | Roleplay guidelines |
| `prompts/submodules/user_final_instructions/` | Final user instructions |
| `prompts/components/` | Reusable component templates |

# Steps

## Phase 1: Discovery

Clarify the goal (modify NPC behaviour, add mod awareness, change dialogue style), whether it is for a specific mod, who it should affect and under which conditions. For mod work, read Papyrus sources to understand state — but MCP stays the source of truth for editor IDs and current state. Pick the prompt type:

| Goal | Location | Type |
|------|----------|------|
| Add mod status to a character bio | `submodules/character_bio/` | Submodule |
| Change how NPCs speak | `submodules/guidelines/` or main prompts | Submodule or Main |
| Add conditional instructions | `submodules/user_final_instructions/` | Submodule |
| Create an entirely new feature | Main `prompts/` directory | Main prompt |
| Modify system setup | `submodules/system_head/` | Submodule |

If modifying existing behaviour, read the relevant prompt files first and follow existing patterns.

## Phase 2: Decorator Discovery

Decorators are functions fetching game data for use in prompts. Query `get_decorators` (by `category` or `name_contains`) — names are exact and case-sensitive; the full list is `get_decorators` or the dashboard's Decorators page, and an unregistered name fails the render with `function not found`.

| Category | Examples | Use For |
|----------|----------|---------|
| `Actor` | `decnpc(uuid)`, `actor_has_keyword(uuid, editorId)`, `distance_between(uuid1, uuid2)` | NPC/player info |
| `Player` | `player` (JSON: `player.name`, `player.UUID`), `is_player(uuid)`, `is_follower(uuid)` | Player-specific data |
| `Quest` | `is_quest_active(questId)`, `get_quest_stage(questId, onlyWhileActive)`, `get_quest_journal(...)` | Quest state |
| `Combat` | `is_in_combat(uuid)`, `get_combat_targets(uuid)`, `get_combat_allies(uuid)`, `get_combat_sides(uuid)` (enemies, allies and those who turned, with notes like `under Kit's command`), `combat_stance(speaker, other)` (`enemy`, `ally`, `turned`, `bystander`), `mind_control(uuid)`, `get_actor_value(uuid, "Health")`, `has_weapon_drawn(uuid)` | Combat info |
| `World` / `Environment` | `location`, `get_location(uuid)`, `is_indoors`, `currentWeather`, `season` | World state |
| `World` (time) | `gameTime`, `currentTime`, `short_time(timeString)` | Time info |
| `Faction` | `is_in_faction(uuid, factionId)`, `get_faction_rank(uuid, factionId)` | Faction checks |
| `Relationship` | `get_relationship_rank(uuid, targetUuid)` | NPC relationships |
| `Game System` | `get_global_value(editorId)`, `is_plugin_loaded(name)`, `formid_to_uuid(formId)` | Mod globals, load order |
| `Magic` | `has_magic_effect(uuid, effectId)`, `has_spell(uuid, spellId)` | Spell/effect state |
| `Movement` | `is_sneaking(uuid)`, `is_mounted(uuid)`, `is_unconscious(uuid)` | Movement state |

The core decorator `decnpc(actorUUID)` returns comprehensive NPC data: `name`, `race`, `gender`, `class`, `level`; stats `health`, `magicka`, `stamina`; all skills 0-100 (`oneHanded`, `destruction`, `speech`, ...); profile `summary`, `background`, `personality`, `speechStyle`; pronouns `subjectivePronoun` / `objectivePronoun` / `possessivePronoun` / `reflexivePronoun`; and `relationshipRank` (-4 to 4).

## Phase 3: Template Syntax

Inja basics: `{{ expression }}` renders values, `{% statement %}` carries control flow, `{# comment #}` is ignored. Conditionals use `{% if %}` / `{% elif %}` / `{% else %}` / `{% endif %}` with logical `and` / `or` / `not`, comparisons `< > == != >= <=` and membership `value in list`. Loops (`{% for item in list %} ... {% endfor %}`) expose `loop.index` (0-based), `loop.index1` (1-based), `loop.is_first` and `loop.is_last`. `{% set variable = value %}` assigns.

Built-in functions:

| Function | Description |
|----------|-------------|
| `upper(str)` / `lower(str)` / `capitalize(str)` | Convert case (also filters: `{{ name | capitalize }}`) |
| `length(arr)` | Count elements |
| `first(arr)` / `last(arr)` | First/last element |
| `join(arr, sep)` | Join with separator |
| `round(num, digits)` | Round number |
| `default(val, fallback)` | Use fallback if undefined |
| `exists("key")` / `existsIn(obj, "key")` | Check if key exists |
| `contains(container, value)` | Substring or element check (SkyrimNet string utility) |
| `replace(str, old, new)` | Replace text |

Whitespace control: `{{- var -}}` trims both sides, `{%- ... %}` trims before, `{% ... -%}` trims after — e.g. `{% for item in items -%}` loops without blank lines. Do not over-trim; preserve intentional paragraph breaks.

**Inja is NOT Jinja2** — it is simpler and more limited. Only use syntax documented here: array functions (`append`, `extend`, ...) return NEW arrays rather than modifying originals, and `{% set %}` changes only the render context, not input data.

# Steps (continued)

## Phase 4: Style and Best Practices

- **Never use generic "you"/"your" for actors.** Always use name and pronouns from `decnpc()`: `{% set actor = decnpc(actorUUID) %}` then e.g. `{{ actor.name }} is a {{ actor.race }} warrior. {{ actor.subjectivePronoun | capitalize }} carries {{ actor.possessivePronoun }} sword.`
- **Use specific variable names** to avoid context conflicts: `{% set actorName = ... %}`, `actorRace`, `actorLevel` — not `name`, `race`, `level`. Standard pattern: capture `actor`, `actorName`, `subj`, `obj`, `poss`, `refl` once at the top.
- Access pronouns only from the `decnpc()` return object: `subjectivePronoun` (she/he/they), `objectivePronoun` (her/him/them), `possessivePronoun` (her/his/their), `reflexivePronoun` (herself/himself/themselves).
- **Section markers are main-prompt-only:** `[ system ] ... [ end system ]`, `[ user ]`, `[ assistant ]`, `[ cache ]`, `[ raw ]`. They must NOT be used in submodules (e.g. `character_bio`).
- **Decision templates** (`prompts/decisions/*.prompt`) use a different marker set and are not sent as chat messages; the game turns them into a typed decision request for the `decisions` LLM variant, which answers with a typed answer and probabilities. Markers: `[ state <field> ] ... [ end state ]` (named text the model judges; one block per field; decorators work as usual) and `[ question <id> choice ] ... [ criteria ] key: description ... [ end criteria ] [ end question ]`. Question types: `choice` (pick one criteria key; descriptions may be empty), `score` (one ordered level per criteria line, lowest first, 2 to 10 levels), `noul` (a yes/no with optional `true:` / `false:` criteria lines). A criterion is exactly one line, so multi-line decorator calls such as `render_character_profile` belong in a `[ state ]` block. Chat markers inside a decision template are errors. The game reads answers by question id and option key (the `mood` question's keys are the mood names; the speaker selector's and player target selector's keys ship in `decision_pairs`; the memory recall gate's `memory` question takes keys from `decision_memories` plus `none`), so keep shipped ids/keys and edit only the wording around them.
- Mods can ship their own decision templates and call them from Papyrus with `SkyrimNetApi.SendCustomDecisionToLLM("my_mod/is_hostile", contextJson, quest, script, function)`, or from C++ with `PublicSendCustomDecisionToLLM` (public API v12). File under `prompts/decisions/my_mod/is_hostile.prompt` in the plugin. Callback `(String answer, String resultJson, int success)`: `answer` is the first question's chosen key (`"true"`/`"false"` for a noul, the number for a score), and the JSON has every question (`"<id>"` the answer, `"<id>.p.<key>"` its probability). There is no chat fallback: without a decision provider the callback gets `success = 0` with error `no_decisions_route`; fall back to `SendCustomPromptToLLM` yourself. Full contract: `SkyrimNetApi.psc` and `CppAPI/PublicAPI.h`.
- **Indentation:** 4 spaces everywhere (never tabs), consistent nesting levels; subsection headers 4 spaces, their content 8 spaces, nested list items +4 per level.
- **Whitespace in output:** use trim markers when template tags would add blank lines (`{% if condition -%}` / `{%- endif %}`), but do not over-trim — preserve intentional paragraph breaks.
- **Render mode pattern:** define perspective once at the top: `{% set first_person = (render_mode == "transform" or render_mode == "full" or render_mode == "thoughts") %}`. Modes: `transform` / `full` / `thoughts` render first person (internal state, feelings, private thoughts); `target` renders third person with only externally observable information; `short_inline` / `interject_inline` render brief, minimal relevant info.
- When generating structured output (lists, sections), keep consistent structure and spacing: `**Health:** {{ actor.health }}` with blank lines between blocks, list items aligned — not inconsistent spacing like `-One-Handed: {{ actor.oneHanded }}` against `- Archery: {{ actor.archery }}`.

## Phase 5: Prompt Structure Patterns

Chat-style main prompts combine section markers with renders:

```
[ system ]
System instructions here.
{{ render_subcomponent("system_head", "full") }}
[ end system ]

{{ render_template("components\\event_history") }}

[ user ]
User/context information here.
{{ render_subcomponent("user_final_instructions", "full") }}
[ end user ]
```

Submodule prompts open with an explanatory comment, optionally a render gate (`{% if some_condition %}`), then per-actor data switched by render mode.

| Rendering function | Purpose |
|----------|---------|
| `render_template("path\\to\\template")` | Include another template file |
| `render_subcomponent("componentName", "mode")` | Render a subcomponent with a render mode |
| `render_character_profile("mode", uuid)` | Render a character biography |

## Phase 6: Mod Integration Submodules

Naming: `prompts/submodules/character_bio/NNNN_description.prompt` — numbers control load order (lower = earlier in the bio); use `0xxx` for core info and `03xx`-`04xx` for mod integrations. Standard pattern:

```
{# ModName - Brief description of what this adds #}
{% set first_person = (render_mode == "full" or render_mode == "thoughts" or render_mode == "transform") %}
{% set mod_active = has_magic_effect(actorUUID, "ModEffect") %}
{# OR: is_in_faction(actorUUID, "ModFaction") / get_global_value("ModGlobal") > 0 #}

{% if mod_active and first_person %}
{% set actor = decnpc(actorUUID) %}
## Mod Feature Status
{{ actor.name }} is affected by [mod feature].
{% endif %}
```

Find mod indicators via MCP (source of truth, even with source code available): `get_magic_effects(plugin: "ModName.esp")`, `get_factions(plugin)`, `get_globals(plugin)`, `get_keywords(plugin)`. Detection patterns: `has_magic_effect(actorUUID, "EffectEditorID")`, `is_in_faction(actorUUID, "FactionEditorID")`, `get_global_value("GlobalEditorID")`, `has_keyword(actorUUID, "KeywordEditorID")`.

## Phase 7: Validation

Always validate with `validate_prompt` (full template content) and fix until `valid: true`, then review the complete prompt, when it triggers and what it adds with the user. Common validation errors:

| Error | Cause | Fix |
|-------|-------|-----|
| `Expected closing tag` | Missing `{% endif %}` or `{% endfor %}` | Add the closing tag |
| `Unknown function` | Decorator name typo | Check `get_decorators` for the correct name |
| `Variable not found` | Undefined variable | Define with `{% set %}` or check context |
| `Unexpected token` | Syntax error | Check brackets, quotes, operators |

# Examples (from the source)

- **Bathing in Skyrim hygiene submodule:** detects `mzinDirtinessTier0Effect` / `Tier2Effect` / `Tier3Effect`; in first person renders a `## Hygiene` section with clean / dirty / filthy branches using pronoun-correct sentences.
- **Conditional instructions, combat awareness:** gates on `is_in_combat(npc.UUID)`; adds survival and tactical directives, brief urgent responses, and lists the current target from `get_combat_target(npc.UUID)`.
- **Faction-based personality (Companions):** `is_in_faction(actorUUID, "CompanionsFaction")` plus `get_faction_rank`; seniority text gated at rank >= 3, >= 1, else still-proving.
- **Global variable state (Survival Mode cold):** `get_global_value("Survival_ColdLevel")` with `cold_level >= 3` / `>= 2` / `> 0` first-person exposure descriptions.

# Context Variables Reference

Variables available in prompts, depending on context:

| Variable | Available In | Description |
|----------|--------------|-------------|
| `npc.UUID` | All NPC prompts | Speaking NPC's UUID |
| `npc.name` | All NPC prompts | Speaking NPC's name |
| `player.UUID` | All prompts | Player's UUID |
| `player.name` / `player_name` | All prompts | Player's name |
| `player_subjective_pronoun` etc. | All prompts | Player pronouns (`subjective`, `objective`, `possessive`, `reflexive`) |
| `actorUUID` | Character bio submodules | Actor being described |
| `render_mode` | Submodules | Current render mode |
| `location` | All prompts | Player's current location name |
| `is_indoors` | All prompts | Whether the player is in an interior |
| `gameTime` / `currentTime` | All prompts | In-game date/time string / real clock time |
| `currentWeather` | All prompts | Current weather |
| `triggeringEvent` | Event-triggered prompts | Event that triggered |

# Checklist

Clarified the goal → picked main/submodule location → queried `get_decorators` → found mod's effects/factions/globals via MCP (if integration) → used `decnpc()` for all actor references → specific variable names → proper pronouns from the `decnpc()` object → consistent 4-space indentation and whitespace control → proper conditionals → handled render modes → **no section markers in submodules** → validated with `validate_prompt` → reviewed with the user.

# Cross-links

- Token-level Inja reference and built-in list: [prompt file syntax & decorators](/references/prompt-syntax.md).
- C++ counterpart for custom prompts and decision requests (v8 / v12): [actor, world & LLM services](/api/actor-world-services.md).

# Citations

[1] `docs/modding/WORKFLOW_PROMPTS.md` — seven phases; decorator categories; `decnpc()` field list; Inja syntax and limitations; style rules; chat and decision markers; render modes; submodule naming; validation errors; four complete examples; context-variable reference; checklist.

---
type: Workflow
title: "Action Creation Workflow"
description: "Interactive five-phase workflow for creating SkyrimNet actions: YAML files that map LLM-chosen NPC behaviors to Papyrus quest-script functions, verified live through MCP."
resource: "docs/modding/WORKFLOW_ACTIONS.md"
tags: [workflow, actions, yaml, papyrus, eligibility, mcp]
timestamp: 2026-12-17T23:20:00Z
---

# Overview

An action is a YAML file that defines a behavior an NPC can perform in response to dialogue: it maps to a specific Papyrus script function, carries eligibility rules (who can perform it) and exposes parameters the LLM fills at runtime. This concept documents the kit's action-creation workflow, an interactive guide written for AI assistants that walks a user through discovery, script exploration, eligibility design, YAML construction and validation, using the SkyrimNet MCP server as the live source of truth.

This concept documents 1 member source file. Native C++ actions are the parallel path registered through `PublicRegisterCPPAction` — see [core, action & event registration](/api/core-registration.md).

# Member Files

| File | Role |
|---|---|
| `docs/modding/WORKFLOW_ACTIONS.md` | Five-phase interactive action-creation workflow |

# Steps

## Phase 1: Discovery

1. Identify the target mod and the functionality NPCs should use; whether the mod is installed and running; whether its Papyrus `.psc` sources are in the workspace.
2. If source is available, read the scripts for function signatures, docstrings, external-vs-internal functions and prerequisites. Source helps *understand* the mod, but MCP tools are the **source of truth** for live game data (IDs and signatures may differ from files on disk).
3. Find the mod's plugin with `get_plugins` (its `.esp`/`.esm`/`.esl`).
4. Find the mod's quests with `get_quests` (by `plugin` or `name_contains`) and pick the quest that handles the wanted functionality.

## Phase 2: Script Exploration

1. `get_quest_scripts(quest_editor_id)` lists scripts bound to the quest.
2. `get_quest_script_functions(quest_editor_id, script_name)` returns callable functions with names, return types, exact parameter types (Actor, Int, Float, Bool, String, Form) and docstrings — **always use these MCP results**, even with source available.
3. Optionally `get_quest_script_properties` to see what game state the mod tracks.
4. Pick action candidates. Good: action-oriented names (StartFollow, GiveItem, CastSpell), Actor parameters, visible game effects, simple parameter lists. Avoid: internal state functions (`SetState`, `UpdateProgress`, `_Internal*`), quest-stage setters, complex object parameters, functions with no gameplay effect.

## Phase 3: Eligibility Design

Decide who can perform the action and under which conditions, then find decorators with `get_decorators` (by `category` or `name_contains`) and, where needed, faction/global IDs via `get_factions` / `get_globals`.

Common decorators for eligibility (from the source table):

| Decorator | Arguments | Returns | Use For |
|-----------|-----------|---------|---------|
| `is_in_faction` | `actor`, `factionEditorID` | boolean | Faction membership |
| `get_faction_rank` | `actor`, `factionEditorID` | integer | Faction rank |
| `get_actor_value` | `actor`, `avName` | number | Skills, stats |
| `is_follower` | `actor` | boolean | Follower check |
| `is_in_combat` | `actor` | boolean | Combat state |
| `is_hostile_to_actor` | `actor`, `otherActor` | boolean | Hostility |
| `distance_between` | `actor`, `otherActor` | number | Proximity (game units) |
| `actor_has_keyword` | `actor`, `keywordEditorID` | boolean | Keyword check |
| `is_unconscious` / `is_knocked_down` | `actor` | boolean | Incapacitated |
| `has_magic_effect` | `actor`, `effectEditorID` | boolean | Active effect |
| `get_relationship_rank` | `actor1`, `actor2` | number | Relationship |
| `get_global_value` | `globalEditorID` | number | Global variable |

Names are exact and resolve in the same decorator registry prompts use — confirm each with `get_decorators` (there is **no** `is_following_player`, `has_keyword`, `is_dead` or `is_essential`).

## Phase 4: Build the Action

Map function parameters to mapping types:

| Papyrus Type | Mapping Type | When to Use |
|--------------|--------------|-------------|
| `Actor` (self/speaker) | `speaker` | The NPC performing the action |
| `Actor` (target) | `dynamic` | LLM chooses target |
| `Int` / `Float` (fixed) | `static` | Known value |
| `Int` / `Float` (variable) | `dynamic` | LLM chooses value |
| `Bool` | `static` or `dynamic` | Depends on context |
| `String` | `static` or `dynamic` | Depends on context |
| `Form` | `static` | Form ID hex string |

Write the description for the LLM: describe **what the action does** and **when to choose it** (roleplay perspective), using `{{ player.name }}` for the player. Do not repeat eligibility conditions (already checked) and do not be vague — `"Opens trade menu. Only works for merchants not in combat."` is bad; `"Use ONLY if {{ player.name }} asks to trade and you agree. Otherwise, do NOT use this action."` is good.

Core YAML structure:

```yaml
name: "ActionName"
description: "Description for LLM decision-making"
questEditorId: "QuestEditorID"
scriptName: "ScriptName"
executionFunctionName: "FunctionName"
parameterMapping:
  - type: "speaker"        # First param: the NPC
  - type: "dynamic"
    name: "param_name"
    description: "Description for LLM"
  - type: "static"
    value: "fixed_value"
eligibilityRules:
  - conditions:
      - decoratorName: "decorator_name"
        arguments: ["currentActor", "OtherArg"]
        comparisonOperator: "=="   # ==, !=, >, <, >=, <=, contains, not_contains, is_null, is_not_null, is_empty, is_not_empty
        expectedValue: true
    logicalOperator: "AND"
    required: true
tags: []
eventString: "{{ actor.name }} performed the action for {{ player.name }}"
isShortLived: false
enabled: true
defaultPriority: 5
```

## Phase 5: Validation

1. `validate_custom_action` with the full YAML; fix and re-run until `valid: true`.
2. Optionally test the function directly with `execute_quest_function` — **caution: it modifies live game state**; arguments must match the signature exactly.
3. Review the complete YAML, eligibility, LLM parameters and called function with the user before finishing.

# Eligibility Semantics

- Rules combine with **AND**: Final Eligibility = Rule1 AND Rule2 AND ....
- Inside one rule, its conditions combine with that rule's `logicalOperator` (`AND`/`OR`).
- **`required: false` rules are ignored entirely.**
- To express `A AND (B OR C)`, write two rules: rule 1 with condition A (`AND`), rule 2 with conditions B and C joined by `OR`.
- Actor reference tokens are `currentActor` (the NPC being evaluated) and `player` only — do **not** use `actor.UUID` or other variable formats in eligibility rules.

# Event String Templates

| Variable | Description |
|----------|-------------|
| `{{ actor.name }}` | NPC performing the action |
| `{{ actor.UUID }}` | NPC's UUID |
| `{{ player.name }}` | Player's name |
| `{{ player.UUID }}` | Player's UUID |
| `{{ action_name }}` | Name of the action |
| `{{ param_name }}` | Any dynamic parameter by name |

For pronouns use `decnpc()`: `{{ decnpc(actor.UUID).possessivePronoun }}` → his/her/their, `.subjectivePronoun` → he/she/they, `.objectivePronoun` → him/her/them.

# Examples

Trade action (merchant faction):

```yaml
name: "OpenTrade"
description: "Use ONLY if {{ player.name }} asks to trade and you agree. Otherwise, do NOT use this action."
questEditorId: "MyMod_Quest"          # your mod's quest and script;
scriptName: "MyMod_Actions"           # OpenTrade_Execute calls akActor.ShowBarterMenu()
executionFunctionName: "OpenTrade_Execute"
parameterMapping: []
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_faction"
        arguments: ["currentActor", "JobMerchantFaction"]
        comparisonOperator: "!="
        expectedValue: -2
    logicalOperator: "AND"
    required: true
tags: []
enabled: true
defaultPriority: 5
```

Follow action with an event string:

```yaml
name: "AccompanyTarget"
description: "Start accompanying {{ player.name }}. Only use when {{ player.name }} explicitly asks you to follow them."
questEditorId: "SkyrimNetQuest"
scriptName: "SkyrimNetInternal"
executionFunctionName: "StartFollow_Execute"
parameterMapping: []
eligibilityRules:
  - conditions:
      - decoratorName: "is_follower"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
    logicalOperator: "AND"
    required: true
eventString: "{{ actor.name }} began following {{ player.name }}"
isShortLived: false
enabled: true
defaultPriority: 5
```

Complex eligibility — `A AND (B OR C)`: first rule requires the follower-master faction on `currentActor`; second rule joins `is_in_faction(player, "_DFSexRule") == true` **OR** `get_global_value("_DWill") <= 2` with `logicalOperator: OR`. (Devious-style example `DF_DemandOral`, quest `_DTools`, script `_dftools`.)

Dynamic parameters: `SetCombatStyle` maps one `speaker` plus a `dynamic` parameter `style` ("aggressive", "defensive", or "ranged"), eligibility `is_follower == true`, and `eventString: "{{ actor.name }} changed to {{ style }} combat style"` with `isShortLived: true`.

# MCP Tools Quick Reference

| Tool | Purpose |
|------|---------|
| `get_plugins` | List loaded mods |
| `get_quests` | Find quests by plugin/name |
| `get_quest_scripts` | Get scripts on a quest |
| `get_quest_script_functions` | **Get callable functions with signatures** |
| `get_quest_script_properties` | Get script state/properties |
| `get_quest_property_value` | Read specific property value |
| `execute_quest_function` | Test function (use carefully!) |
| `get_decorators` | Find eligibility check functions |
| `get_factions` | Find faction editor IDs |
| `get_globals` | Find global variable IDs |
| `get_keywords` | Find keyword editor IDs |
| `validate_custom_action` | **Validate action YAML** |

# Checklist

Identified target mod and plugin → found relevant quests → listed scripts → explored functions → selected suitable function(s) → designed eligibility with real decorators → mapped parameters → wrote a clear LLM description → validated with `validate_custom_action` → reviewed the YAML with the user.

# Cross-links

Actions are selected through [trigger creation workflow](/workflows/triggers.md) mechanics in the wider trigger/action surface; the same decorators power prompts and eligibility (see [prompt file syntax & decorators](/references/prompt-syntax.md)).

# Citations

[1] `docs/modding/WORKFLOW_ACTIONS.md` — five phases, eligibility semantics, YAML schema, four complete examples, MCP tool reference, workflow checklist.

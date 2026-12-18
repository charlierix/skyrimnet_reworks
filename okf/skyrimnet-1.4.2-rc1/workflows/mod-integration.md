---
type: Workflow
title: "Mod Integration Workflow"
description: "End-to-end workflow for integrating a Skyrim mod with SkyrimNet: discovering what a mod exposes via MCP, deciding the trigger/action/prompt scope, creating and validating the content, and testing the complete integration."
resource: "docs/modding/WORKFLOW_MOD_INTEGRATION.md"
tags: [workflow, integration, triggers, actions, prompts, mcp]
timestamp: 2026-12-17T23:30:00Z
---

# Overview

A complete mod integration typically involves four things: understanding the mod, **triggers** to detect when mod events happen, **actions** to enable NPCs to use mod functions, and **prompts** to add mod awareness to character context. Not every mod needs all three content types — the workflow helps determine what is appropriate.

This concept documents 1 member source file. Detailed steps for each content type live in the sibling concepts [trigger creation](/workflows/triggers.md), [action creation](/workflows/actions.md) and [prompt creation](/workflows/prompts.md).

# Member Files

| File | Role |
|---|---|
| `docs/modding/WORKFLOW_MOD_INTEGRATION.md` | Six-phase mod-integration workflow with decision matrix and complete worked example |

# Key Principle: Source Code vs MCP

| Source | Purpose | When to Use |
|--------|---------|-------------|
| **Source Code** (Papyrus `.psc` files) | *Understanding* — what the mod does, how it works, why | Read first to understand logic, flow, intentions |
| **MCP Tools** | *Truth* — what is actually loaded in-game, exact IDs | **ALWAYS** for editor IDs, function signatures, event names |

MCP is the source of truth: source code may be outdated, modified, or different from what is running. Always verify via MCP before creating triggers, actions or prompts.

# Steps

## Phase 1: Mod Discovery

1. Gather from the user: which mod, what gameplay it adds, whether it runs in-game, whether Papyrus sources are in the workspace.
2. With source available, read the `.psc` scripts for signatures, comments, quest structures, faction usage, globals and event flow; without source, search the web / Nexus documentation and plan to explore via MCP.
3. Identify the plugin: `get_plugins` → note the exact `.esp`/`.esm`/`.esl` filename for filtering.
4. Explore what the mod exposes (source of truth): `get_quests(plugin)`, `get_magic_effects(plugin)`, `get_factions(plugin)`, `get_globals(plugin)`, `get_keywords(plugin)`.
5. Capture live events: `get_monitored_events(count: 100, event_type: "mod_event")` — look for the mod's prefix in `event_name`.
6. For action potential: `get_quest_scripts(questEditorId)` then `get_quest_script_functions(questEditorId, scriptName)`.
7. Summarize exposed data and integration points, recommend what to create, and ask the user where to focus.

## Phase 2: Determine Integration Scope

| Mod Feature | Triggers | Actions | Prompts |
|-------------|----------|---------|---------|
| Fires SKSE ModEvents | Yes — event detection | No | Maybe context |
| Has callable functions | No | Yes — NPC behaviors | No |
| Applies magic effects | Yes — effect detection | No | Yes — status awareness |
| Uses factions for state | Maybe | Yes — eligibility | Yes — role awareness |
| Has global variables | Yes — value thresholds | Yes — eligibility | Yes — state awareness |
| Visible gameplay changes | Yes — detection | Maybe | Yes — context |

Prioritize: **high** = gameplay-impacting events, functions creating meaningful NPC behaviors, state affecting how characters act; **medium** = secondary events, situational actions, extra context; **low** = internal/debug events, non-roleplay state, redundant information. Confirm the scope and estimated file count with the user.

## Phase 3: Create Triggers (if applicable)

Reference: [trigger creation workflow](/workflows/triggers.md). Good candidates: mod events marking significant moments, spell casts of mod-specific spells, effect applications changing character state, quest stages marking progression. Per trigger: query the specific events, identify exact fields to match, choose the response type, design the template, set probability/cooldown against spam, validate with `validate_custom_trigger`.

Naming convention: `modname_feature_event.yaml` — e.g. `deviousfollower_spanking_event.yaml`, `survival_cold_exposure.yaml`, `bathing_wash_complete.yaml`.

# Steps (continued)

## Phase 4: Create Actions (if applicable)

Reference: [action creation workflow](/workflows/actions.md). Good candidates: functions performing visible gameplay actions, functions NPCs would logically use in dialogue, functions with simple parameter requirements. Avoid: internal state management, complex object parameters, debug/testing functions. Per action: get the signature with `get_quest_script_functions`, map parameters (speaker / dynamic / static), design eligibility rules with real decorators, write a clear LLM description, create an event string, validate with `validate_custom_action`.

Naming convention: `ModName_ActionDescription.yaml` — e.g. `DF_DemandOral.yaml`, `Survival_SetupCamp.yaml`, `Bathing_WashSelf.yaml`.

## Phase 5: Create Prompts (if applicable)

Reference: [prompt creation workflow](/workflows/prompts.md). Good candidates: status effects that affect behaviour, faction memberships with roleplay implications, global state characters would be aware of. Per prompt submodule: pick the detection method (effect, faction, global, keyword), query exact editor IDs from MCP, design conditional content per state, handle render modes, validate with `validate_prompt`.

Character-bio submodule naming: `prompts/submodules/character_bio/0XXX_modname.prompt` with number ranges `0000-0099` core info, `0100-0299` basic character data, `0300-0499` mod integrations, `0500-0699` advanced state, `0700+` special conditions.

## Phase 6: Testing and Refinement

1. Validate every file created: `validate_custom_trigger`, `validate_custom_action` and `validate_prompt` must each return `valid: true`.
2. Cross-reference consistency: triggers use event names the mod actually fires; actions reference correct quest/script/function names; prompts check effects/factions that actually exist.
3. Present the complete integration — all files, what each does, how they work together — and let the user test or adjust.

# Complete Worked Example: Devious Follower Integration

Discovery results: plugin `DeviousFollowers.esp`; main quest `_DTools`; key factions `_DMaster` (active follower), `_DFSexRule`, `_DFSpankRule`; key globals `_DflowDebt`, `_DWill`, `_DFBoredom`; mod events `DF-Spank`, `DF-Enslave`.

| Type | Files created |
|------|---------------|
| Triggers | `df_spanking_event.yaml` (player spanked), `df_enslavement.yaml` (enslavement events), `df_scene_start.yaml` (intimate scenes) |
| Actions | `df_demand_oral.yaml`, `df_demand_sex.yaml` (NPC demands), `df_add_debt.yaml` (debt), `df_trigger_punishment.yaml` (punishment) |
| Prompts | `0301_devious_follower.prompt` — comprehensive DF master awareness: tracks debt level, control level and active deals, adjusts NPC demeanor with progression |

Sample trigger — mod event `DF-Spank` rendered as narration nearby NPCs perceive:

```yaml
name: "df_spanking_event"
description: "Trigger when player receives spanking from Devious Follower"
eventCriteria:
  eventType: "mod_event"
  schemaConditions:
    - fieldPath: "event_name"
      operator: "equals"
      value: "DF-Spank"
      caseSensitive: true
response:
  type: "direct_narration"
  content: "*{{ player_name }} is bent over and spanked, {{ player_name }}'s cheeks reddening under the punishment.*"
audience: "nearby_npcs"
enabled: true
probability: 1.0
cooldownSeconds: 60
priority: 5
```

Sample action `DF_DemandOral` (quest `_DTools`, script `_dftools`, function `SexOral`): one `speaker` parameter mapping; rule 1 requires `is_in_faction(currentActor, "_DMaster") == true`; rule 2 joins `is_in_faction(player, "_DFSexRule") == true` OR `get_global_value("_DWill") <= 2`; `eventString: "{{ actor.name }} used {{ player.name }}'s mouth."` — the full YAML is in the source and mirrored in [action creation](/workflows/actions.md).

# MCP Tools Quick Reference

| Tool | Use For |
|------|---------|
| `get_plugins` | List all loaded mods |
| `get_quests` | Find mod quests |
| `get_quest_scripts` | List scripts on quest |
| `get_quest_script_functions` | **Get callable functions** |
| `get_quest_script_properties` | Get script state |
| `get_magic_effects` | Find mod effects |
| `get_factions` | Find mod factions |
| `get_globals` | Find mod globals |
| `get_keywords` | Find mod keywords |
| `get_monitored_events` | **Capture live events** |
| `get_decorators` | Find prompt functions |
| `validate_custom_trigger` | **Validate trigger YAML** |
| `validate_custom_action` | **Validate action YAML** |
| `validate_prompt` | **Validate prompt template** |
| `execute_quest_function` | Test functions (careful!) |
| `get_quest_property_value` | Check runtime state |
| `get_player_info` | Check player state |
| `get_nearby_actors` | Check nearby NPCs |

# Master Checklist

Discovery: plugin name identified; quests, effects, factions, globals queried; mod events checked; script functions explored; findings summarized. Scope: content types decided and prioritized; user confirmed. Triggers: files created for significant events, all validated, cooldowns and probabilities set. Actions: NPC-behaviour files created, eligibility designed, all validated. Prompts: awareness submodules created, render modes handled, all validated. Review: everything cross-referenced for consistency, complete integration presented, adjustments made.

# Cross-links

- Per-type detail: [trigger creation](/workflows/triggers.md), [action creation](/workflows/actions.md), [prompt creation](/workflows/prompts.md).
- Re-laying existing content into a release's layout: [migrating content to Beta 25](/workflows/migration-beta25.md).
- Kit overview: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).

# Citations

[1] `docs/modding/WORKFLOW_MOD_INTEGRATION.md` — six phases; source-code-vs-MCP principle; integration decision matrix; naming conventions; the complete Devious Follower example (8 content files plus 2 full YAML samples); MCP quick reference; master checklist.

---
type: Workflow
title: "Trigger Creation Workflow"
description: "Interactive five-phase workflow for creating SkyrimNet triggers: YAML files that watch game events, filter them with schema conditions and generate thoughts, narration, diary entries, bio updates, virtual-NPC toggles or voice effects."
resource: "docs/modding/WORKFLOW_TRIGGERS.md"
tags: [workflow, triggers, yaml, events, mcp]
timestamp: 2026-12-17T23:22:00Z
---

# Overview

A trigger is a YAML file that watches for specific game events (spell casts, combat, mod events, …), filters them with conditions and generates a response. This concept documents the kit's trigger-creation workflow, an interactive guide for AI assistants covering discovery, live event exploration via MCP, response design, YAML construction and validation.

This concept documents 1 member source file. Trigger-authored narrations and diary entries complement the [action creation workflow](/workflows/actions.md); templates use the syntax documented in [prompt file syntax & decorators](/references/prompt-syntax.md).

# Member Files

| File | Role |
|---|---|
| `docs/modding/WORKFLOW_TRIGGERS.md` | Five-phase interactive trigger-creation workflow |

# Steps

## Phase 1: Discovery

Clarify what event or situation the user wants to react to, what should happen (player thought, narration, NPC awareness, diary entry), whether it targets a specific mod and whether its source is in the workspace. For mod triggers, read Papyrus scripts for `SendModEvent()` calls to learn event names and parameters — but **MCP's `get_monitored_events` is the source of truth** for actual event data: always verify names, fields and values live. Pick the approach by scenario: in-game happenings → `get_monitored_events`; a specific mod → source context plus `event_type: "mod_event"` filtering; spell/effect → `spell_cast` or `active_effect`; combat/death → the standard event list.

## Phase 2: Event Exploration

Query live events (required even with source): `get_monitored_events` with `count` (e.g. 100), optional `include_animations: false` to reduce noise, or `event_type` filtered. Analyze each event's `eventType` (→ `eventCriteria.eventType`), `source`, `summary` and `extraData` (fields → `schemaConditions` `fieldPath`s). Present the matching events and their exact field values to the user, and propose which fields to filter on.

## Phase 3: Response Design

Response types:

| Type | Use For | Example |
|------|---------|---------|
| `player_thought` | Internal thoughts only the player sees | "I feel the magic coursing through me" |
| `player_dialogue` | The player speaks out loud | "That spell took a lot out of me..." |
| `direct_narration` | Narrative text NPCs react to | "*The healing magic washes over the wounded warrior*" |
| `persistent_generic` | Register an event without NPC dialogue | Background event logging |
| `diary_entry` | Create a diary entry for actor(s) | Reflection on significant events |
| `dynamic_bio_update` | Update a character biography | Long-term character development |
| `npc_thought` | Unvoiced thought private to the target NPC(s) | "That stranger smells of blood" |
| `enable_virtual_npc` / `disable_virtual_npc` | Enable or disable a virtual NPC by name (`targetName`) | Wake a spirit companion |
| `activate_voice_effect` / `deactivate_voice_effect` | Apply or clear a voice-effect recipe on targets (`effectId`, `targetScope`) | Werewolf voice during transformation |

Audiences: `player` (only the player, default), `originator`, `target`, `originator_or_target`, `everyone` (all nearby), `nearby_npcs` (NPCs only), `enabled_virtual_npcs`.

For `diary_entry`, `dynamic_bio_update`, `npc_thought` and voice-effect types also set `targetScope` (`triggering_actor`, `player`, `all_pinned_actors`, `all_nearby_actors`, `all_enabled_virtual_npcs`) and `nearbyRadius` (default 2000) for `all_nearby_actors`. For `enable_virtual_npc`/`disable_virtual_npc` set `targetName` (templates allowed); for `activate_voice_effect` set `effectId` (a recipe id).

## Phase 4: Build the Trigger

```yaml
name: "unique_trigger_name"
description: "Human-readable description"
eventCriteria:
  eventType: "EVENT_TYPE_HERE"
  schemaConditions:
    - fieldPath: "field_name"
      operator: "equals"
      value: "expected_value"
      caseSensitive: false   # optional, default true
  # logicalOperator: "OR"     # optional, default AND, how the conditions combine
response:
  type: "player_thought"
  content: "Template with {{ variables }}"
  # targetScope / nearbyRadius / targetName / effectId per response type
audience: "player"
enabled: true
probability: 1.0
cooldownSeconds: 30
priority: 1
interrupt: false   # true purges queued dialogue/audio before responding
```

`eventCriteria` may instead be a list of rule objects (each with its own `eventType` and `schemaConditions`); rules are OR-ed — the trigger fires when any one matches.

Schema condition operators (names exact; an unknown operator never matches and only logs a warning):

| Operator | Field type | Description |
|----------|------------|-------------|
| `equals` / `not_equals` | any | Exact match |
| `contains` / `not_contains` | string, array | Substring match (string) or element match (array) |
| `starts_with` / `ends_with` | string | String prefix/suffix |
| `regex` | string | Regular expression (`std::regex_search`) |
| `greater_than` / `less_than` | number | Numeric comparison |
| `greater_equal` / `less_equal` | number | Numeric with equality |
| `length_equals` / `length_greater` / `length_less` | array | Array length checks |
| `has_field` / `not_has_field` | object | Object has / lacks a property |

String comparisons honour `caseSensitive` (default `true`). There is no `matches_regex`, `greater_than_or_equal` or `less_than_or_equal` — use `regex`, `greater_equal`, `less_equal`.

## Phase 5: Validation

Always validate with `validate_custom_trigger` (full YAML; fix and re-run until `valid: true`), then review the complete YAML, matched events and generated response with the user.

# Content Variables

Set per event by the trigger engine on top of the prompt engine's defaults:

| Variable | Description |
|----------|-------------|
| `{{ originator }}` | Display name of the event's originating actor |
| `{{ originator_uuid }}` | That actor's UUID (usable in decorators, e.g. `{{ decnpc(originator_uuid).possessivePronoun }}`) |
| `{{ target }}` / `{{ target_uuid }}` | The event's target actor name/UUID, when it has one |
| `{{ actor.name }}` / `{{ actor.UUID }}` | The originating actor as a JSON object (same actor as `originator`) |
| `{{ target_actor.name }}` / `{{ target_actor.UUID }}` | The target actor as a JSON object |
| `{{ player_name }}` or `{{ player.name }}` | Player's name (`{{ player.UUID }}` for the UUID) |
| `{{ event_json.field }}` | Any field of the event's `extraData`, e.g. `{{ event_json.spell }}` |
| `{{ event_type }}` | The event type string |
| `{{ event_location }}` | Location recorded on the event |
| `{{ location }}` | Player's current location name |
| `{{ gameTime }}` | In-game date/time string |
| `{{ timestamp }}` | Unix timestamp (seconds) |

Which actor is `originator` depends on the event: for most events the actor the event is about (`actor`, `victim`, `aggressor`, …); for `active_effect` it is the actor the effect was applied to (`event_json.target`) with `target` the caster (a self-cast names the caster either way); for `hit` originator is the aggressor and target the victim; for `death` originator is the victim and target the killer; for `dialogue` originator is the speaker.

An unknown variable is a **render error**, not empty text: the trigger logs the error and posts the template verbatim, braces included. Use only names from this table, `event_json` fields the event actually carries, or decorator calls.

# Event Type Reference

Complete list with key `extraData` fields:

| Event Type | Description | Key fields |
|------------|-------------|-----------|
| `spell_cast` | Spell casting | `actor`, `spell`, `spell_id`, `spell_editor_id` |
| `active_effect` | Magic effect applied/removed | `action` (applied/removed), `effect`, `effect_editor_id`, `caster`, `target`, `caster_uuid`, `target_uuid` |
| `hit` | Combat hit | `aggressor`, `target`, `weapon_id`, `flags` |
| `combat` | Combat state change | `actor`, `target`, `new_state` (Combat/NonCombat) |
| `death` | Actor death | `victim`, `killer`, `death_type`, `is_dead`, `is_summoned` |
| `activation` | Object/furniture use | `actor`, `target_name`, `activator_editor_id` |
| `equip` | Equipment change | `actor`, `item`, `action`, `equipped` |
| `sleep_start` / `sleep_stop` | Sleep events | `actor` |
| `book_read` | Book reading (automatic on Book Menu close, or via the Capture Crosshair hotkey while reading — hotkey captures emit once after the menu closes) | `book_name`, `book_title`, `book_text`, `is_note`, `book_vision_description` |
| `quest_stage` | Quest progression | `quest`, `quest_id`, `stage` |
| `quest_start_stop` | Quest start/end | `quest`, `quest_id`, `started` |
| `location_change` | Location changed | `actor`, `from_location`, `to_location` |
| `container_changed` | Items moved, one event per item stack; moves a `loot`/`container_visit` event or a trade already tells carry a `visit` and stay out of NPCs' prompts (triggers still fire); add a `visit` equals `""` condition to skip those | `item`, `item_count`, `from_container`, `to_container` (actor name or `World`), `visit` (`body`, `actor`, `container`, `trade`, `objects`, or empty), `how` (`picked_up`, `dropped`, `received`, `removed`, `looted`, `given`, `moved`) |
| `loot` | Player looted a body: one event for the whole visit, when the menu closes | `actor`, `body`, `unique`, `taken`/`left` (as one phrase each), `taken_gold`, `left_gold`, `taken_units`, `body_id` |
| `container_visit` | Player stored in / took from a container or someone's inventory; one event per visit, on menu close | `actor`, `container`, `kind` (`container`/`actor`), `stolen`, `role` (`museum_shipment` for a Legacy of the Dragonborn shipment crate), `role_text`, `taken`, `stored`, `taken_gold`, `stored_gold`, `container_id` |
| `pickpocket` | Player picked (or planted on) an NPC's pockets; only the player perceives an unnoticed attempt, victim + nearby NPCs a caught one; shown like a `direct_narration` | `narration` (the attempt as one line), `thief`, `victim`, `item`, `item_count`, `detected`, `reverse` (planted instead of taken) |
| `enter_bleedout` | Actor collapses | `actor` |
| `animation_event` | Animation played | `tag`, `actor_name`, `actor_form_id`, `actor_uuid`, `payload`, `graph_vars` |
| `mod_event` | SKSE mod event | `event_name`, `str_arg`, `num_arg`, `sender_name`, `sender_form_id` |
| `crime` | Criminal activity | `criminal`, `crime_type`, `victim`, `bounty` |
| `dragon_soul` | Dragon soul absorbed | `absorber`, `dragon_name` |
| `dialogue` | AI-generated dialogue | `speaker`, `dialogue`, `listener` |
| `notification` | Corner notification shown to the player | `message` |
| `messagebox` | Message box shown to the player | `message`, `buttons`, `button_count`, `title`, `source_plugin`, `editor_id` |
| `trade_start` / `trade_complete` | Barter menu opened/closed | `merchant`, `merchant_form_id`; complete adds `items_bought`, `items_sold`, `gold_spent`, `gold_received`, `net_gold` |
| `lock_changed` | Lock picked or locked | `actor`, `object_name`, `action` (locked/unlocked), `lock_level` |
| `quest_objective_state` | Quest objective state change | `quest`, `objective`, `old_state`, `new_state` |
| `cell_attach_detach` | Cell attach/detach | `actor`, `from_cell`, `to_cell`, `action` (attach/detach) |
| `scene` / `scene_action` / `scene_phase` | Engine scene lifecycle | `scene_name`, `action`, `participants` / `actor`, `action` / `phase`, `phase_number` |
| `package_apply` / `package_remove` | SkyrimNet package override applied/removed | `actor`, `package_type` |
| `diary_entry_created` | An NPC diary entry was written | `actor`, `emotion`, `importance_score`, `entry_id`, `entry_contents` |
| `custom` | Custom event from Papyrus | `description`, `data` |
| `direct_narration` / `persistent_generic` / `player_thoughts` / `npc_thoughts` | SkyrimNet's own outputs | `narration` / `line` / `dialogue`, `speaker` |
| `dialogue_npc` / `dialogue_player` / `dialogue_player_stt` / `dialogue_player_text` / `dialogue_background` / `dialogue_player_monologue` / `dialogue_player_telepathy` / `dialogue_npc_telepathy` | Vanilla and player dialogue variants | `speaker`, `dialogue`, `listener` |
| `*` | Wildcard — ALL events | (varies) |

`get_monitored_events` shows the live shape; `validate_custom_trigger` rejects an `eventType` the engine does not know.

# Examples

Mod-event trigger (`OSLA_ActorArousalUpdated` from the player, `num_arg > 75`, `player_thought`, probability 0.3, cooldown 300s):

```yaml
name: "osla_high_arousal_thought"
eventCriteria:
  eventType: "mod_event"
  schemaConditions:
    - fieldPath: "event_name"
      operator: "equals"
      value: "OSLA_ActorArousalUpdated"
    - fieldPath: "sender_form_id"
      operator: "equals"
      value: "00000014"   # Player form ID
    - fieldPath: "num_arg"
      operator: "greater_than"
      value: 75
response:
  type: "player_thought"
  content: "My thoughts drift to... distracting places."
audience: "player"
enabled: true
probability: 0.3
cooldownSeconds: 300
priority: 1
```

Notification regex trigger: `eventType: notification`, condition `message` regex `"Blessing of .*"`, response renders the live text with `{{ event_json.message }}`. SkyrimNet's own notifications are excluded, so a trigger never fires on the plugin's own output.

Spell-cast narration: `spell_cast` with `spell` contains "Heal" (case-insensitive) and `actor` equals `{{ player_name }}`, `direct_narration` to `nearby_npcs` at probability 0.5, cooldown 60s: "*Warm golden light flows from {{ player_name }}'s hands as the healing magic takes effect.*"

Active-effect awareness: `active_effect`, `action` equals `removed`, `target_uuid` equals `{{ player.UUID }}`, `effect` contains "Armor" → `player_thought` "The {{ event_json.effect }} spell fades. I feel exposed once more." (cooldown 10s, probability 0.7).

Emote narration: `active_effect` `IdlePlayBowME` applied → `direct_narration` to `nearby_npcs` naming the affected actor: "{{ originator }} bows deeply, {{ decnpc(originator_uuid).possessivePronoun }} eyes lowered." (cooldown 5s, priority 6).

# Checklist

Clarified the reacting scenario → queried `get_monitored_events` → identified `eventType` and `extraData` fields → chose response type and audience → designed the template with known variables → set reasonable probability and cooldown → validated with `validate_custom_trigger` → reviewed the YAML with the user.

# Cross-links

- The action side of the event-driven surface: [action creation workflow](/workflows/actions.md).
- Template syntax and decorators used in content: [prompt file syntax & decorators](/references/prompt-syntax.md).

# Citations

[1] `docs/modding/WORKFLOW_TRIGGERS.md` — five phases, response/audience tables, variable and operator tables, complete event-type reference, five examples, checklist.

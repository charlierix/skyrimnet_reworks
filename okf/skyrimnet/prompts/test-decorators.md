---
type: Prompt modules
title: "Test decorator modules"
description: "Prompt-side decorator harness modules used for testing prompt composition."
resource: "plugins/skyrimnet/base/prompts/submodules/test_decorators/0000_test_header.prompt"
tags: [prompts, testing]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Prompt-side decorator harness modules used for testing prompt composition. This concept documents 11 member source file(s): Prompt Modules (11).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0000_test_header.prompt` | first_person | TEST SUBMODULE - Decorator Testing Header |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0100_actor_decorators.prompt` | isValidActor(actorUUID) | TEST SUBMODULE - Actor Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0200_combat_decorators.prompt` | healthDiff > 0 | TEST SUBMODULE - Combat Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0300_equipment_decorators.prompt` | isClothed | TEST SUBMODULE - Equipment & Inventory Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0350_item_decorators.prompt` | hasGold | TEST SUBMODULE - Item Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0400_faction_relationship_decorators.prompt` | is_in_faction(actorUUID, "CompanionsFaction") | TEST SUBMODULE - Faction & Relationship Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0500_magic_decorators.prompt` | has_magic_effect(actorUUID, "VampireAbSkills02") | TEST SUBMODULE - Magic Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0600_quest_gamesystem_decorators.prompt` | activeQuests and length(activeQuests) > 0 | TEST SUBMODULE - Quest & Game System Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0700_scene_world_decorators.prompt` | get_location(actorUUID) == get_location(player.UUID) | TEST SUBMODULE - Scene & World Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0800_omnisight_state_decorators.prompt` | has_current_location_description() | TEST SUBMODULE - OmniSight, State, & Utility Decorators |
| `plugins/skyrimnet/base/prompts/submodules/test_decorators/0900_template_syntax_tests.prompt` | testNumber > 40 | TEST SUBMODULE - Template Syntax & Built-in Functions |

# Citations

All 11 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

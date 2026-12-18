---
type: Action-Set
title: "Magic action set"
description: "Spell-teaching and magic actions (7)."
resource: "Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/castspell.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Spell-teaching and magic actions (7). This concept documents 7 member source file(s): SkyrimNet Action Configs (7).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/castspell.yaml` | CastSpell | magic | No eventString — the cast is visible in-game (animation + projectile + sound); and we d... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/learnspell.yaml` | LearnSpell | magic | "Use only when {{ player.name }} offers to teach the speaker a named spell an... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/magic.yaml` | Magic | magic | "Category: magic cast or taught right now, outside a fight: cast a spell the... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/studyspelltome.yaml` | StudySpellTome | magic | "Use only when the speaker decides, in this line, to start studying a spell t... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/teachshout.yaml` | TeachShout | magic | "Use only when {{ player.name }} asks a master of the Voice to teach them and... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/teachspell.yaml` | TeachSpell | magic | "Use only when {{ player.name }} asks to learn a spell the speaker knows and... |
| `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/teachspellto.yaml` | TeachSpellTo | magic | "Use only when the speaker agrees in this line to teach a spell they know to... |

# Example Action Config

Excerpt from `Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/castspell.yaml`:

```yaml
customCategory: magic
name: CastSpell
description: "Use when the speaker casts one spell they know right now, outside a fight, asked and agreeing or on their own in this line: mending a friend's wound, a light for a dark passage, a firebolt at a wolf. Not for readying a spell 'in case', a threat or talk about magic, and never to start a fight with a person (Combat). A spell meant for the living is not cast on a corpse. A heal repeats until the target is whole, it stops helping or magicka runs out."
questEditorId: SeverActions
scriptName: SeverActions_SpellCast
executionFunctionName: CastSpell_Execute
parameterMapping:
  - type: speaker
    name: akCaster
    description: the actor raising their hand to work the magic
  - type: dynamic
    name: spellName
    description: "the spell's name alone, exactly as listed under the speaker's known spells, without the words in parentheses after it (e.g. 'Healing', 'Healing Hands', 'Flames'). Match the spell to the target: one marked 'on the caster' lands on the caster, so to heal or ward someone else pick a healing or warding spell not marked so ('Healing Hands', 'Heal Other'); a harmful spell hurts whoever it hits, whatever its school, and is never cast at a friend"
  - type: dynamic
    name: targetName
    description: "the name of the person or creature to cast at; 'self' for the caster; '0' to cast straight ahead or for a self-only spell"
    optional: true
    default: "0"
  - type: static
    value: false
    name: bDualCasting
    description: Static bool - dual-hand cast for double magnitude at double cost
```

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

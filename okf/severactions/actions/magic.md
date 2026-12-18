---
type: Action set
title: "Magic Actions"
description: "Magic actions: cast, learn, study and teach spells and shouts."
resource: "Actions/Magic/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/castspell.yaml"
tags: [magic, spells, shouts, teaching]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Magic actions: cast, learn, study and teach spells and shouts. This concept documents 7 member source file(s): SkyrimNet Action Configs (7).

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
description: "Use when the speaker casts one spell they know right now, outside a fight, asked and agreeing or on their own in this line: mending a friend's wound, a light for a dark passage, a ward before a door, a firebolt at a beast on the road. Not for readying a spell 'in case', a threat, or talk about magic, and never to start a fight with a person (Combat). A heal on a wounded target repeats until they are whole or the caster runs out of magicka."
questEditorId: SeverActions
scriptName: SeverActions_SpellCast
executionFunctionName: CastSpell_Execute
parameterMapping:
  - type: speaker
    name: akCaster
    description: the actor raising their hand to work the magic
  - type: dynamic
    name: spellName
    description: "the spell to cast, exactly as listed under the speaker's known spells (e.g. 'Healing', 'Healing Hands', 'Flames'). Match the delivery to the target: a self-only spell such as 'Healing' or 'Oakflesh' affects only the caster, so to heal or ward someone else pick a touch or aimed spell ('Healing Hands', 'Close Wounds')"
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

# Related

- [Spell and Item Scripts](/scripts/items-spells.md) — SpellCast and SpellTeach aliases implement teaching.

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Action-Set
title: "Items action set"
description: "Item interaction and handling actions (14)."
resource: "Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/bringitem.yaml"
tags: [skyrimnet, actions]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Item interaction and handling actions (14). This concept documents 14 member source file(s): SkyrimNet Action Configs (14).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/bringitem.yaml` | BringItem | items | "Use when the speaker is asked to bring or fetch a thing (never a person) lyi... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dropitem.yaml` | DropItem | items | "Use when the speaker puts things down on the ground in this line, from their... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/giveitem.yaml` | GiveItem | items | "Use when the speaker hands items from their own pack (or, for a merchant, th... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/items.yaml` | Items | items | "Category: the speaker handles things with their own hands, right now: give a... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/lootcontainer.yaml` | LootContainer | items | "Use when the speaker decides or agrees to take things from a chest, barrel,... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/lootcorpse.yaml` | LootCorpse | items | "Use when the speaker decides or agrees to strip a dead body nearby, and does... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/pickupitem.yaml` | PickUpItem | items | "Use when the speaker decides or agrees to pick up a loose item lying nearby... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/readbook.yaml` | ReadBook | items | "Use when the speaker is asked to read a book, note or letter aloud and agree... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/searchcontainer.yaml` | SearchContainer | items | "Use when someone wants to know what a chest, barrel, sack, drawer or strongb... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/searchcorpse.yaml` | SearchCorpse | items | "Use when someone wants to know what a dead body nearby carried and the speak... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/stopreading.yaml` | StopReading | items | "Use when the speaker, reading aloud, has read to the end or finished sharing... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/takeitem.yaml` | TakeItem | items | "Use when someone holds items out to the speaker or agrees to hand them over... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/useitem.yaml` | UseItem | items | "Use when the speaker eats, drinks or takes something they are carrying in th... |
| `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/writeletter.yaml` | WriteLetter | items | "Use when the speaker writes something out by hand in this line and gives the... |

# Example Action Config

Excerpt from `Actions/Items/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/bringitem.yaml`:

```yaml
customCategory: items
name: BringItem
description: "Use when the speaker is asked to bring or fetch a thing (never a person) lying loose nearby (see Nearby Objects) and agrees, or offers and does it now: they pick it up and carry one piece to that person. Not for something already in the speaker's pack (GiveItem), inside a chest or a body, not actually lying nearby, or telling someone else to fetch it. To keep it, PickUpItem. Taking something that belongs to someone else is theft; if seen, the speaker gets a bounty."
questEditorId: SeverActions
scriptName: SeverActions_Loot
executionFunctionName: BringItem_Execute
parameterMapping:
  - type: speaker
    name: akActor
    description: the actor doing the fetching
  - type: dynamic
    name: recipient
    description: "who receives it: exact name as listed in Nearby Actors, or the player's name"
  - type: dynamic
    name: item
    description: "name or kind of the loose item to fetch (e.g. 'sword', 'potion', 'book')"
enabled: true
eligibilityRules:
  - conditions:
      # A traveler on the road: walking to the object would take them off it.
      - decoratorName: "sever_is_traveling"
        arguments: ["currentActor"]
```

# Citations

All 14 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

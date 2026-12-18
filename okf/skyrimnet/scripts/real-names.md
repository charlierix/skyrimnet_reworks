---
type: Papyrus script
title: "Real-names scripts"
description: "RealNamesChange / RealNamesReset scripts applying realistic NPC name sets."
resource: "Source/Scripts/RealNamesChange.psc"
tags: [papyrus, names]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

RealNamesChange / RealNamesReset scripts applying realistic NPC name sets. This concept documents 2 member source file(s): Papyrus Script Sources (2).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `Source/Scripts/RealNamesChange.psc` | Quest | 5 | 0 | 0 | 826 |
| `Source/Scripts/RealNamesReset.psc` | activemagiceffect | 2 | 1 | 0 | 52 |

# Script Interfaces

### `Source/Scripts/RealNamesChange.psc`

`ScriptName RealNamesChange extends Quest`

- Functions (5): FormListHas, ShouldRenameActor, ChangeName, QuestNameFalse, QuestNameTrue
- Events (0): -
- States (0): -
- Properties (27): RNBandit, RNForsworn, RNGuard, RNStendarr, RNThalmor, RNVampire, RNDragon, RNDragonPriest, RNDaedra, RNCreature, RNOther, RNDoLastNames, RNQuestName, FacBandit, FacForsworn, FacHagraven, FacGuard, FacStendarr, FacThalmor, FacVampire, FacVampireThrall, FacDragon, FacDragonPriest, FacDaedra ... (+3 more)

### `Source/Scripts/RealNamesReset.psc`

`ScriptName RealNamesReset extends activemagiceffect`

- Functions (2): FormListHas, AddActorBaseToExclusionList
- Events (1): OnEffectStart
- States (0): -
- Properties (2): UniquesRename, NonUniqueNoRename

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

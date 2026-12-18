---
type: Action set
title: "Arrest Actions"
description: "SkyrimNet action package for the Arrest module: arrests, bounty handling, escort and persuasion pleas, jail, pardon and release flows."
resource: "Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptescortplea.yaml"
tags: [arrest, bounty, jail, guards]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

SkyrimNet action package for the Arrest module: arrests, bounty handling, escort and persuasion pleas, jail, pardon and release flows. This concept documents 24 member source file(s): SkyrimNet Action Configs (24).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptescortplea.yaml` | AcceptEscortPlea | arrest | "Only for the guard marching a prisoner to jail, after the prisoner stopped t... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptpersuasion.yaml` | AcceptPersuasion | arrest | "Only for the guard confronting {{ player.name }} over a bounty after {{ play... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/addbountytonpc.yaml` | AddBountyToNPC | arrest | "Use when the speaker charges someone here other than {{ player.name }} with... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/addbountytoplayer.yaml` | AddBountyToPlayer | arrest | "Use when the speaker charges {{ player.name }} with a crime they saw them co... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/appealduringescort.yaml` | AppealDuringEscort | arrest | "Only for a prisoner being marched to jail: the speaker calls on the escortin... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arrest.yaml` | Arrest | arrest | "Category: the law, when the speaker takes a legal step in this line: charge... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arrestnpc.yaml` | ArrestNPC | arrest | "Use when the speaker, a guard, takes an NPC who is here into custody in this... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/arrestplayer.yaml` | ArrestPlayer | arrest | "Use when the speaker decides in this line to enforce the bounty {{ player.na... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dispatchguardtoarrest.yaml` | DispatchGuardToArrest | arrest | "Use when the speaker, a guard, is ordered in this line to go and bring in a... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dispatchguardtohome.yaml` | DispatchGuardToHome | arrest | "Use when the speaker, a guard, is ordered in this line to search a named per... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dropthecharge.yaml` | DropTheCharge | arrest | "Only for the guard questioning one of {{ player.name }}'s companions over a... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/freefromjail.yaml` | FreeFromJail | arrest | "Use when the speaker decides in this line to release a nearby NPC locked in... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/goquietly.yaml` | GoQuietly | arrest | "Only for a companion a guard has stopped over their bounty: in this line the... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/orderarrest.yaml` | OrderArrest | arrest | "Use when the speaker, a jarl or housecarl, decides in this line to have some... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/orderjailed.yaml` | OrderJailed | arrest | "Only during a judgment, with a prisoner brought before the speaker in restra... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/orderrelease.yaml` | OrderRelease | arrest | "Only during a judgment, with a prisoner brought before the speaker in restra... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/pardonprisoner.yaml` | PardonPrisoner | arrest | "Use when the speaker, a jarl or housecarl, orders someone held in this hold'... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/paynpcbountytoguard.yaml` | PayNpcBountyToGuard | arrest | "Use when {{ player.name }} pays to clear another person's bounty in this hol... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/payoffcharge.yaml` | PayOffCharge | arrest | "Only for a companion a guard has stopped over their bounty: in this line the... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/pressthecharge.yaml` | PressTheCharge | arrest | "Only for the guard questioning one of {{ player.name }}'s companions over a... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/refusearrest.yaml` | RefuseArrest | arrest | "Only for a companion a guard has stopped over their bounty: in this line the... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/rejectescortplea.yaml` | RejectEscortPlea | arrest | "Only for the guard marching a prisoner to jail, after the prisoner stopped t... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/rejectpersuasion.yaml` | RejectPersuasion | arrest | "Only for the guard confronting {{ player.name }} over a bounty after {{ play... |
| `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/takethemin.yaml` | TakeThemIn | arrest | "Only for the guard questioning one of {{ player.name }}'s companions over a... |

# Example Action Config

Excerpt from `Actions/Arrest/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/acceptescortplea.yaml`:

```yaml
customCategory: arrest
name: AcceptEscortPlea
description: "Only for the guard marching a prisoner to jail, after the prisoner stopped the march to plead: the guard is won over (convinced, bought or moved to mercy) and lets them go on the spot, cuffs off. Give this verdict once the plea has been heard; while still listening, just talk (the march resumes on its own after about a minute). Not won over: RejectEscortPlea."
questEditorId: SeverActions
scriptName: SeverActions_Arrest
executionFunctionName: AcceptEscortPlea_Internal
parameterMapping:
  - type: speaker
    name: akGuard
    description: the escorting guard agreeing to let the prisoner go
enabled: true
defaultPriority: 9
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_combat"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
    logicalOperator: "AND"
    required: true
  - conditions:
      - decoratorName: "is_busy"
```

# Related

- [Arrest and Kidnap Scripts](/scripts/law-arrest.md) — The Papyrus arrest and kidnap scripts implement these action handlers.
- [Crime and Arrest Prompts](/prompts/crime-arrest.md) — Arrest, trespass and truce prompts supply the LLM context.
- [Player Guide](/docs/player-guide.md) — The player guide documents the law page and bounties.

# Citations

All 24 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

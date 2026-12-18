---
type: Script-Module
title: "Kidnap module"
description: "Kidnap/abduction quest flow."
resource: "00 Core/Source/Scripts/SeverActions_Kidnap.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Kidnap/abduction quest flow. This concept documents 2 member source file(s): Papyrus Script Sources (1); Compiled Papyrus Scripts (1).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Kidnap.psc` | Quest | 82 | 9 | 0 | 4132 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Kidnap.pex` | 143.7KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Kidnap.psc`

`ScriptName SeverActions_Kidnap extends Quest`

- Functions (82): _Arrest, DebugMsg, _IsFollower, _ResolvePlace, _CancelTravel, _AppendGossip, _RetractVanishedGossip, ChronoArm, LeashFrameworkActive, LeashWristAvailable, _LeashArmorForStyle, _RemoveHandLeashFrom ... (+70 more, see source)
- Events (9): OnChronoTick_Kidnap, OnTravelComplete, OnCellLoadedReapplyHome, OnArrival, OnKidnapGuardRecall, OnLeashFrameworkPulled, OnLeashFrameworkRagdollPulled, OnLeashFrameworkUnleash, OnInit
- States (0): -
- Properties (48): SPEED_JOG, TRAVEL_OPTIONS_LONGRANGE, TRAVEL_PACKAGE_PRIORITY, TRAVEL_TARGET_KEYWORD_FORMID, TieAnchorSlack, TieAnchorLength, TieAnchorHeight, TieStandOffset, TieReachDistance, TieArrivalDistance, PlayerTieReachDistance, DegradedArrivalDistance, DegradedBindReach, KIDNAP_HOOD_FORMID, KIDNAP_IDLE_KNEEL_EXIT, KIDNAP_MARKER_FORMID, KIDNAP_SIT_PKG_FORMID, KIDNAP_GUARD_PKG_FORMID, TIE_HOLD_PKG_FORMID, CAPTIVE_QUEST_FORMID, CAPTIVE_ALIAS_POOL_SIZE, KIDNAP_BOUNTY, KIDNAP_GOSSIP_DAYS, KIDNAP_SEARCH_DAYS ... (+24 more)

# Citations

All 2 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

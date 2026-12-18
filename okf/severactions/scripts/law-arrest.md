---
type: Script group
title: "Arrest and Kidnap Scripts"
description: "Arrest and kidnap law scripts: bounty, judgment, player arrest and capture flows."
resource: "00 Core/Source/Scripts/SeverActions_Arrest.psc"
tags: [papyrus, arrest, kidnap, bounty]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Arrest and kidnap law scripts: bounty, judgment, player arrest and capture flows. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Arrest.psc` | Quest | 130 | 21 | 0 | 6635 |
| `00 Core/Source/Scripts/SeverActions_ArrestBounty.psc` | Quest | 14 | 1 | 0 | 372 |
| `00 Core/Source/Scripts/SeverActions_ArrestJudgment.psc` | Quest | 11 | 0 | 0 | 440 |
| `00 Core/Source/Scripts/SeverActions_ArrestPlayer.psc` | Quest | 52 | 5 | 0 | 1521 |
| `00 Core/Source/Scripts/SeverActions_Kidnap.psc` | Quest | 82 | 9 | 0 | 4128 |
| `00 Core/Source/Scripts/SeverActions_Mod_Arrest.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 80 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Arrest.pex` | 192.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestBounty.pex` | 15.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestJudgment.pex` | 14.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestPlayer.pex` | 52.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Kidnap.pex` | 143.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Arrest.pex` | 2.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Arrest.psc`

`ScriptName SeverActions_Arrest extends Quest`

- Functions (130): ResetSessionCooldowns, Maintenance, OnGameLoaded, HealOrphanedCaptivitySandboxes, JailFenceDirect, ClearStaleArrestState, _BeginGuardTask, _GuardOffSchedule, _PrisonerOffSchedule, _LeaveTaskFaction, _LeaveFactionClean, ArrestNPC_Internal ... (+118 more, see source)
- Events (21): OnInit, OnTrackedStatsEvent, OnNativeSandboxCleanup, OnArrestSessionTimeout, OnPrismaCancelArrest, OnPrismaReleasePrisoner, OnFenceArrest, OnFenceRelease, OnEscortReapplyPackages, OnArrival, OnChronoTick_Arrest, OnLeashFrameworkPulled, OnLeashFrameworkRagdollPulled, OnLeashFrameworkUnleash, OnTrespassNoticed, OnTrespassWake, OnTrespassWakeEnd, OnVerb_Arrest, OnHotkey_Arrest, OnPrismaClearBounty
- States (0): -
- Properties (76): SeverActions_WaitingArrest, SeverActions_Arrested, SeverActions_Jailed, dunPrisonerFaction, CrimeFactionWhiterun, CrimeFactionRift, CrimeFactionHaafingar, CrimeFactionEastmarch, CrimeFactionReach, CrimeFactionFalkreath, CrimeFactionPale, CrimeFactionHjaalmarch, CrimeFactionWinterhold, SeverActions_FollowTargetKW, SeverActions_SandboxAnchorKW, SeverActions_DispatchTravel, SeverActions_GuardApproachTarget, SeverActions_GuardEscortPackage, SeverActions_FollowGuard_Prisoner, SeverActions_PrisonerSandBox, SeverActions_DispatchJog, SeverActions_DispatchWalk, SeverActions_PrisonerCuffs, SeverActions_PrisonerRags ... (+52 more)

### `00 Core/Source/Scripts/SeverActions_ArrestBounty.psc`

`ScriptName SeverActions_ArrestBounty extends Quest`

- Functions (14): Maintenance, MigrateLegacyStorage, DrainLegacyFaction, GetTrackedBounty, SetTrackedBounty, ModTrackedBounty, ClearTrackedBounty, ApplyTrackedBountyToVanilla, GetTrackedBountyForGuard, NormalizeCrimeType, AddBountyToPlayer_Internal, AddBountyToNPC_Internal ... (+2 more, see source)
- Events (1): OnBountyPayChoice
- States (0): -
- Properties (3): ArrestScript, NPC_CHARGE_MAX, NPC_CHARGE_COOLDOWN

### `00 Core/Source/Scripts/SeverActions_ArrestJudgment.psc`

`ScriptName SeverActions_ArrestJudgment extends Quest`

- Functions (11): Maintenance, StartJudgment, ResetState, ResolveBusyTarget, CheckJudgmentProgress, DefaultToJail, _ClaimEnd, OrderRelease_Execute, OrderJailed_Execute, EndJudgment, _EndJudgmentClaimed
- Events (0): -
- States (0): -
- Properties (1): ArrestScript

### `00 Core/Source/Scripts/SeverActions_ArrestPlayer.psc`

`ScriptName SeverActions_ArrestPlayer extends Quest`

- Functions (52): Maintenance, OnGameLoaded, ChronoArm, ResetCooldowns, ArrestPlayer_Internal, ShowPlayerArrestMenu, HandlePayFine, HandleSubmitToArrest, HandleResistArrest, HandleBribe, HandlePersuade, HandleNoSelection ... (+40 more, see source)
- Events (5): OnChronoTick_ArrestPlayer, OnArrestPromptChoiceEvent, OnPersuasionFailedEvent, OnResistCombatEndedEvent, OnParleyEvent
- States (0): -
- Properties (3): ArrestScript, PARLEY_COOLDOWN, ResistMaxWaitSeconds

### `00 Core/Source/Scripts/SeverActions_Kidnap.psc`

`ScriptName SeverActions_Kidnap extends Quest`

- Functions (82): _Arrest, DebugMsg, _IsFollower, _ResolvePlace, _CancelTravel, _AppendGossip, _RetractVanishedGossip, ChronoArm, LeashFrameworkActive, LeashWristAvailable, _LeashArmorForStyle, _RemoveHandLeashFrom ... (+70 more, see source)
- Events (9): OnChronoTick_Kidnap, OnTravelComplete, OnCellLoadedReapplyHome, OnArrival, OnKidnapGuardRecall, OnLeashFrameworkPulled, OnLeashFrameworkRagdollPulled, OnLeashFrameworkUnleash, OnInit
- States (0): -
- Properties (48): SPEED_JOG, TRAVEL_OPTIONS_LONGRANGE, TRAVEL_PACKAGE_PRIORITY, TRAVEL_TARGET_KEYWORD_FORMID, TieAnchorSlack, TieAnchorLength, TieAnchorHeight, TieStandOffset, TieReachDistance, TieArrivalDistance, PlayerTieReachDistance, DegradedArrivalDistance, DegradedBindReach, KIDNAP_HOOD_FORMID, KIDNAP_IDLE_KNEEL_EXIT, KIDNAP_MARKER_FORMID, KIDNAP_SIT_PKG_FORMID, KIDNAP_GUARD_PKG_FORMID, TIE_HOLD_PKG_FORMID, CAPTIVE_QUEST_FORMID, CAPTIVE_ALIAS_POOL_SIZE, KIDNAP_BOUNTY, KIDNAP_GOSSIP_DAYS, KIDNAP_SEARCH_DAYS ... (+24 more)

### `00 Core/Source/Scripts/SeverActions_Mod_Arrest.psc`

`ScriptName SeverActions_Mod_Arrest extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, NoteLeashFrameworkVersion
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

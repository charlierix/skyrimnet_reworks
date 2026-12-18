---
type: Script-Module
title: "Papyrus arrest pipeline"
description: "Arrest flow: player arrest, bounty handling, judgment and the arrest module bridge."
resource: "00 Core/Source/Scripts/SeverActions_Arrest.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Arrest flow: player arrest, bounty handling, judgment and the arrest module bridge. This concept documents 10 member source file(s): Papyrus Script Sources (5); Compiled Papyrus Scripts (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Arrest.psc` | Quest | 134 | 21 | 0 | 6703 |
| `00 Core/Source/Scripts/SeverActions_ArrestBounty.psc` | Quest | 14 | 1 | 0 | 372 |
| `00 Core/Source/Scripts/SeverActions_ArrestJudgment.psc` | Quest | 11 | 0 | 0 | 440 |
| `00 Core/Source/Scripts/SeverActions_ArrestPlayer.psc` | Quest | 53 | 5 | 0 | 1574 |
| `00 Core/Source/Scripts/SeverActions_Mod_Arrest.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 80 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Arrest.pex` | 195.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestBounty.pex` | 15.8KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestJudgment.pex` | 14.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_ArrestPlayer.pex` | 54.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Arrest.pex` | 2.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Arrest.psc`

`ScriptName SeverActions_Arrest extends Quest`

- Functions (134): ResetSessionCooldowns, Maintenance, OnGameLoaded, HealOrphanedCaptivitySandboxes, JailFenceDirect, ClearStaleArrestState, _BeginGuardTask, _GuardOffSchedule, _PrisonerOffSchedule, _LeaveTaskFaction, _LeaveFactionClean, ArrestNPC_Internal ... (+122 more, see source)
- Events (21): OnInit, OnTrackedStatsEvent, OnNativeSandboxCleanup, OnArrestSessionTimeout, OnPrismaCancelArrest, OnPrismaReleasePrisoner, OnFenceArrest, OnFenceRelease, OnEscortReapplyPackages, OnArrival, OnChronoTick_Arrest, OnLeashFrameworkPulled, OnLeashFrameworkRagdollPulled, OnLeashFrameworkUnleash, OnTrespassNoticed, OnTrespassWake, OnTrespassWakeEnd, OnVerb_Arrest, OnHotkey_Arrest, OnPrismaClearBounty
- States (0): -
- Properties (78): SeverActions_WaitingArrest, SeverActions_Arrested, SeverActions_Jailed, dunPrisonerFaction, CrimeFactionWhiterun, CrimeFactionRift, CrimeFactionHaafingar, CrimeFactionEastmarch, CrimeFactionReach, CrimeFactionFalkreath, CrimeFactionPale, CrimeFactionHjaalmarch, CrimeFactionWinterhold, SeverActions_FollowTargetKW, SeverActions_SandboxAnchorKW, SeverActions_DispatchTravel, SeverActions_GuardApproachTarget, SeverActions_GuardEscortPackage, SeverActions_FollowGuard_Prisoner, SeverActions_PrisonerSandBox, SeverActions_DispatchJog, SeverActions_DispatchWalk, SeverActions_PrisonerCuffs, SeverActions_PrisonerRags ... (+54 more)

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

- Functions (53): Maintenance, OnGameLoaded, ChronoArm, ResetCooldowns, ArrestPlayer_Internal, ShowPlayerArrestMenu, HandlePayFine, HandleSubmitToArrest, HandleResistArrest, HandleBribe, HandlePersuade, HandleNoSelection ... (+41 more, see source)
- Events (5): OnChronoTick_ArrestPlayer, OnArrestPromptChoiceEvent, OnPersuasionFailedEvent, OnResistCombatEndedEvent, OnParleyEvent
- States (0): -
- Properties (3): ArrestScript, PARLEY_COOLDOWN, ResistMaxWaitSeconds

### `00 Core/Source/Scripts/SeverActions_Mod_Arrest.psc`

`ScriptName SeverActions_Mod_Arrest extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, NoteLeashFrameworkVersion
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Related

- [Arrest action set](/skyrimnet/actions/law-order/arrest.md) — The Papyrus pipeline drives the arrest action set

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

---
type: Script group
title: "Companion Scripts"
description: "Companion lifecycle scripts: follow, follower management and companion life and mind modules."
resource: "00 Core/Source/Scripts/SeverActions_CompanionLife.psc"
tags: [papyrus, followers, companions]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Companion lifecycle scripts: follow, follower management and companion life and mind modules. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_CompanionLife.psc` | Quest | 29 | 4 | 0 | 1147 |
| `00 Core/Source/Scripts/SeverActions_CompanionMind.psc` | Quest | 17 | 5 | 0 | 683 |
| `00 Core/Source/Scripts/SeverActions_Follow.psc` | Quest | 70 | 19 | 3 | 2451 |
| `00 Core/Source/Scripts/SeverActions_FollowerManager.psc` | Quest | 390 | 36 | 0 | 10776 |
| `00 Core/Source/Scripts/SeverActions_Mod_Companions.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 70 |
| `00 Core/Source/Scripts/SeverActions_Mod_Followers.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 181 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_CompanionLife.pex` | 40.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_CompanionMind.pex` | 23.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Follow.pex` | 78.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_FollowerManager.pex` | 347.6KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Companions.pex` | 2.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Followers.pex` | 7.6KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_CompanionLife.psc`

`ScriptName SeverActions_CompanionLife extends Quest`

- Functions (29): Maintenance, ChronoArm, DebugMsg, _IsFollower, GetGameTimeInSeconds, WrapPersistentEvent, SpeakingWouldInterruptScene, CheckFollowerBanter, FireFollowerBanter, OnFollowerBanter, RecordBanterTopic, CheckOffScreenLifeEvents ... (+17 more, see source)
- Events (4): OnChronoTick_CompanionLife, OnLLMBanterReady, OnOffScreenLifeReady, OnInit
- States (0): -
- Properties (13): SECONDS_PER_GAME_HOUR, OffScreenLifeMinRealGapSeconds, OffScreenGracePeriodHours, BanterHistoryMax, KEY_LAST_BANTER_GT, KEY_NEXT_BANTER_GT, KEY_BANTER_HISTORY, KEY_LAST_LIFE_EVENT_GT, KEY_NEXT_LIFE_EVENT_GT, KEY_DISMISS_GT, KEY_LAST_CONSEQUENCE_GT, KEY_OFFSCREEN_BOUNTY_TOTAL, KEY_OFFSCREEN_DEBT

### `00 Core/Source/Scripts/SeverActions_CompanionMind.psc`

`ScriptName SeverActions_CompanionMind extends Quest`

- Functions (17): Maintenance, _MigrateAssessTimes, _CopyAssessTime, ChronoArm, AssessmentBusy, DebugMsg, _IsFollower, GetGameTimeInSeconds, SpeakingWouldInterruptScene, CheckRelationshipAssessments, FireRelationshipAssessment, OnRelationshipAssessment ... (+5 more, see source)
- Events (5): OnChronoTick_CompanionMind, OnAssessRelNow, OnLLMRelAssessReady, OnLLMInterAssessReady, OnInit
- States (0): -
- Properties (12): SECONDS_PER_GAME_HOUR, AssessmentMinRealGapSeconds, KEY_LAST_ASSESS_GT, KEY_NEXT_ASSESS_GT, KEY_BOND_RESET_GT, ASSESS_LAST, ASSESS_NEXT, ASSESS_RESET, ASSESS_INTER_LAST, ASSESS_INTER_NEXT, KEY_LAST_INTER_ASSESS_GT, KEY_NEXT_INTER_ASSESS_GT

### `00 Core/Source/Scripts/SeverActions_Follow.psc`

`ScriptName SeverActions_Follow extends Quest`

- Functions (70): HeldState, Held, HeldSure, GetSafeInteriorPackage, ResolveWaitInPlacePackage, GetWaitSandboxPackage, _ApplyWaitPackage, _ListWaitRow, RemoveWaitSandboxPackages, _ListPoolFollow, _UnlistPoolFollow, _ListPoolSeats ... (+58 more, see source)
- Events (19): OnInit, OnSkyrimNetPackageRemoved, OnSkyrimNetPackageAdded, OnNativeSandboxCleanup, OnSafeInteriorChanged, OnSafeInteriorReEval, OnSafeInteriorReassert, OnSafeInteriorRelease, OnSafeInteriorToggle, OnPauseOnOpenToggle, OnTravelPopupFollowersOnly, OnTravelPopupToggle, OnLLMTrespassToggle, OnYieldPromptToggle, OnFriendlyFireToggle, OnCasualFollowRecycle, OnTagAlongChoice, OnExternalWaitAdopt, OnNativeFollowReseat
- States (3): to, change, present
- Properties (41): FollowPackagePriority, FollowerSlots, FOLLOW_QUEST_FORMID, FOLLOW_ALIAS_POOL_SIZE, CAMP_PERSIST_QUEST_FORMID, CAMP_PERSIST_POOL_SIZE, RETAINER_PERSIST_QUEST_FORMID, RETAINER_PERSIST_POOL_SIZE, SeverActions_FollowerFollowKW, SeverActions_ActivelyFollowing, SeverActions_WaitingFaction, SandboxPackage, SafeInteriorSandboxPackage, SandboxPackagePriority, SafeInteriorSandboxPriority, HELD_JOURNEY, HELD_TRAVEL_SEAT, HELD_FOLLOW_SEAT, HELD_SANDBOXING, HELD_LINKED_REFS, HELD_ORPHAN_REG, HELD_SCHED_SEAT, HELD_GUARD_SEAT, HELD_WAITING_FACTION ... (+17 more)

### `00 Core/Source/Scripts/SeverActions_FollowerManager.psc`

`ScriptName SeverActions_FollowerManager extends Quest`

- Functions (390): _MigrationDue, _MigrationDone, Maintenance, RunDeferredMaintenance, DetectExistingFollowers, RecoverCustomAIFollowers, OnboardExternalTeammate, _TeammateResumeEnlisted, PollTeammateResume, _RunTeammateResumeStrips, ReposeBoundCaptivesOnCellLoad, ResolvePrismaTarget ... (+378 more, see source)
- Events (36): OnInit, OnSleepStart, OnNativeTeammateDetected, OnNativeTeammateResumed, OnNativeTeammateRemoved, OnVanillaFollowTopic, OnNativeFurnitureCleanup, OnCompanionSeat, OnCellLoadedReapplyHome, OnHomeFallbackReassert, OnSchedYield, OnPrismaAssignHome, OnPrismaClearHome, OnPrismaSetWorkLoc, OnPrismaClearWorkLoc, OnPrismaSetPlayLoc, OnPrismaClearPlayLoc, OnPrismaSetCombatStyle, OnPrismaSetEssential, OnPrismaSetNearbyExcluded
- States (0): -
- Properties (247): MaxFollowers, FollowerTeleportDistance, TeleportCooldownSeconds, ShowFollowerContext, NearbyExcludedTags, UIScale, RapportDecayRate, AllowAutonomousLeaving, EnableRestrainAction, UseLeashFramework, LeashAttachment, LeashStyle, LeashMinLength, LeashMaxLength, EnableKidnapActions, LeavingThreshold, ShowNotifications, DebugMode, RelationshipCooldown, AutoRelAssessment, AssessmentCooldownMinHours, AssessmentCooldownMaxHours, AutoInterFollowerAssessment, InterFollowerCooldownMinHours ... (+223 more)

### `00 Core/Source/Scripts/SeverActions_Mod_Companions.psc`

`ScriptName SeverActions_Mod_Companions extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, OnChronoDead
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Followers.psc`

`ScriptName SeverActions_Mod_Followers extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

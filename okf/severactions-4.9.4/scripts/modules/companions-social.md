---
type: Script-Module
title: "Companion & social modules"
description: "Follower/companion management, companion life and mind, familiarity, social integration and NFF compatibility."
resource: "00 Core/Source/Scripts/SeverActions_CompanionLife.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Follower/companion management, companion life and mind, familiarity, social integration and NFF compatibility. This concept documents 18 member source file(s): Papyrus Script Sources (9); Compiled Papyrus Scripts (9).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_CompanionLife.psc` | Quest | 29 | 4 | 0 | 1147 |
| `00 Core/Source/Scripts/SeverActions_CompanionMind.psc` | Quest | 17 | 5 | 0 | 683 |
| `00 Core/Source/Scripts/SeverActions_Familiarity.psc` | Quest | 5 | 4 | 1 | 217 |
| `00 Core/Source/Scripts/SeverActions_Follow.psc` | Quest | 70 | 19 | 3 | 2512 |
| `00 Core/Source/Scripts/SeverActions_FollowerManager.psc` | Quest | 402 | 36 | 0 | 11064 |
| `00 Core/Source/Scripts/SeverActions_Mod_Companions.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 70 |
| `00 Core/Source/Scripts/SeverActions_Mod_Followers.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 187 |
| `00 Core/Source/Scripts/SeverActions_Mod_Social.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 63 |
| `00 Core/Source/Scripts/SeverActions_NFFLib.psc` | ? | 7 | 0 | 0 | 131 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_CompanionLife.pex` | 40.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_CompanionMind.pex` | 23.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Familiarity.pex` | 7.7KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Follow.pex` | 80.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_FollowerManager.pex` | 359.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Companions.pex` | 2.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Followers.pex` | 8.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Social.pex` | 2.3KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_NFFLib.pex` | 6.0KB | compiled Papyrus counterpart |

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

### `00 Core/Source/Scripts/SeverActions_Familiarity.psc`

`ScriptName SeverActions_Familiarity extends Quest`

- Functions (5): Maintenance, DebugMsg, _IsFollower, ProcessNextReputationAssessment, OnReputationAssessResult
- Events (4): OnFamiliarityBlurbImport, OnReputationAssessRequest, OnLLMRepAssessReady, OnInit
- States (1): is
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Follow.psc`

`ScriptName SeverActions_Follow extends Quest`

- Functions (70): HeldState, Held, HeldSure, GetSafeInteriorPackage, ResolveWaitInPlacePackage, GetWaitSandboxPackage, _ApplyWaitPackage, _ListWaitRow, RemoveWaitSandboxPackages, _ListPoolFollow, _UnlistPoolFollow, _ListPoolSeats ... (+58 more, see source)
- Events (19): OnInit, OnSkyrimNetPackageRemoved, OnSkyrimNetPackageAdded, OnNativeSandboxCleanup, OnSafeInteriorChanged, OnSafeInteriorReEval, OnSafeInteriorReassert, OnSafeInteriorRelease, OnSafeInteriorToggle, OnPauseOnOpenToggle, OnTravelPopupFollowersOnly, OnTravelPopupToggle, OnLLMTrespassToggle, OnYieldPromptToggle, OnFriendlyFireToggle, OnCasualFollowRecycle, OnTagAlongChoice, OnExternalWaitAdopt, OnNativeFollowReseat
- States (3): to, change, present
- Properties (42): FollowPackagePriority, FollowerSlots, FOLLOW_QUEST_FORMID, FOLLOW_ALIAS_POOL_SIZE, CAMP_PERSIST_QUEST_FORMID, CAMP_PERSIST_POOL_SIZE, RETAINER_PERSIST_QUEST_FORMID, RETAINER_PERSIST_POOL_SIZE, SeverActions_FollowerFollowKW, SeverActions_ActivelyFollowing, SeverActions_WaitingFaction, SandboxPackage, SafeInteriorSandboxPackage, SandboxPackagePriority, SafeInteriorSandboxPriority, HELD_JOURNEY, HELD_TRAVEL_SEAT, HELD_FOLLOW_SEAT, HELD_SANDBOXING, HELD_LINKED_REFS, HELD_ORPHAN_REG, HELD_SCHED_SEAT, HELD_GUARD_SEAT, HELD_WAITING_FACTION ... (+18 more)

### `00 Core/Source/Scripts/SeverActions_FollowerManager.psc`

`ScriptName SeverActions_FollowerManager extends Quest`

- Functions (402): _MigrationDue, _MigrationDone, Maintenance, RunDeferredMaintenance, DetectExistingFollowers, RecoverCustomAIFollowers, OnboardExternalTeammate, _TeammateResumeEnlisted, PollTeammateResume, _RunTeammateResumeStrips, ReposeBoundCaptivesOnCellLoad, ResolvePrismaTarget ... (+390 more, see source)
- Events (36): OnInit, OnSleepStart, OnNativeTeammateDetected, OnNativeTeammateResumed, OnNativeTeammateRemoved, OnVanillaFollowTopic, OnNativeFurnitureCleanup, OnCompanionSeat, OnCellLoadedReapplyHome, OnHomeFallbackReassert, OnSchedYield, OnPrismaAssignHome, OnPrismaClearHome, OnPrismaSetWorkLoc, OnPrismaClearWorkLoc, OnPrismaSetPlayLoc, OnPrismaClearPlayLoc, OnPrismaSetCombatStyle, OnPrismaSetEssential, OnPrismaSetNearbyExcluded
- States (0): -
- Properties (248): MaxFollowers, FollowerTeleportDistance, TeleportCooldownSeconds, ShowFollowerContext, NearbyExcludedTags, UIScale, RapportDecayRate, AllowAutonomousLeaving, EnableRestrainAction, UseLeashFramework, LeashAttachment, LeashStyle, LeashMinLength, LeashMaxLength, EnableKidnapActions, LeavingThreshold, ShowNotifications, DebugMode, RelationshipCooldown, AutoRelAssessment, AssessmentCooldownMinHours, AssessmentCooldownMaxHours, AutoInterFollowerAssessment, InterFollowerCooldownMinHours ... (+224 more)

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

### `00 Core/Source/Scripts/SeverActions_Mod_Social.psc`

`ScriptName SeverActions_Mod_Social extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, OnChronoDead
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_NFFLib.psc`

`ScriptName SeverActions_NFFLib extends (none)`

- Functions (7): GetNFFController, _InvalidateTrackOnlyCache, NFFWait, NFFResume, NFFSparFaction, NFFDismiss, NFFRecruit
- Events (0): -
- States (0): -
- Properties (0): -

# Related

- [Prompt dialog views](/ui/prompt-dialogs.md) — Follow, retainer and travel decision dialogs are rendered by the PrismaUI prompt views

# Citations

All 18 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

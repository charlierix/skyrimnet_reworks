---
type: Script group
title: "Economy and Enterprise Scripts"
description: "Economy scripts: currency, debt, looting and enterprises."
resource: "00 Core/Source/Scripts/SeverActions_Currency.psc"
tags: [papyrus, economy, enterprises, debt]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Economy scripts: currency, debt, looting and enterprises. This concept documents 12 member source file(s): Papyrus Script Sources (6); Compiled Papyrus Scripts (6).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Currency.psc` | Quest | 72 | 4 | 0 | 1310 |
| `00 Core/Source/Scripts/SeverActions_Debt.psc` | Quest | 38 | 5 | 0 | 1299 |
| `00 Core/Source/Scripts/SeverActions_Enterprises.psc` | Quest | 61 | 22 | 0 | 1690 |
| `00 Core/Source/Scripts/SeverActions_Loot.psc` | Quest | 55 | 5 | 0 | 1777 |
| `00 Core/Source/Scripts/SeverActions_Mod_Economy.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 99 |
| `00 Core/Source/Scripts/SeverActions_Mod_Enterprises.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 54 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Currency.pex` | 35.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Debt.pex` | 49.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Enterprises.pex` | 64.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Loot.pex` | 56.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Economy.pex` | 3.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Enterprises.pex` | 2.4KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Currency.psc`

`ScriptName SeverActions_Currency extends Quest`

- Functions (72): Maintenance, OnGameLoaded, ApplyFinalAuditCourtPackage, FinalAuditEscortSize, FinalAuditGarrisonFirst, FinalAuditGarrisonLast, PostFinalAuditGarrisons, EnsureFinalAuditEscort, SetFinalAuditEscortSandbox, ApplyFinalAuditApproachPackages, StandDownFinalAudit, DisbandFinalAudit ... (+60 more, see source)
- Events (4): OnInit, OnCollectPaymentChoice, OnTradeChoice, OnVerb_Economy
- States (0): -
- Properties (11): Gold001, IdleGive, IdleTake, IdleThreaten, GoldSound, UseGiveAnimation, UseTakeAnimation, UseThreatenAnimation, UseGoldSound, AnimDelay, AllowConjuredGold

### `00 Core/Source/Scripts/SeverActions_Debt.psc`

`ScriptName SeverActions_Debt extends Quest`

- Functions (38): Maintenance, ChronoArm, DrainLegacySummaryKeys, _ParseDebtIdFromPrisma, MigrateFromStorageUtilIfNeeded, GetLegacyKey, ClearLegacySlot, GetGameTimeInSeconds, DaysFromSeconds, SecondsFromDays, DebugMsg, GetDebtCount ... (+26 more, see source)
- Events (5): OnInit, OnChronoTick_Debt, OnPrismaPayDebt, OnPrismaForgiveDebt, OnDebtChoice
- States (0): -
- Properties (16): DebugMode, EnableOverdueReminders, OverdueGracePeriodHours, ReportThresholdHours, DebtorFaction, CreditorFaction, KEY_COUNT, KEY_ACTOR_INFO, KEY_COMPLAINTS, KEY_MIGRATED, SECONDS_PER_GAME_HOUR, SECONDS_PER_GAME_DAY, DEBT_CONFIRM_CREATE, DEBT_CONFIRM_RECURRING, DEBT_CONFIRM_FORGIVE, DEBT_CONFIRM_ADD

### `00 Core/Source/Scripts/SeverActions_Enterprises.psc`

`ScriptName SeverActions_Enterprises extends Quest`

- Functions (61): _Gold, Maintenance, _TravelKW, _FM, DebugMsg, _FollowQuest, _FollowAlias, _DisengageForTravel, _ClearTravelQuietly, _MigrateRenownCap, _MigrateCampCuts, ApplyFinalAuditCourtPackage ... (+49 more, see source)
- Events (22): OnInit, OnLevySquadDwell, OnFinalAuditEscortMode, OnFinalAuditDeployed, OnFinalAuditApproach, OnFinalAuditStandDown, OnFinalAuditDisbanded, OnFinalAuditArrived, OnStewardVisitTravel, OnStewardVisitArrived, OnStewardVisitEnd, OnFinalAuditTravel, OnFinalAuditTravelAbort, OnTravelComplete, OnVentureDeparted, OnCampMusterEvent, OnCampMemberSeen, OnCampMemberDied, OnCampReleased, OnUpdateGameTime
- States (0): -
- Properties (14): FID_TRAVEL_TARGET_KW, SPEED_WALK, SPEED_JOG, ARRIVAL_DISTANCE, TRAVEL_PACKAGE_PRIORITY, TRAVEL_OPTIONS_QUIETLONG, STEWARD_VISIT_PRIORITY, AUDIT_FOLLOW_HANDOFF, FOLLOW_QUEST_FORMID, FOLLOW_POOL_SIZE, CAMP_PERSIST_QUEST_FORMID, CAMP_PERSIST_POOL_SIZE, RETAINER_PERSIST_QUEST_FORMID, RETAINER_PERSIST_POOL_SIZE

### `00 Core/Source/Scripts/SeverActions_Loot.psc`

`ScriptName SeverActions_Loot extends Quest`

- Functions (55): InitializeDiaryEvents, WalkToReference, EscapeJsonString, ToLowerCase, _StripLeadingArticle, GetContainerByRefID, PickUpItem_IsEligible, PickUpItem_Execute, LootContainer_IsEligible, LootContainer_Execute, TryPickLock, SearchContainer_Execute ... (+43 more, see source)
- Events (5): OnCombatSpoils, OnDiaryCancelled, OnDiaryEntrySelected, OnChronoTick_Loot, OnVerb_Items
- States (0): -
- Properties (21): INTERACTION_DISTANCE, READING_TEXT_PARTS, BookReader, BookReadingStartTime, BookReadingTimeout, BookReadingContinueDelay, BookReadingUpdateInterval, BookReadMode, IdleGive, IdleTake, IdlePickUpItem, IdleSearchingChest, IdleLootBody, IdleForceDefaultState, IdleDrinkPotion, IdleEatSoup, IdleBook_Reading, IdleBook_ReadingSitting, IdleNoteRead, GoToRefPackage, TargetRefAlias

### `00 Core/Source/Scripts/SeverActions_Mod_Economy.psc`

`ScriptName SeverActions_Mod_Economy extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_Mod_Enterprises.psc`

`ScriptName SeverActions_Mod_Enterprises extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

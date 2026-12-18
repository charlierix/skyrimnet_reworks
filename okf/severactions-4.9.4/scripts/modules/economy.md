---
type: Script-Module
title: "Economy & currency modules"
description: "Currency handling, debt tracking and the economy module bridge."
resource: "00 Core/Source/Scripts/SeverActions_Currency.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Currency handling, debt tracking and the economy module bridge. This concept documents 6 member source file(s): Papyrus Script Sources (3); Compiled Papyrus Scripts (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Currency.psc` | Quest | 72 | 4 | 0 | 1310 |
| `00 Core/Source/Scripts/SeverActions_Debt.psc` | Quest | 38 | 5 | 0 | 1299 |
| `00 Core/Source/Scripts/SeverActions_Mod_Economy.psc` | SeverActions_ModuleBase | 5 | 1 | 0 | 99 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Currency.pex` | 35.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Debt.pex` | 49.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Economy.pex` | 3.9KB | compiled Papyrus counterpart |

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

### `00 Core/Source/Scripts/SeverActions_Mod_Economy.psc`

`ScriptName SeverActions_Mod_Economy extends SeverActions_ModuleBase`

- Functions (5): BundleId, ContractVersion, OnModuleLoad, OnChronoDead, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

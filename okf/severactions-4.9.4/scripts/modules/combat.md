---
type: Script-Module
title: "Papyrus combat modules"
description: "Combat orchestration, brawl management, ambush handling and yield/surrender alias."
resource: "00 Core/Source/Scripts/SeverActions_Ambush.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Combat orchestration, brawl management, ambush handling and yield/surrender alias. This concept documents 10 member source file(s): Papyrus Script Sources (5); Compiled Papyrus Scripts (5).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Ambush.psc` | Quest | 27 | 5 | 0 | 873 |
| `00 Core/Source/Scripts/SeverActions_Brawl.psc` | Quest | 34 | 10 | 0 | 1239 |
| `00 Core/Source/Scripts/SeverActions_Combat.psc` | Quest | 59 | 11 | 0 | 1887 |
| `00 Core/Source/Scripts/SeverActions_Mod_Combat.psc` | SeverActions_ModuleBase | 3 | 1 | 0 | 57 |
| `00 Core/Source/Scripts/SeverActions_YieldAlias.psc` | ReferenceAlias | 0 | 1 | 0 | 21 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Ambush.pex` | 29.1KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Brawl.pex` | 44.2KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Combat.pex` | 62.9KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_Mod_Combat.pex` | 2.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_YieldAlias.pex` | 1.5KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Ambush.psc`

`ScriptName SeverActions_Ambush extends Quest`

- Functions (27): Maintenance, _RegisterEvents, _AbandonStandoffOnLoad, _TravelKW, ChronoArm, GetNearestThug, CheckAmbushApproach, BeginAmbushStandoff, _HoldPriority, _HoldPackage, _HoldOnPlayer, _ReleaseHold ... (+15 more, see source)
- Events (5): OnInit, OnChronoTick_Ambush, OnVentureAmbush, OnPersuasionFailedEvent, OnVentureThugCombat
- States (0): -
- Properties (7): FID_TRAVEL_TARGET_KW, FID_HOLD_PACKAGE, PKG_OWNER, HOLD_ROW, SPEED_JOG, TRAVEL_PACKAGE_PRIORITY, TICK_INTERVAL

### `00 Core/Source/Scripts/SeverActions_Brawl.psc`

`ScriptName SeverActions_Brawl extends Quest`

- Functions (34): GetInstance, RegisterEvents, OnGameLoaded, PushBrawlConfigToNative, ChallengeBrawl_Execute, ShowPlayerChallengePopup, ChronoArm, ClosePlayerChallengePopup, StartChallengeFollow, StopChallengeFollow, AcceptBrawl_Execute, DeclineBrawl_Execute ... (+22 more, see source)
- Events (10): OnInit, OnBrawlHandsClean, OnBrawlRekick, OnBrawlPromptChoice, OnChronoTick_Brawl, OnChallengeExpired, OnDuelPrepare, OnDuelRestore, OnBrawlStarted, OnBrawlEnded
- States (0): -
- Properties (20): DGIntimidateFaction, csWEBrawler, PendingChallengeExpiry, BrawlCooldownDuration, ChallengeFollowDistance, PopupPollIntervalSec, TrackOnlyRerecruitDelay, PendingPopupId, PendingPopupChallenger, PendingPopupStartTime, PendingOverlayChallenger, OverlayRetryCount, STRIP_WAS_TEAMMATE, STRIP_WAS_NFF, STRIP_SPAR_FACTION, STRIP_LISTED, STRIP_RERECRUIT, STRIP_RESEAT_NFF, STRIP_VANILLA_SEAT, STRIP_RESTORE_BITS

### `00 Core/Source/Scripts/SeverActions_Combat.psc`

`ScriptName SeverActions_Combat extends Quest`

- Functions (59): TruceProbe, CampProbe, CampFreezeHere, CampSwearHere, CampThawHere, TruceProbeTarget, GetInstance, PushCeasefireConfigToNative, PushTruceConfigToNative, AttackTarget_Execute, _AttackTarget, TurnRefused ... (+47 more, see source)
- Events (11): OnInit, OnForcedCombatEnded, OnCeasefireBroken, OnYieldBroken, OnArrival, OnCampChallenge, OnCampChallengeChoice, OnCampChallengeCleanup, OnCampHoardPlundered, OnVerb_Combat, OnHotkey_Combat
- States (0): -
- Properties (27): CurrentFollowerFaction, SkyrimNetFollowerFaction, SeverActions_AttackFaction, SeverActions_TargetFaction, CombatCooldownDuration, SeverSurrenderedFaction, SeverHostileFactions, TruceEnabled, TruceLeaders, TruceQuestNPCs, TruceDungeons, TruceNecromancers, TruceForsworn, TruceVampires, TruceRadius, CampChallengeEnabled, ChallengeApproachDistance, CampChallengeCardEnabled, ChallengeParleySeconds, ChallengeParleyDistance, CampTakeoverEnabled, CampFreezeRespawn, YieldSlots, YieldPersistenceEnabled ... (+3 more)

### `00 Core/Source/Scripts/SeverActions_Mod_Combat.psc`

`ScriptName SeverActions_Mod_Combat extends SeverActions_ModuleBase`

- Functions (3): BundleId, ContractVersion, OnModuleLoad
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_YieldAlias.psc`

`ScriptName SeverActions_YieldAlias extends ReferenceAlias`

- Functions (0): -
- Events (1): OnDeath
- States (0): -
- Properties (0): -

# Citations

All 10 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

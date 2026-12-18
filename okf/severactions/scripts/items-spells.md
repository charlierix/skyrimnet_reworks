---
type: Script group
title: "Spell and Item Scripts"
description: "Spell casting and item module scripts: teach, cast and alias bridges."
resource: "00 Core/Source/Scripts/SeverActions_Mod_Items.psc"
tags: [papyrus, spells, items]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Spell casting and item module scripts: teach, cast and alias bridges. This concept documents 8 member source file(s): Papyrus Script Sources (4); Compiled Papyrus Scripts (4).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_Mod_Items.psc` | SeverActions_ModuleBase | 4 | 1 | 0 | 107 |
| `00 Core/Source/Scripts/SeverActions_SpellCast.psc` | Quest | 12 | 0 | 0 | 346 |
| `00 Core/Source/Scripts/SeverActions_SpellCastAlias.psc` | ReferenceAlias | 3 | 2 | 0 | 229 |
| `00 Core/Source/Scripts/SeverActions_SpellTeach.psc` | Quest | 63 | 1 | 0 | 1626 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_Mod_Items.pex` | 4.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SpellCast.pex` | 12.4KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SpellCastAlias.pex` | 6.0KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SpellTeach.pex` | 50.9KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_Mod_Items.psc`

`ScriptName SeverActions_Mod_Items extends SeverActions_ModuleBase`

- Functions (4): BundleId, ContractVersion, OnModuleLoad, ServiceBool
- Events (1): OnInit
- States (0): -
- Properties (0): -

### `00 Core/Source/Scripts/SeverActions_SpellCast.psc`

`ScriptName SeverActions_SpellCast extends Quest`

- Functions (12): GetInstance, CastSpell_Execute, _RollMisfire, _Misfire, _DispatchOneCast, _AbortCastCleanup, GetPackageForSlot, RecastSameSlot, _CasterHasSlot, FindFreeSlot, ResolveTarget, PlaceAimMarker
- Events (0): -
- States (0): -
- Properties (6): SpellCastCaster00, SpellCastCaster01, SpellCastCaster02, SpellCastCaster03, XMarkerBase, MaxAimDistance

### `00 Core/Source/Scripts/SeverActions_SpellCastAlias.psc`

`ScriptName SeverActions_SpellCastAlias extends ReferenceAlias`

- Functions (3): StartCastTracking, OnCastComplete, CleanupCast
- Events (2): OnUpdate, OnPackageEnd
- States (0): -
- Properties (6): TargetAlias, SlotPackage, PollInterval, MaxPollsWaitingForStart, PollsBeforeForceFire, MaxPollsInFlight

### `00 Core/Source/Scripts/SeverActions_SpellTeach.psc`

`ScriptName SeverActions_SpellTeach extends Quest`

- Functions (63): GetSpellSchool, GetActorValueForSchool, GetSpellDifficulty, GetSkillRequirement, _RequiredSkill, GetLearningDuration, _LessonFailChance, CalculateFailureChance, RollOutcome, _CanLearn, _MeetsSkillRequirement, _ApplyExhaustion ... (+51 more, see source)
- Events (1): OnChronoTick_SpellTeach
- States (0): -
- Properties (20): IdleTeaching, IdleLearning, IdleForceDefaultState, FadeToBlackImod, FadeToBlackHoldImod, FadeToBlackBackImod, LearningDurationBase, ExhaustionPercentage, RequireSkillCheck, GrantSkillXP, SkillXPAmount, UseFadeToBlack, EnableFailureSystem, FailureDifficultyMult, PendingCleanupCreature, SpellLearnedFXS, LongFadeOutSeconds, FadeBackSeconds, kStandingReadSeconds, MaxStudentDistance

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

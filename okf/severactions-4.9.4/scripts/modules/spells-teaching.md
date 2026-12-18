---
type: Script-Module
title: "Spellcasting & teaching modules"
description: "Spell-casting alias and teach-spell flows."
resource: "00 Core/Source/Scripts/SeverActions_SpellCast.psc"
tags: [papyrus]
timestamp: 2026-12-18T05:21:15Z
---

# Overview

Spell-casting alias and teach-spell flows. This concept documents 6 member source file(s): Papyrus Script Sources (3); Compiled Papyrus Scripts (3).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `00 Core/Source/Scripts/SeverActions_SpellCast.psc` | Quest | 18 | 0 | 0 | 449 |
| `00 Core/Source/Scripts/SeverActions_SpellCastAlias.psc` | ReferenceAlias | 8 | 2 | 0 | 379 |
| `00 Core/Source/Scripts/SeverActions_SpellTeach.psc` | Quest | 63 | 1 | 0 | 1627 |

## Compiled Papyrus Scripts

| File | Size | Note |
|---|---|---|
| `00 Core/Scripts/SeverActions_SpellCast.pex` | 16.7KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SpellCastAlias.pex` | 10.5KB | compiled Papyrus counterpart |
| `00 Core/Scripts/SeverActions_SpellTeach.pex` | 51.0KB | compiled Papyrus counterpart |

# Script Interfaces

### `00 Core/Source/Scripts/SeverActions_SpellCast.psc`

`ScriptName SeverActions_SpellCast extends Quest`

- Functions (18): GetInstance, CastSpell_Execute, SpellNameFromList, NarrateCast, _RefuseCastOnDead, _RefuseHarmfulCast, _RollMisfire, _Misfire, _DispatchOneCast, _AbortCastCleanup, GetPackageForSlot, RecastHeal ... (+6 more, see source)
- Events (0): -
- States (0): -
- Properties (6): SpellCastCaster00, SpellCastCaster01, SpellCastCaster02, SpellCastCaster03, XMarkerBase, MaxAimDistance

### `00 Core/Source/Scripts/SeverActions_SpellCastAlias.psc`

`ScriptName SeverActions_SpellCastAlias extends ReferenceAlias`

- Functions (8): StartCastTracking, _GiveUpCast, _NarrateCastFailed, OnCastComplete, ContinueHealRun, _NaturalRegen, _HealRunStopped, CleanupCast
- Events (2): OnUpdate, OnPackageEnd
- States (0): -
- Properties (8): TargetAlias, SlotPackage, MaxHealRecasts, MaxHealStalls, PollInterval, MaxPollsWaitingForStart, PollsBeforeForceFire, MaxPollsInFlight

### `00 Core/Source/Scripts/SeverActions_SpellTeach.psc`

`ScriptName SeverActions_SpellTeach extends Quest`

- Functions (63): GetSpellSchool, GetActorValueForSchool, GetSpellDifficulty, GetSkillRequirement, _RequiredSkill, GetLearningDuration, _LessonFailChance, CalculateFailureChance, RollOutcome, _CanLearn, _MeetsSkillRequirement, _ApplyExhaustion ... (+51 more, see source)
- Events (1): OnChronoTick_SpellTeach
- States (0): -
- Properties (20): IdleTeaching, IdleLearning, IdleForceDefaultState, FadeToBlackImod, FadeToBlackHoldImod, FadeToBlackBackImod, LearningDurationBase, ExhaustionPercentage, RequireSkillCheck, GrantSkillXP, SkillXPAmount, UseFadeToBlack, EnableFailureSystem, FailureDifficultyMult, PendingCleanupCreature, SpellLearnedFXS, LongFadeOutSeconds, FadeBackSeconds, kStandingReadSeconds, MaxStudentDistance

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.4` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

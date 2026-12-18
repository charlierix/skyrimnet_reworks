---
type: Reference
title: "Papyrus Headers A-L"
description: "Papyrus scripting API headers A-L (Actor, ObjectReference, Form, Quest, UI suites and more) pinned as the type-safe scripting surface."
resource: "headers/Action.psc"
tags: [papyrus, headers, api]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Papyrus scripting API headers A-L (Actor, ObjectReference, Form, Quest, UI suites and more) pinned as the type-safe scripting surface. This concept documents 46 member source file(s): Papyrus Script Sources (46).

# Member Files

## Papyrus Script Sources

| File | Extends | Functions | Events | States | Lines |
|---|---|---|---|---|---|
| `headers/Action.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Activator.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/ActiveMagicEffect.psc` | ? | 49 | 0 | 0 | 52 |
| `headers/Actor.psc` | ObjectReference | 222 | 0 | 0 | 235 |
| `headers/ActorBase.psc` | Form | 45 | 0 | 0 | 48 |
| `headers/ActorUtil.psc` | ? | 5 | 0 | 0 | 8 |
| `headers/Alias.psc` | ? | 42 | 0 | 0 | 45 |
| `headers/Ammo.psc` | Form | 3 | 0 | 0 | 6 |
| `headers/Armor.psc` | Form | 40 | 0 | 0 | 76 |
| `headers/ArmorAddon.psc` | Form | 12 | 0 | 0 | 15 |
| `headers/Art.psc` | Form | 2 | 0 | 0 | 5 |
| `headers/AssociationType.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Book.psc` | Form | 4 | 0 | 0 | 7 |
| `headers/Cell.psc` | Form | 15 | 0 | 0 | 18 |
| `headers/Class.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/ColorForm.psc` | Form | 8 | 0 | 0 | 11 |
| `headers/CombatStyle.psc` | Form | 54 | 0 | 0 | 57 |
| `headers/Debris.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Debug.psc` | ? | 31 | 0 | 0 | 34 |
| `headers/DialogueGenericScript.psc` | Quest | 0 | 0 | 0 | 7 |
| `headers/EffectShader.psc` | Form | 2 | 0 | 0 | 5 |
| `headers/Enchantment.psc` | Form | 13 | 0 | 0 | 16 |
| `headers/EncounterZone.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/EquipSlot.psc` | Form | 2 | 0 | 0 | 5 |
| `headers/Explosion.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Faction.psc` | Form | 44 | 0 | 0 | 61 |
| `headers/FootstepSet.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Form.psc` | ? | 61 | 0 | 0 | 65 |
| `headers/FormList.psc` | Form | 8 | 0 | 0 | 12 |
| `headers/Furniture.psc` | Activator | 0 | 0 | 0 | 3 |
| `headers/Game.psc` | ? | 140 | 0 | 0 | 143 |
| `headers/GlobalVariable.psc` | Form | 5 | 0 | 0 | 8 |
| `headers/Hazard.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/HeadPart.psc` | Form | 10 | 0 | 0 | 21 |
| `headers/Idle.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/ImageSpaceModifier.psc` | Form | 5 | 0 | 0 | 8 |
| `headers/ImpactDataSet.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Key.psc` | MiscObject | 0 | 0 | 0 | 3 |
| `headers/Keyword.psc` | Form | 4 | 0 | 0 | 7 |
| `headers/LeveledActor.psc` | Form | 8 | 0 | 0 | 11 |
| `headers/LeveledItem.psc` | Form | 12 | 0 | 0 | 15 |
| `headers/LeveledSpell.psc` | Form | 8 | 0 | 0 | 11 |
| `headers/Light.psc` | Form | 1 | 0 | 0 | 4 |
| `headers/LightingTemplate.psc` | Form | 0 | 0 | 0 | 3 |
| `headers/Location.psc` | Form | 12 | 0 | 0 | 15 |
| `headers/LocationRefType.psc` | Keyword | 0 | 0 | 0 | 3 |

# Script Interfaces

### `headers/Action.psc`

`ScriptName Action extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Activator.psc`

`ScriptName Activator extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/ActiveMagicEffect.psc`

`ScriptName ActiveMagicEffect extends (none)`

- Functions (49): AddInventoryEventFilter, Dispel, GetBaseObject, GetCasterActor, GetTargetActor, RegisterForAnimationEvent, RegisterForLOS, RegisterForSingleLOSGain, RegisterForSingleLOSLost, RegisterForSingleUpdate, RegisterForSleep, RegisterForTrackedStatsEvent ... (+37 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Actor.psc`

`ScriptName Actor extends ObjectReference`

- Functions (222): ModFavorPoints, ModFavorPointsWithGlobal, MakePlayerFriend, AddPerk, AddShout, AddSpell, AllowBleedoutDialogue, AllowPCDialogue, AttachAshPile, CanFlyHere, ClearArrested, ClearExpressionOverride ... (+210 more, see source)
- Events (0): -
- States (0): -
- Properties (8): CritStage_None, CritStage_GooStart, CritStage_GooEnd, CritStage_DisintegrateStart, CritStage_DisintegrateEnd, EquipSlot_Default, EquipSlot_RightHand, EquipSlot_LeftHand

### `headers/ActorBase.psc`

`ScriptName ActorBase extends Form`

- Functions (45): GetClass, GetDeadCount, GetGiftFilter, GetRace, GetSex, IsEssential, IsInvulnerable, IsProtected, IsUnique, SetEssential, SetInvulnerable, SetProtected ... (+33 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/ActorUtil.psc`

`ScriptName ActorUtil extends (none)`

- Functions (5): AddPackageOverride, RemovePackageOverride, CountPackageOverride, ClearPackageOverride, RemoveAllPackageOverride
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Alias.psc`

`ScriptName Alias extends (none)`

- Functions (42): GetOwningQuest, RegisterForAnimationEvent, RegisterForLOS, RegisterForSingleLOSGain, RegisterForSingleLOSLost, RegisterForSingleUpdate, RegisterForUpdate, RegisterForUpdateGameTime, RegisterForSingleUpdateGameTime, RegisterForSleep, RegisterForTrackedStatsEvent, StartObjectProfiling ... (+30 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Ammo.psc`

`ScriptName Ammo extends Form`

- Functions (3): IsBolt, GetProjectile, GetDamage
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Armor.psc`

`ScriptName Armor extends Form`

- Functions (40): GetWarmthRating, GetArmorRating, GetAR, SetArmorRating, SetAR, ModArmorRating, ModAR, GetModelPath, SetModelPath, GetIconPath, SetIconPath, GetMessageIconPath ... (+28 more, see source)
- Events (0): -
- States (0): -
- Properties (32): kSlotMask30, kSlotMask31, kSlotMask32, kSlotMask33, kSlotMask34, kSlotMask35, kSlotMask36, kSlotMask37, kSlotMask38, kSlotMask39, kSlotMask40, kSlotMask41, kSlotMask42, kSlotMask43, kSlotMask44, kSlotMask45, kSlotMask46, kSlotMask47, kSlotMask48, kSlotMask49, kSlotMask50, kSlotMask51, kSlotMask52, kSlotMask53 ... (+8 more)

### `headers/ArmorAddon.psc`

`ScriptName ArmorAddon extends Form`

- Functions (12): GetModelPath, SetModelPath, GetModelNumTextureSets, GetModelNthTextureSet, SetModelNthTextureSet, GetNumAdditionalRaces, GetNthAdditionalRace, GetSlotMask, SetSlotMask, AddSlotToMask, RemoveSlotFromMask, GetMaskForSlot
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Art.psc`

`ScriptName Art extends Form`

- Functions (2): GetModelPath, SetModelPath
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/AssociationType.psc`

`ScriptName AssociationType extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Book.psc`

`ScriptName Book extends Form`

- Functions (4): GetSpell, GetSkill, IsRead, IsTakeable
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Cell.psc`

`ScriptName Cell extends Form`

- Functions (15): GetActorOwner, GetFactionOwner, IsAttached, IsInterior, Reset, SetActorOwner, SetFactionOwner, SetFogColor, SetFogPlanes, SetFogPower, SetPublic, GetNumRefs ... (+3 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Class.psc`

`ScriptName Class extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/ColorForm.psc`

`ScriptName ColorForm extends Form`

- Functions (8): GetColor, SetColor, GetRed, GetGreen, GetBlue, GetHue, GetSaturation, GetValue
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/CombatStyle.psc`

`ScriptName CombatStyle extends Form`

- Functions (54): GetOffensiveMult, GetDefensiveMult, GetGroupOffensiveMult, GetAvoidThreatChance, GetMeleeMult, GetRangedMult, GetMagicMult, GetShoutMult, GetStaffMult, GetUnarmedMult, SetOffensiveMult, SetDefensiveMult ... (+42 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Debris.psc`

`ScriptName Debris extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Debug.psc`

`ScriptName Debug extends (none)`

- Functions (31): CenterOnCell, CenterOnCellAndWait, PlayerMoveToAndWait, CloseUserLog, DebugChannelNotify, DumpAliasData, GetConfigName, GetPlatformName, GetVersionNumber, MessageBox, Notification, OpenUserLog ... (+19 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/DialogueGenericScript.psc`

`ScriptName DialogueGenericScript extends Quest`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (3): RoomRentalCost, Gold, RentHours

### `headers/EffectShader.psc`

`ScriptName EffectShader extends Form`

- Functions (2): Play, Stop
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Enchantment.psc`

`ScriptName Enchantment extends Form`

- Functions (13): IsHostile, GetNumEffects, GetNthEffectMagnitude, GetNthEffectArea, GetNthEffectDuration, GetNthEffectMagicEffect, GetCostliestEffectIndex, SetNthEffectMagnitude, SetNthEffectArea, SetNthEffectDuration, GetBaseEnchantment, GetKeywordRestrictions ... (+1 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/EncounterZone.psc`

`ScriptName EncounterZone extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/EquipSlot.psc`

`ScriptName EquipSlot extends Form`

- Functions (2): GetNumParents, GetNthParent
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Explosion.psc`

`ScriptName Explosion extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Faction.psc`

`ScriptName Faction extends Form`

- Functions (44): CanPayCrimeGold, GetCrimeGold, GetCrimeGoldNonViolent, GetCrimeGoldViolent, GetInfamy, GetInfamyNonViolent, GetInfamyViolent, GetReaction, GetStolenItemValueCrime, GetStolenItemValueNoCrime, IsFactionInCrimeGroup, IsPlayerExpelled ... (+32 more, see source)
- Events (0): -
- States (0): -
- Properties (13): kFaction_HiddenFromNPC, kFaction_SpecialCombat, kFaction_TrackCrime, kFaction_IgnoreMurder, kFaction_IgnoreAssault, kFaction_IgnoreStealing, kFaction_IgnoreTrespass, kFaction_NoReportCrime, kFaction_CrimeGoldDefaults, kFaction_IgnorePickpocket, kFaction_Vendor, kFaction_CanBeOwner, kFaction_IgnoreWerewolf

### `headers/FootstepSet.psc`

`ScriptName FootstepSet extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Form.psc`

`ScriptName Form extends (none)`

- Functions (61): GetFormID, GetGoldValue, HasKeyword, PlayerKnows, RegisterForAnimationEvent, RegisterForLOS, RegisterForSingleLOSGain, RegisterForSingleLOSLost, RegisterForSingleUpdate, RegisterForSleep, RegisterForTrackedStatsEvent, RegisterForUpdate ... (+49 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/FormList.psc`

`ScriptName FormList extends Form`

- Functions (8): AddForm, Find, GetSize, GetAt, HasForm, RemoveAddedForm, Revert, AddForms
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Furniture.psc`

`ScriptName Furniture extends Activator`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Game.psc`

`ScriptName Game extends (none)`

- Functions (140): AddAchievement, AddPerkPoints, AdvanceSkill, AddHavokBallAndSocketConstraint, RemoveHavokConstraints, CalculateFavorCost, ClearPrison, ClearTempEffects, DisablePlayerControls, EnablePlayerControls, EnableFastTravel, FadeOutGame ... (+128 more, see source)
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/GlobalVariable.psc`

`ScriptName GlobalVariable extends Form`

- Functions (5): GetValue, SetValue, GetValueInt, SetValueInt, Mod
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Hazard.psc`

`ScriptName Hazard extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/HeadPart.psc`

`ScriptName HeadPart extends Form`

- Functions (10): GetHeadPart, GetType, GetNumExtraParts, GetNthExtraPart, HasExtraPart, GetIndexOfExtraPart, GetValidRaces, SetValidRaces, IsExtraPart, GetPartName
- Events (0): -
- States (0): -
- Properties (7): Type_Misc, Type_Face, Type_Eyes, Type_Hair, Type_FacialHair, Type_Scar, Type_Brows

### `headers/Idle.psc`

`ScriptName Idle extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/ImageSpaceModifier.psc`

`ScriptName ImageSpaceModifier extends Form`

- Functions (5): Apply, ApplyCrossFade, PopTo, Remove, RemoveCrossFade
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/ImpactDataSet.psc`

`ScriptName ImpactDataSet extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Key.psc`

`ScriptName Key extends MiscObject`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Keyword.psc`

`ScriptName Keyword extends Form`

- Functions (4): SendStoryEvent, SendStoryEventAndWait, GetKeyword, GetString
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/LeveledActor.psc`

`ScriptName LeveledActor extends Form`

- Functions (8): AddForm, Revert, GetNumForms, GetNthForm, GetNthLevel, SetNthLevel, GetNthCount, SetNthCount
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/LeveledItem.psc`

`ScriptName LeveledItem extends Form`

- Functions (12): AddForm, Revert, GetChanceNone, SetChanceNone, GetChanceGlobal, SetChanceGlobal, GetNumForms, GetNthForm, GetNthLevel, SetNthLevel, GetNthCount, SetNthCount
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/LeveledSpell.psc`

`ScriptName LeveledSpell extends Form`

- Functions (8): AddForm, Revert, GetChanceNone, SetChanceNone, GetNumForms, GetNthForm, GetNthLevel, SetNthLevel
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Light.psc`

`ScriptName Light extends Form`

- Functions (1): GetWarmthRating
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/LightingTemplate.psc`

`ScriptName LightingTemplate extends Form`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/Location.psc`

`ScriptName Location extends Form`

- Functions (12): GetKeywordData, GetRefTypeAliveCount, GetRefTypeDeadCount, HasCommonParent, HasRefType, IsCleared, IsChild, IsLoaded, IsSameLocation, SetKeywordData, SetCleared, GetParent
- Events (0): -
- States (0): -
- Properties (0): -

### `headers/LocationRefType.psc`

`ScriptName LocationRefType extends Keyword`

- Functions (0): -
- Events (0): -
- States (0): -
- Properties (0): -

# Citations

All 46 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

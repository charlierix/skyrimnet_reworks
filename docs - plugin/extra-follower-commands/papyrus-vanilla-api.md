# Papyrus Reference — Vanilla and SKSE Headers

> Source: `sources/SkyrimNet-GamePlugin-1.3.1-rc1/headers/` — **89 scripts**, **2392 function declarations**.

> Siblings: [papyrus-vanilla-api.md](./papyrus-vanilla-api.md) · [papyrus-skyrimnetapi.md](./papyrus-skyrimnetapi.md) · [papyrus-severactions.md](./papyrus-severactions.md) · [papyrus-ostimnet.md](./papyrus-ostimnet.md) · [skyrim-console-commands.md](./skyrim-console-commands.md)
> Parents: [../extra-follower-commands.md](../extra-follower-commands.md) · [../looped-agent.md](../looped-agent.md) · [../README.md](../README.md)

The platform layer: vanilla engine classes plus SKSE and UI libraries shipped with the GamePlugin distribution (Game, Actor, ObjectReference, Utility, Quest, PapyrusUtil StorageUtil, UI, UIExtensions, VRIK). Kept as its own doc per the merge rule — a distinct API from every mod surface. Most follower commands compose calls from here: `ObjectReference.SetScale` and `ObjectReference.Lock` are the Papyrus replacements for the console `setscale` / `unlock` ideas in `sample yaml attempts/`. StorageUtil (282 functions — the PapyrusUtil persistence layer) is what the looped-agent bulletin board is designed around.

## Index

| Script | Functions |
|---|---|
| Action | 0 |
| Activator | 0 |
| ActiveMagicEffect | 49 |
| Actor | 223 |
| ActorBase | 45 |
| ActorUtil | 5 |
| Alias | 42 |
| Ammo | 3 |
| Armor | 40 |
| ArmorAddon | 12 |
| Art | 2 |
| AssociationType | 0 |
| Book | 4 |
| Cell | 15 |
| Class | 0 |
| ColorForm | 8 |
| CombatStyle | 54 |
| Debris | 0 |
| Debug | 31 |
| DialogueGenericScript | 0 |
| EffectShader | 2 |
| Enchantment | 13 |
| EncounterZone | 0 |
| EquipSlot | 2 |
| Explosion | 0 |
| Faction | 44 |
| FootstepSet | 0 |
| Form | 62 |
| FormList | 9 |
| Furniture | 0 |
| Game | 140 |
| GlobalVariable | 5 |
| Hazard | 0 |
| HeadPart | 10 |
| Idle | 0 |
| ImageSpaceModifier | 5 |
| ImpactDataSet | 0 |
| Key | 0 |
| Keyword | 4 |
| LeveledActor | 8 |
| LeveledItem | 12 |
| LeveledSpell | 8 |
| Light | 1 |
| LightingTemplate | 0 |
| Location | 12 |
| LocationRefType | 0 |
| MagicEffect | 44 |
| MaterialObject | 0 |
| Math | 20 |
| Message | 3 |
| MiscObject | 0 |
| ModEvent | 8 |
| ObjectReference | 161 |
| Outfit | 2 |
| PO3_SKSEFunctions | 377 |
| Package | 2 |
| Perk | 18 |
| Potion | 17 |
| Projectile | 0 |
| Quest | 36 |
| Race | 54 |
| ReferenceAlias | 22 |
| RentRoomScript | 2 |
| SKI_ConfigBase | 54 |
| SKI_QuestBase | 3 |
| Scene | 6 |
| Scroll | 18 |
| Shout | 6 |
| Sound | 5 |
| SoundDescriptor | 8 |
| Spell | 24 |
| Static | 0 |
| StorageUtil | 282 |
| StringUtil | 11 |
| TextureSet | 3 |
| Topic | 1 |
| UI | 26 |
| UIExtensions | 31 |
| UIListMenu | 15 |
| UIMenuBase | 36 |
| Utility | 40 |
| VRIK | 105 |
| VisualEffect | 2 |
| VoiceType | 0 |
| WIFunctionsScript | 15 |
| Weapon | 51 |
| Weather | 14 |
| WordOfPower | 0 |
| WorldSpace | 0 |

## Action (0 functions)

_No Function declarations found._

## Activator (0 functions)

_No Function declarations found._

## ActiveMagicEffect (49 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddInventoryEventFilter(Form akFilter)` | native |  |
| `Dispel()` | native |  |
| `MagicEffect GetBaseObject()` | native |  |
| `Actor GetCasterActor()` | native |  |
| `Actor GetTargetActor()` | native |  |
| `bool RegisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `RegisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSGain(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSLost(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleUpdate(float afInterval)` | native |  |
| `RegisterForSleep()` | native |  |
| `RegisterForTrackedStatsEvent()` | native |  |
| `RegisterForUpdate(float afInterval)` | native |  |
| `RegisterForUpdateGameTime(float afInterval)` | native |  |
| `RegisterForSingleUpdateGameTime(float afInterval)` | native |  |
| `RemoveAllInventoryEventFilters()` | native |  |
| `RemoveInventoryEventFilter(Form akFilter)` | native |  |
| `StartObjectProfiling()` | native |  |
| `StopObjectProfiling()` | native |  |
| `UnregisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `UnregisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `UnregisterForSleep()` | native |  |
| `UnregisterForTrackedStatsEvent()` | native |  |
| `UnregisterForUpdate()` | native |  |
| `UnregisterForUpdateGameTime()` | native |  |
| `float GetDuration()` | native |  |
| `float GetTimeElapsed()` | native |  |
| `RegisterForKey(int keyCode)` | native |  |
| `UnregisterForKey(int keyCode)` | native |  |
| `UnregisterForAllKeys()` | native |  |
| `RegisterForControl(string control)` | native |  |
| `UnregisterForControl(string control)` | native |  |
| `UnregisterForAllControls()` | native |  |
| `RegisterForMenu(string menuName)` | native |  |
| `UnregisterForMenu(string menuName)` | native |  |
| `UnregisterForAllMenus()` | native |  |
| `RegisterForModEvent(string eventName, string callbackName)` | native |  |
| `UnregisterForModEvent(string eventName)` | native |  |
| `UnregisterForAllModEvents()` | native |  |
| `SendModEvent(string eventName, string strArg = "", float numArg = 0.0)` | native |  |
| `RegisterForCameraState()` | native |  |
| `UnregisterForCameraState()` | native |  |
| `RegisterForCrosshairRef()` | native |  |
| `UnregisterForCrosshairRef()` | native |  |
| `RegisterForActorAction(int actionType)` | native |  |
| `UnregisterForActorAction(int actionType)` | native |  |
| `RegisterForNiNodeUpdate()` | native |  |
| `UnregisterForNiNodeUpdate()` | native |  |
| `float GetMagnitude()` | native |  |

## Actor (223 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ModFavorPoints(int iFavorPoints = 1)` | native |  |
| `ModFavorPointsWithGlobal(GlobalVariable FavorPointsGlobal)` | native |  |
| `MakePlayerFriend()` | native |  |
| `AddPerk(Perk akPerk)` | native |  |
| `bool AddShout(Shout akShout)` | native |  |
| `bool AddSpell(Spell akSpell, bool abVerbose=true)` | native |  |
| `AllowBleedoutDialogue(bool abCanTalk)` | native |  |
| `AllowPCDialogue(bool abTalk)` | native |  |
| `AttachAshPile(Form akAshPileBase = None)` | native |  |
| `bool CanFlyHere()` | native |  |
| `ClearArrested()` | native |  |
| `ClearExpressionOverride()` | native |  |
| `ClearExtraArrows()` | native |  |
| `ClearForcedLandingMarker()` | native |  |
| `ClearKeepOffsetFromActor()` | native |  |
| `ClearLookAt()` | native |  |
| `DamageActorValue(string asValueName, float afDamage)` | native |  |
| `DamageAV(string asValueName, float afDamage)` | native |  |
| `bool Dismount()` | native |  |
| `DispelAllSpells()` | native |  |
| `bool DispelSpell(Spell akSpell)` | native |  |
| `DoCombatSpellApply(Spell akSpell, ObjectReference akTarget)` | native |  |
| `EnableAI(bool abEnable = true)` | native |  |
| `EndDeferredKill()` | native |  |
| `EquipItem(Form akItem, bool abPreventRemoval = false, bool abSilent = false)` | native |  |
| `EquipShout(Shout akShout)` | native |  |
| `EquipSpell(Spell akSpell, int aiSource)` | native |  |
| `EvaluatePackage()` | native |  |
| `ForceActorValue(string asValueName, float afNewValue)` | native |  |
| `ForceAV(string asValueName, float afNewValue)` | native |  |
| `ActorBase GetActorBase()` | native |  |
| `float GetActorValue(string asValueName)` | native |  |
| `float GetActorValueMax(string asValueName)` | native |  |
| `float GetActorValuePercentage(string asValueName)` | native |  |
| `float GetAV(string asValueName)` | native |  |
| `float GetAVMax(string asValueName)` | native |  |
| `float GetAVPercentage(string asValueName)` | native |  |
| `float GetBaseActorValue(string asValueName)` | native |  |
| `float GetBaseAV(string asValueName)` | native |  |
| `int GetBribeAmount()` | native |  |
| `Faction GetCrimeFaction()` | native |  |
| `int GetCombatState()` | native |  |
| `Actor GetCombatTarget()` | native |  |
| `Package GetCurrentPackage()` | native |  |
| `Actor GetDialogueTarget()` | native |  |
| `Armor GetEquippedArmorInSlot(int aiSlot)` | native |  |
| `int GetEquippedItemType(int aiHand)` | native |  |
| `Shout GetEquippedShout()` | native |  |
| `Weapon GetEquippedWeapon(bool abLeftHand = false)` | native |  |
| `Armor GetEquippedShield()` | native |  |
| `Spell GetEquippedSpell(int aiSource)` | native |  |
| `int GetFactionRank(Faction akFaction)` | native |  |
| `int GetFactionReaction(Actor akOther)` | native |  |
| `int GetFlyingState()` | native |  |
| `ObjectReference GetForcedLandingMarker()` | native |  |
| `int GetGoldAmount()` | native |  |
| `int GetHighestRelationshipRank()` | native |  |
| `Actor GetKiller()` | native |  |
| `int GetLevel()` | native |  |
| `float GetLightLevel()` | native |  |
| `int GetLowestRelationshipRank()` | native |  |
| `ActorBase GetLeveledActorBase()` | native |  |
| `bool GetNoBleedoutRecovery()` | native |  |
| `bool GetPlayerControls()` | native |  |
| `Race GetRace()` | native |  |
| `int GetRelationshipRank(Actor akOther)` | native |  |
| `int GetSitState()` | native |  |
| `int GetSleepState()` | native |  |
| `float GetVoiceRecoveryTime()` | native |  |
| `float GetWarmthRating()` | native |  |
| `bool HasAssociation(AssociationType akAssociation, Actor akOther = None)` | native |  |
| `bool HasFamilyRelationship(Actor akOther = None)` | native |  |
| `bool HasLOS(ObjectReference akOther)` | native |  |
| `bool HasMagicEffect(MagicEffect akEffect)` | native |  |
| `bool HasMagicEffectWithKeyword(Keyword akKeyword)` | native |  |
| `bool HasParentRelationship(Actor akOther)` | native |  |
| `bool HasPerk(Perk akPerk)` | native |  |
| `bool HasSpell(Form akForm)` | native |  |
| `bool IsAlarmed()` | native |  |
| `bool IsAlerted()` | native |  |
| `bool IsAllowedToFly()` | native |  |
| `bool IsArrested()` | native |  |
| `bool IsArrestingTarget()` | native |  |
| `bool IsBeingRidden()` | native |  |
| `bool IsBleedingOut()` | native |  |
| `bool IsBribed()` | native |  |
| `bool IsChild()` | native |  |
| `bool IsCommandedActor()` | native |  |
| `bool IsDead()` | native |  |
| `bool IsDetectedBy(Actor akOther)` | native |  |
| `bool IsDoingFavor()` | native |  |
| `bool IsEquipped(Form akItem)` | native |  |
| `bool IsEssential()` | native |  |
| `bool IsFlying()` | native |  |
| `bool IsGuard()` | native |  |
| `bool IsGhost()` | native |  |
| `bool IsHostileToActor(Actor akActor)` | native |  |
| `bool IsInCombat()` | native |  |
| `bool IsInFaction(Faction akFaction)` | native |  |
| `bool IsInKillMove()` | native |  |
| `bool IsIntimidated()` | native |  |
| `bool IsOnMount()` | native |  |
| `bool IsOverEncumbered()` | native |  |
| `bool IsPlayersLastRiddenHorse()` | native |  |
| `bool IsPlayerTeammate()` | native |  |
| `bool IsRunning()` | native |  |
| `bool IsSneaking()` | native |  |
| `bool IsSprinting()` | native |  |
| `bool IsTrespassing()` | native |  |
| `bool IsUnconscious()` | native |  |
| `bool IsWeaponDrawn()` | native |  |
| `KeepOffsetFromActor(Actor arTarget, float afOffsetX, float afOffsetY, float afOffsetZ, float afOffsetAngleX = 0.0, float afOffsetAngleY = 0.0, float afOffsetAngleZ = 0.0, float afCatchUpRadius = 20.0, float afFollowRadius = 5.0)` | native |  |
| `Kill(Actor akKiller = None)` | native |  |
| `KillEssential(Actor akKiller = None)` | native |  |
| `KillSilent(Actor akKiller = None)` | native |  |
| `ModActorValue(string asValueName, float afAmount)` | native |  |
| `ModAV(string asValueName, float afAmount)` | native |  |
| `ModFactionRank(Faction akFaction, int aiMod)` | native |  |
| `MoveToPackageLocation()` | native |  |
| `OpenInventory(bool abForceOpen = false)` | native |  |
| `bool PathToReference(ObjectReference aTarget, float afWalkRunPercent)` | native |  |
| `bool PlayIdle(Idle akIdle)` | native |  |
| `bool PlayIdleWithTarget(Idle akIdle, ObjectReference akTarget)` | native |  |
| `PlaySubGraphAnimation(string asEventName)` | native |  |
| `RemoveFromFaction(Faction akFaction)` | native |  |
| `RemoveFromAllFactions()` | native |  |
| `RemovePerk(Perk akPerk)` | native |  |
| `bool RemoveShout(Shout akShout)` | native |  |
| `bool RemoveSpell(Spell akSpell)` | native |  |
| `ResetHealthAndLimbs()` | native |  |
| `RestoreActorValue(string asValueName, float afAmount)` | native |  |
| `Resurrect()` | native |  |
| `RestoreAV(string asValueName, float afAmount)` | native |  |
| `SendAssaultAlarm()` | native |  |
| `SendLycanthropyStateChanged(bool abIsWerewolf)` | native |  |
| `SendTrespassAlarm(Actor akCriminal)` | native |  |
| `SendVampirismStateChanged(bool abIsVampire)` | native |  |
| `SetActorValue(string asValueName, float afValue)` | native |  |
| `SetAlert(bool abAlerted = true)` | native |  |
| `SetAllowFlying(bool abAllowed = true)` | native |  |
| `SetAllowFlyingEx(bool abAllowed = true, bool abAllowCrash = true, bool abAllowSearch = false)` | native |  |
| `SetAlpha(float afTargetAlpha, bool abFade = false)` | native |  |
| `SetAttackActorOnSight(bool abAttackOnSight = true)` | native |  |
| `SetAV(string asValueName, float afValue)` | native |  |
| `SetBribed(bool abBribe = true)` | native |  |
| `SetCrimeFaction(Faction akFaction)` | native |  |
| `SetCriticalStage(int aiStage)` | native |  |
| `SetDoingFavor(bool abDoingFavor = true)` | native |  |
| `SetDontMove(bool abDontMove = true)` | native |  |
| `SetExpressionOverride(int aiMood, int aiStrength = 100)` | native |  |
| `SetEyeTexture(TextureSet akNewTexture)` | native |  |
| `SetFactionRank(Faction akFaction, int aiRank)` | native |  |
| `SetForcedLandingMarker(ObjectReference aMarker)` | native |  |
| `SetGhost(bool abIsGhost = true)` | native |  |
| `AddToFaction(Faction akFaction)` | native |  |
| `SetHeadTracking(bool abEnable = true)` | native |  |
| `SetIntimidated(bool abIntimidate = true)` | native |  |
| `SetLookAt(ObjectReference akTarget, bool abPathingLookAt = false)` | native |  |
| `SetNoBleedoutRecovery(bool abAllowed)` | native |  |
| `SetNotShowOnStealthMeter(bool abNotShow)` | native |  |
| `SetOutfit(Outfit akOutfit, bool abSleepOutfit = false)` | native |  |
| `SetPlayerControls(bool abControls)` | native |  |
| `SetPlayerResistingArrest()` | native |  |
| `SetPlayerTeammate(bool abTeammate = true, bool abCanDoFavor=true)` | native |  |
| `SetRace(Race akRace = None)` | native |  |
| `SetRelationshipRank(Actor akOther, int aiRank)` | native |  |
| `SetRestrained(bool abRestrained = true)` | native |  |
| `SetSubGraphFloatVariable(string asVariableName, float afValue)` | native |  |
| `SetUnconscious(bool abUnconscious = true)` | native |  |
| `SetVehicle(ObjectReference akVehicle)` | native |  |
| `SetVoiceRecoveryTime(float afTime)` | native |  |
| `ShowBarterMenu()` | native |  |
| `int ShowGiftMenu(bool abGivingGift, FormList apFilterList = None, bool abShowStolenItems = false, bool abUseFavorPoints = true)` | native |  |
| `StartCannibal(Actor akTarget)` | native |  |
| `StartCombat(Actor akTarget)` | native |  |
| `StartDeferredKill()` | native |  |
| `StartVampireFeed(Actor akTarget)` | native |  |
| `StopCombat()` | native |  |
| `StopCombatAlarm()` | native |  |
| `bool TrapSoul(Actor akTarget)` | native |  |
| `UnequipAll()` | native |  |
| `UnequipItem(Form akItem, bool abPreventEquip = false, bool abSilent = false)` | native |  |
| `UnequipItemSlot(int aiSlot)` | native |  |
| `UnequipShout(Shout akShout)` | native |  |
| `UnequipSpell(Spell akSpell, int aiSource)` | native |  |
| `UnLockOwnedDoorsInCell()` | native |  |
| `bool WillIntimidateSucceed()` | native |  |
| `bool WornHasKeyword(Keyword akKeyword)` | native |  |
| `StartSneaking()` | native |  |
| `DrawWeapon()` | native |  |
| `ForceMovementDirection(float afXAngle = 0.0, float afYAngle = 0.0, float afZAngle = 0.0)` | native |  |
| `ForceMovementSpeed(float afSpeedMult)` | native |  |
| `ForceMovementRotationSpeed(float afXMult = 0.0, float afYMult = 0.0, float afZMult = 0.0)` | native |  |
| `ForceMovementDirectionRamp(float afXAngle = 0.0, float afYAngle = 0.0, float afZAngle = 0.0, float afRampTime = 0.1)` | native |  |
| `ForceMovementSpeedRamp(float afSpeedMult, float afRampTime = 0.1)` | native |  |
| `ForceMovementRotationSpeedRamp(float afXMult = 0.0, float afYMult = 0.0, float afZMult = 0.0, float afRampTime = 0.1)` | native |  |
| `ForceTargetDirection(float afXAngle = 0.0, float afYAngle = 0.0, float afZAngle = 0.0)` | native |  |
| `ForceTargetSpeed(float afSpeed)` | native |  |
| `ForceTargetAngle(float afXAngle = 0.0, float afYAngle = 0.0, float afZAngle = 0.0)` | native |  |
| `ClearForcedMovement()` | native |  |
| `Form GetWornForm(int slotMask)` | native |  |
| `int GetWornItemId(int slotMask)` | native |  |
| `Form GetEquippedObject(int location)` | native |  |
| `int GetEquippedItemId(int location)` | native |  |
| `Int GetSpellCount()` | native |  |
| `Spell GetNthSpell(int n)` | native |  |
| `QueueNiNodeUpdate()` | native |  |
| `RegenerateHead()` | native |  |
| `EquipItemEx(Form item, int equipSlot = 0, bool preventUnequip = false, bool equipSound = true)` | native |  |
| `EquipItemById(Form item, int itemId, int equipSlot = 0, bool preventUnequip = false, bool equipSound = true)` | native |  |
| `UnequipItemEx(Form item, int equipSlot = 0, bool preventEquip = false)` | native |  |
| `ChangeHeadPart(HeadPart hPart)` | native |  |
| `ReplaceHeadPart(HeadPart oPart, HeadPart newPart)` | native |  |
| `UpdateWeight(float neckDelta)` | native |  |
| `bool IsAIEnabled()` | native |  |
| `ResetAI()` | native |  |
| `bool IsSwimming()` | native |  |
| `SheatheWeapon()` | native |  |
| `ObjectReference GetFurnitureReference()` | native |  |
| `SetExpressionPhoneme(int index, float value)` | native |  |
| `SetExpressionModifier(int index, float value)` | native |  |
| `ResetExpressionOverrides()` | native |  |
| `Faction[] GetFactions(int minRank, int maxRank)` | native |  |

## ActorBase (45 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Class GetClass()` | native |  |
| `int GetDeadCount()` | native |  |
| `FormList GetGiftFilter()` | native |  |
| `Race GetRace()` | native |  |
| `int GetSex()` | native |  |
| `bool IsEssential()` | native |  |
| `bool IsInvulnerable()` | native |  |
| `bool IsProtected()` | native |  |
| `bool IsUnique()` | native |  |
| `SetEssential(bool abEssential = true)` | native |  |
| `SetInvulnerable(bool abInvulnerable = true)` | native |  |
| `SetProtected(bool abProtected = true)` | native |  |
| `SetOutfit(Outfit akOutfit, bool abSleepOutfit = false)` | native |  |
| `CombatStyle GetCombatStyle()` | native |  |
| `SetCombatStyle(CombatStyle cs)` | native |  |
| `Outfit GetOutfit(bool bSleepOutfit = false)` | native |  |
| `SetClass(Class c)` | native |  |
| `float GetHeight()` | native |  |
| `SetHeight(float height)` | native |  |
| `float GetWeight()` | native |  |
| `SetWeight(float weight)` | native |  |
| `int GetNumHeadParts()` | native |  |
| `HeadPart GetNthHeadPart(int slotPart)` | native |  |
| `SetNthHeadPart(HeadPart headPart, int slotPart)` | native |  |
| `int GetIndexOfHeadPartByType(int type)` | native |  |
| `int GetNumOverlayHeadParts()` | native |  |
| `HeadPart GetNthOverlayHeadPart(int slotPart)` | native |  |
| `int GetIndexOfOverlayHeadPartByType(int type)` | native |  |
| `float GetFaceMorph(int index)` | native |  |
| `SetFaceMorph(float value, int index)` | native |  |
| `int GetFacePreset(int index)` | native |  |
| `SetFacePreset(int value, int index)` | native |  |
| `ColorForm GetHairColor()` | native |  |
| `SetHairColor(ColorForm color)` | native |  |
| `int GetSpellCount()` | native |  |
| `Spell GetNthSpell(int n)` | native |  |
| `TextureSet GetFaceTextureSet()` | native |  |
| `SetFaceTextureSet(TextureSet textures)` | native |  |
| `VoiceType GetVoiceType()` | native |  |
| `SetVoiceType(VoiceType nVoice)` | native |  |
| `Armor GetSkin()` | native |  |
| `SetSkin(Armor skin)` | native |  |
| `Armor GetSkinFar()` | native |  |
| `SetSkinFar(Armor skin)` | native |  |
| `ActorBase GetTemplate()` | native |  |

## ActorUtil (5 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddPackageOverride(Actor targetActor, Package targetPackage, int priority = 30, int flags = 0)` | native/global |  |
| `bool RemovePackageOverride(Actor targetActor, Package targetPackage)` | native/global |  |
| `int CountPackageOverride(Actor targetActor)` | native/global |  |
| `int ClearPackageOverride(Actor targetActor)` | native/global |  |
| `int RemoveAllPackageOverride(Package targetPackage)` | native/global |  |

## Alias (42 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Quest GetOwningQuest()` | native |  |
| `bool RegisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `RegisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSGain(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSLost(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleUpdate(float afInterval)` | native |  |
| `RegisterForUpdate(float afInterval)` | native |  |
| `RegisterForUpdateGameTime(float afInterval)` | native |  |
| `RegisterForSingleUpdateGameTime(float afInterval)` | native |  |
| `RegisterForSleep()` | native |  |
| `RegisterForTrackedStatsEvent()` | native |  |
| `StartObjectProfiling()` | native |  |
| `StopObjectProfiling()` | native |  |
| `UnregisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `UnregisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `UnregisterForSleep()` | native |  |
| `UnregisterForTrackedStatsEvent()` | native |  |
| `UnregisterForUpdate()` | native |  |
| `UnregisterForUpdateGameTime()` | native |  |
| `string GetName()` | native |  |
| `int GetID()` | native |  |
| `RegisterForKey(int keyCode)` | native |  |
| `UnregisterForKey(int keyCode)` | native |  |
| `UnregisterForAllKeys()` | native |  |
| `RegisterForControl(string control)` | native |  |
| `UnregisterForControl(string control)` | native |  |
| `UnregisterForAllControls()` | native |  |
| `RegisterForMenu(string menuName)` | native |  |
| `UnregisterForMenu(string menuName)` | native |  |
| `UnregisterForAllMenus()` | native |  |
| `RegisterForModEvent(string eventName, string callbackName)` | native |  |
| `UnregisterForModEvent(string eventName)` | native |  |
| `UnregisterForAllModEvents()` | native |  |
| `SendModEvent(string eventName, string strArg = "", float numArg = 0.0)` | native |  |
| `RegisterForCameraState()` | native |  |
| `UnregisterForCameraState()` | native |  |
| `RegisterForCrosshairRef()` | native |  |
| `UnregisterForCrosshairRef()` | native |  |
| `RegisterForActorAction(int actionType)` | native |  |
| `UnregisterForActorAction(int actionType)` | native |  |
| `RegisterForNiNodeUpdate()` | native |  |
| `UnregisterForNiNodeUpdate()` | native |  |

## Ammo (3 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool IsBolt()` | native |  |
| `Projectile GetProjectile()` | native |  |
| `float GetDamage()` | native |  |

## Armor (40 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetWarmthRating()` | native |  |
| `int GetArmorRating()` | native |  |
| `int GetAR()` | native |  |
| `SetArmorRating(int armorRating)` | native |  |
| `SetAR(int armorRating)` | native |  |
| `ModArmorRating(int modBy)` | native |  |
| `ModAR(int modBy)` | native |  |
| `string GetModelPath(bool bFemalePath)` | native |  |
| `SetModelPath(string path, bool bFemalePath)` | native |  |
| `string GetIconPath(bool bFemalePath)` | native |  |
| `SetIconPath(string path, bool bFemalePath)` | native |  |
| `string GetMessageIconPath(bool bFemalePath)` | native |  |
| `SetMessageIconPath(string path, bool bFemalePath)` | native |  |
| `int GetWeightClass()` | native |  |
| `SetWeightClass(int weightClass)` | native |  |
| `Enchantment GetEnchantment()` | native |  |
| `SetEnchantment(Enchantment e)` | native |  |
| `bool IsLightArmor()` | native |  |
| `bool IsHeavyArmor()` | native |  |
| `bool IsClothing()` | native |  |
| `bool IsBoots()` | native |  |
| `bool IsCuirass()` | native |  |
| `bool IsGauntlets()` | native |  |
| `bool IsHelmet()` | native |  |
| `bool IsShield()` | native |  |
| `bool IsJewelry()` | native |  |
| `bool IsClothingHead()` | native |  |
| `bool IsClothingBody()` | native |  |
| `bool IsClothingFeet()` | native |  |
| `bool IsClothingHands()` | native |  |
| `bool IsClothingRing()` | native |  |
| `bool IsClothingRich()` | native |  |
| `bool IsClothingPoor()` | native |  |
| `int GetSlotMask()` | native |  |
| `SetSlotMask(int slotMask)` | native |  |
| `int AddSlotToMask(int slotMask)` | native |  |
| `int RemoveSlotFromMask(int slotMask)` | native |  |
| `int GetMaskForSlot(int slot)` | native/global |  |
| `int GetNumArmorAddons()` | native |  |
| `ArmorAddon GetNthArmorAddon(int n)` | native |  |

## ArmorAddon (12 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string GetModelPath(bool firstPerson, bool female)` | native |  |
| `SetModelPath(string path, bool firstPerson, bool female)` | native |  |
| `int GetModelNumTextureSets(bool first, bool female)` | native |  |
| `TextureSet GetModelNthTextureSet(int n, bool first, bool female)` | native |  |
| `SetModelNthTextureSet(TextureSet texture, int n, bool first, bool female)` | native |  |
| `int GetNumAdditionalRaces()` | native |  |
| `Race GetNthAdditionalRace(int n)` | native |  |
| `int GetSlotMask()` | native |  |
| `SetSlotMask(int slotMask)` | native |  |
| `int AddSlotToMask(int slotMask)` | native |  |
| `int RemoveSlotFromMask(int slotMask)` | native |  |
| `int GetMaskForSlot(int slot)` | native/global |  |

## Art (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string GetModelPath()` | native |  |
| `SetModelPath(string path)` | native |  |

## AssociationType (0 functions)

_No Function declarations found._

## Book (4 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Spell GetSpell()` | native |  |
| `Int GetSkill()` | native |  |
| `bool IsRead()` | native |  |
| `bool IsTakeable()` | native |  |

## Cell (15 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ActorBase GetActorOwner()` | native |  |
| `Faction GetFactionOwner()` | native |  |
| `bool IsAttached()` | native |  |
| `bool IsInterior()` | native |  |
| `Reset()` | native |  |
| `SetActorOwner(ActorBase akActor)` | native |  |
| `SetFactionOwner(Faction akFaction)` | native |  |
| `SetFogColor(int aiNearRed, int aiNearGreen, int aiNearBlue, int aiFarRed, int aiFarGreen, int aiFarBlue)` | native |  |
| `SetFogPlanes(float afNear, float afFar)` | native |  |
| `SetFogPower(float afPower)` | native |  |
| `SetPublic(bool abPublic = true)` | native |  |
| `int GetNumRefs(int formTypeFilter = 0)` | native |  |
| `ObjectReference GetNthRef(int n, int formTypeFilter = 0)` | native |  |
| `float GetWaterLevel()` | native |  |
| `float GetActualWaterLevel()` | native |  |

## Class (0 functions)

_No Function declarations found._

## ColorForm (8 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetColor()` | native |  |
| `SetColor(int color)` | native |  |
| `int GetRed()` | native |  |
| `int GetGreen()` | native |  |
| `int GetBlue()` | native |  |
| `float GetHue()` | native |  |
| `float GetSaturation()` | native |  |
| `float GetValue()` | native |  |

## CombatStyle (54 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetOffensiveMult()` | native |  |
| `float GetDefensiveMult()` | native |  |
| `float GetGroupOffensiveMult()` | native |  |
| `float GetAvoidThreatChance()` | native |  |
| `float GetMeleeMult()` | native |  |
| `float GetRangedMult()` | native |  |
| `float GetMagicMult()` | native |  |
| `float GetShoutMult()` | native |  |
| `float GetStaffMult()` | native |  |
| `float GetUnarmedMult()` | native |  |
| `SetOffensiveMult(float mult)` | native |  |
| `SetDefensiveMult(float mult)` | native |  |
| `SetGroupOffensiveMult(float mult)` | native |  |
| `SetAvoidThreatChance(float chance)` | native |  |
| `SetMeleeMult(float mult)` | native |  |
| `SetRangedMult(float mult)` | native |  |
| `SetMagicMult(float mult)` | native |  |
| `SetShoutMult(float mult)` | native |  |
| `SetStaffMult(float mult)` | native |  |
| `SetUnarmedMult(float mult)` | native |  |
| `float GetMeleeAttackStaggeredMult()` | native |  |
| `float GetMeleePowerAttackStaggeredMult()` | native |  |
| `float GetMeleePowerAttackBlockingMult()` | native |  |
| `float GetMeleeBashMult()` | native |  |
| `float GetMeleeBashRecoiledMult()` | native |  |
| `float GetMeleeBashAttackMult()` | native |  |
| `float GetMeleeBashPowerAttackMult()` | native |  |
| `float GetMeleeSpecialAttackMult()` | native |  |
| `bool GetAllowDualWielding()` | native |  |
| `SetMeleeAttackStaggeredMult(float mult)` | native |  |
| `SetMeleePowerAttackStaggeredMult(float mult)` | native |  |
| `SetMeleePowerAttackBlockingMult(float mult)` | native |  |
| `SetMeleeBashMult(float mult)` | native |  |
| `SetMeleeBashRecoiledMult(float mult)` | native |  |
| `SetMeleeBashAttackMult(float mult)` | native |  |
| `SetMeleeBashPowerAttackMult(float mult)` | native |  |
| `SetMeleeSpecialAttackMult(float mult)` | native |  |
| `SetAllowDualWielding(bool allow)` | native |  |
| `float GetCloseRangeDuelingCircleMult()` | native |  |
| `float GetCloseRangeDuelingFallbackMult()` | native |  |
| `float GetCloseRangeFlankingFlankDistance()` | native |  |
| `float GetCloseRangeFlankingStalkTime()` | native |  |
| `SetCloseRangeDuelingCircleMult(float mult)` | native |  |
| `SetCloseRangeDuelingFallbackMult(float mult)` | native |  |
| `SetCloseRangeFlankingFlankDistance(float mult)` | native |  |
| `SetCloseRangeFlankingStalkTime(float mult)` | native |  |
| `float GetLongRangeStrafeMult()` | native |  |
| `SetLongRangeStrafeMult(float mult)` | native |  |
| `float GetFlightHoverChance()` | native |  |
| `float GetFlightDiveBombChance()` | native |  |
| `float GetFlightFlyingAttackChance()` | native |  |
| `SetFlightHoverChance(float chance)` | native |  |
| `SetFlightDiveBombChance(float chance)` | native |  |
| `SetFlightFlyingAttackChance(float mult)` | native |  |

## Debris (0 functions)

_No Function declarations found._

## Debug (31 functions)

| Signature | Flags | Doc |
|---|---|---|
| `CenterOnCell(string asCellname)` | native/global |  |
| `float CenterOnCellAndWait(string asCellname)` | native/global |  |
| `float PlayerMoveToAndWait(string asDestRef)` | native/global |  |
| `CloseUserLog(string asLogName)` | native/global |  |
| `DebugChannelNotify(string channel, string message)` | native/global |  |
| `DumpAliasData(Quest akQuest)` | native/global |  |
| `string GetConfigName()` | native/global |  |
| `string GetPlatformName()` | native/global |  |
| `string GetVersionNumber()` | native/global |  |
| `MessageBox(string asMessageBoxText)` | native/global |  |
| `Notification(string asNotificationText)` | native/global |  |
| `bool OpenUserLog(string asLogName)` | native/global |  |
| `QuitGame()` | native/global |  |
| `SetFootIK(bool abFootIK)` | native/global |  |
| `SetGodMode(bool abGodMode)` | native/global |  |
| `SendAnimationEvent(ObjectReference arRef, string asEventName)` | native/global |  |
| `StartScriptProfiling(string asScriptName)` | native/global |  |
| `StartStackProfiling()` | native/global |  |
| `StopScriptProfiling(string asScriptName)` | native/global |  |
| `StopStackProfiling()` | native/global |  |
| `TakeScreenshot(string asFilename)` | native/global |  |
| `ToggleAI()` | native/global |  |
| `ToggleCollisions()` | native/global |  |
| `ToggleMenus()` | native/global |  |
| `Trace(string asTextToPrint, int aiSeverity = 0)` | native/global |  |
| `TraceStack(string asTextToPrint = "Tracing stack on request", int aiSeverity = 0)` | native/global |  |
| `bool TraceUser(string asUserLog, string asTextToPrint, int aiSeverity = 0)` | native/global |  |
| `TraceConditional(string TextToPrint, bool ShowTrace)` | native/global |  |
| `TraceAndBox(string asTextToPrint, int aiSeverity = 0)` | native/global |  |
| `ShowRefPosition(ObjectReference arRef)` | native/global |  |
| `DBSendPlayerPosition()` | native/global |  |

## DialogueGenericScript (0 functions)

_No Function declarations found._

## EffectShader (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Play(ObjectReference akObject, float afDuration = -1.0)` | native |  |
| `Stop(ObjectReference akObject)` | native |  |

## Enchantment (13 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool IsHostile()` | native |  |
| `int GetNumEffects()` | native |  |
| `float GetNthEffectMagnitude(int index)` | native |  |
| `int GetNthEffectArea(int index)` | native |  |
| `int GetNthEffectDuration(int index)` | native |  |
| `MagicEffect GetNthEffectMagicEffect(int index)` | native |  |
| `int GetCostliestEffectIndex()` | native |  |
| `SetNthEffectMagnitude(int index, float value)` | native |  |
| `SetNthEffectArea(int index, int value)` | native |  |
| `SetNthEffectDuration(int index, int value)` | native |  |
| `Enchantment GetBaseEnchantment()` | native |  |
| `FormList GetKeywordRestrictions()` | native |  |
| `SetKeywordRestrictions(FormList newKeywordList)` | native |  |

## EncounterZone (0 functions)

_No Function declarations found._

## EquipSlot (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetNumParents()` | native |  |
| `EquipSlot GetNthParent(int n)` | native |  |

## Explosion (0 functions)

_No Function declarations found._

## Faction (44 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool CanPayCrimeGold()` | native |  |
| `int GetCrimeGold()` | native |  |
| `int GetCrimeGoldNonViolent()` | native |  |
| `int GetCrimeGoldViolent()` | native |  |
| `int GetInfamy()` | native |  |
| `int GetInfamyNonViolent()` | native |  |
| `int GetInfamyViolent()` | native |  |
| `int GetReaction(Faction akOther)` | native |  |
| `int GetStolenItemValueCrime()` | native |  |
| `int GetStolenItemValueNoCrime()` | native |  |
| `bool IsFactionInCrimeGroup(Faction akOther)` | native |  |
| `bool IsPlayerExpelled()` | native |  |
| `ModCrimeGold(int aiAmount, bool abViolent = false)` | native |  |
| `ModReaction(Faction akOther, int aiAmount)` | native |  |
| `PlayerPayCrimeGold(bool abRemoveStolenItems = true, bool abGoToJail = true)` | native |  |
| `SendAssaultAlarm()` | native |  |
| `SendPlayerToJail(bool abRemoveInventory = true, bool abRealJail = true)` | native |  |
| `SetAlly(Faction akOther, bool abSelfIsFriendToOther = false, bool abOtherIsFriendToSelf = false)` | native |  |
| `SetCrimeGold(int aiGold)` | native |  |
| `SetCrimeGoldViolent(int aiGold)` | native |  |
| `SetEnemy(Faction akOther, bool abSelfIsNeutralToOther = false, bool abOtherIsNeutralToSelf = false)` | native |  |
| `SetPlayerEnemy(bool abIsEnemy = true)` | native |  |
| `SetPlayerExpelled(bool abIsExpelled = true)` | native |  |
| `SetReaction(Faction akOther, int aiNewValue)` | native |  |
| `MakeVendor()` | native |  |
| `bool IsVendor()` | native |  |
| `ClearVendor()` | native |  |
| `bool IsFactionFlagSet(int flag)` | native |  |
| `SetFactionFlag(int flag)` | native |  |
| `ClearFactionFlag(int flag)` | native |  |
| `bool OnlyBuysStolenItems()` | native |  |
| `SetOnlyBuysStolenItems(bool onlyStolen)` | native |  |
| `int GetVendorStartHour()` | native |  |
| `SetVendorStartHour(int hour)` | native |  |
| `int GetVendorEndHour()` | native |  |
| `SetVendorEndHour(int hour)` | native |  |
| `int GetVendorRadius()` | native |  |
| `SetVendorRadius(int radius)` | native |  |
| `ObjectReference GetMerchantContainer()` | native |  |
| `SetMerchantContainer(ObjectReference akContainer)` | native |  |
| `bool IsNotSellBuy()` | native |  |
| `SetNotSellBuy(bool notSellBuy)` | native |  |
| `FormList GetBuySellList()` | native |  |
| `SetBuySellList(FormList akList)` | native |  |

## FootstepSet (0 functions)

_No Function declarations found._

## Form (62 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Int GetFormID()` | native |  |
| `int GetGoldValue()` | native |  |
| `bool HasKeyword(Keyword akKeyword)` | native |  |
| `bool PlayerKnows()` | native |  |
| `bool RegisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `RegisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSGain(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleLOSLost(Actor akViewer, ObjectReference akTarget)` | native |  |
| `RegisterForSingleUpdate(float afInterval)` | native |  |
| `RegisterForSleep()` | native |  |
| `RegisterForTrackedStatsEvent()` | native |  |
| `RegisterForUpdate(float afInterval)` | native |  |
| `RegisterForUpdateGameTime(float afInterval)` | native |  |
| `RegisterForSingleUpdateGameTime(float afInterval)` | native |  |
| `StartObjectProfiling()` | native |  |
| `StopObjectProfiling()` | native |  |
| `UnregisterForAnimationEvent(ObjectReference akSender, string asEventName)` | native |  |
| `UnregisterForLOS(Actor akViewer, ObjectReference akTarget)` | native |  |
| `UnregisterForSleep()` | native |  |
| `UnregisterForTrackedStatsEvent()` | native |  |
| `UnregisterForUpdate()` | native |  |
| `UnregisterForUpdateGameTime()` | native |  |
| `Int GetType()` | native |  |
| `string GetName()` | native |  |
| `SetName(string name)` | native |  |
| `float GetWeight()` | native |  |
| `SetWeight(float weight)` | native |  |
| `SetGoldValue(int value)` | native |  |
| `int GetNumKeywords()` | native |  |
| `Keyword GetNthKeyword(int index)` | native |  |
| `Keyword[] GetKeywords()` | native |  |
| `bool HasKeywordString(string s)` | native |  |
| `SetPlayerKnows(bool knows)` | native |  |
| `RegisterForKey(int keyCode)` | native |  |
| `UnregisterForKey(int keyCode)` | native |  |
| `UnregisterForAllKeys()` | native |  |
| `RegisterForControl(string control)` | native |  |
| `UnregisterForControl(string control)` | native |  |
| `UnregisterForAllControls()` | native |  |
| `RegisterForMenu(string menuName)` | native |  |
| `UnregisterForMenu(string menuName)` | native |  |
| `UnregisterForAllMenus()` | native |  |
| `RegisterForModEvent(string eventName, string callbackName)` | native |  |
| `UnregisterForModEvent(string eventName)` | native |  |
| `UnregisterForAllModEvents()` | native |  |
| `SendModEvent(string eventName, string strArg = "", float numArg = 0.0)` | native |  |
| `RegisterForCameraState()` | native |  |
| `UnregisterForCameraState()` | native |  |
| `RegisterForCrosshairRef()` | native |  |
| `UnregisterForCrosshairRef()` | native |  |
| `RegisterForActorAction(int actionType)` | native |  |
| `UnregisterForActorAction(int actionType)` | native |  |
| `RegisterForNiNodeUpdate()` | native |  |
| `UnregisterForNiNodeUpdate()` | native |  |
| `Form TempClone()` | native |  |
| `bool HasWorldModel()` | native |  |
| `string GetWorldModelPath()` | native |  |
| `SetWorldModelPath(string path)` | native |  |
| `int GetWorldModelNumTextureSets()` | native |  |
| `TextureSet GetWorldModelNthTextureSet(int n)` | native |  |
| `SetWorldModelNthTextureSet(TextureSet nSet, int n)` | native |  |
| `bool IsPlayable()` | native |  |

## FormList (9 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddForm(Form apForm)` | native |  |
| `int Find(Form apForm)` | native |  |
| `int GetSize()` | native |  |
| `Form GetAt(int aiIndex)` | native |  |
| `bool HasForm(Form akForm)` | native |  |
| `RemoveAddedForm(Form apForm)` | native |  |
| `Revert()` | native |  |
| `Form[] ToArray()` | native |  |
| `AddForms(Form[] forms)` | native |  |

## Furniture (0 functions)

_No Function declarations found._

## Game (140 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddAchievement(int aiAchievementID)` | native/global |  |
| `AddPerkPoints(int aiPerkPoints)` | native/global |  |
| `AdvanceSkill(string asSkillName, float afMagnitude)` | native/global |  |
| `bool AddHavokBallAndSocketConstraint(ObjectReference arRefA, string arRefANode, ObjectReference arRefB, string arRefBNode, float afRefALocalOffsetX = 0.0, float afRefALocalOffsetY = 0.0, float afRefALocalOffsetZ = 0.0, float afRefBLocalOffsetX = 0.0, float afRefBLocalOffsetY = 0.0, float afRefBLocalOffsetZ = 0.0)` | native/global |  |
| `bool RemoveHavokConstraints(ObjectReference arFirstRef, string arFirstRefNodeName, ObjectReference arSecondRef, string arSecondRefNodeName)` | native/global |  |
| `int CalculateFavorCost(int aiFavorPrice)` | native/global |  |
| `ClearPrison()` | native/global |  |
| `ClearTempEffects()` | native/global |  |
| `DisablePlayerControls(bool abMovement = true, bool abFighting = true, bool abCamSwitch = false, bool abLooking = false, bool abSneaking = false, bool abMenu = true, bool abActivate = true, bool abJournalTabs = false, int aiDisablePOVType = 0)` | native/global |  |
| `EnablePlayerControls(bool abMovement = true, bool abFighting = true, bool abCamSwitch = true, bool abLooking = true, bool abSneaking = true, bool abMenu = true, bool abActivate = true, bool abJournalTabs = true, int aiDisablePOVType = 0)` | native/global |  |
| `EnableFastTravel(bool abEnable = true)` | native/global |  |
| `FadeOutGame(bool abFadingOut, bool abBlackFade, float afSecsBeforeFade, float afFadeDuration)` | native/global |  |
| `FastTravel(ObjectReference akDestination)` | native/global |  |
| `ObjectReference FindClosestReferenceOfType(Form arBaseObject, float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `ObjectReference FindRandomReferenceOfType(Form arBaseObject, float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `ObjectReference FindClosestReferenceOfAnyTypeInList(FormList arBaseObjects, float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `ObjectReference FindRandomReferenceOfAnyTypeInList(FormList arBaseObjects, float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `ObjectReference FindClosestReferenceOfTypeFromRef(Form arBaseObject, ObjectReference arCenter, float afRadius)` | native/global |  |
| `ObjectReference FindRandomReferenceOfTypeFromRef(Form arBaseObject, ObjectReference arCenter, float afRadius)` | native/global |  |
| `ObjectReference FindClosestReferenceOfAnyTypeInListFromRef(FormList arBaseObjects, ObjectReference arCenter, float afRadius)` | native/global |  |
| `ObjectReference FindRandomReferenceOfAnyTypeInListFromRef(FormList arBaseObjects, ObjectReference arCenter, float afRadius)` | native/global |  |
| `Actor FindClosestActor(float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `Actor FindRandomActor(float afX, float afY, float afZ, float afRadius)` | native/global |  |
| `Actor FindClosestActorFromRef(ObjectReference arCenter, float afRadius)` | native/global |  |
| `Actor FindRandomActorFromRef(ObjectReference arCenter, float afRadius)` | native/global |  |
| `ForceThirdPerson()` | native/global |  |
| `ForceFirstPerson()` | native/global |  |
| `ShowFirstPersonGeometry(bool abShow = true)` | native/global |  |
| `Form GetForm(int aiFormID)` | native/global |  |
| `Form GetFormFromFile(int aiFormID, string asFilename)` | native/global |  |
| `float GetGameSettingFloat(string asGameSetting)` | native/global |  |
| `int GetGameSettingInt(string asGameSetting)` | native/global |  |
| `string GetGameSettingString(string asGameSetting)` | native/global |  |
| `Actor GetPlayer()` | native/global |  |
| `ObjectReference GetPlayerGrabbedRef()` | native/global |  |
| `Actor GetPlayersLastRiddenHorse()` | native/global |  |
| `float GetSunPositionX()` | native/global |  |
| `float GetSunPositionY()` | native/global |  |
| `float GetSunPositionZ()` | native/global |  |
| `float GetRealHoursPassed()` | native/global |  |
| `IncrementSkill(string asSkillName)` | native/global |  |
| `IncrementSkillBy(string asSkillName, int aiCount)` | native/global |  |
| `IncrementStat(string asStatName, int aiModAmount = 1)` | native/global |  |
| `bool IsActivateControlsEnabled()` | native/global |  |
| `bool IsCamSwitchControlsEnabled()` | native/global |  |
| `bool IsFastTravelControlsEnabled()` | native/global |  |
| `bool IsFastTravelEnabled()` | native/global |  |
| `bool IsFightingControlsEnabled()` | native/global |  |
| `bool IsJournalControlsEnabled()` | native/global |  |
| `bool IsLookingControlsEnabled()` | native/global |  |
| `bool IsMenuControlsEnabled()` | native/global |  |
| `bool IsMovementControlsEnabled()` | native/global |  |
| `bool IsPlayerSungazing()` | native/global |  |
| `bool IsSneakingControlsEnabled()` | native/global |  |
| `bool IsWordUnlocked(WordOfPower akWord)` | native/global |  |
| `PlayBink(string asFileName, bool abInterruptible = false, bool abMuteAudio = true, bool abMuteMusic = true, bool abLetterbox = true)` | native/global |  |
| `PrecacheCharGen()` | native/global |  |
| `PrecacheCharGenClear()` | native/global |  |
| `int QueryStat(string asStat)` | native/global |  |
| `QuitToMainMenu()` | native/global |  |
| `RequestAutoSave()` | native/global |  |
| `RequestModel(string asModelName)` | native/global |  |
| `RequestSave()` | native/global |  |
| `ServeTime()` | native/global |  |
| `SendWereWolfTransformation()` | native/global |  |
| `SetBeastForm(bool abEntering)` | native/global |  |
| `SetCameraTarget(Actor arTarget)` | native/global |  |
| `SetHudCartMode(bool abSetCartMode = true)` | native/global |  |
| `SetInChargen(bool abDisableSaving, bool abDisableWaiting, bool abShowControlsDisabledMessage)` | native/global |  |
| `SetPlayerAIDriven(bool abAIDriven = true)` | native/global |  |
| `SetPlayerReportCrime(bool abReportCrime = true)` | native/global |  |
| `SetSittingRotation(float afValue)` | native/global |  |
| `ShakeCamera(ObjectReference akSource = None, float afStrength = 0.5, float afDuration = 0.0)` | native/global |  |
| `ShakeController(float afSmallMotorStrength, float afBigMotorStreangth, float afDuration)` | native/global |  |
| `ShowRaceMenu()` | native/global |  |
| `ShowLimitedRaceMenu()` | native/global |  |
| `ShowTitleSequenceMenu()` | native/global |  |
| `HideTitleSequenceMenu()` | native/global |  |
| `StartTitleSequence(string asSequenceName)` | native/global |  |
| `SetAllowFlyingMountLandingRequests(bool abAllow)` | native/global |  |
| `SetSunGazeImageSpaceModifier(ImageSpaceModifier apImod = NONE)` | native/global |  |
| `ShowTrainingMenu(Actor aTrainer)` | native/global |  |
| `TeachWord(WordOfPower akWord)` | native/global |  |
| `TriggerScreenBlood(int aiValue)` | native/global |  |
| `UnlockWord(WordOfPower akWord)` | native/global |  |
| `bool UsingGamepad()` | native/global |  |
| `int GetPerkPoints()` | native/global |  |
| `SetPerkPoints(int perkPoints)` | native/global |  |
| `ModPerkPoints(int perkPoints)` | native/global |  |
| `int GetModCount()` | native/global |  |
| `int GetModByName(string name)` | native/global |  |
| `string GetModName(int modIndex)` | native/global |  |
| `string GetModAuthor(int modIndex)` | native/global |  |
| `string GetModDescription(int modIndex)` | native/global |  |
| `int GetModDependencyCount(int modIndex)` | native/global |  |
| `bool IsPluginInstalled(string name)` | native/global |  |
| `int GetLightModCount()` | native/global |  |
| `int GetLightModByName(string name)` | native/global |  |
| `string GetLightModName(int idx)` | native/global |  |
| `string GetLightModAuthor(int idx)` | native/global |  |
| `string GetLightModDescription(int idx)` | native/global |  |
| `int GetLightModDependencyCount(int idx)` | native/global |  |
| `int GetNthLightModDependency(int modIdx, int idx)` | native/global |  |
| `SetGameSettingFloat(string setting, float value)` | native/global |  |
| `SetGameSettingInt(string setting, int value)` | native/global |  |
| `SetGameSettingBool(string setting, bool value)` | native/global |  |
| `SetGameSettingString(string setting, string value)` | native/global |  |
| `SaveGame(string name)` | native/global |  |
| `LoadGame(string name)` | native/global |  |
| `int GetNumTintMasks()` | native/global |  |
| `int GetNthTintMaskColor(int n)` | native/global |  |
| `int GetNthTintMaskType(int n)` | native/global |  |
| `SetNthTintMaskColor(int n, int color)` | native/global |  |
| `string GetNthTintMaskTexturePath(int n)` | native/global |  |
| `SetNthTintMaskTexturePath(string path, int n)` | native/global |  |
| `int GetNumTintsByType(int type)` | native/global |  |
| `int GetTintMaskColor(int type, int index)` | native/global |  |
| `SetTintMaskColor(int color, int type, int index)` | native/global |  |
| `string GetTintMaskTexturePath(int type, int index)` | native/global |  |
| `SetTintMaskTexturePath(string path, int type, int index)` | native/global |  |
| `UpdateTintMaskColors()` | native/global |  |
| `UpdateHairColor()` | native/global |  |
| `int GetCameraState()` | native/global |  |
| `SetMiscStat(string name, int value)` | native/global |  |
| `SetPlayersLastRiddenHorse(Actor horse)` | native/global |  |
| `int GetSkillLegendaryLevel(string actorValue)` | native/global |  |
| `SetSkillLegendaryLevel(string actorValue, int level)` | native/global |  |
| `float GetPlayerExperience()` | native/global |  |
| `SetPlayerExperience(float exp)` | native/global |  |
| `float GetExperienceForLevel(int currentLevel)` | native/global |  |
| `bool GetPlayerMovementMode()` | native/global |  |
| `UpdateThirdPerson()` | native/global |  |
| `UnbindObjectHotkey(int hotkey)` | native/global |  |
| `Form GetHotkeyBoundObject(int hotkey)` | native/global |  |
| `bool IsObjectFavorited(Form form)` | native/global |  |
| `Form GetFormEx(int formId)` | native/global |  |
| `ObjectReference GetDialogueTarget()` | native/global |  |
| `ObjectReference GetCurrentCrosshairRef()` | native/global |  |
| `ObjectReference GetCurrentConsoleRef()` | native/global |  |
| `SetPlayerLevel(int level)` | native/global |  |

## GlobalVariable (5 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetValue()` | native |  |
| `SetValue(float afNewValue)` | native |  |
| `int GetValueInt()` | native |  |
| `SetValueInt(int aiNewValue)` | native |  |
| `float Mod(float afHowMuch)` | native |  |

## Hazard (0 functions)

_No Function declarations found._

## HeadPart (10 functions)

| Signature | Flags | Doc |
|---|---|---|
| `HeadPart GetHeadPart(string name)` | native/global |  |
| `int GetType()` | native |  |
| `int GetNumExtraParts()` | native |  |
| `HeadPart GetNthExtraPart(int n)` | native |  |
| `bool HasExtraPart(HeadPart p)` | native |  |
| `int GetIndexOfExtraPart(HeadPart p)` | native |  |
| `FormList GetValidRaces()` | native |  |
| `SetValidRaces(FormList vRaces)` | native |  |
| `bool IsExtraPart()` | native |  |
| `string GetPartName()` | native |  |

## Idle (0 functions)

_No Function declarations found._

## ImageSpaceModifier (5 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Apply(float afStrength = 1.0)` | native |  |
| `ApplyCrossFade(float afFadeDuration = 1.0)` | native |  |
| `PopTo(ImageSpaceModifier akNewModifier, float afStrength = 1.0)` | native |  |
| `Remove()` | native |  |
| `RemoveCrossFade(float afFadeDuration = 1.0)` | native/global |  |

## ImpactDataSet (0 functions)

_No Function declarations found._

## Key (0 functions)

_No Function declarations found._

## Keyword (4 functions)

| Signature | Flags | Doc |
|---|---|---|
| `SendStoryEvent(Location akLoc = None, ObjectReference akRef1 = None, ObjectReference akRef2 = None, int aiValue1 = 0, int aiValue2 = 0)` | native |  |
| `bool SendStoryEventAndWait(Location akLoc = None, ObjectReference akRef1 = None, ObjectReference akRef2 = None, int aiValue1 = 0, int aiValue2 = 0)` | native |  |
| `Keyword GetKeyword(string key)` | native/global |  |
| `string GetString()` | native |  |

## LeveledActor (8 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddForm(Form apForm, int aiLevel)` | native |  |
| `Revert()` | native |  |
| `int GetNumForms()` | native |  |
| `Form GetNthForm(int n)` | native |  |
| `int GetNthLevel(int n)` | native |  |
| `SetNthLevel(int n, int level)` | native |  |
| `int GetNthCount(int n)` | native |  |
| `SetNthCount(int n, int count)` | native |  |

## LeveledItem (12 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddForm(Form apForm, int aiLevel, int aiCount)` | native |  |
| `Revert()` | native |  |
| `int GetChanceNone()` | native |  |
| `SetChanceNone(int chance)` | native |  |
| `GlobalVariable GetChanceGlobal()` | native |  |
| `SetChanceGlobal(GlobalVariable glob)` | native |  |
| `int GetNumForms()` | native |  |
| `Form GetNthForm(int n)` | native |  |
| `int GetNthLevel(int n)` | native |  |
| `SetNthLevel(int n, int level)` | native |  |
| `int GetNthCount(int n)` | native |  |
| `SetNthCount(int n, int count)` | native |  |

## LeveledSpell (8 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddForm(Form apForm, int aiLevel)` | native |  |
| `Revert()` | native |  |
| `int GetChanceNone()` | native |  |
| `SetChanceNone(int chance)` | native |  |
| `int GetNumForms()` | native |  |
| `Form GetNthForm(int n)` | native |  |
| `int GetNthLevel(int n)` | native |  |
| `SetNthLevel(int n, int level)` | native |  |

## Light (1 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetWarmthRating()` | native |  |

## LightingTemplate (0 functions)

_No Function declarations found._

## Location (12 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetKeywordData(Keyword akKeyword)` | native |  |
| `int GetRefTypeAliveCount(LocationRefType akRefType)` | native |  |
| `int GetRefTypeDeadCount(LocationRefType akRefType)` | native |  |
| `bool HasCommonParent(Location akOther, Keyword akFilter = None)` | native |  |
| `bool HasRefType(LocationRefType akRefType)` | native |  |
| `bool IsCleared()` | native |  |
| `bool IsChild(Location akOther)` | native |  |
| `bool IsLoaded()` | native |  |
| `bool IsSameLocation(Location akOtherLocation, Keyword akKeyword = None)` | native |  |
| `SetKeywordData(Keyword akKeyword, float afData)` | native |  |
| `SetCleared(bool abCleared = true)` | native |  |
| `Location GetParent()` | native |  |

## LocationRefType (0 functions)

_No Function declarations found._

## MagicEffect (44 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string GetAssociatedSkill()` | native |  |
| `SetAssociatedSkill(string skill)` | native |  |
| `string GetResistance()` | native |  |
| `SetResistance(string skill)` | native |  |
| `bool IsEffectFlagSet(int flag)` | native |  |
| `SetEffectFlag(int flag)` | native |  |
| `ClearEffectFlag(int flag)` | native |  |
| `float GetCastTime()` | native |  |
| `SetCastTime(float castTime)` | native |  |
| `int GetSkillLevel()` | native |  |
| `SetSkillLevel(int level)` | native |  |
| `int GetArea()` | native |  |
| `SetArea(int area)` | native |  |
| `float GetSkillUsageMult()` | native |  |
| `SetSkillUsageMult(float usageMult)` | native |  |
| `float GetBaseCost()` | native |  |
| `SetBaseCost(float cost)` | native |  |
| `Light GetLight()` | native |  |
| `SetLight(Light obj)` | native |  |
| `EffectShader GetHitShader()` | native |  |
| `SetHitShader(EffectShader obj)` | native |  |
| `EffectShader GetEnchantShader()` | native |  |
| `SetEnchantShader(EffectShader obj)` | native |  |
| `Projectile GetProjectile()` | native |  |
| `SetProjectile(Projectile obj)` | native |  |
| `Explosion GetExplosion()` | native |  |
| `SetExplosion(Explosion obj)` | native |  |
| `Art GetCastingArt()` | native |  |
| `SetCastingArt(Art obj)` | native |  |
| `Art GetHitEffectArt()` | native |  |
| `SetHitEffectArt(Art obj)` | native |  |
| `Art GetEnchantArt()` | native |  |
| `SetEnchantArt(Art obj)` | native |  |
| `ImpactDataSet GetImpactDataSet()` | native |  |
| `SetImpactDataSet(ImpactDataSet obj)` | native |  |
| `Spell GetEquipAbility()` | native |  |
| `SetEquipAbility(Spell obj)` | native |  |
| `ImageSpaceModifier GetImageSpaceMod()` | native |  |
| `SetImageSpaceMod(ImageSpaceModifier obj)` | native |  |
| `Perk GetPerk()` | native |  |
| `SetPerk(Perk obj)` | native |  |
| `int GetCastingType()` | native |  |
| `int GetDeliveryType()` | native |  |
| `Sound[] GetSounds()` | native |  |

## MaterialObject (0 functions)

_No Function declarations found._

## Math (20 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float abs(float afValue)` | native/global |  |
| `float acos(float afValue)` | native/global |  |
| `float asin(float afValue)` | native/global |  |
| `float atan(float afValue)` | native/global |  |
| `int Ceiling(float afValue)` | native/global |  |
| `float cos(float afValue)` | native/global |  |
| `float DegreesToRadians(float afDegrees)` | native/global |  |
| `int Floor(float afValue)` | native/global |  |
| `float pow(float x, float y)` | native/global |  |
| `float RadiansToDegrees(float afRadians)` | native/global |  |
| `float sin(float afValue)` | native/global |  |
| `float sqrt(float afValue)` | native/global |  |
| `float tan(float afValue)` | native/global |  |
| `int LeftShift(int value, int shiftBy)` | native/global |  |
| `int RightShift(int value, int shiftBy)` | native/global |  |
| `int LogicalAnd(int arg1, int arg2)` | native/global |  |
| `int LogicalOr(int arg1, int arg2)` | native/global |  |
| `int LogicalXor(int arg1, int arg2)` | native/global |  |
| `int LogicalNot(int arg1)` | native/global |  |
| `float Log(float arg1)` | native/global |  |

## Message (3 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int Show(float afArg1 = 0.0, float afArg2 = 0.0, float afArg3 = 0.0, float afArg4 = 0.0, float afArg5 = 0.0, float afArg6 = 0.0, float afArg7 = 0.0, float afArg8 = 0.0, float afArg9 = 0.0)` | native |  |
| `ShowAsHelpMessage(string asEvent, float afDuration, float afInterval, int aiMaxTimes)` | native |  |
| `ResetHelpMessage(string asEvent)` | native/global |  |

## MiscObject (0 functions)

_No Function declarations found._

## ModEvent (8 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int Create(string eventName)` | native/global |  |
| `bool Send(int handle)` | native/global |  |
| `Release(int handle)` | native/global |  |
| `PushBool(int handle, bool value)` | native/global |  |
| `PushInt(int handle, int value)` | native/global |  |
| `PushFloat(int handle, float value)` | native/global |  |
| `PushString(int handle, string value)` | native/global |  |
| `PushForm(int handle, Form value)` | native/global |  |

## ObjectReference (161 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool rampRumble(float power = 0.5, float duration = 0.25, float falloff = 1600.0)` | native |  |
| `bool IsNearPlayer()` | native |  |
| `bool IsInInterior()` | native |  |
| `bool MoveToIfUnloaded(ObjectReference akTarget, float afXOffset = 0.0, float afYOffset = 0.0, float afZOffset = 0.0)` | native |  |
| `MoveToWhenUnloaded(ObjectReference akTarget, float afXOffset = 0.0, float afYOffset = 0.0, float afZOffset = 0.0)` | native |  |
| `DeleteWhenAble()` | native |  |
| `AddKeyIfNeeded(ObjectReference ObjectWithNeededKey)` | native |  |
| `bool Activate(ObjectReference akActivator, bool abDefaultProcessingOnly = false)` | native |  |
| `bool AddDependentAnimatedObjectReference(ObjectReference akDependent)` | native |  |
| `AddInventoryEventFilter(Form akFilter)` | native |  |
| `AddItem(Form akItemToAdd, int aiCount = 1, bool abSilent = false)` | native |  |
| `AddToMap(bool abAllowFastTravel = false)` | native |  |
| `ApplyHavokImpulse(float afX, float afY, float afZ, float afMagnitude)` | native |  |
| `BlockActivation(bool abBlocked = true)` | native |  |
| `int CalculateEncounterLevel(int aiDifficulty = 4)` | native |  |
| `bool CanFastTravelToMarker()` | native |  |
| `ClearDestruction()` | native |  |
| `CreateDetectionEvent(Actor akOwner, int aiSoundLevel = 0)` | native |  |
| `DamageObject(float afDamage)` | native |  |
| `Delete()` | native |  |
| `Disable(bool abFadeOut = false)` | native |  |
| `DisableNoWait(bool abFadeOut = false)` | native |  |
| `ObjectReference DropObject(Form akObject, int aiCount = 1)` | native |  |
| `Enable(bool abFadeIn = false)` | native |  |
| `EnableFastTravel(bool abEnable = true)` | native |  |
| `EnableNoWait(bool abFadeIn = false)` | native |  |
| `ForceAddRagdollToWorld()` | native |  |
| `ForceRemoveRagdollFromWorld()` | native |  |
| `ActorBase GetActorOwner()` | native |  |
| `float GetAngleX()` | native |  |
| `float GetAngleY()` | native |  |
| `float GetAngleZ()` | native |  |
| `bool GetAnimationVariableBool(string arVariableName)` | native |  |
| `int GetAnimationVariableInt(string arVariableName)` | native |  |
| `float GetAnimationVariableFloat(string arVariableName)` | native |  |
| `Form GetBaseObject()` | native |  |
| `int GetCurrentDestructionStage()` | native |  |
| `Location GetCurrentLocation()` | native |  |
| `Scene GetCurrentScene()` | native |  |
| `float GetDistance(ObjectReference akOther)` | native |  |
| `Location GetEditorLocation()` | native |  |
| `Faction GetFactionOwner()` | native |  |
| `float GetHeadingAngle(ObjectReference akOther)` | native |  |
| `float GetHeight()` | native |  |
| `int GetItemCount(Form akItem)` | native |  |
| `float GetItemHealthPercent()` | native |  |
| `Key GetKey()` | native |  |
| `float GetLength()` | native |  |
| `ObjectReference GetLinkedRef(Keyword apKeyword = NONE)` | native |  |
| `int GetLockLevel()` | native |  |
| `int countLinkedRefChain(keyword apKeyword = None, int maxExpectedLinkedRefs = 100)` | native |  |
| `ObjectReference GetNthLinkedRef(int aiLinkedRef)` | native |  |
| `EnableLinkChain(Keyword apKeyword = None)` | native |  |
| `DisableLinkChain(Keyword apKeyword = None, bool abFadeOut = false)` | native |  |
| `float GetMass()` | native |  |
| `int GetOpenState()` | native |  |
| `Cell GetParentCell()` | native |  |
| `float GetPositionX()` | native |  |
| `float GetPositionY()` | native |  |
| `float GetPositionZ()` | native |  |
| `float GetScale()` | native |  |
| `int GetTriggerObjectCount()` | native |  |
| `VoiceType GetVoiceType()` | native |  |
| `float GetWidth()` | native |  |
| `WorldSpace GetWorldSpace()` | native |  |
| `actor GetSelfAsActor()` | native |  |
| `bool HasEffectKeyword(Keyword akKeyword)` | native |  |
| `bool HasNode(string asNodeName)` | native |  |
| `bool HasRefType(LocationRefType akRefType)` | native |  |
| `IgnoreFriendlyHits(bool abIgnore = true)` | native |  |
| `InterruptCast()` | native |  |
| `bool IsActivateChild(ObjectReference akChild)` | native |  |
| `bool IsActivationBlocked()` | native |  |
| `bool Is3DLoaded()` | native |  |
| `bool IsDeleted()` | native |  |
| `bool IsDisabled()` | native |  |
| `bool IsEnabled()` | native |  |
| `bool IsFurnitureInUse(bool abIgnoreReserved = false)` | native |  |
| `bool IsFurnitureMarkerInUse(int aiMarker, bool abIgnoreReserved = false)` | native |  |
| `bool IsIgnoringFriendlyHits()` | native |  |
| `bool IsInDialogueWithPlayer()` | native |  |
| `bool IsLockBroken()` | native |  |
| `bool IsLocked()` | native |  |
| `bool IsMapMarkerVisible()` | native |  |
| `KnockAreaEffect(float afMagnitude, float afRadius)` | native |  |
| `Lock(bool abLock = true, bool abAsOwner = false)` | native |  |
| `MoveTo(ObjectReference akTarget, float afXOffset = 0.0, float afYOffset = 0.0, float afZOffset = 0.0, bool abMatchRotation = true)` | native |  |
| `MoveToInteractionLocation(ObjectReference akTarget)` | native |  |
| `MoveToMyEditorLocation()` | native |  |
| `MoveToNode(ObjectReference akTarget, string asNodeName)` | native |  |
| `ObjectReference PlaceAtMe(Form akFormToPlace, int aiCount = 1, bool abForcePersist = false, bool abInitiallyDisabled = false)` | native |  |
| `Actor PlaceActorAtMe(ActorBase akActorToPlace, int aiLevelMod = 4, EncounterZone akZone = None)` | native |  |
| `bool PlayAnimation(string asAnimation)` | native |  |
| `bool PlayAnimationAndWait(string asAnimation, string asEventName)` | native |  |
| `bool PlayGamebryoAnimation(string asAnimation, bool abStartOver = false, float afEaseInTime = 0.0)` | native |  |
| `bool PlayImpactEffect(ImpactDataSet akImpactEffect, string asNodeName = "", float afPickDirX = 0.0, float afPickDirY = 0.0, float afPickDirZ = -1.0, float afPickLength = 512.0, bool abApplyNodeRotation = false, bool abUseNodeLocalRotation = false)` | native |  |
| `bool PlaySyncedAnimationSS(string asAnimation1, ObjectReference akObj2, string asAnimation2)` | native |  |
| `bool PlaySyncedAnimationAndWaitSS(string asAnimation1, string asEvent1, ObjectReference akObj2, string asAnimation2, string asEvent2)` | native |  |
| `PlayTerrainEffect(string asEffectModelName, string asAttachBoneName)` | native |  |
| `ProcessTrapHit(ObjectReference akTrap, float afDamage, float afPushback, float afXVel, float afYVel, float afZVel, float afXPos, float afYPos, float afZPos, int aeMaterial, float afStagger)` | native |  |
| `PushActorAway(Actor akActorToPush, float aiKnockbackForce)` | native |  |
| `RemoveAllInventoryEventFilters()` | native |  |
| `RemoveAllItems(ObjectReference akTransferTo = None, bool abKeepOwnership = false, bool abRemoveQuestItems = false)` | native |  |
| `RemoveInventoryEventFilter(Form akFilter)` | native |  |
| `RemoveItem(Form akItemToRemove, int aiCount = 1, bool abSilent = false, ObjectReference akOtherContainer = None)` | native |  |
| `bool RemoveDependentAnimatedObjectReference(ObjectReference akDependent)` | native |  |
| `Reset(ObjectReference akTarget = None)` | native |  |
| `Say(Topic akTopicToSay, Actor akActorToSpeakAs = None, bool abSpeakInPlayersHead = false)` | native |  |
| `SendStealAlarm(Actor akThief)` | native |  |
| `SetActorCause(Actor akActor)` | native |  |
| `SetActorOwner(ActorBase akActorBase)` | native |  |
| `SetAngle(float afXAngle, float afYAngle, float afZAngle)` | native |  |
| `SetAnimationVariableBool(string arVariableName, bool abNewValue)` | native |  |
| `SetAnimationVariableInt(string arVariableName, int aiNewValue)` | native |  |
| `SetAnimationVariableFloat(string arVariableName, float afNewValue)` | native |  |
| `SetDestroyed(bool abDestroyed = true)` | native |  |
| `SetFactionOwner(Faction akFaction)` | native |  |
| `SetLockLevel(int aiLockLevel)` | native |  |
| `SetMotionType(int aeMotionType, bool abAllowActivate = true)` | native |  |
| `SetNoFavorAllowed(bool abNoFavor = true)` | native |  |
| `SetOpen(bool abOpen = true)` | native |  |
| `SetPosition(float afX, float afY, float afZ)` | native |  |
| `SetScale(float afScale)` | native |  |
| `TranslateTo(float afX, float afY, float afZ, float afXAngle, float afYAngle, float afZAngle, float afSpeed, float afMaxRotationSpeed = 0.0)` | native |  |
| `SplineTranslateTo(float afX, float afY, float afZ, float afXAngle, float afYAngle, float afZAngle, float afTangentMagnitude, float afSpeed, float afMaxRotationSpeed = 0.0)` | native |  |
| `SplineTranslateToRefNode(ObjectReference arTarget, string arNodeName, float afTangentMagnitude, float afSpeed, float afMaxRotationSpeed = 0.0)` | native |  |
| `StopTranslation()` | native |  |
| `TranslateToRef(ObjectReference arTarget, float afSpeed, float afMaxRotationSpeed = 0.0)` | native |  |
| `SplineTranslateToRef(ObjectReference arTarget, float afTangentMagnitude, float afSpeed, float afMaxRotationSpeed = 0.0)` | native |  |
| `TetherToHorse(ObjectReference akHorse)` | native |  |
| `bool WaitForAnimationEvent(string asEventName)` | native |  |
| `bool IsInLocation(Location akLocation)` | native |  |
| `Bool IsContainerEmpty()` | native |  |
| `RemoveAllStolenItems(ObjectReference akTransferTo)` | native |  |
| `SetContainerAllowStolenItems(Bool setAllowStolenItems)` | native |  |
| `Int GetAllItemsCount()` | native |  |
| `int GetNumItems()` | native |  |
| `Form GetNthForm(int index)` | native |  |
| `float GetTotalItemWeight()` | native |  |
| `float GetTotalArmorWeight()` | native |  |
| `bool IsHarvested()` | native |  |
| `SetHarvested(bool harvested)` | native |  |
| `SetItemHealthPercent(float health)` | native |  |
| `SetItemMaxCharge(float maxCharge)` | native |  |
| `float GetItemMaxCharge()` | native |  |
| `float GetItemCharge()` | native |  |
| `SetItemCharge(float charge)` | native |  |
| `ResetInventory()` | native |  |
| `bool IsOffLimits()` | native |  |
| `string GetDisplayName()` | native |  |
| `bool SetDisplayName(string name, bool force = false)` | native |  |
| `ObjectReference GetEnableParent()` | native |  |
| `Enchantment GetEnchantment()` | native |  |
| `SetEnchantment(Enchantment source, float maxCharge)` | native |  |
| `CreateEnchantment(float maxCharge, MagicEffect[] effects, float[] magnitudes, int[] areas, int[] durations)` | native |  |
| `int GetNumReferenceAliases()` | native |  |
| `ReferenceAlias GetNthReferenceAlias(int n)` | native |  |
| `Potion GetPoison()` | native |  |
| `GetAllForms(FormList toFill)` | native |  |
| `Form[] GetContainerForms()` | native |  |
| `ReferenceAlias[] GetReferenceAliases()` | native |  |

## Outfit (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetNumParts()` | native |  |
| `Form GetNthPart(int n)` | native |  |

## PO3_SKSEFunctions (377 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string[] GetScriptsAttachedToActiveEffect(ActiveMagicEffect akActiveEffect)` | native/global |  |
| `Bool IsScriptAttachedToActiveEffect(ActiveMagicEffect akActiveEffect, string asScriptName)` | native/global |  |
| `Form GetActiveEffectSpell(ActiveMagicEffect akActiveEffect)` | native/global |  |
| `MagicEffect[] GetActiveEffects(Actor akActor, bool abShowInactive = false)` | native/global |  |
| `float GetActorAlpha(Actor akActor)` | native/global |  |
| `int GetActorKnockState(Actor akActor)` | native/global |  |
| `float GetActorRefraction(Actor akActor)` | native/global |  |
| `int GetActorState(Actor akActor)` | native/global |  |
| `int GetActorSoulSize(Actor akActor)` | native/global |  |
| `float GetActorValueModifier(Actor akActor, int aiModifier, string asActorValue)` | native/global |  |
| `Spell[] GetAllActorPlayableSpells(Actor akActor)` | native/global |  |
| `int GetCriticalStage(Actor akActor)` | native/global |  |
| `Actor[] GetCombatAllies(Actor akActor)` | native/global |  |
| `Actor[] GetCombatTargets(Actor akActor)` | native/global |  |
| `Actor[] GetCommandedActors(Actor akActor)` | native/global |  |
| `Actor GetCommandingActor(Actor akActor)` | native/global |  |
| `float GetEditorLocationX(Actor akActor)` | native/global |  |
| `float GetEditorLocationY(Actor akActor)` | native/global |  |
| `float GetEditorLocationZ(Actor akActor)` | native/global |  |
| `float GetEditorLocationAngle(Actor akActor)` | native/global |  |
| `Ammo GetEquippedAmmo(Actor akActor)` | native/global |  |
| `Enchantment GetEquippedAmmoEnchantment(Actor akActor)` | native/global |  |
| `Bool GetEquippedWeaponIsPoisoned(Actor akActor, bool abLeftHand)` | native/global |  |
| `Potion GetEquippedWeaponPoison(Actor akActor, bool abLeftHand)` | native/global |  |
| `int GetEquippedWeaponPoisonCount(Actor akActor, bool abLeftHand)` | native/global |  |
| `float GetEquippedWeight(Actor akActor)` | native/global |  |
| `ColorForm GetHairColor(Actor akActor)` | native/global |  |
| `int[] GetHairRGB(Actor akActor)` | native/global |  |
| `TextureSet GetHeadPartTextureSet(Actor akActor, int aiType)` | native/global |  |
| `float GetLocalGravityActor(Actor akActor)` | native/global |  |
| `Actor GetMount(Actor akActor)` | native/global |  |
| `ObjectReference GetObjectUnderFeet(Actor akActor)` | native/global |  |
| `Bool GetOffersServices(Actor akActor)` | native/global |  |
| `Actor GetRider(Actor akActor)` | native/global |  |
| `Package GetRunningPackage(Actor akActor)` | native/global |  |
| `ColorForm GetSkinColor(Actor akActor)` | native/global |  |
| `int[] GetSkinRGB(Actor akActor)` | native/global |  |
| `float GetTimeDead(Actor akActor)` | native/global |  |
| `float GetTimeOfDeath(Actor akActor)` | native/global |  |
| `Faction GetVendorFaction(Actor akActor)` | native/global |  |
| `Bool HasActiveMagicEffect(Actor akActor, MagicEffect akEffect)` | native/global |  |
| `Bool HasActiveSpell(Actor akActor, Spell akSpell)` | native/global |  |
| `Bool HasDeferredKill(Actor akActor)` | native/global |  |
| `Bool HasMagicEffectWithArchetype(Actor akActor, string asArchetype)` | native/global |  |
| `Bool HasSkin(Actor akActor, Armor akArmorToCheck)` | native/global |  |
| `Bool IsActorInWater(Actor akActor)` | native/global |  |
| `Bool IsActorUnderwater(Actor akActor)` | native/global |  |
| `Bool IsLimbGone(Actor akActor, int aiLimb)` | native/global |  |
| `Bool IsPowerAttacking(Actor akActor)` | native/global |  |
| `Bool IsQuadruped(Actor akActor)` | native/global |  |
| `Bool IsSoulTrapped(Actor akActor)` | native/global |  |
| `Bool ApplyPoisonToEquippedWeapon(Actor akActor, Potion akPoison, int aiCount, bool abLeftHand)` | native/global |  |
| `Form[] AddAllEquippedItemsToArray(Actor akActor)` | native/global |  |
| `Form[] AddAllEquippedItemsBySlotToArray(Actor akActor, int[] aiSlots)` | native/global |  |
| `Bool AddBasePerk(Actor akActor, Perk akPerk)` | native/global |  |
| `Bool AddBaseSpell(Actor akActor, Spell akSpell)` | native/global |  |
| `BlendColorWithSkinTone(Actor akActor, ColorForm akColor, int aiBlendMode, bool abAutoLuminance, float afOpacity)` | native/global |  |
| `Bool DamageActorHealth(Actor akActor, float afHealthDamage, Actor akSource)` | native/global |  |
| `DecapitateActor(Actor akActor)` | native/global |  |
| `FreezeActor(Actor akActor, int type, bool abFreeze)` | native/global |  |
| `KillNoWait(Actor akActor)` | native/global |  |
| `LaunchArrow(Actor akActor, Ammo akAmmo, Weapon akWeapon, string asNodeName = "", int aiSource = -1, ObjectReference akTarget = None, Potion akPoison = None)` | native/global |  |
| `LaunchSpell(Actor akActor, Spell akSpell, int aiSource)` | native/global |  |
| `MixColorWithSkinTone(Actor akActor, ColorForm akColor, bool abManualMode, float afPercentage)` | native/global |  |
| `RemoveAddedSpells(Actor akActor, string modName, Keyword[] keywords, bool abMatchAll)` | native/global |  |
| `RemoveArmorOfType(Actor akActor, int afArmorType, int[] aiSlotsToSkip, bool abEquippedOnly)` | native/global |  |
| `Bool RemoveBasePerk(Actor akActor, Perk akPerk)` | native/global |  |
| `Bool RemoveBaseSpell(Actor akActor, Spell akSpell)` | native/global |  |
| `ReplaceArmorTextureSet(Actor akActor, Armor akArmor, TextureSet akSourceTXST, TextureSet akTargetTXST, int aiTextureType = -1)` | native/global |  |
| `ReplaceFaceTextureSet(Actor akActor, TextureSet akMaleTXST, TextureSet akFemaleTXST, int aiTextureType = -1)` | native/global |  |
| `ReplaceSkinTextureSet(Actor akActor, TextureSet akMaleTXST, TextureSet akFemaleTXST, int aiSlotMask, int aiTextureType = -1)` | native/global |  |
| `Bool ResetActor3D(Actor akActor, string asFolderName)` | native/global |  |
| `SetActorRefraction(Actor akActor, float afRefraction)` | native/global |  |
| `Bool SetEquippedWeaponPoison(Actor akActor, Potion akPoison, bool abLeftHand)` | native/global |  |
| `Bool SetEquippedWeaponPoisonCount(Actor akActor, int aiCount, bool abLeftHand)` | native/global |  |
| `SetHairColor(Actor akActor, ColorForm akColor)` | native/global |  |
| `SetHeadPartAlpha(Actor akActor, int aiPartType, float afAlpha)` | native/global |  |
| `SetHeadPartTextureSet(Actor akActor, TextureSet headpartTXST, int aiType)` | native/global |  |
| `SetLinearVelocity(Actor akActor, float afX, float afY, float afZ)` | native/global |  |
| `SetLocalGravityActor(Actor akActor, float afValue, bool abDisableGravityOnGround)` | native/global |  |
| `SetSkinAlpha(Actor akActor, float afAlpha)` | native/global |  |
| `SetSkinColor(Actor akActor, ColorForm akColor)` | native/global |  |
| `SetSoulTrapped(Actor akActor, bool abTrapped)` | native/global |  |
| `ToggleHairWigs(Actor akActor, bool abDisable)` | native/global |  |
| `UnequipAllOfType(Actor akActor, int afArmorType, int[] aiSlotsToSkip)` | native/global |  |
| `AssociationType GetAssociationType(Actorbase akBase1, Actorbase akBase2)` | native/global |  |
| `LeveledItem GetDeathItem(Actorbase akBase)` | native/global |  |
| `Perk GetNthPerk(Actorbase akBase, int aiIndex)` | native/global |  |
| `int GetPerkCount(Actorbase akBase)` | native/global |  |
| `Actorbase[] GetRelationships(Actorbase akBase, AssociationType akAssocType)` | native/global |  |
| `SetDeathItem(Actorbase akBase, LeveledItem akLeveledItem)` | native/global |  |
| `Enchantment GetBaseAmmoEnchantment(Ammo akAmmo)` | native/global |  |
| `string[] GetScriptsAttachedToAlias(Alias akAlias)` | native/global |  |
| `Bool IsScriptAttachedToAlias(Alias akAlias, string asScriptName)` | native/global |  |
| `FootstepSet GetFootstepSet(ArmorAddon akArma)` | native/global |  |
| `SetFootstepSet(ArmorAddon akArma, FootstepSet akFootstepSet)` | native/global |  |
| `string[] GetSortedActorNames(Keyword akKeyword, string asPlural = "(s)` | native/global |  |
| `string[] GetSortedNPCNames(ActorBase[] aiActorBases, string asPlural = "(s)` | native/global |  |
| `Bool AddActorToArray(Actor akActor, Actor[] actorArray)` | native/global |  |
| `Bool AddStringToArray(string asString, string[] asStrings)` | native/global |  |
| `int ArrayStringCount(string asString, string[] asStrings)` | native/global |  |
| `string[] SortArrayString(string[] asStrings)` | native/global |  |
| `ClearBookCantBeTakenFlag(Book akBook)` | native/global |  |
| `ClearReadFlag(Book akBook)` | native/global |  |
| `SetBookCantBeTakenFlag(Book akBook)` | native/global |  |
| `SetReadFlag(Book akBook)` | native/global |  |
| `float GetCellNorthRotation(Cell akCell)` | native/global |  |
| `LightingTemplate GetLightingTemplate(Cell akCell)` | native/global |  |
| `SetLightingTemplate(Cell akCell, LightingTemplate akLightingTemplate)` | native/global |  |
| `SetCellNorthRotation(Cell akCell, float afAngle)` | native/global |  |
| `GivePlayerSpellBook()` | native/global |  |
| `DumpAnimationVariables(Actor akActor, string asAnimationVarPrefix)` | native/global |  |
| `int CanActorBeDetected(Actor akActor)` | native/global |  |
| `int CanActorDetect(Actor akActor)` | native/global |  |
| `Bool IsDetectedByAnyone(Actor akActor)` | native/global |  |
| `ForceActorDetection(Actor akActor)` | native/global |  |
| `ForceActorDetecting(Actor akActor)` | native/global |  |
| `PreventActorDetection(Actor akActor)` | native/global |  |
| `PreventActorDetecting(Actor akActor)` | native/global |  |
| `ResetActorDetection(Actor akActor)` | native/global |  |
| `ResetActorDetecting(Actor akActor)` | native/global |  |
| `Debris GetAddonModels(EffectShader akEffectShader)` | native/global |  |
| `int GetEffectShaderTotalCount(EffectShader akEffectShader, bool abActive)` | native/global |  |
| `Bool IsEffectShaderFlagSet(EffectShader akEffectShader, int aiFlag)` | native/global |  |
| `string GetMembraneFillTexture(EffectShader akEffectShader)` | native/global |  |
| `string GetMembraneHolesTexture(EffectShader akEffectShader)` | native/global |  |
| `string GetMembranePaletteTexture(EffectShader akEffectShader)` | native/global |  |
| `float GetParticleFullCount(EffectShader akEffectShader)` | native/global |  |
| `string GetParticlePaletteTexture(EffectShader akEffectShader)` | native/global |  |
| `string GetParticleShaderTexture(EffectShader akEffectShader)` | native/global |  |
| `float GetParticlePersistentCount(EffectShader akEffectShader)` | native/global |  |
| `ClearEffectShaderFlag(EffectShader akEffectShader, int aiFlag)` | native/global |  |
| `SetAddonModels(EffectShader akEffectShader, Debris akDebris)` | native/global |  |
| `SetEffectShaderFlag(EffectShader akEffectShader, int aiFlag)` | native/global |  |
| `SetMembraneColorKeyData(EffectShader akEffectShader, int aiColorKey, int[] aiRGB, float afAlpha, float afTime)` | native/global |  |
| `SetMembraneFillTexture(EffectShader akEffectShader, string asTextureName)` | native/global |  |
| `SetMembraneHolesTexture(EffectShader akEffectShader, string asTextureName)` | native/global |  |
| `SetMembranePaletteTexture(EffectShader akEffectShader, string asTextureName)` | native/global |  |
| `SetParticleColorKeyData(EffectShader akEffectShader, int aiColorKey, int[] aiRGB, float afAlpha, float afTime)` | native/global |  |
| `SetParticleFullCount(EffectShader akEffectShader, float afParticleCount)` | native/global |  |
| `SetParticlePaletteTexture(EffectShader akEffectShader, string asTextureName)` | native/global |  |
| `SetParticlePersistentCount(EffectShader akEffectShader, float afParticleCount)` | native/global |  |
| `SetParticleShaderTexture(EffectShader akEffectShader, string asTextureName)` | native/global |  |
| `int GetEnchantmentType(Enchantment akEnchantment)` | native/global |  |
| `AddMagicEffectToEnchantment(Enchantment akEnchantment, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0, string[] asConditionList)` | native/global |  |
| `AddEffectItemToEnchantment(Enchantment akEnchantment, Enchantment akEnchantmentToCopyFrom, int aiIndex, float afCost = -1.0)` | native/global |  |
| `RemoveMagicEffectFromEnchantment(Enchantment akEnchantment, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0)` | native/global |  |
| `RemoveEffectItemFromEnchantment(Enchantment akEnchantment, Enchantment akEnchantmentToMatchFrom, int aiIndex)` | native/global |  |
| `SetEnchantmentMagicEffect(Enchantment akEnchantment, MagicEffect akMagicEffect, int aiIndex)` | native/global |  |
| `ObjectReference GetVendorFactionContainer(Faction akVendorFaction)` | native/global |  |
| `Actor[] GetAllActorsInFaction(Faction akFaction)` | native/global |  |
| `Bool SetFastTravelDisabled(bool abDisable)` | native/global |  |
| `Bool SetFastTravelTargetFormID(int aiDestinationFormID)` | native/global |  |
| `Bool SetFastTravelTargetRef(ObjectReference akDestination)` | native/global |  |
| `Bool SetFastTravelTargetString(string asDestination)` | native/global |  |
| `float SetFastTravelWaitTimeout(float afTimeout)` | native/global |  |
| `Bool EvaluateConditionList(Form akForm, ObjectReference akActionRef, ObjectReference akTargetRef)` | native/global |  |
| `ClearRecordFlag(Form akForm, int aiFlag)` | native/global |  |
| `string[] GetConditionList(Form akForm, int aiIndex = 0)` | native/global |  |
| `string GetDescription(Form akForm)` | native/global |  |
| `string GetFormEditorID(Form akForm)` | native/global |  |
| `string GetFormModName(Form akForm, bool abLastModified)` | native/global |  |
| `string[] GetScriptsAttachedToForm(Form akForm)` | native/global |  |
| `Bool IsFormInMod(Form akForm, string asModName)` | native/global |  |
| `Bool IsGeneratedForm(Form akForm)` | native/global |  |
| `Bool IsRecordFlagSet(Form akForm, int aiFlag)` | native/global |  |
| `Bool IsScriptAttachedToForm(Form akForm, string asScriptName)` | native/global |  |
| `SetRecordFlag(Form akForm, int aiFlag)` | native/global |  |
| `AddKeywordToForm(Form akForm, Keyword akKeyword)` | native/global |  |
| `MarkItemAsFavorite(Form akForm)` | native/global |  |
| `RemoveConditionList(Form akForm, int aiIndex, string[] asConditionList)` | native/global |  |
| `ReplaceKeywordOnForm(Form akForm, Keyword akKeywordAdd, Keyword akKeywordRemove)` | native/global |  |
| `Bool RemoveKeywordOnForm(Form akForm, Keyword akKeyword)` | native/global |  |
| `SetConditionList(Form akForm, int aiIndex, string[] asConditionList)` | native/global |  |
| `UnmarkItemAsFavorite(Form akForm)` | native/global |  |
| `int GetFurnitureType(Furniture akFurniture)` | native/global |  |
| `Enchantment[] GetAllEnchantments(Keyword[] akKeywords = None)` | native/global |  |
| `Form[] GetAllForms(int aiFormType, Keyword[] akKeywords = None)` | native/global |  |
| `Race[] GetAllRaces(Keyword[] akKeywords = None)` | native/global |  |
| `Spell[] GetAllSpells(Keyword[] akKeywords = None, bool abIsPlayable = false)` | native/global |  |
| `Actor[] GetActorsByProcessingLevel(int aiLevel)` | native/global |  |
| `Form[] GetAllFormsInMod(string asModName, int aiFormType, Keyword[] akKeywords = None)` | native/global |  |
| `Enchantment[] GetAllEnchantmentsInMod(string asModName, Keyword[] akKeywords = None)` | native/global |  |
| `Race[] GetAllRacesInMod(string asModName, Keyword[] akKeywords = None)` | native/global |  |
| `Spell[] GetAllSpellsInMod(string asModName, Keyword[] akKeywords = None, bool abIsPlayable = false)` | native/global |  |
| `Cell[] GetAttachedCells()` | native/global |  |
| `Form GetFormFromEditorID(string asEditorID)` | native/global |  |
| `int GetGameSettingBool(string asGameSetting)` | native/global |  |
| `Bool GetGodMode()` | native/global |  |
| `float GetLandHeight(float afPosX, float afPosY, float afPosZ)` | native/global |  |
| `string GetLandMaterialType(float afPosX, float afPosY, float afPosZ)` | native/global |  |
| `float[] GetLocalGravity()` | native/global |  |
| `int GetNumActorsInHigh()` | native/global |  |
| `Actor[] GetPlayerFollowers()` | native/global |  |
| `string GetSurfaceMaterialType(float afX, float afY, float afZ)` | native/global |  |
| `Bool IsPluginFound(string akName)` | native/global |  |
| `Bool IsSurvivalModeActive()` | native/global |  |
| `ClearCachedFactionFightReactions()` | native/global |  |
| `SetLocalGravity(float afXAxis, float afYAxis, float afZAxis)` | native/global |  |
| `UpdateCrosshairs()` | native/global |  |
| `string GetHazardArt(Hazard akHazard)` | native/global |  |
| `ImageSpaceModifier GetHazardIMOD(Hazard akHazard)` | native/global |  |
| `float GetHazardIMODRadius(Hazard akHazard)` | native/global |  |
| `ImpactDataSet GetHazardIPDS(Hazard akHazard)` | native/global |  |
| `float GetHazardLifetime(Hazard akHazard)` | native/global |  |
| `Light GetHazardLight(Hazard akHazard)` | native/global |  |
| `int GetHazardLimit(Hazard akHazard)` | native/global |  |
| `float GetHazardRadius(Hazard akHazard)` | native/global |  |
| `SoundDescriptor GetHazardSound(Hazard akHazard)` | native/global |  |
| `Spell GetHazardSpell(Hazard akHazard)` | native/global |  |
| `float GetHazardTargetInterval(Hazard akHazard)` | native/global |  |
| `Bool IsHazardFlagSet(Hazard akHazard, int aiFlag)` | native/global |  |
| `ClearHazardFlag(Hazard akHazard, int aiFlag)` | native/global |  |
| `SetHazardArt(Hazard akHazard, string asPath)` | native/global |  |
| `SetHazardFlag(Hazard akHazard, int aiFlag)` | native/global |  |
| `SetHazardIMOD(Hazard akHazard, ImageSpaceModifier akIMOD)` | native/global |  |
| `SetHazardIMODRadius(Hazard akHazard, float afRadius)` | native/global |  |
| `SetHazardIPDS(Hazard akHazard, ImpactDataSet akIPDS)` | native/global |  |
| `SetHazardLifetime(Hazard akHazard, float afLifetime)` | native/global |  |
| `SetHazardLight(Hazard akHazard, Light akLight)` | native/global |  |
| `SetHazardLimit(Hazard akHazard, int aiLimit)` | native/global |  |
| `SetHazardRadius(Hazard akHazard, float afRadius)` | native/global |  |
| `SetHazardSound(Hazard akHazard, SoundDescriptor akSound)` | native/global |  |
| `SetHazardSpell(Hazard akHazard, Spell akspell)` | native/global |  |
| `SetHazardTargetInterval(Hazard akHazard, float afInterval)` | native/global |  |
| `string GetAnimationEventName(Idle akIdle)` | native/global |  |
| `string GetAnimationFileName(Idle akIdle)` | native/global |  |
| `ColorForm GetLightColor(Light akLight)` | native/global |  |
| `float GetLightFade(Light akLight)` | native/global |  |
| `float GetLightFOV(Light akLight)` | native/global |  |
| `float GetLightRadius(Light akLight)` | native/global |  |
| `int[] GetLightRGB(Light akLight)` | native/global |  |
| `float GetLightShadowDepthBias(ObjectReference akLightObject)` | native/global |  |
| `int GetLightType(Light akLight)` | native/global |  |
| `SetLightColor(Light akLight, ColorForm akColorform)` | native/global |  |
| `SetLightFade(Light akLight, float afRange)` | native/global |  |
| `SetLightFOV(Light akLight, float afFOV)` | native/global |  |
| `SetLightRadius(Light akLight, float afRadius)` | native/global |  |
| `SetLightRGB(Light akLight, int[] aiRGB)` | native/global |  |
| `SetLightShadowDepthBias(ObjectReference akLightObject, float afDepthBias)` | native/global |  |
| `SetLightType(Light akLight, int aiLightType)` | native/global |  |
| `Form[] GetContentFromLeveledItem(LeveledItem akLeveledItem, ObjectReference akRef)` | native/global |  |
| `Form[] GetContentFromLeveledActor(LeveledActor akLeveledActor, ObjectReference akRef)` | native/global |  |
| `Form[] GetContentFromLeveledSpell(LeveledSpell akLeveledSpell, ObjectReference akRef)` | native/global |  |
| `Location GetParentLocation(Location akLoc)` | native/global |  |
| `SetParentLocation(Location akLoc, Location akNewLoc)` | native/global |  |
| `Form GetAssociatedForm(MagicEffect akMagicEffect)` | native/global |  |
| `int GetEffectArchetypeAsInt(MagicEffect akMagicEffect)` | native/global |  |
| `string GetEffectArchetypeAsString(MagicEffect akMagicEffect)` | native/global |  |
| `string GetPrimaryActorValue(MagicEffect akMagicEffect)` | native/global |  |
| `string GetSecondaryActorValue(MagicEffect akMagicEffect)` | native/global |  |
| `SoundDescriptor GetMagicEffectSound(MagicEffect akMagicEffect, int aiType)` | native/global |  |
| `SetAssociatedForm(MagicEffect akMagicEffect, Form akForm)` | native/global |  |
| `SetMagicEffectSound(MagicEffect akMagicEffect, SoundDescriptor akSoundDescriptor, int aiType)` | native/global |  |
| `Bool ActorInRangeHasEffect(ObjectReference akRef, float afRadius, MagicEffect akEffect, bool abIgnorePlayer)` | native/global |  |
| `Form[] AddAllItemsToArray(ObjectReference akRef, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `AddAllItemsToList(ObjectReference akRef, Formlist akList, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `Form[] AddItemsOfTypeToArray(ObjectReference akRef, int aiFormType, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `AddItemsOfTypeToList(ObjectReference akRef, Formlist akList, int aiFormType, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `Form[] AddItemsWithKeywordToArray(ObjectReference akRef, Keyword akKeyword, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `AddItemsWithKeywordToList(ObjectReference akRef, Formlist akList, Keyword akKeyword, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `Form[] AddItemsWithKeywordStringToArray(ObjectReference akRef, String asKeywordString, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `AddItemsWithKeywordStringToList(ObjectReference akRef, Formlist akList, String asKeywordString, bool abNoEquipped = true, bool abNoFavorited = false, bool abNoQuestItem = false)` | native/global |  |
| `ObjectReference[] FindAllReferencesOfFormType(ObjectReference akRef, int formType, float afRadius)` | native/global |  |
| `ObjectReference[] FindAllReferencesWithKeyword(ObjectReference akRef, Form keywordOrList, float afRadius, bool abMatchAll)` | native/global |  |
| `ObjectReference[] FindAllReferencesOfType(ObjectReference akRef, Form akFormOrList, float afRadius)` | native/global |  |
| `Form FindFirstItemInList(ObjectReference akRef, FormList akList)` | native/global |  |
| `Quest[] GetActiveAssociatedQuests(ObjectReference akRef, Bool abAllowEmptyStages = True)` | native/global |  |
| `ObjectReference[] GetActivateChildren(ObjectReference akRef)` | native/global |  |
| `string GetActiveGamebryoAnimation(ObjectReference akRef)` | native/global |  |
| `ActiveMagicEffect[] GetActiveMagicEffects(ObjectReference akRef, MagicEffect akMagicEffect)` | native/global |  |
| `Quest[] GetAllAssociatedQuests(ObjectReference akRef, Bool abAllowEmptyStages = True)` | native/global |  |
| `Actor GetActorCause(ObjectReference akRef)` | native/global |  |
| `Art[] GetAllArtObjects(ObjectReference akRef)` | native/global |  |
| `EffectShader[] GetAllEffectShaders(ObjectReference akRef)` | native/global |  |
| `Actor GetClosestActorFromRef(ObjectReference akRef, bool abIgnorePlayer)` | native/global |  |
| `float GetEffectShaderDuration(ObjectReference akRef, EffectShader akShader)` | native/global |  |
| `ObjectReference GetDoorDestination(ObjectReference akRef)` | native/global |  |
| `ObjectReference[] GetLinkedChildren(ObjectReference akRef, Keyword akKeyword)` | native/global |  |
| `Form[] GetMagicEffectSource(ObjectReference akRef, MagicEffect akEffect)` | native/global |  |
| `string[] GetMaterialType(ObjectReference akRef, string asNodeName = "")` | native/global |  |
| `int GetMotionType(ObjectReference akRef)` | native/global |  |
| `int GetNumActorsWithEffectInRange(ObjectReference akRef, float afRadius, MagicEffect akEffect, bool abignorePlayer)` | native/global |  |
| `Actor GetRandomActorFromRef(ObjectReference akRef, float afRadius, bool abIgnorePlayer)` | native/global |  |
| `Form[] GetQuestItems(ObjectReference akRef, bool abNoEquipped = false, bool abNoFavorited = false)` | native/global |  |
| `Alias[] GetRefAliases(ObjectReference akRef)` | native/global |  |
| `int GetRefCount(ObjectReference akRef)` | native/global |  |
| `int GetStoredSoulSize(ObjectReference akRef)` | native/global |  |
| `int HasArtObject(ObjectReference akRef, Art akArtObject, bool abActive = false)` | native/global |  |
| `int HasEffectShader(ObjectReference akRef, EffectShader akShader, bool abActive = false)` | native/global |  |
| `Bool HasNiExtraData(ObjectReference akRef, string asName)` | native/global |  |
| `Bool IsCasting(ObjectReference akRef, Form akMagicItem)` | native/global |  |
| `Bool IsLoadDoor(ObjectReference akRef)` | native/global |  |
| `Bool IsQuestItem(ObjectReference akRef)` | native/global |  |
| `Bool IsRefInWater(ObjectReference akRef)` | native/global |  |
| `Bool IsRefNodeInWater(ObjectReference akRef, String asNodeName)` | native/global |  |
| `Bool IsRefUnderwater(ObjectReference akRef)` | native/global |  |
| `Bool IsVIP(ObjectReference akRef)` | native/global |  |
| `ApplyMaterialShader(ObjectReference akRef, MaterialObject akMatObject, float directionalThresholdAngle)` | native/global |  |
| `AddKeywordToRef(ObjectReference akRef, Keyword akKeyword)` | native/global |  |
| `CastEx(ObjectReference akRef, Form akSpell, ObjectReference akTarget, Actor akBlameActor, int aiSource)` | native/global |  |
| `MoveToNearestNavmeshLocation(ObjectReference akRef)` | native/global |  |
| `RemoveAllModItems(ObjectReference akRef, string asModName, bool abOnlyUnequip = false)` | native/global |  |
| `RemoveListFromContainer(ObjectReference akRef, FormList akList, bool abNoEquipped = false, bool abNoFavorited = false, bool abNoQuestItem = false, ObjectReference akDestination = None)` | native/global |  |
| `Bool RemoveKeywordFromRef(ObjectReference akRef, Keyword akKeyword)` | native/global |  |
| `ReplaceKeywordOnRef(ObjectReference akRef, Keyword akKeywordAdd, Keyword akKeywordRemove)` | native/global |  |
| `PlayDebugShader(ObjectReference akRef, float[] afRGBA)` | native/global |  |
| `ScaleObject3D(ObjectReference akRef, string asNodeName, float afScale)` | native/global |  |
| `SetBaseObject(ObjectReference akRef, Form akBaseObject)` | native/global |  |
| `SetCollisionLayer(ObjectReference akRef, string asNodeName, int aiCollisionLayer)` | native/global |  |
| `Bool SetDoorDestination(ObjectReference akRef, ObjectReference akDoor)` | native/global |  |
| `SetEffectShaderDuration(ObjectReference akRef, EffectShader akShader, float afTime, bool abAbsolute)` | native/global |  |
| `SetKey(ObjectReference akRef, Key akKey)` | native/global |  |
| `SetLinkedRef(ObjectReference akRef, ObjectReference akTargetRef, Keyword akKeyword = None)` | native/global |  |
| `SetMaterialType(ObjectReference akRef, string asNewMaterial, string asOldMaterial = "", string asNodeName = "")` | native/global |  |
| `SetupBodyPartGeometry(ObjectReference akRef, actor akActor)` | native/global |  |
| `SetShaderType(ObjectReference akRef, ObjectReference akTemplate, string asDiffusePath, int aiShaderType, int aiTextureType, bool abNoWeapons, bool abNoAlphaProperty)` | native/global |  |
| `StopAllShaders(ObjectReference akRef)` | native/global |  |
| `StopArtObject(ObjectReference akRef, Art akArt)` | native/global |  |
| `ToggleChildNode(ObjectReference akRef, string asNodeName, bool abDisable)` | native/global |  |
| `UpdateHitEffectArtNode(ObjectReference akRef, Art akArt, string asNewNode, float[] afTranslate, float[] afRotate, float afRelativeScale = 1.0)` | native/global |  |
| `int GetPackageType(Package akPackage)` | native/global |  |
| `Idle[] GetPackageIdles(Package akPackage)` | native/global |  |
| `AddPackageIdle(Package akPackage, Idle akIdle)` | native/global |  |
| `RemovePackageIdle(Package akPackage, Idle akIdle)` | native/global |  |
| `int[] GetPapyrusExtenderVersion()` | native/global |  |
| `AddMagicEffectToPotion(Potion akPotion, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0, string[] asConditionList)` | native/global |  |
| `AddEffectItemToPotion(Potion akPotion, Potion akPotionToCopyFrom, int aiIndex, float afCost = -1.0)` | native/global |  |
| `RemoveMagicEffectFromPotion(Potion akPotion, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0)` | native/global |  |
| `RemoveEffectItemFromPotion(Potion akPotion, Potion akPotionToMatchFrom, int aiIndex)` | native/global |  |
| `SetPotionMagicEffect(Potion akPotion, MagicEffect akMagicEffect, int aiIndex)` | native/global |  |
| `float GetProjectileGravity(Projectile akProjectile)` | native/global |  |
| `float GetProjectileImpactForce(Projectile akProjectile)` | native/global |  |
| `float GetProjectileRange(Projectile akProjectile)` | native/global |  |
| `float GetProjectileSpeed(Projectile akProjectile)` | native/global |  |
| `int GetProjectileType(Projectile akProjectile)` | native/global |  |
| `SetProjectileGravity(Projectile akProjectile, float afGravity)` | native/global |  |
| `SetProjectileImpactForce(Projectile akProjectile, float afImpactForce)` | native/global |  |
| `SetProjectileRange(Projectile akProjectile, float afRange)` | native/global |  |
| `SetProjectileSpeed(Projectile akProjectile, float afSpeed)` | native/global |  |
| `int[] GetAllQuestObjectives(Quest akQuest)` | native/global |  |
| `int[] GetAllQuestStages(Quest akQuest)` | native/global |  |
| `SetObjectiveText(Quest akQuest, string asText, int aiIndex)` | native/global |  |
| `Actor[] GetActorsInScene(Scene akScene)` | native/global |  |
| `bool IsActorInScene(Scene akScene, Actor akActor)` | native/global |  |
| `AddMagicEffectToScroll(Scroll akScroll, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0, string[] asConditionList)` | native/global |  |
| `AddEffectItemToScroll(Scroll akScroll, Scroll akScrollToCopyFrom, int aiIndex, float afCost = -1.0)` | native/global |  |
| `RemoveMagicEffectFromScroll(Scroll akScroll, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0)` | native/global |  |
| `RemoveEffectItemFromScroll(Scroll akScroll, Scroll akScrollToMatchFrom, int aiIndex)` | native/global |  |
| `SetScrollMagicEffect(Scroll akScroll, MagicEffect akMagicEffect, int aiIndex)` | native/global |  |
| `SetSoundDescriptor(Sound akSound, SoundDescriptor akSoundDescriptor)` | native/global |  |
| `int GetSpellType(Spell akSpell)` | native/global |  |
| `AddMagicEffectToSpell(Spell akSpell, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0, string[] asConditionList)` | native/global |  |
| `AddEffectItemToSpell(Spell akSpell, Spell akSpellToCopyFrom, int aiIndex, float afCost = -1.0)` | native/global |  |
| `RemoveMagicEffectFromSpell(Spell akSpell, MagicEffect akMagicEffect, float afMagnitude, int aiArea, int aiDuration, float afCost = 0.0)` | native/global |  |
| `RemoveEffectItemFromSpell(Spell akSpell, Spell akSpellToMatchFrom, int aiIndex)` | native/global |  |
| `SetSpellCastingType(Spell akSpell, int aiType)` | native/global |  |
| `SetSpellDeliveryType(Spell akSpell, int aiType)` | native/global |  |
| `SetSpellType(Spell akSpell, int aiType)` | native/global |  |
| `SetSpellMagicEffect(Spell akSpell, MagicEffect akMagicEffect, int aiIndex)` | native/global |  |
| `string IntToString(int aiValue, bool abHex)` | native/global |  |
| `int StringToInt(string asString)` | native/global |  |
| `ObjectReference GetMenuContainer()` | native/global |  |
| `HideMenu(string asMenuName)` | native/global |  |
| `Bool IsShowingMenus()` | native/global |  |
| `ShowBookMenu(Book akBook)` | native/global |  |
| `ShowMenu(string asMenuName)` | native/global |  |
| `ToggleOpenSleepWaitMenu(bool abOpenSleepMenu)` | native/global |  |
| `float GenerateRandomFloat(float afMin, float afMax)` | native/global |  |
| `int GenerateRandomInt(int afMin, int afMax)` | native/global |  |
| `int[] GetSystemTime()` | native/global |  |
| `Art GetArtObject(VisualEffect akEffect)` | native/global |  |
| `int GetArtObjectTotalCount(VisualEffect akEffect, bool abActive)` | native/global |  |
| `SetArtObject(VisualEffect akEffect, Art akArt)` | native/global |  |
| `float GetWindSpeedAsFloat(Weather akWeather)` | native/global |  |
| `int GetWindSpeedAsInt(Weather akWeather)` | native/global |  |
| `int GetWeatherType(Weather akWeather = None)` | native/global |  |

## Package (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Quest GetOwningQuest()` | native |  |
| `Package GetTemplate()` | native |  |

## Perk (18 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Perk GetNextPerk()` | native |  |
| `int GetNumEntries()` | native |  |
| `int GetNthEntryRank(int n)` | native |  |
| `bool SetNthEntryRank(int n, int rank)` | native |  |
| `int GetNthEntryPriority(int n)` | native |  |
| `bool SetNthEntryPriority(int n, int priority)` | native |  |
| `Quest GetNthEntryQuest(int n)` | native |  |
| `bool SetNthEntryQuest(int n, Quest newQuest)` | native |  |
| `int GetNthEntryStage(int n)` | native |  |
| `bool SetNthEntryStage(int n, int stage)` | native |  |
| `Spell GetNthEntrySpell(int n)` | native |  |
| `bool SetNthEntrySpell(int n, Spell newSpell)` | native |  |
| `LeveledItem GetNthEntryLeveledList(int n)` | native |  |
| `bool SetNthEntryLeveledList(int n, LeveledItem lList)` | native |  |
| `string GetNthEntryText(int n)` | native |  |
| `bool SetNthEntryText(int n, string newText)` | native |  |
| `float GetNthEntryValue(int n, int i)` | native |  |
| `bool SetNthEntryValue(int n, int i, float value)` | native |  |

## Potion (17 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool IsHostile()` | native |  |
| `bool IsFood()` | native |  |
| `bool IsPoison()` | native |  |
| `int GetNumEffects()` | native |  |
| `float GetNthEffectMagnitude(int index)` | native |  |
| `int GetNthEffectArea(int index)` | native |  |
| `int GetNthEffectDuration(int index)` | native |  |
| `MagicEffect GetNthEffectMagicEffect(int index)` | native |  |
| `int GetCostliestEffectIndex()` | native |  |
| `SetNthEffectMagnitude(int index, float value)` | native |  |
| `SetNthEffectArea(int index, int value)` | native |  |
| `SetNthEffectDuration(int index, int value)` | native |  |
| `SoundDescriptor GetUseSound()` | native |  |
| `float[] GetEffectMagnitudes()` | native |  |
| `int[] GetEffectAreas()` | native |  |
| `int[] GetEffectDurations()` | native |  |
| `MagicEffect[] GetMagicEffects()` | native |  |

## Projectile (0 functions)

_No Function declarations found._

## Quest (36 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool ModObjectiveGlobal(float afModValue, GlobalVariable aModGlobal, int aiObjectiveID = -1, float afTargetValue = -1.0, bool abCountingUp = true, bool abCompleteObjective = true, bool abRedisplayObjective = true)` | native |  |
| `CompleteAllObjectives()` | native |  |
| `CompleteQuest()` | native |  |
| `FailAllObjectives()` | native |  |
| `Alias GetAlias(int aiAliasID)` | native |  |
| `int GetCurrentStageID()` | native |  |
| `int GetStage()` | native |  |
| `bool GetStageDone(int aiStage)` | native |  |
| `bool IsActive()` | native |  |
| `bool IsCompleted()` | native |  |
| `bool IsObjectiveCompleted(int aiObjective)` | native |  |
| `bool IsObjectiveDisplayed(int aiObjective)` | native |  |
| `bool IsObjectiveFailed(int aiObjective)` | native |  |
| `bool IsRunning()` | native |  |
| `bool IsStageDone(int aiStage)` | native |  |
| `bool IsStarting()` | native |  |
| `bool IsStopping()` | native |  |
| `bool IsStopped()` | native |  |
| `Reset()` | native |  |
| `SetActive(bool abActive = true)` | native |  |
| `bool SetCurrentStageID(int aiStageID)` | native |  |
| `SetObjectiveCompleted(int aiObjective, bool abCompleted = true)` | native |  |
| `SetObjectiveDisplayed(int aiObjective, bool abDisplayed = true, bool abForce = false)` | native |  |
| `SetObjectiveFailed(int aiObjective, bool abFailed = true)` | native |  |
| `bool SetStage(int aiStage)` | native |  |
| `bool Start()` | native |  |
| `Stop()` | native |  |
| `bool UpdateCurrentInstanceGlobal(GlobalVariable aUpdateGlobal)` | native |  |
| `Quest GetQuest(string editorId)` | native/global |  |
| `string GetID()` | native |  |
| `int GetPriority()` | native |  |
| `int GetNumAliases()` | native |  |
| `Alias GetNthAlias(int index)` | native |  |
| `Alias GetAliasByName(string name)` | native |  |
| `Alias GetAliasById(int aliasId)` | native |  |
| `Alias[] GetAliases()` | native |  |

## Race (54 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetSpellCount()` | native |  |
| `Spell GetNthSpell(int n)` | native |  |
| `bool IsRaceFlagSet(int n)` | native |  |
| `SetRaceFlag(int n)` | native |  |
| `ClearRaceFlag(int n)` | native |  |
| `VoiceType GetDefaultVoiceType(bool female)` | native |  |
| `SetDefaultVoiceType(bool female, VoiceType voice)` | native |  |
| `Armor GetSkin()` | native |  |
| `SetSkin(Armor skin)` | native |  |
| `int GetNumPlayableRaces()` | native/global |  |
| `Race GetNthPlayableRace(int n)` | native/global |  |
| `Race GetRace(string editorId)` | native/global |  |
| `bool IsPlayable()` | native |  |
| `MakePlayable()` | native |  |
| `MakeUnplayable()` | native |  |
| `bool IsChildRace()` | native |  |
| `MakeChildRace()` | native |  |
| `MakeNonChildRace()` | native |  |
| `bool CanFly()` | native |  |
| `MakeCanFly()` | native |  |
| `MakeNonFlying()` | native |  |
| `bool CanSwim()` | native |  |
| `MakeCanSwim()` | native |  |
| `MakeNonSwimming()` | native |  |
| `bool CanWalk()` | native |  |
| `MakeCanWalk()` | native |  |
| `MakeNonWalking()` | native |  |
| `bool IsImmobile()` | native |  |
| `MakeImmobile()` | native |  |
| `MakeMobile()` | native |  |
| `bool IsNotPushable()` | native |  |
| `MakeNotPushable()` | native |  |
| `MakePushable()` | native |  |
| `bool NoKnockdowns()` | native |  |
| `MakeNoKnockdowns()` | native |  |
| `ClearNoKNockdowns()` | native |  |
| `bool NoCombatInWater()` | native |  |
| `SetNoCombatInWater()` | native |  |
| `ClearNoCombatInWater()` | native |  |
| `bool AvoidsRoads()` | native |  |
| `SetAvoidsRoads()` | native |  |
| `ClearAvoidsRoads()` | native |  |
| `bool AllowPickpocket()` | native |  |
| `SetAllowPickpocket()` | native |  |
| `ClearAllowPickpocket()` | native |  |
| `bool AllowPCDialogue()` | native |  |
| `SetAllowPCDialogue()` | native |  |
| `ClearAllowPCDialogue()` | native |  |
| `bool CantOpenDoors()` | native |  |
| `SetCantOpenDoors()` | native |  |
| `ClearCantOpenDoors()` | native |  |
| `bool NoShadow()` | native |  |
| `SetNoShadow()` | native |  |
| `ClearNoShadow()` | native |  |

## ReferenceAlias (22 functions)

| Signature | Flags | Doc |
|---|---|---|
| `AddInventoryEventFilter(Form akFilter)` | native |  |
| `Clear()` | native |  |
| `ObjectReference GetReference()` | native |  |
| `ForceRefTo(ObjectReference akNewRef)` | native |  |
| `RemoveAllInventoryEventFilters()` | native |  |
| `RemoveInventoryEventFilter(Form akFilter)` | native |  |
| `bool ForceRefIfEmpty(ObjectReference akNewRef)` | native |  |
| `Actor GetActorReference()` | native |  |
| `ObjectReference GetRef()` | native |  |
| `Actor GetActorRef()` | native |  |
| `bool TryToAddToFaction(Faction FactionToAddTo)` | native |  |
| `bool TryToRemoveFromFaction(Faction FactionToRemoveFrom)` | native |  |
| `bool TryToStopCombat()` | native |  |
| `bool TryToDisable()` | native |  |
| `bool TryToDisableNoWait()` | native |  |
| `bool TryToEnable()` | native |  |
| `bool TryToEnableNoWait()` | native |  |
| `bool TryToEvaluatePackage()` | native |  |
| `bool TryToKill()` | native |  |
| `bool TryToMoveTo(ObjectReference RefToMoveTo)` | native |  |
| `bool TryToReset()` | native |  |
| `bool TryToClear()` | native |  |

## RentRoomScript (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `RentRoom(DialogueGenericScript pQuestScript)` | native |  |
| `ClearRoom()` | native |  |

## SKI_ConfigBase (54 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string Get()` | - |  |
| `int GetVersion()` | native |  |
| `string GetCustomControl(int a_keyCode)` | native |  |
| `ForcePageReset()` | native |  |
| `SetTitleText(string a_text)` | native |  |
| `SetInfoText(string a_text)` | native |  |
| `SetCursorPosition(int a_position)` | native |  |
| `SetCursorFillMode(int a_fillMode)` | native |  |
| `int AddEmptyOption()` | native |  |
| `int AddHeaderOption(string a_text, int a_flags = 0)` | native |  |
| `int AddTextOption(string a_text, string a_value, int a_flags = 0)` | native |  |
| `int AddToggleOption(string a_text, bool a_checked, int a_flags = 0)` | native |  |
| `int AddSliderOption(string a_text, float a_value, string a_formatString = "{0}", int a_flags = 0)` | native |  |
| `int AddMenuOption(string a_text, string a_value, int a_flags = 0)` | native |  |
| `int AddColorOption(string a_text, int a_color, int a_flags = 0)` | native |  |
| `int AddKeyMapOption(string a_text, int a_keyCode, int a_flags = 0)` | native |  |
| `int AddInputOption(string a_text, string a_value, int a_flags = 0)` | native |  |
| `AddTextOptionST(string a_stateName, string a_text, string a_value, int a_flags = 0)` | native |  |
| `AddToggleOptionST(string a_stateName, string a_text, bool a_checked, int a_flags = 0)` | native |  |
| `AddSliderOptionST(string a_stateName, string a_text, float a_value, string a_formatString = "{0}", int a_flags = 0)` | native |  |
| `AddMenuOptionST(string a_stateName, string a_text, string a_value, int a_flags = 0)` | native |  |
| `AddColorOptionST(string a_stateName, string a_text, int a_color, int a_flags = 0)` | native |  |
| `AddKeyMapOptionST(string a_stateName, string a_text, int a_keyCode, int a_flags = 0)` | native |  |
| `AddInputOptionST(string a_stateName, string a_text, string a_value, int a_flags = 0)` | native |  |
| `LoadCustomContent(string a_source, float a_x = 0.0, float a_y = 0.0)` | native |  |
| `UnloadCustomContent()` | native |  |
| `SetOptionFlags(int a_option, int a_flags, bool a_noUpdate = false)` | native |  |
| `SetTextOptionValue(int a_option, string a_value, bool a_noUpdate = false)` | native |  |
| `SetToggleOptionValue(int a_option, bool a_checked, bool a_noUpdate = false)` | native |  |
| `SetSliderOptionValue(int a_option, float a_value, string a_formatString = "{0}", bool a_noUpdate = false)` | native |  |
| `SetMenuOptionValue(int a_option, string a_value, bool a_noUpdate = false)` | native |  |
| `SetColorOptionValue(int a_option, int a_color, bool a_noUpdate = false)` | native |  |
| `SetKeyMapOptionValue(int a_option, int a_keyCode, bool a_noUpdate = false)` | native |  |
| `SetInputOptionValue(int a_option, string a_value, bool a_noUpdate = false)` | native |  |
| `SetOptionFlagsST(int a_flags, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetTextOptionValueST(string a_value, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetToggleOptionValueST(bool a_checked, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetSliderOptionValueST(float a_value, string a_formatString = "{0}", bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetMenuOptionValueST(string a_value, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetColorOptionValueST(int a_color, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetKeyMapOptionValueST(int a_keyCode, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetInputOptionValueST(string a_value, bool a_noUpdate = false, string a_stateName = "")` | native |  |
| `SetSliderDialogStartValue(float a_value)` | native |  |
| `SetSliderDialogDefaultValue(float a_value)` | native |  |
| `SetSliderDialogRange(float a_minValue, float a_maxValue)` | native |  |
| `SetSliderDialogInterval(float a_value)` | native |  |
| `SetMenuDialogStartIndex(int a_value)` | native |  |
| `SetMenuDialogDefaultIndex(int a_value)` | native |  |
| `SetMenuDialogOptions(string[] a_options)` | native |  |
| `SetColorDialogStartColor(int a_color)` | native |  |
| `SetColorDialogDefaultColor(int a_color)` | native |  |
| `SetInputDialogStartText(string a_text)` | native |  |
| `bool ShowMessage(string a_message, bool a_withCancel = true, string a_acceptLabel = "$Accept", string a_cancelLabel = "$Cancel")` | native |  |
| `Guard()` | native |  |

## SKI_QuestBase (3 functions)

| Signature | Flags | Doc |
|---|---|---|
| `CheckVersion()` | native |  |
| `int GetVersion()` | native |  |
| `Guard()` | native |  |

## Scene (6 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ForceStart()` | native |  |
| `Start()` | native |  |
| `Stop()` | native |  |
| `bool IsPlaying()` | native |  |
| `Quest GetOwningQuest()` | native |  |
| `bool IsActionComplete(int aiActionID)` | native |  |

## Scroll (18 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Cast(ObjectReference akSource, ObjectReference akTarget=NONE)` | native |  |
| `float GetCastTime()` | native |  |
| `Perk GetPerk()` | native |  |
| `int GetNumEffects()` | native |  |
| `float GetNthEffectMagnitude(int index)` | native |  |
| `int GetNthEffectArea(int index)` | native |  |
| `int GetNthEffectDuration(int index)` | native |  |
| `MagicEffect GetNthEffectMagicEffect(int index)` | native |  |
| `int GetCostliestEffectIndex()` | native |  |
| `SetNthEffectMagnitude(int index, float value)` | native |  |
| `SetNthEffectArea(int index, int value)` | native |  |
| `SetNthEffectDuration(int index, int value)` | native |  |
| `EquipSlot GetEquipType()` | native |  |
| `SetEquipType(EquipSlot type)` | native |  |
| `float[] GetEffectMagnitudes()` | native |  |
| `int[] GetEffectAreas()` | native |  |
| `int[] GetEffectDurations()` | native |  |
| `MagicEffect[] GetMagicEffects()` | native |  |

## Shout (6 functions)

| Signature | Flags | Doc |
|---|---|---|
| `WordOfPower GetNthWordOfPower(int n)` | native |  |
| `Spell GetNthSpell(int n)` | native |  |
| `float GetNthRecoveryTime(int n)` | native |  |
| `SetNthWordOfPower(int n, WordOfPower aWoop)` | native |  |
| `SetNthSpell(int n, Spell aSpell)` | native |  |
| `SetNthRecoveryTime(int n, float time)` | native |  |

## Sound (5 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int Play(ObjectReference akSource)` | native |  |
| `bool PlayAndWait(ObjectReference akSource)` | native |  |
| `StopInstance(int aiPlaybackInstance)` | native/global |  |
| `SetInstanceVolume(int aiPlaybackInstance, float afVolume)` | native/global |  |
| `SoundDescriptor GetDescriptor()` | native |  |

## SoundDescriptor (8 functions)

| Signature | Flags | Doc |
|---|---|---|
| `float GetDecibelAttenuation()` | native |  |
| `SetDecibelAttenuation(float dbAttenuation)` | native |  |
| `int GetDecibelVariance()` | native |  |
| `SetDecibelVariance(int dbVariance)` | native |  |
| `int GetFrequencyVariance()` | native |  |
| `SetFrequencyVariance(int frequencyVariance)` | native |  |
| `int GetFrequencyShift()` | native |  |
| `SetFrequencyShift(int frequencyShift)` | native |  |

## Spell (24 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Cast(ObjectReference akSource, ObjectReference akTarget=NONE)` | native |  |
| `RemoteCast(ObjectReference akSource, Actor akBlameActor, ObjectReference akTarget=NONE)` | native |  |
| `bool IsHostile()` | native |  |
| `Preload()` | native |  |
| `Unload()` | native |  |
| `float GetCastTime()` | native |  |
| `Perk GetPerk()` | native |  |
| `int GetNumEffects()` | native |  |
| `float GetNthEffectMagnitude(int index)` | native |  |
| `int GetNthEffectArea(int index)` | native |  |
| `int GetNthEffectDuration(int index)` | native |  |
| `MagicEffect GetNthEffectMagicEffect(int index)` | native |  |
| `int GetCostliestEffectIndex()` | native |  |
| `int GetMagickaCost()` | native |  |
| `int GetEffectiveMagickaCost(Actor caster)` | native |  |
| `SetNthEffectMagnitude(int index, float value)` | native |  |
| `SetNthEffectArea(int index, int value)` | native |  |
| `SetNthEffectDuration(int index, int value)` | native |  |
| `EquipSlot GetEquipType()` | native |  |
| `SetEquipType(EquipSlot type)` | native |  |
| `float[] GetEffectMagnitudes()` | native |  |
| `int[] GetEffectAreas()` | native |  |
| `int[] GetEffectDurations()` | native |  |
| `MagicEffect[] GetMagicEffects()` | native |  |

## Static (0 functions)

_No Function declarations found._

## StorageUtil (282 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int SetIntValue(Form ObjKey, string KeyName, int value)` | native/global |  |
| `float SetFloatValue(Form ObjKey, string KeyName, float value)` | native/global |  |
| `string SetStringValue(Form ObjKey, string KeyName, string value)` | native/global |  |
| `Form SetFormValue(Form ObjKey, string KeyName, Form value)` | native/global |  |
| `bool UnsetIntValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool UnsetFloatValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool UnsetStringValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool UnsetFormValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool HasIntValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool HasFloatValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool HasStringValue(Form ObjKey, string KeyName)` | native/global |  |
| `bool HasFormValue(Form ObjKey, string KeyName)` | native/global |  |
| `int GetIntValue(Form ObjKey, string KeyName, int missing = 0)` | native/global |  |
| `float GetFloatValue(Form ObjKey, string KeyName, float missing = 0.0)` | native/global |  |
| `string GetStringValue(Form ObjKey, string KeyName, string missing = "")` | native/global |  |
| `Form GetFormValue(Form ObjKey, string KeyName, Form missing = none)` | native/global |  |
| `int PluckIntValue(Form ObjKey, string KeyName, int missing = 0)` | native/global |  |
| `float PluckFloatValue(Form ObjKey, string KeyName, float missing = 0.0)` | native/global |  |
| `string PluckStringValue(Form ObjKey, string KeyName, string missing = "")` | native/global |  |
| `Form PluckFormValue(Form ObjKey, string KeyName, Form missing = none)` | native/global |  |
| `int AdjustIntValue(Form ObjKey, string KeyName, int amount)` | native/global |  |
| `float AdjustFloatValue(Form ObjKey, string KeyName, float amount)` | native/global |  |
| `int IntListAdd(Form ObjKey, string KeyName, int value, bool allowDuplicate = true)` | native/global |  |
| `int FloatListAdd(Form ObjKey, string KeyName, float value, bool allowDuplicate = true)` | native/global |  |
| `int StringListAdd(Form ObjKey, string KeyName, string value, bool allowDuplicate = true)` | native/global |  |
| `int FormListAdd(Form ObjKey, string KeyName, Form value, bool allowDuplicate = true)` | native/global |  |
| `int IntListGet(Form ObjKey, string KeyName, int index)` | native/global |  |
| `float FloatListGet(Form ObjKey, string KeyName, int index)` | native/global |  |
| `string StringListGet(Form ObjKey, string KeyName, int index)` | native/global |  |
| `Form FormListGet(Form ObjKey, string KeyName, int index)` | native/global |  |
| `int IntListSet(Form ObjKey, string KeyName, int index, int value)` | native/global |  |
| `float FloatListSet(Form ObjKey, string KeyName, int index, float value)` | native/global |  |
| `string StringListSet(Form ObjKey, string KeyName, int index, string value)` | native/global |  |
| `Form FormListSet(Form ObjKey, string KeyName, int index, Form value)` | native/global |  |
| `int IntListPluck(Form ObjKey, string KeyName, int index, int missing)` | native/global |  |
| `float FloatListPluck(Form ObjKey, string KeyName, int index, float missing)` | native/global |  |
| `string StringListPluck(Form ObjKey, string KeyName, int index, string missing)` | native/global |  |
| `Form FormListPluck(Form ObjKey, string KeyName, int index, Form missing)` | native/global |  |
| `int IntListShift(Form ObjKey, string KeyName)` | native/global |  |
| `float FloatListShift(Form ObjKey, string KeyName)` | native/global |  |
| `string StringListShift(Form ObjKey, string KeyName)` | native/global |  |
| `Form FormListShift(Form ObjKey, string KeyName)` | native/global |  |
| `int IntListPop(Form ObjKey, string KeyName)` | native/global |  |
| `float FloatListPop(Form ObjKey, string KeyName)` | native/global |  |
| `string StringListPop(Form ObjKey, string KeyName)` | native/global |  |
| `Form FormListPop(Form ObjKey, string KeyName)` | native/global |  |
| `int IntListAdjust(Form ObjKey, string KeyName, int index, int amount)` | native/global |  |
| `float FloatListAdjust(Form ObjKey, string KeyName, int index, float amount)` | native/global |  |
| `bool IntListInsert(Form ObjKey, string KeyName, int index, int value)` | native/global |  |
| `bool FloatListInsert(Form ObjKey, string KeyName, int index, float value)` | native/global |  |
| `bool StringListInsert(Form ObjKey, string KeyName, int index, string value)` | native/global |  |
| `bool FormListInsert(Form ObjKey, string KeyName, int index, Form value)` | native/global |  |
| `int IntListRemove(Form ObjKey, string KeyName, int value, bool allInstances = false)` | native/global |  |
| `int FloatListRemove(Form ObjKey, string KeyName, float value, bool allInstances = false)` | native/global |  |
| `int StringListRemove(Form ObjKey, string KeyName, string value, bool allInstances = false)` | native/global |  |
| `int FormListRemove(Form ObjKey, string KeyName, Form value, bool allInstances = false)` | native/global |  |
| `int IntListClear(Form ObjKey, string KeyName)` | native/global |  |
| `int FloatListClear(Form ObjKey, string KeyName)` | native/global |  |
| `int StringListClear(Form ObjKey, string KeyName)` | native/global |  |
| `int FormListClear(Form ObjKey, string KeyName)` | native/global |  |
| `bool IntListRemoveAt(Form ObjKey, string KeyName, int index)` | native/global |  |
| `bool FloatListRemoveAt(Form ObjKey, string KeyName, int index)` | native/global |  |
| `bool StringListRemoveAt(Form ObjKey, string KeyName, int index)` | native/global |  |
| `bool FormListRemoveAt(Form ObjKey, string KeyName, int index)` | native/global |  |
| `int IntListCount(Form ObjKey, string KeyName)` | native/global |  |
| `int FloatListCount(Form ObjKey, string KeyName)` | native/global |  |
| `int StringListCount(Form ObjKey, string KeyName)` | native/global |  |
| `int FormListCount(Form ObjKey, string KeyName)` | native/global |  |
| `int IntListCountValue(Form ObjKey, string KeyName, int value, bool exclude = false)` | native/global |  |
| `int FloatListCountValue(Form ObjKey, string KeyName, float value, bool exclude = false)` | native/global |  |
| `int StringListCountValue(Form ObjKey, string KeyName, string value, bool exclude = false)` | native/global |  |
| `int FormListCountValue(Form ObjKey, string KeyName, Form value, bool exclude = false)` | native/global |  |
| `int IntListFind(Form ObjKey, string KeyName, int value)` | native/global |  |
| `int FloatListFind(Form ObjKey, string KeyName, float value)` | native/global |  |
| `int StringListFind(Form ObjKey, string KeyName, string value)` | native/global |  |
| `int FormListFind(Form ObjKey, string KeyName, Form value)` | native/global |  |
| `bool IntListHas(Form ObjKey, string KeyName, int value)` | native/global |  |
| `bool FloatListHas(Form ObjKey, string KeyName, float value)` | native/global |  |
| `bool StringListHas(Form ObjKey, string KeyName, string value)` | native/global |  |
| `bool FormListHas(Form ObjKey, string KeyName, Form value)` | native/global |  |
| `IntListSort(Form ObjKey, string KeyName)` | native/global |  |
| `FloatListSort(Form ObjKey, string KeyName)` | native/global |  |
| `StringListSort(Form ObjKey, string KeyName)` | native/global |  |
| `FormListSort(Form ObjKey, string KeyName)` | native/global |  |
| `IntListSlice(Form ObjKey, string KeyName, int[] slice, int startIndex = 0)` | native/global |  |
| `FloatListSlice(Form ObjKey, string KeyName, float[] slice, int startIndex = 0)` | native/global |  |
| `StringListSlice(Form ObjKey, string KeyName, string[] slice, int startIndex = 0)` | native/global |  |
| `FormListSlice(Form ObjKey, string KeyName, Form[] slice, int startIndex = 0)` | native/global |  |
| `int IntListResize(Form ObjKey, string KeyName, int toLength, int filler = 0)` | native/global |  |
| `int FloatListResize(Form ObjKey, string KeyName, int toLength, float filler = 0.0)` | native/global |  |
| `int StringListResize(Form ObjKey, string KeyName, int toLength, string filler = "")` | native/global |  |
| `int FormListResize(Form ObjKey, string KeyName, int toLength, Form filler = none)` | native/global |  |
| `bool IntListCopy(Form ObjKey, string KeyName, int[] copy)` | native/global |  |
| `bool FloatListCopy(Form ObjKey, string KeyName, float[] copy)` | native/global |  |
| `bool StringListCopy(Form ObjKey, string KeyName, string[] copy)` | native/global |  |
| `bool FormListCopy(Form ObjKey, string KeyName, Form[] copy)` | native/global |  |
| `int[] IntListToArray(Form ObjKey, string KeyName)` | native/global |  |
| `float[] FloatListToArray(Form ObjKey, string KeyName)` | native/global |  |
| `string[] StringListToArray(Form ObjKey, string KeyName)` | native/global |  |
| `Form[] FormListToArray(Form ObjKey, string KeyName)` | native/global |  |
| `int IntListRandom(Form ObjKey, string KeyName)` | native/global |  |
| `float FloatListRandom(Form ObjKey, string KeyName)` | native/global |  |
| `string StringListRandom(Form ObjKey, string KeyName)` | native/global |  |
| `Form FormListRandom(Form ObjKey, string KeyName)` | native/global |  |
| `Form[] FormListFilterByTypes(Form ObjKey, string KeyName, int[] FormTypeIDs, bool ReturnMatching = true)` | native/global |  |
| `Form[] FormListFilterByType(Form ObjKey, string KeyName, int FormTypeID, bool ReturnMatching = true)` | native/global |  |
| `int CountIntValuePrefix(string PrefixKey)` | native/global |  |
| `int CountFloatValuePrefix(string PrefixKey)` | native/global |  |
| `int CountStringValuePrefix(string PrefixKey)` | native/global |  |
| `int CountFormValuePrefix(string PrefixKey)` | native/global |  |
| `int CountIntListPrefix(string PrefixKey)` | native/global |  |
| `int CountFloatListPrefix(string PrefixKey)` | native/global |  |
| `int CountStringListPrefix(string PrefixKey)` | native/global |  |
| `int CountFormListPrefix(string PrefixKey)` | native/global |  |
| `int CountAllPrefix(string PrefixKey)` | native/global |  |
| `int CountObjIntValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjFloatValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjStringValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjFormValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjIntListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjFloatListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjStringListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountObjFormListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int CountAllObjPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearIntValuePrefix(string PrefixKey)` | native/global |  |
| `int ClearFloatValuePrefix(string PrefixKey)` | native/global |  |
| `int ClearStringValuePrefix(string PrefixKey)` | native/global |  |
| `int ClearFormValuePrefix(string PrefixKey)` | native/global |  |
| `int ClearIntListPrefix(string PrefixKey)` | native/global |  |
| `int ClearFloatListPrefix(string PrefixKey)` | native/global |  |
| `int ClearStringListPrefix(string PrefixKey)` | native/global |  |
| `int ClearFormListPrefix(string PrefixKey)` | native/global |  |
| `int ClearAllPrefix(string PrefixKey)` | native/global |  |
| `int ClearObjIntValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjFloatValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjStringValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjFormValuePrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjIntListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjFloatListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjStringListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearObjFormListPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `int ClearAllObjPrefix(Form ObjKey, string PrefixKey)` | native/global |  |
| `debug_DeleteValues(Form ObjKey)` | native/global |  |
| `debug_DeleteAllValues()` | native/global |  |
| `int debug_Cleanup()` | native/global |  |
| `Form[] debug_AllIntObjs()` | native/global |  |
| `Form[] debug_AllFloatObjs()` | native/global |  |
| `Form[] debug_AllStringObjs()` | native/global |  |
| `Form[] debug_AllFormObjs()` | native/global |  |
| `Form[] debug_AllIntListObjs()` | native/global |  |
| `Form[] debug_AllFloatListObjs()` | native/global |  |
| `Form[] debug_AllStringListObjs()` | native/global |  |
| `Form[] debug_AllFormListObjs()` | native/global |  |
| `string[] debug_AllObjIntKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjFloatKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjStringKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjFormKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjIntListKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjFloatListKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjStringListKeys(Form ObjKey)` | native/global |  |
| `string[] debug_AllObjFormListKeys(Form ObjKey)` | native/global |  |
| `int debug_GetIntObjectCount()` | native/global |  |
| `int debug_GetFloatObjectCount()` | native/global |  |
| `int debug_GetStringObjectCount()` | native/global |  |
| `int debug_GetFormObjectCount()` | native/global |  |
| `int debug_GetIntListObjectCount()` | native/global |  |
| `int debug_GetFloatListObjectCount()` | native/global |  |
| `int debug_GetStringListObjectCount()` | native/global |  |
| `int debug_GetFormListObjectCount()` | native/global |  |
| `Form debug_GetIntObject(int index)` | native/global |  |
| `Form debug_GetFloatObject(int index)` | native/global |  |
| `Form debug_GetStringObject(int index)` | native/global |  |
| `Form debug_GetFormObject(int index)` | native/global |  |
| `Form debug_GetIntListObject(int index)` | native/global |  |
| `Form debug_GetFloatListObject(int index)` | native/global |  |
| `Form debug_GetStringListObject(int index)` | native/global |  |
| `Form debug_GetFormListObject(int index)` | native/global |  |
| `int debug_GetIntKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetFloatKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetStringKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetFormKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetIntListKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetFloatListKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetStringListKeysCount(Form ObjKey)` | native/global |  |
| `int debug_GetFormListKeysCount(Form ObjKey)` | native/global |  |
| `string debug_GetIntKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetFloatKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetStringKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetFormKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetIntListKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetFloatListKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetStringListKey(Form ObjKey, int index)` | native/global |  |
| `string debug_GetFormListKey(Form ObjKey, int index)` | native/global |  |
| `int FileSetIntValue(string KeyName, int value)` | native/global |  |
| `float FileSetFloatValue(string KeyName, float value)` | native/global |  |
| `string FileSetStringValue(string KeyName, string value)` | native/global |  |
| `form FileSetFormValue(string KeyName, Form value)` | native/global |  |
| `int FileAdjustIntValue(string KeyName, int amount)` | native/global |  |
| `float FileAdjustFloatValue(string KeyName, float amount)` | native/global |  |
| `bool FileUnsetIntValue(string KeyName)` | native/global |  |
| `bool FileUnsetFloatValue(string KeyName)` | native/global |  |
| `bool FileUnsetStringValue(string KeyName)` | native/global |  |
| `bool FileUnsetFormValue(string KeyName)` | native/global |  |
| `bool FileHasIntValue(string KeyName)` | native/global |  |
| `bool FileHasFloatValue(string KeyName)` | native/global |  |
| `bool FileHasStringValue(string KeyName)` | native/global |  |
| `bool FileHasFormValue(string KeyName)` | native/global |  |
| `int FileGetIntValue(string KeyName, int missing = 0)` | native/global |  |
| `float FileGetFloatValue(string KeyName, float missing = 0.0)` | native/global |  |
| `string FileGetStringValue(string KeyName, string missing = "")` | native/global |  |
| `Form FileGetFormValue(string KeyName, Form missing = none)` | native/global |  |
| `int FileIntListAdd(string KeyName, int value, bool allowDuplicate = true)` | native/global |  |
| `int FileFloatListAdd(string KeyName, float value, bool allowDuplicate = true)` | native/global |  |
| `int FileStringListAdd(string KeyName, string value, bool allowDuplicate = true)` | native/global |  |
| `int FileFormListAdd(string KeyName, Form value, bool allowDuplicate = true)` | native/global |  |
| `int FileIntListAdjust(string KeyName, int index, int amount)` | native/global |  |
| `float FileFloatListAdjust(string KeyName, int index, float amount)` | native/global |  |
| `int FileIntListRemove(string KeyName, int value, bool allInstances = false)` | native/global |  |
| `int FileFloatListRemove(string KeyName, float value, bool allInstances = false)` | native/global |  |
| `int FileStringListRemove(string KeyName, string value, bool allInstances = false)` | native/global |  |
| `int FileFormListRemove(string KeyName, Form value, bool allInstances = false)` | native/global |  |
| `int FileIntListGet(string KeyName, int index)` | native/global |  |
| `float FileFloatListGet(string KeyName, int index)` | native/global |  |
| `string FileStringListGet(string KeyName, int index)` | native/global |  |
| `Form FileFormListGet(string KeyName, int index)` | native/global |  |
| `int FileIntListSet(string KeyName, int index, int value)` | native/global |  |
| `float FileFloatListSet(string KeyName, int index, float value)` | native/global |  |
| `string FileStringListSet(string KeyName, int index, string value)` | native/global |  |
| `Form FileFormListSet(string KeyName, int index, Form value)` | native/global |  |
| `int FileIntListClear(string KeyName)` | native/global |  |
| `int FileFloatListClear(string KeyName)` | native/global |  |
| `int FileStringListClear(string KeyName)` | native/global |  |
| `int FileFormListClear(string KeyName)` | native/global |  |
| `bool FileIntListRemoveAt(string KeyName, int index)` | native/global |  |
| `bool FileFloatListRemoveAt(string KeyName, int index)` | native/global |  |
| `bool FileStringListRemoveAt(string KeyName, int index)` | native/global |  |
| `bool FileFormListRemoveAt(string KeyName, int index)` | native/global |  |
| `bool FileIntListInsert(string KeyName, int index, int value)` | native/global |  |
| `bool FileFloatListInsert(string KeyName, int index, float value)` | native/global |  |
| `bool FileStringListInsert(string KeyName, int index, string value)` | native/global |  |
| `bool FileFormListInsert(string KeyName, int index, Form value)` | native/global |  |
| `int FileIntListCount(string KeyName)` | native/global |  |
| `int FileFloatListCount(string KeyName)` | native/global |  |
| `int FileStringListCount(string KeyName)` | native/global |  |
| `int FileFormListCount(string KeyName)` | native/global |  |
| `int FileIntListFind(string KeyName, int value)` | native/global |  |
| `int FileFloatListFind(string KeyName, float value)` | native/global |  |
| `int FileStringListFind(string KeyName, string value)` | native/global |  |
| `int FileFormListFind(string KeyName, Form value)` | native/global |  |
| `bool FileIntListHas(string KeyName, int value)` | native/global |  |
| `bool FileFloatListHas(string KeyName, float value)` | native/global |  |
| `bool FileStringListHas(string KeyName, string value)` | native/global |  |
| `bool FileFormListHas(string KeyName, Form value)` | native/global |  |
| `FileIntListSlice(string KeyName, int[] slice, int startIndex = 0)` | native/global |  |
| `FileFloatListSlice(string KeyName, float[] slice, int startIndex = 0)` | native/global |  |
| `FileStringListSlice(string KeyName, string[] slice, int startIndex = 0)` | native/global |  |
| `FileFormListSlice(string KeyName, Form[] slice, int startIndex = 0)` | native/global |  |
| `int FileIntListResize(string KeyName, int toLength, int filler = 0)` | native/global |  |
| `int FileFloatListResize(string KeyName, int toLength, float filler = 0.0)` | native/global |  |
| `int FileStringListResize(string KeyName, int toLength, string filler = "")` | native/global |  |
| `int FileFormListResize(string KeyName, int toLength, Form filler = none)` | native/global |  |
| `bool FileIntListCopy(string KeyName, int[] copy)` | native/global |  |
| `bool FileFloatListCopy(string KeyName, float[] copy)` | native/global |  |
| `bool FileStringListCopy(string KeyName, string[] copy)` | native/global |  |
| `bool FileFormListCopy(string KeyName, Form[] copy)` | native/global |  |
| `debug_SaveFile()` | native/global |  |
| `int debug_FileGetIntKeysCount()` | native/global |  |
| `int debug_FileGetFloatKeysCount()` | native/global |  |
| `int debug_FileGetStringKeysCount()` | native/global |  |
| `int debug_FileGetIntListKeysCount()` | native/global |  |
| `int debug_FileGetFloatListKeysCount()` | native/global |  |
| `int debug_FileGetStringListKeysCount()` | native/global |  |
| `string debug_FileGetIntKey(int index)` | native/global |  |
| `string debug_FileGetFloatKey(int index)` | native/global |  |
| `string debug_FileGetStringKey(int index)` | native/global |  |
| `string debug_FileGetIntListKey(int index)` | native/global |  |
| `string debug_FileGetFloatListKey(int index)` | native/global |  |
| `string debug_FileGetStringListKey(int index)` | native/global |  |
| `debug_FileDeleteAllValues()` | native/global |  |
| `debug_SetDebugMode(bool enabled)` | native/global |  |
| `bool ImportFile(string fileName, string restrictKey = "", int restrictType = -1, Form restrictForm = none, bool restrictGlobal = false, bool keyContains = false)` | native/global |  |
| `bool ExportFile(string fileName, string restrictKey = "", int restrictType = -1, Form restrictForm = none, bool restrictGlobal = false, bool keyContains = false, bool append = true)` | native/global |  |

## StringUtil (11 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetLength(string s)` | native/global |  |
| `string GetNthChar(string s, int index)` | native/global |  |
| `bool IsLetter(string c)` | native/global |  |
| `bool IsDigit(string c)` | native/global |  |
| `bool IsPunctuation(string c)` | native/global |  |
| `bool IsPrintable(string c)` | native/global |  |
| `int Find(string s, string toFind, int startIndex = 0)` | native/global |  |
| `string Substring(string s, int startIndex, int len = 0)` | native/global |  |
| `int AsOrd(string c)` | native/global |  |
| `string AsChar(int c)` | native/global |  |
| `string[] Split(string s, string delim)` | native/global |  |

## TextureSet (3 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetNumTexturePaths()` | native |  |
| `string GetNthTexturePath(int n)` | native |  |
| `SetNthTexturePath(int n, string texturePath)` | native |  |

## Topic (1 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Add()` | native |  |

## UI (26 functions)

| Signature | Flags | Doc |
|---|---|---|
| `bool IsMenuOpen(string menuName)` | native/global |  |
| `SetBool(string menuName, string target, bool value)` | native/global |  |
| `SetInt(string menuName, string target, int value)` | native/global |  |
| `SetFloat(string menuName, string target, float value)` | native/global |  |
| `SetString(string menuName, string target, string value)` | native/global |  |
| `SetNumber(string menuName, string target, float value)` | native/global |  |
| `bool GetBool(string menuName, string target)` | native/global |  |
| `int GetInt(string menuName, string target)` | native/global |  |
| `float GetFloat(string menuName, string target)` | native/global |  |
| `string GetString(string menuName, string target)` | native/global |  |
| `float GetNumber(string menuName, string target)` | native/global |  |
| `Invoke(string menuName, string target)` | native/global |  |
| `InvokeBool(string menuName, string target, bool arg)` | native/global |  |
| `InvokeInt(string menuName, string target, int arg)` | native/global |  |
| `InvokeFloat(string menuName, string target, float arg)` | native/global |  |
| `InvokeString(string menuName, string target, string arg)` | native/global |  |
| `InvokeNumber(string menuName, string target, float arg)` | native/global |  |
| `InvokeBoolA(string menuName, string target, bool[] args)` | native/global |  |
| `InvokeIntA(string menuName, string target, int[] args)` | native/global |  |
| `InvokeFloatA(string menuName, string target, float[] args)` | native/global |  |
| `InvokeStringA(string menuName, string target, string[] args)` | native/global |  |
| `InvokeNumberA(string menuName, string target, float[] args)` | native/global |  |
| `InvokeForm(string menuName, string target, Form arg)` | native/global |  |
| `bool IsTextInputEnabled()` | native/global |  |
| `OpenCustomMenu(string swfPath, int flags = 0)` | native/global |  |
| `CloseCustomMenu()` | native/global |  |

## UIExtensions (31 functions)

| Signature | Flags | Doc |
|---|---|---|
| `UIMenuBase GetMenu(string menuName, bool reset = true)` | native/global |  |
| `InitMenu(string menuName)` | native/global |  |
| `int OpenMenu(string menuName, Form akForm = None, Form akReceiver = None)` | native/global |  |
| `float GetMenuResultFloat(string menuName)` | native/global |  |
| `int GetMenuResultInt(string menuName)` | native/global |  |
| `string GetMenuResultString(string menuName)` | native/global |  |
| `Form GetMenuResultForm(string menuName)` | native/global |  |
| `int GetMenuPropertyInt(string menuName, string propertyName)` | native/global |  |
| `bool GetMenuPropertyBool(string menuName, string propertyName)` | native/global |  |
| `string GetMenuPropertyString(string menuName, string propertyName)` | native/global |  |
| `float GetMenuPropertyFloat(string menuName, string propertyName)` | native/global |  |
| `Form GetMenuPropertyForm(string menuName, string propertyName)` | native/global |  |
| `Alias GetMenuPropertyAlias(string menuName, string propertyName)` | native/global |  |
| `SetMenuPropertyInt(string menuName, string propertyName, int value)` | native/global |  |
| `SetMenuPropertyBool(string menuName, string propertyName, bool value)` | native/global |  |
| `SetMenuPropertyString(string menuName, string propertyName, string value)` | native/global |  |
| `SetMenuPropertyFloat(string menuName, string propertyName, float value)` | native/global |  |
| `SetMenuPropertyForm(string menuName, string propertyName, Form value)` | native/global |  |
| `SetMenuPropertyAlias(string menuName, string propertyName, Alias value)` | native/global |  |
| `SetMenuPropertyIndexInt(string menuName, string propertyName, int index, int value)` | native/global |  |
| `SetMenuPropertyIndexBool(string menuName, string propertyName, int index, bool value)` | native/global |  |
| `SetMenuPropertyIndexString(string menuName, string propertyName, int index, string value)` | native/global |  |
| `SetMenuPropertyIndexFloat(string menuName, string propertyName, int index, float value)` | native/global |  |
| `SetMenuPropertyIndexForm(string menuName, string propertyName, int index, Form value)` | native/global |  |
| `SetMenuPropertyIndexAlias(string menuName, string propertyName, int index, Alias value)` | native/global |  |
| `SetMenuPropertyIntA(string menuName, string propertyName, int[] value)` | native/global |  |
| `SetMenuPropertyBoolA(string menuName, string propertyName, bool[] value)` | native/global |  |
| `SetMenuPropertyStringA(string menuName, string propertyName, string[] value)` | native/global |  |
| `SetMenuPropertyFloatA(string menuName, string propertyName, float[] value)` | native/global |  |
| `SetMenuPropertyFormA(string menuName, string propertyName, Form[] value)` | native/global |  |
| `SetMenuPropertyAliasA(string menuName, string propertyName, Alias[] value)` | native/global |  |

## UIListMenu (15 functions)

| Signature | Flags | Doc |
|---|---|---|
| `int GetResultInt()` | native |  |
| `float GetResultFloat()` | native |  |
| `string GetResultString()` | native |  |
| `SetPropertyInt(string propertyName, int value)` | native |  |
| `SetPropertyBool(string propertyName, bool value)` | native |  |
| `SetPropertyStringA(string propertyName, string[] value)` | native |  |
| `int AddEntryItem(string entryName, int entryParent = -1, int entryCallback = -1, bool entryHasChildren = false)` | native |  |
| `SetPropertyIndexInt(string propertyName, int index, int value)` | native |  |
| `SetPropertyIndexBool(string propertyName, int index, bool value)` | native |  |
| `SetPropertyIndexString(string propertyName, int index, string value)` | native |  |
| `int GetPropertyInt(string propertyName)` | native |  |
| `OnInit()` | native |  |
| `ResetMenu()` | native |  |
| `int OpenMenu(Form aForm = None, Form aReceiver = None)` | native |  |
| `string GetMenuName()` | native |  |

## UIMenuBase (36 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Lock()` | native |  |
| `bool WaitLock()` | native |  |
| `Unlock()` | native |  |
| `bool BlockUntilClosed()` | native |  |
| `bool WaitForReset()` | native |  |
| `int OpenMenu(Form akForm = None, Form akReceiver = None)` | native |  |
| `string GetMenuName()` | native |  |
| `ResetMenu()` | native |  |
| `float GetResultFloat()` | native |  |
| `int GetResultInt()` | native |  |
| `string GetResultString()` | native |  |
| `Form GetResultForm()` | native |  |
| `int GetPropertyInt(string propertyName)` | native |  |
| `bool GetPropertyBool(string propertyName)` | native |  |
| `string GetPropertyString(string propertyName)` | native |  |
| `float GetPropertyFloat(string propertyName)` | native |  |
| `Form GetPropertyForm(string propertyName)` | native |  |
| `Alias GetPropertyAlias(string propertyName)` | native |  |
| `SetPropertyInt(string propertyName, int value)` | native |  |
| `SetPropertyBool(string propertyName, bool value)` | native |  |
| `SetPropertyString(string propertyName, string value)` | native |  |
| `SetPropertyFloat(string propertyName, float value)` | native |  |
| `SetPropertyForm(string propertyName, Form value)` | native |  |
| `SetPropertyAlias(string propertyName, Alias value)` | native |  |
| `SetPropertyIndexInt(string propertyName, int index, int value)` | native |  |
| `SetPropertyIndexBool(string propertyName, int index, bool value)` | native |  |
| `SetPropertyIndexString(string propertyName, int index, string value)` | native |  |
| `SetPropertyIndexFloat(string propertyName, int index, float value)` | native |  |
| `SetPropertyIndexForm(string propertyName, int index, Form value)` | native |  |
| `SetPropertyIndexAlias(string propertyName, int index, Alias value)` | native |  |
| `SetPropertyIntA(string propertyName, int[] value)` | native |  |
| `SetPropertyBoolA(string propertyName, bool[] value)` | native |  |
| `SetPropertyStringA(string propertyName, string[] value)` | native |  |
| `SetPropertyFloatA(string propertyName, float[] value)` | native |  |
| `SetPropertyFormA(string propertyName, Form[] value)` | native |  |
| `SetPropertyAliasA(string propertyName, Alias[] value)` | native |  |

## Utility (40 functions)

| Signature | Flags | Doc |
|---|---|---|
| `string GameTimeToString(float afGameTime)` | native/global |  |
| `float GetCurrentGameTime()` | native/global |  |
| `float GetCurrentRealTime()` | native/global |  |
| `bool IsInMenuMode()` | native/global |  |
| `int RandomInt(int aiMin = 0, int aiMax = 100)` | native/global |  |
| `float RandomFloat(float afMin = 0.0, float afMax = 1.0)` | native/global |  |
| `SetINIFloat(string ini, float value)` | native/global |  |
| `SetINIInt(string ini, int value)` | native/global |  |
| `SetINIBool(string ini, bool value)` | native/global |  |
| `SetINIString(string ini, string value)` | native/global |  |
| `Wait(float afSeconds)` | native/global |  |
| `WaitGameTime(float afHours)` | native/global |  |
| `WaitMenuMode(float afSeconds)` | native/global |  |
| `string CaptureFrameRate(int numFrames)` | native/global |  |
| `StartFrameRateCapture()` | native/global |  |
| `EndFrameRateCapture()` | native/global |  |
| `float GetAverageFrameRate()` | native/global |  |
| `float GetMinFrameRate()` | native/global |  |
| `float GetMaxFrameRate()` | native/global |  |
| `int GetCurrentMemory()` | native/global |  |
| `int GetBudgetCount()` | native/global |  |
| `int GetCurrentBudget(int aiBudgetNumber)` | native/global |  |
| `bool OverBudget(int aiBudgetNumber)` | native/global |  |
| `string GetBudgetName(int aiBudgetNumber)` | native/global |  |
| `float GetINIFloat(string ini)` | native/global |  |
| `int GetINIInt(string ini)` | native/global |  |
| `bool GetINIBool(string ini)` | native/global |  |
| `string GetINIString(string ini)` | native/global |  |
| `float[] CreateFloatArray(int size, float fill = 0.0)` | native/global |  |
| `int[] CreateIntArray(int size, int fill = 0)` | native/global |  |
| `bool[] CreateBoolArray(int size, bool fill = false)` | native/global |  |
| `string[] CreateStringArray(int size, string fill = "")` | native/global |  |
| `Form[] CreateFormArray(int size, Form fill = None)` | native/global |  |
| `Alias[] CreateAliasArray(int size, Alias fill = None)` | native/global |  |
| `float[] ResizeFloatArray(float[] source, int size, float fill = 0.0)` | native/global |  |
| `int[] ResizeIntArray(int[] source, int size, int fill = 0)` | native/global |  |
| `bool[] ResizeBoolArray(bool[] source, int size, bool fill = false)` | native/global |  |
| `string[] ResizeStringArray(string[] source, int size, string fill = "")` | native/global |  |
| `Form[] ResizeFormArray(Form[] source, int size, Form fill = None)` | native/global |  |
| `Alias[] ResizeAliasArray(Alias[] source, int size, Alias fill = None)` | native/global |  |

## VRIK (105 functions)

| Signature | Flags | Doc |
|---|---|---|
| `VrikSetSetting(String name, Float value)` | native/global |  |
| `Float VrikGetSetting(String name)` | native/global |  |
| `VrikSaveSettings()` | native/global |  |
| `VrikRestoreSettings()` | native/global |  |
| `Float VrikGetSettingDefault(String name)` | native/global |  |
| `Float VrikGetSettingMin(String name)` | native/global |  |
| `Float VrikGetSettingMax(String name)` | native/global |  |
| `Float VrikGetSettingInterval(String name)` | native/global |  |
| `VrikSetSlot(String name, Float value)` | native/global |  |
| `Float VrikGetSlot(String name)` | native/global |  |
| `VrikRevertSlotTransform(Int SlotNumber)` | native/global |  |
| `VrikSaveSlots()` | native/global |  |
| `Float VrikGetSlotDefault(String name)` | native/global |  |
| `Float VrikGetSlotMin(String name)` | native/global |  |
| `Float VrikGetSlotMax(String name)` | native/global |  |
| `Float VrikGetSlotInterval(String name)` | native/global |  |
| `VrikSetGesture(String name, Float value)` | native/global |  |
| `VrikSetGestureString(String name, String value)` | native/global |  |
| `Float VrikGetGesture(String name)` | native/global |  |
| `String VrikGetGestureString(String name)` | native/global |  |
| `VrikSaveGestures()` | native/global |  |
| `Float VrikGetGestureDefault(String name)` | native/global |  |
| `Float VrikGetGestureMin(String name)` | native/global |  |
| `Float VrikGetGestureMax(String name)` | native/global |  |
| `Float VrikGetGestureInterval(String name)` | native/global |  |
| `VrikGestureListSetForm(String name, Form form)` | native/global |  |
| `VrikGestureListAppendForm(String name, Form form)` | native/global |  |
| `VrikGestureListAppendNumber(String name, Int value)` | native/global |  |
| `VrikGestureListRemoveElement(String name, Int removeIndex)` | native/global |  |
| `Int VrikGestureListGetCount(String name)` | native/global |  |
| `Form VrikGestureListGetForm(String name, Int formIndex)` | native/global |  |
| `Int VrikGestureListGetNumber(String name, Int numberIndex)` | native/global |  |
| `Bool VrikGetSlotDisplayed(Int SlotNumber)` | native/global |  |
| `VrikSetSlotWeaponType(Int SlotNumber, Form weapon)` | native/global |  |
| `VrikSetSlotEquipped(Int SlotNumber, Int Hand)` | native/global |  |
| `VrikSetSlotForArt(Int slotNumber, Art ArtObject)` | native/global |  |
| `VrikAddGestureAction(String modEventName, String mcmEntryName)` | native/global |  |
| `VrikBeginGestureProfile()` | native/global |  |
| `VrikSetProfileAction(Int gestureNumber, String modEventName)` | native/global |  |
| `VrikEndGestureProfile()` | native/global |  |
| `Int VrikGetModActionCount()` | native/global |  |
| `String VrikGetModActionMenuName(Int index)` | native/global |  |
| `String[] AppendPlayerItems(String[] input, Form selectedForm, Bool addArmor, Bool addWeapons, Bool addSpells, Bool addPowers, Bool addShouts, Bool addConsumables)` | native/global |  |
| `Form GetPlayerItemForm(String name, Form selectedForm, Bool addArmor, Bool addWeapons, Bool addSpells, Bool addPowers, Bool addShouts, Bool addConsumables)` | native/global |  |
| `Int GetPlayerItemIndex(String[] input, String itemName, Int startIndex)` | native/global |  |
| `Float VrikGetFingerPos(Int fingerIndex)` | native/global |  |
| `VrikSetLeftFingerRange(Float min0, Float max0, Float min1, Float max1, Float min2, Float max2, Float min3, Float max3, Float min4, Float max4)` | native/global |  |
| `VrikSetRightFingerRange(Float min0, Float max0, Float min1, Float max1, Float min2, Float max2, Float min3, Float max3, Float min4, Float max4)` | native/global |  |
| `VrikRestoreFingers(Bool isLeft)` | native/global |  |
| `Int VrikGetBuildNumber()` | native/global |  |
| `Bool VrikIsWeaponDrawn()` | native/global |  |
| `VrikPlayerDrawSheathe(Bool weaponDrawn)` | native/global |  |
| `Int VrikGetSpellType(Spell spell)` | native/global |  |
| `Int VrikGetSpellCastType(Spell spell)` | native/global |  |
| `Bool VrikGetSpellAutoCalc(Spell spell)` | native/global |  |
| `Int VrikGetShoutCount(Actor actor)` | native/global |  |
| `Shout VrikGetNthShout(Actor actor, Int index)` | native/global |  |
| `Int VrikGetControllerType()` | native/global |  |
| `Float VrikGetAxisX(Bool onLeft)` | native/global |  |
| `Float VrikGetAxisY(Bool onLeft)` | native/global |  |
| `Bool VrikIsGripTouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsTriggerTouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsThumbstickTouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsButtonATouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsButtonBTouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsTouchpadTouched(Bool onLeft)` | native/global |  |
| `Bool VrikIsAnyButtonTouched(Bool onLeft)` | native/global |  |
| `Int VrikGripTouchCount(Bool onLeft)` | native/global |  |
| `Int VrikTriggerTouchCount(Bool onLeft)` | native/global |  |
| `Int VrikThumbstickTouchCount(Bool onLeft)` | native/global |  |
| `Int VrikButtonATouchCount(Bool onLeft)` | native/global |  |
| `Int VrikButtonBTouchCount(Bool onLeft)` | native/global |  |
| `Int VrikTouchpadTouchCount(Bool onLeft)` | native/global |  |
| `float VrikGripTouchDuration(Bool onLeft)` | native/global |  |
| `float VrikTriggerTouchDuration(Bool onLeft)` | native/global |  |
| `float VrikThumbstickTouchDuration(Bool onLeft)` | native/global |  |
| `float VrikButtonATouchDuration(Bool onLeft)` | native/global |  |
| `float VrikButtonBTouchDuration(Bool onLeft)` | native/global |  |
| `float VrikTouchpadTouchDuration(Bool onLeft)` | native/global |  |
| `Bool VrikIsGripPressed(Bool onLeft)` | native/global |  |
| `Bool VrikIsTriggerPressed(Bool onLeft)` | native/global |  |
| `Bool VrikIsThumbstickPressed(Bool onLeft)` | native/global |  |
| `Bool VrikIsButtonAPressed(Bool onLeft)` | native/global |  |
| `Bool VrikIsButtonBPressed(Bool onLeft)` | native/global |  |
| `Bool VrikIsTouchpadPressed(Bool onLeft)` | native/global |  |
| `Int VrikGripPressCount(Bool onLeft)` | native/global |  |
| `Int VrikTriggerPressCount(Bool onLeft)` | native/global |  |
| `Int VrikThumbstickPressCount(Bool onLeft)` | native/global |  |
| `Int VrikButtonAPressCount(Bool onLeft)` | native/global |  |
| `Int VrikButtonBPressCount(Bool onLeft)` | native/global |  |
| `Int VrikTouchpadPressCount(Bool onLeft)` | native/global |  |
| `float VrikGripPressDuration(Bool onLeft)` | native/global |  |
| `float VrikTriggerPressDuration(Bool onLeft)` | native/global |  |
| `float VrikThumbstickPressDuration(Bool onLeft)` | native/global |  |
| `float VrikButtonAPressDuration(Bool onLeft)` | native/global |  |
| `float VrikButtonBPressDuration(Bool onLeft)` | native/global |  |
| `float VrikTouchpadPressDuration(Bool onLeft)` | native/global |  |
| `Float VrikGetHandX(Bool onLeft)` | native/global |  |
| `Float VrikGetHandY(Bool onLeft)` | native/global |  |
| `Float VrikGetHandZ(Bool onLeft)` | native/global |  |
| `Float VrikGetHmdX()` | native/global |  |
| `Float VrikGetHmdY()` | native/global |  |
| `Float VrikGetHmdZ()` | native/global |  |
| `VrikHapticPulse(Bool onLeftHand, Int frames, Int microsec)` | native/global |  |
| `VrikLog(String text)` | native/global |  |

## VisualEffect (2 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Play(ObjectReference akObject, float afTime = -1.0, ObjectReference akFacingObject = None)` | native |  |
| `Stop(ObjectReference akObject)` | native |  |

## VoiceType (0 functions)

_No Function declarations found._

## WIFunctionsScript (15 functions)

| Signature | Flags | Doc |
|---|---|---|
| `RemoveMournerActorFromFactions(Actor Mourner)` | native |  |
| `PutMournerAliasInFaction(ReferenceAlias VictimAlias, ReferenceAlias MournerAlias)` | native |  |
| `PutMournerActorInFaction(Actor Victim, Actor Mourner)` | native |  |
| `string GetRelationshipString(Actor Actor1, Actor Actor2)` | native |  |
| `StartGameTag(ObjectReference FirstPlayer, ObjectReference SecondPlayer, int SecondsToPlay, form CallingFormSelf)` | native |  |
| `updateWIDragonTimer()` | native |  |
| `startWIDragonKillQuest(Actor Dragon)` | native |  |
| `PlayerIsCurrentlyAbsorbingPower(Actor Dragon)` | native |  |
| `PlayerIsDoneAbsorbingPower(Actor Dragon)` | native |  |
| `DisallowComplexInteractions(Location LocationToToggle)` | native |  |
| `DisallowDragons(Location LocationToToggle)` | native |  |
| `AllowComplexInteractions(Location LocationToToggle)` | native |  |
| `AllowDragons(Location LocationToToggle)` | native |  |
| `ShowPlayerRoom(Actor Innkeeper, ObjectReference Bed)` | native |  |
| `bool RegisterDragonAttack(Location LocationOfDragonAttack, Actor Dragon)` | native |  |

## Weapon (51 functions)

| Signature | Flags | Doc |
|---|---|---|
| `Fire(ObjectReference akSource, Ammo akAmmo = None)` | native |  |
| `int GetBaseDamage()` | native |  |
| `SetBaseDamage(int damage)` | native |  |
| `int GetCritDamage()` | native |  |
| `SetCritDamage(int damage)` | native |  |
| `float GetReach()` | native |  |
| `SetReach(float reach)` | native |  |
| `float GetMinRange()` | native |  |
| `SetMinRange(float minRange)` | native |  |
| `float GetMaxRange()` | native |  |
| `SetMaxRange(float maxRange)` | native |  |
| `float GetSpeed()` | native |  |
| `SetSpeed(float speed)` | native |  |
| `float GetStagger()` | native |  |
| `SetStagger(float stagger)` | native |  |
| `int GetWeaponType()` | native |  |
| `SetWeaponType(int type)` | native |  |
| `string GetModelPath()` | native |  |
| `SetModelPath(string path)` | native |  |
| `string GetIconPath()` | native |  |
| `SetIconPath(string path)` | native |  |
| `string GetMessageIconPath()` | native |  |
| `SetMessageIconPath(string path)` | native |  |
| `Enchantment GetEnchantment()` | native |  |
| `SetEnchantment(Enchantment e)` | native |  |
| `int GetEnchantmentValue()` | native |  |
| `SetEnchantmentValue(int value)` | native |  |
| `Static GetEquippedModel()` | native |  |
| `SetEquippedModel(Static model)` | native |  |
| `EquipSlot GetEquipType()` | native |  |
| `SetEquipType(EquipSlot type)` | native |  |
| `string GetSkill()` | native |  |
| `SetSkill(string skill)` | native |  |
| `string GetResist()` | native |  |
| `SetResist(string resist)` | native |  |
| `Spell GetCritEffect()` | native |  |
| `SetCritEffect(Spell ce)` | native |  |
| `bool GetCritEffectOnDeath()` | native |  |
| `SetCritEffectOnDeath(bool ceod)` | native |  |
| `float GetCritMultiplier()` | native |  |
| `SetCritMultiplier(float crit)` | native |  |
| `Weapon GetTemplate()` | native |  |
| `bool IsBattleaxe()` | native |  |
| `bool IsBow()` | native |  |
| `bool IsDagger()` | native |  |
| `bool IsGreatsword()` | native |  |
| `bool IsMace()` | native |  |
| `bool IsStaff()` | native |  |
| `bool IsSword()` | native |  |
| `bool IsWarhammer()` | native |  |
| `bool IsWarAxe()` | native |  |

## Weather (14 functions)

| Signature | Flags | Doc |
|---|---|---|
| `ReleaseOverride()` | native/global |  |
| `ForceActive(bool abOverride=false)` | native |  |
| `SetActive(bool abOverride=false, bool abAccelerate=false)` | native |  |
| `Weather FindWeather(int auiType)` | native/global |  |
| `int GetClassification()` | native |  |
| `Weather GetCurrentWeather()` | native/global |  |
| `Weather GetOutgoingWeather()` | native/global |  |
| `float GetCurrentWeatherTransition()` | native/global |  |
| `int GetSkyMode()` | native/global |  |
| `float GetSunGlare()` | native |  |
| `float GetSunDamage()` | native |  |
| `float GetWindDirection()` | native |  |
| `float GetWindDirectionRange()` | native |  |
| `float GetFogDistance(bool day, int type)` | native |  |

## WordOfPower (0 functions)

_No Function declarations found._

## WorldSpace (0 functions)

_No Function declarations found._

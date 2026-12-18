# Skyrim Console Commands — full reference list

> Converted from the [UESP wiki — Skyrim:Console](https://en.uesp.net/wiki/Skyrim:Console) page (fetched 2026-12-06). UESP text is CC BY-SA licensed.
> **1050 commands** from the alphabetical *All Known Commands* master table, plus **28** from other command tables on the same page and **6** reference form-IDs in the appendix. Duplicate tokens merge on first occurrence.
> The UESP warning applies unchanged: careless console use can permanently break a save, and many entries are flagged upstream as buggy or unverified.

## Usage basics

- Syntax: `<angle brackets>` are placeholders — type your own value without the brackets.
- Targeting: most commands act on the **currently selected reference**. Select one with `prid <refId>` or by clicking it with the console open. Prefix with `player.` (e.g. `player.setscale`) to target the player instead.
- Batch files: `bat <file.txt>` runs a plain text file, one command per line.

## Commands used by the sample YAMLs (sibling `sample yaml attempts/` folder)

| Sample | Console commands | Master-list entry |
|---|---|---|
| `unlock_target.yaml` | `prid` (targeting helper — see Usage basics; not a master-table row) + `UnLock` |  |
| `set_npc_scale.yaml` | `prid` (targeting helper — see Usage basics; not a master-table row) + `SetScale` | Set the scale of an object |
| `openlock.yaml` | - | no `steps` block at all — incomplete draft, nothing to execute |

## Why the sample attempts could not work

1. **No console-step schema exists.** `unlock_target.yaml` and `set_npc_scale.yaml` declare `steps:` items with `type: console_command`; `openlock.yaml` instead invents `category:` / `parameters:` / `hasParameters:` and omits the required trio. Every real SkyrimNet action (all shipped plugin YAMLs, and `docs/modding/WORKFLOW_ACTIONS.md`) uses `questEditorId` + `scriptName` + `executionFunctionName` with `parameterMapping` and `eligibilityRules`. A grep for `console_command` across all local sources returns zero files — there is no action type these files can load as.
2. **IDs cannot be invented by the picking LLM.** An action parameter can only hold a value the model already sees in its prompt context. That is the wall these samples hit — and SeverActions shows the fix:

### The SitOrLayDown pattern — the proven alternative

1. **Context injection.** SeverActions ships `prompts/submodules/character_bio/0180_severactions_nearbyref.prompt` and `0181_severactions_nearbyref_action.prompt`, which render a **Nearby Objects** section with real RefIDs into every NPC context, so the model never has to guess an ID.
2. **Explicit parameter contract.** `actions/sitorlaydown.yaml` takes `furniture` as a `dynamic` parameter described as: the RefID of an entry under Nearby Objects, *copied exactly; never a name, a distance or a guess*.
3. **Validation in code.** `SeverActions_Furniture.UseFurniture_Execute` resolves that string with the native `FindFurnitureByFormID(formIdStr, nearActor)` near the actor, and `SeverActions_FurnitureLib.UseNearest` falls back to the nearest free furniture of the same kind; on failure the NPC narrates it instead of glitching.

The console is not actually needed for these two ideas. Papyrus equivalents, verified in the shipped headers (`sources/SkyrimNet-GamePlugin-1.3.1-rc1/headers/ObjectReference.psc`): `SetScale(float afScale)`, `GetScale()`, `Lock(bool abLock = true, bool abAsOwner = false)` — unlocking is `Lock(false)` — and `SetLockLevel(int aiLockLevel)`; `Activate(...)` and `IsLocked()` also exist. A SeverActions-style YAML action plus a small quest script covers both samples with no bridging at all. Driving raw console strings from Papyrus would need an external SKSE bridge (the ConsoleUtil family of DLLs), which no local source includes — treat that as an unverified lead. For manual testing, the SkyrimNet MCP server (port 8889) exposes run-console-command per `docs/FEATURES.md`, and the in-game console always works.

## The list

> Note: PRID — the targeting helper (see Usage basics) is documented on UESP only in prose, not as a table row.
> Note: BAT — batch files (see Usage basics) has its own UESP section outside the command tables.

### All Known Commands (alphabetical master table)

| Command | Short | Notes |
|---|---|---|
| `Abs` |  |  |
| `Actor` | Actor | Toggle Actor Info |
| `AddAchievement` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `AddDecal` |  |  |
| `AddFaceAnimNote` | AFAN |  |
| `AddFlames` |  |  |
| `AddFormToFormList` |  |  |
| `AddFormToLeveledList` |  |  |
| `AddItem` |  | Specify the form ID of an item to create in the target reference's inventory, and the quantity to add. You can also specify an optional flag value, though its purpose is unknown. |
| `AddMusic` |  |  |
| `AddNote` | AN |  |
| `AddOcclusionPlane` | AOP | Add Occlusion plane (x size, y size). |
| `AddPerk` |  | Specify the form ID of a perk to add to the target reference, if it is an actor. |
| `AddShout` |  |  |
| `AddSpell` |  | Specify the form ID of a spell to add to the target reference, if it is an actor. |
| `AddToContainer` |  |  |
| `AddToFaction` | Addfac |  |
| `AddToMap` |  |  |
| `AddTopic` |  |  |
| `AddWatchAddress` | awa | Adds an address range to watch out for. |
| `AdvancePCLevel` | AdvLevel |  |
| `AdvancePCSkill` | AdvSkill | Give the player the given amount of skill usage [advskill onehanded 100] |
| `ApplyHavokImpulse` |  |  |
| `ApplyImageSpaceModifier` | imod | Adds an imagespace modifier to the active list |
| `ApplyImageSpaceModifierCrossFade` | imodcf | Adds a crossfade imagespace modifier to the active list |
| `AttachAshPile` |  |  |
| `AttachPapyrusScript` | APS | Attaches a Papyrus script to the target reference. Specify the name of the script to attach, and a second optional string (a function to call on the script?). |
| `AutoDisplayObjectives` |  |  |
| `Autosave` |  |  |
| `BeginTrace` | bt | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to create a trace file when run on an Xbox 360 build; the built-in description describes the command as "Xenon only," so it may be a leftover from Oblivion, which was in development when the Xbox 360 was still referred to by that codename. |
| `BetaComment` | BC | Add comment to [General] 'sBetaCommentFile' file. NOTE: select object first. [bc "This rock is too high."]. This function has no implementation and is unused. |
| `CalcLowPathToPoint` | LP2P | ignore locks, allow disabled doors, ignore min use |
| `CalcPathToPoint` | P2P | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `CameraShake` |  |  |
| `CanHaveFlames` |  |  |
| `CanPayCrimeGold` |  |  |
| `Cast` |  |  |
| `CastImmediateOnSelf` | cios |  |
| `CellInfo` |  | Toggle Cell Info |
| `CenterOnCell` | COC | Instantly move the player to the specified cell (by editor ID). |
| `CenterOnExterior` | COE |  |
| `CenterOnWorld` | COW | Instantly move the player to the specified cell in a worldspace. [COW worldname -10 5] |
| `CheckMemory` | chkmem | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `CheckPlayerDoors` | CheckPD |  |
| `ClearAchievement` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ClearActorsFactionsPlayerEnemyFlag` |  |  |
| `ClearAdaptedLight` | cal | Clears the HDR adapted light texture |
| `ClearArrestState` |  |  |
| `ClearConsole` |  | Clears the console log |
| `ClearDestruction` |  |  |
| `ClearFactionPlayerEnemyFlag` |  |  |
| `ClearLocationMarkers` | clm |  |
| `ClearNoActivationSound` |  | Clear the activation failure sound |
| `ClearOwnership` |  |  |
| `ClearQuestAliases` |  | Clears quest aliases. [ClearQuestAliases QuestID] |
| `ClearScreenBlood` | csb | Clear screen blood |
| `CloseFile` |  |  |
| `CollisionMesh` | colmesh | Toggle Mesh Collision Info |
| `CompleteAllObjectives` |  | Complete all of a quest's objectives |
| `CompleteAllQuestStages` | caqs | Sets all quest stages |
| `CompleteQuest` |  |  |
| `CopySaves` |  | Copy save games from the host machine or a memory stick (ms). |
| `Cos` |  |  |
| `CreateDetectionEvent` |  |  |
| `CreateEvent` |  |  |
| `CreateGameData` |  | Creates game data. |
| `CreateGrassAt` | cga | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `CreateSaveData` | createsaves | Creates save data. |
| `CSize` |  | Shrink/Grow an actor. [player.shrink 0.0 or radius] |
| `DamageActorValue` | DamageAV | Damage an actor value. |
| `DamageObject` | do |  |
| `DebugCombatBehavior` | dcb | Debugs the combat behavior on an actor |
| `Disable` |  |  |
| `DisableAllActors` | DisAA |  |
| `DisableAllMines` |  |  |
| `DisableLinkedPathPoints` |  |  |
| `DisablePlayerControls` | dpc |  |
| `DispelAllSpells` |  |  |
| `DisplayGraphVariable` | dgv | Gives control of variable filters used on the animation debug text page. |
| `DisplayLookIKDebug` | dlik |  |
| `DoesNotExist` |  |  |
| `DoTrap` |  |  |
| `DrawSkeleton` | das | Enables skeleton drawing |
| `Drop` |  |  |
| `DropMe` |  |  |
| `DualCast` |  |  |
| `DumpMasterFileSeekData` |  |  |
| `DumpModelMap` | DMM | Dump model map contents to file |
| `DumpNiUpdates` | dnu | Dumps the next frame's calls to NiNode/NiAVObject::UpdateDownwardPass to NiDump*.xls (only Debug/PIX 360 builds) |
| `DumpPapyrusStacks` | dps | Dumps all Papyrus stack information to the log |
| `DumpPapyrusUpdates` | dpu | Dumps all Papyrus update registrations to the log |
| `DumpTexturePalette` | DTP | Dump texture palette contents to file param is sort type f-filename, s-size, c-count) |
| `DuplicateAllItems` |  |  |
| `DuplicateNPCStats` |  |  |
| `EffectWasDualCast` |  |  |
| `EmptyRefAlias` |  |  |
| `Enable` |  |  |
| `EnableFast` |  |  |
| `EnableFastTravel` |  |  |
| `EnableLinkedPathPoints` |  |  |
| `EnablePlayerControls` | epc | ​fighting\|​pov\|​looking\|​sneaking\|​menu\|​activate\|​journal\|POV Type ex: 1 0 0 1 0 0 0 0 0 |
| `EnableRumble` |  |  |
| `EnableStoryManagerLogging` | esml | Enable story manager logging. |
| `EnterTrigger` |  |  |
| `EPAlchemyEffectHasKeyword` |  |  |
| `EPAlchemyGetMakingPoison` |  |  |
| `EPMagic_SpellHasKeyword` |  |  |
| `EPMagic_SpellHasSkill` |  |  |
| `EPModSkillUsage_AdvanceObjectHasKeyword` |  |  |
| `EPModSkillUsage_IsAdvanceAction` |  |  |
| `EPModSkillUsage_IsAdvanceSkill` |  |  |
| `EPTemperingItemHasKeyword` |  |  |
| `EPTemperingItemIsEnchanted` |  |  |
| `EquipItem` |  | Force the target reference to equip the specified item (by form ID), creating that item in the reference's inventory if none is available. |
| `EquipObject` |  |  |
| `EquipShout` |  |  |
| `EquipSpell` |  |  |
| `EssentialDeathReload` |  |  |
| `EvalActorTextures` | EAT |  |
| `EvaluatePackage` | evp |  |
| `EvaluateSpellConditions` | esc |  |
| `Exists` |  |  |
| `ExitGame` | exit |  |
| `ExportInventoryItemInfo` | eiii |  |
| `ExportPerfTrackingData` | EPTD | Export performance monitor tracking data to a file. |
| `FadeSFX` | FSFX |  |
| `FailAllObjectives` |  | Fail all of a quest's objectives |
| `Family` |  |  |
| `FastTravel` |  | Player Fast Travel to Marker |
| `FindForm` | find | Find a form |
| `FireWeapon` |  |  |
| `ForceActorValue` | ForceAV | Does modav XXX (value - getav XXX). [player.forceav luck 25] |
| `ForceFileCache` | ffc | Enumerates Miles samples and streams |
| `ForceFlee` | Flee | Forces a actor to flee if destination or cell is passed in uses them |
| `ForceLocIntoAlias` |  |  |
| `ForceOutOfMemory` | FOOM | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ForceRadioStationUpdate` | FRSU |  |
| `ForceRefIntoAlias` |  |  |
| `ForceRSXCrash` | fRSX | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed from the game, it may have been used to test RSX chip crashes in the PS3 build of the game. |
| `ForceSave` |  |  |
| `ForceWeather` | fw | Forces the active weather to the specified type, without transition. |
| `FreezeRenderAccumulation` | fra | only re-render geometry visible during this frame |
| `GameComment` | GC | Adds a comment about the game to the GameCommentDB. (Ex. This monster is too hard) |
| `GetActionRef` | getAR |  |
| `GetActivationHeight` |  |  |
| `GetActorAggroRadiusViolated` |  |  |
| `GetActorCrimePlayerEnemy` |  |  |
| `GetActorsInHigh` |  |  |
| `GetActorValue` | GetAV | Get an actor value. [player.getav luck] |
| `GetActorValueInfo` | GetAVInfo | Get detailed an actor value info. [player.getav luck] |
| `GetActorValuePercent` |  |  |
| `GetAlarmed` |  |  |
| `GetAliasedRef` |  |  |
| `GetAllowWorldInteractions` |  |  |
| `GetAmountSoldStolen` |  |  |
| `GetAngle` |  | Returns the angle of an object. [GetAngle (x,y,z)]. An object must be selected in the console to return a result. |
| `GetAnimAction` |  | Return the actor's current anim action. |
| `GetArrestedState` |  |  |
| `GetArrestingActor` |  |  |
| `GetAttacked` |  |  |
| `GetAttackState` |  | 0 = None, 1 = Draw, 2 = Swing, 3 = Hit, 4 = Next Attack, 5 = Follow Through, 6 = Bash |
| `GetBaseActorValue` | GetBaseAV | Get a base actor value. [player.getbaseav luck] |
| `GetBribeAmount` |  |  |
| `GetBribeSuccess` |  |  |
| `GetBroadcastState` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `GetButtonPressed` |  |  |
| `GetCannibal` |  |  |
| `GetCauseofDeath` |  | What killed the actor |
| `GetClassDefaultMatch` |  |  |
| `GetClothingValue` |  |  |
| `GetCombatGroupMemberCount` | gcgmc |  |
| `GetCombatState` |  |  |
| `GetCombatTarget` |  |  |
| `GetCombatTargetHasKeyword` | gcthk |  |
| `GetConcussed` |  |  |
| `GetContainer` |  |  |
| `GetCrime` |  |  |
| `GetCrimeGold` |  |  |
| `GetCrimeGoldNonviolent` | getnonviolent |  |
| `GetCrimeGoldViolent` | getviolent |  |
| `GetCrimeKnown` |  |  |
| `GetCurrentAIPackage` |  |  |
| `GetCurrentAIProcedure` |  |  |
| `GetCurrentCastingType` | getcasting |  |
| `GetCurrentDeliveryType` | getdelivery |  |
| `GetCurrentShoutVariation` |  |  |
| `GetCurrentTime` |  |  |
| `GetCurrentWeatherPercent` | getweatherpct |  |
| `GetDayOfWeek` |  |  |
| `GetDaysInJail` |  |  |
| `GetDead` |  |  |
| `GetDeadCount` |  |  |
| `GetDefaultOpen` |  | Returns 1 if this object is open by default. |
| `GetDestroyed` |  |  |
| `GetDestructionStage` |  |  |
| `GetDetected` |  |  |
| `GetDialogueEmotion` |  |  |
| `GetDialogueEmotionValue` |  |  |
| `GetDisabled` |  |  |
| `GetDisease` |  |  |
| `GetDistance` |  |  |
| `GetDistanceFromActorsPath` | GDFAP | Prints out the distance from a reference to an actor's path. |
| `GetEquipped` |  |  |
| `GetEquippedItemType` |  |  |
| `GetEquippedShout` |  |  |
| `GetEventData` |  |  |
| `GetFactionCombatReaction` |  |  |
| `GetFactionRank` |  |  |
| `GetFactionRankDifference` |  |  |
| `GetFactionReaction` |  |  |
| `GetFactionRelation` |  |  |
| `GetFlyingState` |  |  |
| `GetForceRun` |  |  |
| `GetForceSneak` |  |  |
| `GetFriendHit` |  |  |
| `GetFurnitureMarkerID` |  |  |
| `GetGameSetting` |  |  |
| `GetGiftGivenValue` |  |  |
| `GetGlobalValue` |  |  |
| `GetGold` |  |  |
| `GetGraphVariableFloat` |  |  |
| `GetGraphVariableInt` |  |  |
| `GetGroupMemberCount` |  |  |
| `GetGroupTargetCount` |  |  |
| `GetGS` |  |  |
| `GetHasNote` | GetN |  |
| `GetHeadingAngle` |  |  |
| `GetHealthPercentage` |  |  |
| `GetHighestRelationshipRank` |  |  |
| `GetHitLocation` |  | What BGSBodyPart::LIMB_ENUM was hit. -1 = none, 0 = torso, ... |
| `GetIdleDoneOnce` |  |  |
| `GetIgnoreCrime` |  |  |
| `GetIgnoreFriendlyHits` | gifh | See if an actor is ignoring friendly hits |
| `GetInCell` |  |  |
| `GetInCellParam` |  |  |
| `GetInContainer` |  |  |
| `GetInCurrentLoc` |  |  |
| `GetInCurrentLocAlias` |  |  |
| `GetInCurrentLocFormList` |  |  |
| `GetInFaction` |  |  |
| `GetInfamy` |  |  |
| `GetInfamyNonViolent` |  |  |
| `GetInfamyViolent` |  |  |
| `GetINISetting` | GetINI | "setting:category" |
| `GetInSameCell` |  |  |
| `GetInSharedCrimeFaction` |  |  |
| `GetIntimidateSuccess` |  |  |
| `GetInWorldspace` |  |  |
| `GetInZone` |  |  |
| `GetIsAlerted` |  |  |
| `GetIsAliasRef` |  |  |
| `GetIsAlignment` |  |  |
| `GetIsClass` |  |  |
| `GetIsClassDefault` |  |  |
| `GetIsCrashLandRequest` |  |  |
| `GetIsCreature` |  |  |
| `GetIsCreatureType` |  |  |
| `GetIsCrimeFaction` |  |  |
| `GetIsCurrentPackage` |  |  |
| `GetIsCurrentWeather` | getweather |  |
| `GetIsEditorLocAlias` |  |  |
| `GetIsEditorLocation` |  |  |
| `GetIsFlying` |  |  |
| `GetIsFormType` |  |  |
| `GetIsGhost` |  | Returns the "ghost" flag on the targeted actor, which makes projectiles and attacks pass through the actor without affecting it. |
| `GetIsHastyLandRequest` |  |  |
| `GetIsID` |  |  |
| `GetIsInjured` |  |  |
| `GetIsLockBroken` |  |  |
| `GetIsObjectType` |  |  |
| `GetIsPlayableRace` |  |  |
| `GetIsRace` |  |  |
| `GetIsReference` |  |  |
| `GetIsSex` |  |  |
| `GetIsUsedItem` |  |  |
| `GetIsUsedItemEquipType` |  |  |
| `GetIsUsedItemType` |  |  |
| `GetIsVoiceType` |  |  |
| `GetItemCount` |  |  |
| `GetItemHealthPercent` |  |  |
| `GetKeywordDataForAlias` |  |  |
| `GetKeywordDataForCurrentLocation` |  |  |
| `GetKeywordDataForLocation` |  |  |
| `GetKeywordItemCount` |  |  |
| `GetKillingBlowLimb` |  | Which BGSBodyPart::LIMB_ENUM received the killing blow |
| `GetKnockedState` |  |  |
| `GetKnockStateEnum` |  |  |
| `GetLastBumpDirection` |  |  |
| `GetLastHitCritical` |  |  |
| `GetLastPlayerAction` |  |  |
| `GetLevel` |  |  |
| `GetLeveledEncounterValue` |  |  |
| `GetLightLevel` | gll | Returns the "light level" value of the targeted reference, if it is an actor. This value represents how bright or shadowed the actor's position is, and it's used to handle detection and stealth. |
| `GetLineOfSight` |  |  |
| `GetLinkedRef` |  |  |
| `GetLocAliasRefTypeAliveCount` |  |  |
| `GetLocAliasRefTypeDeadCount` |  |  |
| `GetLocationAliasCleared` |  |  |
| `GetLocationCleared` |  |  |
| `GetLocked` |  |  |
| `GetLockLevel` |  |  |
| `GetLOS` |  |  |
| `GetLowestRelationshipRank` |  |  |
| `GetMapMarkerVisible` |  |  |
| `GetMemCheckPoint` | gmcp | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would get a current memory checkpoint, optionally by name. |
| `GetMovementDirection` |  |  |
| `GetMovementSpeed` |  |  |
| `GetNoBleedoutRecovery` |  |  |
| `GetNoRumors` |  |  |
| `GetNumericPackageData` |  |  |
| `GetObjectiveCompleted` |  | Get objective completion status: 0 = off, 1 = on |
| `GetObjectiveDisplayed` |  | Get objective displayed status: 0 = off, 1 = on |
| `GetObjectiveFailed` |  |  |
| `GetOffersServicesNow` |  |  |
| `GetOpenState` |  |  |
| `GetPackageTarget` |  |  |
| `GetPairedAnimation` | GPA | See if this reference is currently playing a paired animation. |
| `GetParentRef` |  |  |
| `GetPathingCurrentSpeed` |  |  |
| `GetPathingCurrentSpeedAngle` |  |  |
| `GetPathingTargetAngleOffset` |  |  |
| `GetPathingTargetOffset` |  |  |
| `GetPathingTargetSpeed` |  |  |
| `GetPathingTargetSpeedAngle` |  |  |
| `GetPCEnemyofFaction` |  |  |
| `GetPCExpelled` |  |  |
| `GetPCFactionAttack` |  |  |
| `GetPCFactionMurder` |  |  |
| `GetPCInFaction` |  |  |
| `GetPCIsClass` |  |  |
| `GetPCIsRace` |  |  |
| `GetPCIsSex` |  |  |
| `GetPCMiscStat` |  |  |
| `GetPCMS` |  |  |
| `GetPCSleepHours` |  |  |
| `GetPermanentActorValue` |  |  |
| `GetPermAV` |  | Get an actor value ignoring temporary modifiers. [player.getav luck] |
| `GetPersuasionNumber` |  |  |
| `GetPlantedExplosive` |  |  |
| `GetPlayerAction` |  |  |
| `GetPlayerControlsDisabled` | gpc | ​fighting\|​pov\|​looking\|​sneaking\|​menu\|​activate\|journal ex: 1 0 0 1 0 0 0 0 |
| `GetPlayerGrabbedRef` |  |  |
| `GetPlayerName` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `GetPlayerTeammate` |  |  |
| `GetPlayerTeammateCount` |  |  |
| `GetPos` |  | Returns the position of an object. [GetPos (x,y,z)]. An object must be selected in the console to return a result. |
| `GetQuestCompleted` | GetQC |  |
| `GetQuestRunning` | GetQR | Returns 1 if quest is currently running, 0 if quest is not. GetQR [QuestID] |
| `GetQuestVariable` |  |  |
| `GetRandomPercent` |  |  |
| `GetRealHoursPassed` |  |  |
| `GetReceivedGiftValue` |  |  |
| `GetRefTypeAliveCount` |  |  |
| `GetRefTypeDeadCount` |  |  |
| `GetRelationshipRank` |  |  |
| `GetRelativeAngle` |  |  |
| `GetReplacedItemType` |  |  |
| `GetRestrained` |  | Returns 1 if is restrained. |
| `Gets Velocity on a reference` |  |  |
| `GetScale` |  |  |
| `GetScriptVariable` |  |  |
| `GetSecondsPassed` |  |  |
| `GetSelf` | this |  |
| `GetShouldAttack` |  |  |
| `GetShouldHelp` |  |  |
| `GetSitting` |  |  |
| `GetSleeping` |  |  |
| `GetSpellUsageNum` |  |  |
| `GetStage` |  |  |
| `GetStageDone` |  |  |
| `GetStamina` |  |  |
| `GetStaminaPercentage` |  |  |
| `GetStartingAngle` |  |  |
| `GetStartingPos` |  |  |
| `GetStolenItemValue` |  |  |
| `GetStolenItemValueNoCrime` |  |  |
| `GetTalkedToPC` |  |  |
| `GetTalkedToPCParam` |  |  |
| `GetTargetHeight` |  | Get the delta on z between two references |
| `GetThreatRatio` |  |  |
| `GetTimeDead` |  |  |
| `GetTotalPersuasionNumber` |  |  |
| `GetTrespassWarningLevel` |  |  |
| `GetUnconscious` |  | Returns 1 if is unconscious. |
| `GetVampireFeed` |  |  |
| `GetVATSBackAreaFree` |  |  |
| `GetVATSBackTargetVisible` |  |  |
| `GetVATSFrontAreaFree` |  |  |
| `GetVATSFrontTargetVisible` |  |  |
| `GetVATSLeftAreaFree` |  |  |
| `GetVATSLeftTargetVisible` |  |  |
| `GetVATSMode` |  |  |
| `GetVATSRightAreaFree` |  |  |
| `GetVATSRightTargetVisible` |  |  |
| `GetVatsTargetHeight` |  |  |
| `GetVATSValue` |  |  |
| `GetVelocity` |  |  |
| `GetVMQuestVariable` |  |  |
| `GetVMScriptVariable` |  |  |
| `GetWalk` |  |  |
| `GetWalkSpeed` |  |  |
| `GetWantBlocking` |  |  |
| `GetWeaponAnimType` |  |  |
| `GetWindSpeed` |  |  |
| `GetWithinDistance` |  |  |
| `GetWithinPackageLocation` |  |  |
| `GetXPForNextLevel` |  |  |
| `GoToJail` |  |  |
| `HairTint` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was meant to accept three integers representing an RGB color. |
| `HasAssociationType` |  |  |
| `HasAssociationTypeAny` |  |  |
| `HasBeenEaten` |  |  |
| `HasBoundWeaponEquipped` |  |  |
| `HasEquippedSpell` | hasspell |  |
| `HasFamilyRelationship` |  |  |
| `HasFamilyRelationshipAny` |  |  |
| `HasFlames` |  |  |
| `HasKeyword` |  |  |
| `HasLinkedRef` |  |  |
| `HasLoaded3D` |  |  |
| `HasMagicEffect` |  |  |
| `HasMagicEffectKeyword` |  |  |
| `HasParentRelationship` |  |  |
| `HasPerk` |  |  |
| `HasRefType` |  |  |
| `HasSameEditorLocAsRef` |  |  |
| `HasSameEditorLocAsRefAlias` |  |  |
| `HasShout` |  |  |
| `HasSpell` |  |  |
| `HasTwoHandedWeaponEquipped` |  |  |
| `HavokVDBCapture` | vdbcapture | Havok VDB Capture |
| `Help` |  | Show this help. |
| `HideMenu` |  | Hide or close a menu by name. |
| `IgnoreCrime` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `IgnoreRenderPass` | irp | Ignore the given renderpass |
| `IncMemCheckPoint` | imcp | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would increment the current memory checkpoint (optional context name). |
| `IncrementPCSkill` | IncPCS | Increase the player's skill by one point. [IncrementSkill onehanded] |
| `InstallMemoryTracker` | IMT | Install Memory Tracker |
| `InterruptCast` |  |  |
| `IsActionRef` |  |  |
| `IsActor` |  |  |
| `IsActorAVictim` |  |  |
| `IsActorsAIOff` |  |  |
| `IsActorUsingATorch` |  |  |
| `IsAllowedToFly` |  |  |
| `IsAnimPlaying` |  |  |
| `IsAttacking` |  |  |
| `IsAttackType` |  |  |
| `IsBeingRidden` |  |  |
| `IsBleedingOut` |  |  |
| `IsBribedbyPlayer` |  |  |
| `IsCarryable` |  |  |
| `IsCasting` |  |  |
| `IsCellOwner` |  |  |
| `IsChild` |  |  |
| `IsCloserToAThanB` |  |  |
| `IsCloudy` |  |  |
| `IsCombatTarget` |  |  |
| `IsCommandedActor` |  |  |
| `IsContinuingPackagePCNear` |  |  |
| `IsCurrentFurnitureObj` |  |  |
| `IsCurrentFurnitureRef` |  |  |
| `IsCurrentSpell` |  |  |
| `IsDualCasting` |  |  |
| `IsEnteringInteractionQuick` |  |  |
| `IsEssential` |  |  |
| `IsExitingInstant` |  |  |
| `IsExitingInteractionQuick` |  |  |
| `IsFacingUp` |  |  |
| `IsFleeing` |  |  |
| `IsFurnitureAnimType` |  |  |
| `IsFurnitureEntryType` |  |  |
| `IsGoreDisabled` |  |  |
| `IsGreetingPlayer` |  |  |
| `IsGuard` |  |  |
| `IsHorseStolen` |  |  |
| `IsHostileToActor` |  |  |
| `IsIdlePlaying` |  |  |
| `IsIgnoringCombat` |  |  |
| `IsImageSpaceActive` |  |  |
| `IsInCombat` |  |  |
| `IsInCriticalStage` |  |  |
| `IsInDangerousWater` |  |  |
| `IsInDialogueWithPlayer` |  | True if actor is currently in a dialogue state with player |
| `IsInFavorState` |  |  |
| `IsInFriendStatewithPlayer` |  |  |
| `IsInFurnitureState` |  |  |
| `IsInInterior` |  |  |
| `IsInList` |  |  |
| `IsInMyOwnedCell` |  |  |
| `IsInSameCurrentLocAsRef` |  |  |
| `IsInSameCurrentLocAsRefAlias` |  |  |
| `IsInScene` |  |  |
| `IsIntimidatedbyPlayer` |  |  |
| `IsInvulnerable` | isinv | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed from the game, it would have tested whether an actor is invulnerable. |
| `IsKiller` |  |  |
| `IsKillerObject` |  |  |
| `IsLastHostileActor` |  |  |
| `IsLastIdlePlayed` |  |  |
| `IsLeftUp` |  |  |
| `IsLimbGone` |  | Is BGSBodyPart::LIMB_ENUM been dismembered |
| `IsLinkedTo` |  |  |
| `IsLocAliasLoaded` |  |  |
| `IsLocationLoaded` |  |  |
| `IsMoving` |  | Is the actor moving |
| `IsNullPackageData` |  |  |
| `IsolateRendering` | ir |  |
| `IsOwner` |  | get the ownership of the ref |
| `IsParent` |  |  |
| `IsPathing` |  |  |
| `IsPC1stPerson` | pc1st | Is the player playing in 1st person mode |
| `IsPCAMurderer` |  |  |
| `IsPCSleeping` |  |  |
| `IsPlayerActionActive` |  |  |
| `IsPlayerGrabbedRef` |  |  |
| `IsPlayerInRegion` |  |  |
| `IsPlayerMovingIntoNewSpace` |  |  |
| `IsPlayersLastRiddenHorse` |  |  |
| `IsPleasant` |  |  |
| `IsPoison` |  | Is the object a Poison potion |
| `IsPowerAttacking` |  |  |
| `IsProtected` |  | Check whether the target actor has the "protected" flag set. The flag prevents the actor from being killed by anyone but the player. |
| `IsPS3` |  | Returns true if the game is running on a PlayStation 3 environment. |
| `IsRaining` |  |  |
| `IsRecoiling` |  |  |
| `IsRidingHorse` |  |  |
| `IsRotating` |  |  |
| `IsRunning` |  |  |
| `IsSceneActionComplete` |  |  |
| `IsScenePackageRunning` |  |  |
| `IsScenePlaying` |  |  |
| `IsShieldOut` |  |  |
| `IsSmallBump` |  |  |
| `IsSneaking` |  |  |
| `IsSnowing` |  |  |
| `IsSpellTarget` |  |  |
| `IsStaggered` |  |  |
| `IsSwimming` |  |  |
| `IsTalking` |  |  |
| `IsTalkingActivatorActor` |  |  |
| `IsTimePassing` |  |  |
| `IsTorchOut` |  |  |
| `IsTrespassing` |  |  |
| `IsTurning` |  | Is the actor turning |
| `IsUndead` |  |  |
| `IsUnique` |  |  |
| `IsUnlockedDoor` |  |  |
| `IsWaiting` |  |  |
| `IsWardState` |  |  |
| `IsWarningAbout` |  |  |
| `IsWaterObject` |  | Water condition used for drinking animation. |
| `IsWeaponInList` |  | Is the current weapon in the form list |
| `IsWeaponMagicOut` |  |  |
| `IsWeaponOut` |  |  |
| `IsWeaponSkillType` |  |  |
| `IsWin32` |  | Returns true if the game is running on a Windows environment. |
| `IsXBox` |  | Returns true if the game is running on a Xbox environment. |
| `KillActor` | kill |  |
| `KillAllActors` | killall |  |
| `KillAllProjectiles` | kap | Kill all projectiles |
| `KillQuestUpdates` | KQU |  |
| `KnockAreaEffect` | kae |  |
| `LoadFlashMovie` |  | Loads a Flash movie for the GUI |
| `LoadGame` | load | LoadGame &lt;filename&gt; |
| `LocAliasHasKeyword` |  |  |
| `LocAliasIsLocation` |  |  |
| `LocationHasKeyword` |  |  |
| `LocationHasRefType` |  |  |
| `Log` |  |  |
| `Look` |  |  |
| `LoopGroup` |  |  |
| `LTGraph` |  | Sets the input-to-player movement graph |
| `MarkForDelete` |  |  |
| `MatchFaceGeometry` |  |  |
| `MatchRace` |  |  |
| `Memory` | Memory | Toggle Memory Info |
| `ModActorValue` | ModAV | Modify an actor value. [player.modav luck, -10] |
| `ModAmountSoldStolen` |  |  |
| `ModCrimeGold` |  |  |
| `ModFactionRank` |  |  |
| `ModFactionReaction` |  |  |
| `ModifyFaceGen` | mfg | Modify FaceGen Functionality |
| `ModifyGUIOverlay` | MGO | Modifies a graphical overlay |
| `ModPCMiscStat` |  |  |
| `ModPCMS` |  |  |
| `ModScale` |  | Modify the scale of an object |
| `ModWaterShader` | mws | Modifies water shader settings |
| `MoveTo` |  |  |
| `MoveToMarker` |  |  |
| `MoveToQuestTarget` | movetoqt | Move player to current quest target. |
| `OpenActorContainer` |  |  |
| `OutputAllocations` | outalloc | Output memory allocations (file, optional context name, optional start context, optional end context) |
| `OutputArchiveProfile` | oap | Output Archive profile info to a file |
| `OutputFixedStringTable` | OFST | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed from the game, it would have saved a file containing a list of all strings currently in the game's string table. |
| `OutputLocalMapPictures` | OLMP | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to write out the current local map. |
| `OutputMemContexts` | omc | Output Mem Context info to a file |
| `OutputMemStats` | oms | Output Mem Stats info to a file |
| `OutputTextureUseMap` | OTUM | Writes out texture use map data to file. |
| `Particles` | Particles | Toggle Particle Info |
| `PathToRef` | PTR | Force actor to path to reference. |
| `PayCrimeGold` |  |  |
| `PerformAction` | pa |  |
| `PickIdle` |  |  |
| `PickRefByID` | PRID | Select a reference by ID for the console. |
| `PipboyRadio` | prad | Control the Pipboy radio. Enable, Disable, Tune. In release builds of Skyrim, this command is a no-op and does absolutely nothing. This is probably a leftover from Fallout 3. |
| `PipBoyRadioOff` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. This is probably a leftover from Fallout 3. |
| `PlaceAtMe` |  |  |
| `PlaceLeveledActorAtMe` |  |  |
| `PlaceLocationMarker` | plm | PlaceLocationMarker x y z (optional name) (optional color ) |
| `PlayBink` |  |  |
| `PlayerCreatePotion` |  |  |
| `PlayerEnchantObject` |  |  |
| `PlayerKnows` |  |  |
| `PlayerSpellBook` | psb | Add all spells to player. |
| `PlayExplosion` |  | Plays explosion seqiemce in selected object |
| `PlayGroup` |  | IE: PlayGroup SEQNAME 1 |
| `PlayIdle` |  | Play this idle on the current actor. |
| `PlayImpactEffect` | pie |  |
| `PlayMagicEffectVisuals` | PME |  |
| `PlayMagicShaderVisuals` | PMS |  |
| `PlayReferenceEffect` | pre |  |
| `PlayShaderParticleGeometry` | pspg |  |
| `PlaySound` |  | Play a 2D sound. (Optional: 1 to indicate a system sound, 0 otherwise. |
| `PlaySound3D` |  |  |
| `PlaySyncAnim` | syncanim | Play Sync Anim |
| `PlayTerrainEffect` | PTFX | Plays a terrain effect at target REFR |
| `PlayVATSCameras` | pvc | Play this set of VATS cameras for the next VATS playback. |
| `Polygons` | Polys | Toggle Mesh Render Info |
| `PrecomputedLOSDebug` | pld |  |
| `PrecomputedLOSGeneration` | plg |  |
| `PreloadMagicEffect` |  |  |
| `PrintAiList` | pai | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it presumably would have displayed the list of AI-controlled actors somewhere. |
| `PrintHDRParam` | PHP | Prints current HDR settings. |
| `PrintNPCDialog` | pdialog | Prints NPC dialogue. This function has no implementation and is unused. |
| `PrintQuestSceneInfo` | PrintS | Prints to the Quest Inf file the current state of scenes. |
| `Prints NPC dialog` | ShowSubtitle | show all dialogue subtitles (1 shows always, 0 hides always) |
| `PrintShaderMacros` | PSM | Given a shader and technique ID, prints the macros used to compile its shader. |
| `PurgeCellBuffers` | pcb | Forcibly unloads all unattached cells in cell buffers. |
| `PushActorAway` |  |  |
| `Quest` | Quest | Toggle Quest Event Info |
| `QuitGame` | qqq | Close TESV.exe immediately, without going through menus. (In very rare cases, the program may close slowly enough for you to see "Bye." logged to the console. If you used scof to log the console output, you will see "Bye." in the text file.) |
| `RecvAnimEvent` | rae | Simulate receiving an animation event from an animation graph. |
| `RecycleActor` |  | Optional destination reference. |
| `RefreshINI` | REFINI | Refresh INI settings from file. |
| `RefreshShaders` | RS | Reload HLSL shaders from disk |
| `RegisterPrefix` | RPRFX | Register all resources at a path prefix. |
| `ReleaseWeatherOverride` | rwo |  |
| `ReloadCurrentClimate` | rcc | Reloads values from the current climate |
| `ReloadCurrentWeather` | rcw | Reloads values from the current weather |
| `RemoveAllItems` |  |  |
| `RemoveFlames` |  |  |
| `RemoveFromAllFactions` |  |  |
| `RemoveFromFaction` | Removefac |  |
| `RemoveImageSpaceModifier` | rimod | Removes an imagespace modifier from the active list |
| `RemoveImageSpaceModifierCrossFade` | rimodcf | Remove a crossfade imagespace modifier from the active list |
| `RemoveItem` |  | Specify the form ID of an item to remove from the target reference's inventory, and the quantity to remove. |
| `RemoveMe` |  |  |
| `RemoveMusic` |  |  |
| `RemoveNote` | RN |  |
| `RemovePerk` |  |  |
| `RemoveShout` |  |  |
| `RemoveSpell` |  |  |
| `RemoveWatchAddress` | rwa | Removes an address range that we no longer want to watch. |
| `RenderTestCell` | rtc | runs Render Test on player's current parent cell |
| `RenderTestHere` | rth | runs Render Test on player's current position |
| `Reset3DState` |  |  |
| `ResetAI` |  |  |
| `ResetDialogueFlags` | rdf | Debug resets SayOnce, TalkedToPc, etc. |
| `ResetFallDamageTimer` |  |  |
| `ResetHealth` |  |  |
| `ResetInterior` |  |  |
| `ResetInventory` |  |  |
| `ResetMemContexts` | rmc | Reset Max Mem Contexts |
| `ResetPerformanceTimers` | rpt | Resets the performance timers |
| `ResetQuest` |  |  |
| `ResetReference` |  |  |
| `RestoreActorValue` | RestoreAV | Restore an actor value. |
| `ResurrectActor` | resurrect |  |
| `RevertFormList` |  |  |
| `RevertLeveledList` |  |  |
| `RevertWorld` | rw | Revert the world |
| `Rotate` |  |  |
| `RTGraph` |  | Sets the input-to-camera movement graph |
| `RumbleManager` | RM |  |
| `RunCellTest` | rct | Runs a test that involves loading multiple cells in the background and timing how long it takes each of them to finish loading. However, the function used to log the results is a no-op, so it's impossible to view the results. |
| `RunCompaction` | rcmpct | Run a pass of compaction if possible. |
| `RunConsoleBatch` | bat | Run a console batch file |
| `RunMemoryPass` | rmp | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would run a memory cleanup pass. |
| `SameFaction` |  |  |
| `SameFactionAsPC` |  |  |
| `SameRace` |  |  |
| `SameRaceAsPC` |  |  |
| `SameSex` |  |  |
| `SameSexAsPC` |  |  |
| `SaveDebugTextPages` | SaveDTP | Save Debug Text Pages settings to .ini file. |
| `SaveGame` | save | SaveGame &lt;filename&gt; |
| `SaveHavokSnapshot` | SHS | Saves a Havok snapshot of the hkpWorld the player is currently in |
| `SaveIniFiles` | saveini | Writes all the .ini files. |
| `SavePCFace` | spf | Saves the player's facial looks in an .NPC file. These can be used in the Creation kit to create an NPC with these facial looks. |
| `SaveWorld` |  | Save hkWorld &lt;filename&gt; |
| `Say` |  |  |
| `SayTo` |  |  |
| `SCAOnActor` |  |  |
| `ScriptEffectElapsedSeconds` |  |  |
| `SelectPlayerSpell` | spspell |  |
| `SendAnimEvent` | sae | Send an event to the animation graph. |
| `SendAssaultAlarm` |  |  |
| `SendSherlockDebugText` | ssdt |  |
| `SendStealAlarm` | steal |  |
| `SendTrespassAlarm` |  |  |
| `ServeTime` |  |  |
| `SetActionComplete` | SAC | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to mark all of a scene actor's active actions as complete. |
| `SetActorAlpha` | SAA |  |
| `SetActorFullName` |  |  |
| `SetActorRefraction` | sar |  |
| `SetActorsAI` |  |  |
| `SetActorValue` | SetAV | Set an actor value. [player.setav luck, 75] |
| `SetAlert` |  |  |
| `SetAllowFlying` |  | On Dragons:If set to 0 will stop flying and land. set to 1 and will fly like normal. |
| `SetAllReachable` |  |  |
| `SetAllVisible` |  |  |
| `SetAlly` |  |  |
| `SetAngle` |  | Sets the angle of an object. [SetAngle (x,y,z)]. An object must be selected for the action to be taken. |
| `SetAnimGraphVar` | sgv | Set an animation graph variable. |
| `SetAtStart` |  |  |
| `SetAudioMultithreading` | SAM |  |
| `SetBloodParam` | SBP | Set blood parameters. |
| `SetBroadcastState` |  |  |
| `SetCameraFOV` | FOV | Change the camera's field of view (in deg): default 75 |
| `SetCellFullName` |  |  |
| `SetCellImageSpace` |  |  |
| `SetCellOwnership` |  |  |
| `SetCellPublicFlag` | setpublic | Set public flag on cell. [setpublic MyCell 1] |
| `SetCinematicParam` | SCP | Sets various values for the imagespace cinematics |
| `SetClass` |  |  |
| `SetClipDist` |  | float, new clip distance |
| `SetCombatStyle` | setcs |  |
| `SetConsoleOuputFile` | scof | Sets the given file as target for console output. |
| `SetConsoleScopeQuest` | SSQ | Sets the scope quest for all console functions. No param clears current scope quest. |
| `SetCrimeFaction` |  |  |
| `SetCrimeGold` |  | Determines the actor's bounty. Player.SetCrimeGold &lt;gold amount&gt; &lt;Faction ID&gt; |
| `SetCriticalStage` |  |  |
| `SetDebugQuest` |  | Sets the quest to be the only one startable for its event type. |
| `SetDebugText` | sdt | Sets which debug text is shown. |
| `SetDefaultOpen` |  | A value of 1 will make the object open by default. |
| `SetDestroyed` |  |  |
| `SetEmitterParticleMax` |  | Sets the maximum number of particles emitted by a non-master particle system emitter |
| `SetEnemy` |  |  |
| `SetEssential` |  | Control the "essential" flag on an actor, preventing it from dying. Specify the base form ID of the actor and a flag value (0 or 1). |
| `SetFaceTarget` | SFT | Force actor to face a reference. |
| `SetFactionRank` |  |  |
| `SetFactionReaction` |  |  |
| `SetFavorState` |  |  |
| `SetFog` |  | 2 floats, start and end depths |
| `SetForceRun` |  |  |
| `SetForceSneak` |  |  |
| `SetFormKnown` |  | Sets the known flag on a form |
| `SetFramebufferRange` | sfbr | Set frambuffer range |
| `SetGameSetting` | SetGS |  |
| `SetGamma` | sg | Sets new gamma ramp. |
| `SetGhost` |  | Control the "ghost" flag on an actor, which causes projectiles and attacks to pass through it. |
| `SetGlobalRadialBlur` | sgrb | Set parameters for the global radial blur |
| `SetGlobalTimeMultiplier` | sgtm |  |
| `SetHDRParam` | SHP | Sets various values for the HDR shader |
| `SetHorseActor` |  |  |
| `SetHudGlowConstants` | shgc | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to set parameters for HUD glow. |
| `SetIgnoreFriendlyHits` | sifh | Set whether an actor should ignore friendly hits (0 = no, 1 = yes) |
| `SetImageSpace` |  |  |
| `SetImageSpaceGlow` | SISG | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `SetImageSpaceModifiersEnable` | sisme | Set imagespace modifiers enable: 0 = off, 1 = on |
| `SetInChargen` |  |  |
| `SetINISetting` | SetINI | "setting:category" value |
| `SetItemValue` |  |  |
| `SetKeywordDataForAlias` |  |  |
| `SetKeywordDataForLocation` |  |  |
| `SetLastExtDoorActivated` |  |  |
| `SetLevel` |  |  |
| `SetLightingPasses` | SLP | ​diff\|​tex\|spec ex: 1010 ". |
| `SetLocationAliasCleared` |  |  |
| `SetLocationCleared` |  |  |
| `SetLODObjectDistance` | SLOD |  |
| `SetMaxAniso` | sma | Sets Depth of Field focal distance |
| `SetMemCheckPoint` | smcp | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would set the current memory checkpoint (receiving a value and optional context name). |
| `SetMeshLODLevel` | smll | Sets Depth of Field range |
| `SetMinimalUse` |  |  |
| `SetMPSParticleMax` |  | Sets the maximum number of particles emitted by master particle system emitter set |
| `SetNoActivationSound` |  | Set the sound to play when activation fails (Sound) |
| `SetNoAvoidance` |  |  |
| `SetNoBleedoutRecovery` |  |  |
| `SetNoRumors` |  |  |
| `SetNPCRadio` | snr | Enable/Disable NPC radio playback: 0 = off, 1 = on |
| `SetNPCWeight` | SNPCW | [0–100]: Sets the weight of an NPC and reloads his 3D to visualize the weight change |
| `SetObjectiveCompleted` |  | Set objective completion status: 0 = off, 1 = on |
| `SetObjectiveDisplayed` |  | Set objective displayed status: 0 = off, 1 = on |
| `SetObjectiveFailed` |  |  |
| `SetOpenState` |  | A value of 1 will make the object open. |
| `SetOwnership` |  |  |
| `SetPackDuration` | SPDur |  |
| `SetPapyrusQuestVar` | SETPQV | Set a Papyrus property on the specified quest. |
| `SetPapyrusVar` | SETPV | Set a Papyrus property on the selected ref. |
| `SetPathSprinting` | SPS | Force actor to sprint. |
| `SetPCEnemyofFaction` |  |  |
| `SetPCExpelled` |  |  |
| `SetPCFactionAttack` |  |  |
| `SetPCFactionMurder` |  |  |
| `SetPCSleepHours` |  |  |
| `SetPCToddler` |  |  |
| `SetPCYoung` |  |  |
| `SetPlayerAIDriven` |  | Control whether the player is in AI-driven mode: in AI-driven mode, the player-character can run AI packages, but the player loses almost all control of the character. Pass 0 or 1 as the value. |
| `SetPlayerRace` |  | ShowRaceMenu no parameter will bring up the race menu. SetPlayerRace raceID will change the players race to raceID and reload the players geometry. |
| `SetPlayerResistingArrest` |  |  |
| `SetPlayerTeammate` |  |  |
| `SetPos` |  | Sets the position of an object. [SetPos (x,y,z)]. An object must be selected for the action to be taken. |
| `SetQuestAliases` |  | Set quest aliases. [SetQuestAliases QuestID] |
| `SetQuestAliasLogging` | sqal | Turns alias logging on/off for a quest. |
| `SetQuestDelay` |  |  |
| `SetRace` |  | Sets the passed in actor's race. |
| `SetRelationshipRank` |  |  |
| `SetRestrained` |  | A value of 1 will be restrained. |
| `SetRigidBodyMass` |  |  |
| `SetRumble` |  | Creates rumble in the controller (left motor) (right motor) (duration) |
| `SetScale` |  | Set the scale of an object |
| `SetSceneIsComplex` |  |  |
| `SetShowQuestItems` |  |  |
| `SetSize` |  |  |
| `SetStackDepth` | SSD | Set Stack Depth |
| `SetStage` |  |  |
| `SetSubgraphToDebug` | sgd | Subgraph To Debug |
| `SetTalkingActivatorActor` |  |  |
| `SetTargetDOF` | stdof | Sets the depth of field based on the target |
| `SetTargetFalloff` | stfo | Sets the falloff of the target |
| `SetTargetRefraction` | str | Sets the refractive value of the target |
| `SetTargetRefractionFire` | strf | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to set the refractive fire value of the target. |
| `SetTaskThreadSleep` |  | Sets the task thread sleep value (-1 to disable). |
| `SetTaskThreadUpdateSleep` |  | Sets the task thread update sleep value (-1 to disable). |
| `SetTintParam` | STP | Sets various values for the imagespace tint |
| `SetTreeBranchAnimationRange` | STSBR | Restrict the range of tree branch animations. |
| `SetTreeBranchFlexibility` | STSBF | Set the flexibility of trees branches. |
| `SetTreeLeafAmplitude` | STSLAMP | Set the amplitude of trees leaves. |
| `SetTreeLeafFlexibility` | STSLF | Set the flexibility of trees leaves. |
| `SetTreeLeafFrequency` | STSLFRQ | Set the frequency of trees leaves. |
| `SetTreeMipmapBias` | stmb | Set mipmap LOD bias values for tree billboards. |
| `SetTreeTrunkFlexibility` | STSTF | Set the flexibility of trees trunk. |
| `SetTreeWindDirection` | STSWD | Set the tree system wind direction. |
| `SetTreeWindMagnitude` | STSWM | Set the tree system wind magnitude. |
| `SetTriLinearThreshold` | stlt | Set the motion blur params |
| `SetUFOCamSpeedMult` | sucsm | Set speed mult for free camera. |
| `SetUnconscious` |  | A value of 1 will be unconscious. |
| `SetVATSTarget` |  |  |
| `SetWarning` |  | Params: Name [0/1]. 0 is default for 2nd param. |
| `SetWeather` | sw | Sets the active weather to the specified type |
| `SetZoneRespawns` |  |  |
| `SexChange` |  | Change the targeted actor's sex. The change itself is made to the actor's base form, but only the targeted actor reference will be updated; other actors with the same base form will update when they are reloaded or their equipped armor changes. |
| `ShouldAttackKill` |  |  |
| `Show` | TST | Show global scripts and variables. |
| `Show1stPerson` | S1ST | Show the 1st person Model from the 3rd person camera. If in 3rd person mode it will show both. |
| `ShowAllMapMarkers` | tmm | Shows/hides map markers (1 shows, 0 hides)(1 travel(default), 0 no travel)(1 all, 0 all but hidden(default)). |
| `ShowAnim` | SA | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would have displayed animation and Actor status. |
| `ShowBarterMenu` | sbm |  |
| `ShowChargenMenu` | scgm | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It is a leftover from previous Bethesda games, and has been superseded by the ShowRaceMenu command. |
| `ShowChargenMenuParams` | scgmp | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ShowClassMenu` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It is a leftover from Oblivion. |
| `ShowClosestLocationForSphere` | SCLFS | Finds the closest location where a sphere can fit in the navmesh, and displays it |
| `ShowDialogSubtitles` |  |  |
| `ShowFullQuestLog` | SFQL | Show all log entries for a single quest |
| `ShowGlobalVars` | SGLV | Show all global variables. |
| `ShowHeadTrackTarget` | SHeadT | Show the head track target if set from look function |
| `ShowHighMaxHeights` | shmh |  |
| `ShowInventory` | inv | Shows reference inventory |
| `ShowLockpickMenu` | slpm |  |
| `ShowLockpickMenuDebug` | slpmd |  |
| `ShowLowMaxHeights` | slmh |  |
| `ShowMap` |  |  |
| `ShowMenu` |  | Show or create a menu |
| `ShowMessage` |  |  |
| `ShowNameMenu` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It is a leftover from previous Bethesda games, which used separate menus for character creation. |
| `ShowNodes` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It would have accepted two values: "All" or "Off". |
| `ShowPivot` | SP | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to display a temporary yellow plus at the pivot point of the selected reference. |
| `ShowQuestAliases` |  | Show quest aliases. [ShowQuestAliases QuestID] |
| `ShowQuestLog` | SQL | Show Quest Log |
| `ShowQuestObjectives` | SQO | Shows the list of current quest objectives |
| `ShowQuests` | SQ | List quests. |
| `ShowQuestStages` | SQS |  |
| `ShowQuestTargets` | SQT | Show current quest targets |
| `ShowQuestVars` | SQV | Show all Papyrus variables on the specified Quest. [sqv QuestID] |
| `ShowRaceMenu` |  |  |
| `ShowRenderPasses` | srp | display render passes for the next frame |
| `ShowRepairMenu` | srm | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It is a leftover from previous Bethesda games, where equipment could take damage and be repaired. |
| `ShowScenegraph SFSG` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would have opened a new window with the full game scene graph, open to the node corresponding to the selected reference (if any). |
| `ShowSpellMaking` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It is a leftover from Oblivion. |
| `ShowVars` | SV | Show all Papyrus variables on the targeted reference. [player-&gt;sv] |
| `ShowViewerStrings` | svs |  |
| `ShowWarning` |  |  |
| `ShowWhoDetectsPlayer` | SWDP | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to display a list of the actors that currently detect the player. |
| `Sin` |  |  |
| `SkipAnim` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `SoundCatMod` | scm | In-game control of sound categories. |
| `SpeakSound` |  |  |
| `SpellHasCastingPerk` |  |  |
| `SpellHasKeyword` |  |  |
| `Sqrt` |  |  |
| `StartAIControlledRobotTest` | SPTP | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Its built-in description reads, "Starts player pathing memory test." |
| `StartAllQuests` | saq | Starts all quests |
| `StartCannibal` |  |  |
| `StartCombat` |  |  |
| `StartConversation` |  | Start a conversation [Bob.StartConversation Joe, SecretTopic] |
| `StartMasterFileSeekData` |  |  |
| `StartMisterSandMan` |  |  |
| `StartPapyrusFormProfile` | StartPFP | Starts profiling Papyrus scripts on a form. |
| `StartPapyrusScriptProfile` | StartPSP | Starts profiling a Papyrus script. |
| `StartQuest` |  |  |
| `StartRadioConversation` |  |  |
| `StartScene` |  |  |
| `StartTrackPlayerDoors` | StartTPD |  |
| `StopCombat` |  |  |
| `StopCombatAlarmOnActor` |  |  |
| `StopLook` |  |  |
| `StopMagicEffectVisuals` | SME |  |
| `StopMagicShaderVisuals` | SMS |  |
| `StopPapyrusFormProfile` | StopPFP | Stops profiling Papyrus scripts on a form. |
| `StopPapyrusScriptProfile` | StopPSP | Stops profiling a Papyrus script. |
| `StopQuest` |  |  |
| `StopReferenceEffect` | sre |  |
| `StopScene` |  |  |
| `StopShaderParticleGeometry` | sspg |  |
| `StopTrackPlayerDoors` | StopTPD |  |
| `StopWaiting` |  |  |
| `Tan` |  |  |
| `TeachWord` |  |  |
| `TestAllCells` | TAC | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It takes a single number as an argument: 0 - stop; 1 - start; 2 - interiors; 3 - current world. |
| `TestCode` |  |  |
| `TestDegrade` |  | degrades the specified number of MB of textures. negative values degrade all possible. (only 360 builds) |
| `TestFadeNodes` | TestFN | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `TestHandleManagerWarnAndKillSDM` | THMWAKS | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Its built-in description reads, "Purely for testing: lists every un-destroyed handle, then destroys it." This may refer to the internal "handle" system used to keep track of objects in the game world. |
| `TestLocalMap` | tlm | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Its built-in description reads, "Simulates the local map. (1 or 0 for FOW on or off)" |
| `TestSeenData` | tsd | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would have displayed the current seen data. |
| `Textures` | tx | Toggle Texture Info |
| `Timing` | FPS | Toggle Timing Info. This function has no implementation and is unused. |
| `ToggleActorMover` | tam | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to toggle actor movement through the pathing system. |
| `ToggleActorsAI` |  |  |
| `ToggleAI` | TAI |  |
| `ToggleAiSchedules` | TAIS |  |
| `ToggleAnimations` | TANIM | Toggles all actor animations |
| `ToggleAnimatorCam` | animcam | Toggles a 3rd-person camera mode designed for animators' ease-of-use |
| `ToggleAudioOverlay` | TAO | Toggle the Audio Debug Overlay. |
| `ToggleBorders` | TB | Show border lines for each cell. |
| `ToggleBoundVisGeom` | tbvg | Toggles bound visualization for a ref |
| `ToggleCastShadows` | tsh |  |
| `ToggleCellNode` | TCN | Toggle 3D for a cell child node: 0 = actor, 1 = marker, 2 = land, 3 = water, 4 = static, 5 = active |
| `ToggleCharControllerShape` | TCCS | Toggle char controller shape type. |
| `ToggleCollision` | TCL | If a reference is targeted, attempts to toggle collision on the reference. Otherwise, toggles a global flag in memory, which disables player collision and gravity but can also break NPC physics and pathing. |
| `ToggleCollisionGeometry` | TCG | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to display collision geometry. |
| `ToggleCombatAI` | tcai | Toggles ALL Combat AI |
| `ToggleCombatDebug` | tcd | Toggles combat debug info |
| `ToggleCombatStats` | TCS |  |
| `ToggleContextOverlay` | TCO | Toggle the Context Overlay. |
| `ToggleControlsDriven` | TC | Toggles controls driven character |
| `ToggleConversations` | TCONV | Toggle conversation stats |
| `ToggleDebugDecal` | TDD | Toggle debug displays for decal creation : 0 = wireframe, 1 = solid, 2 = occlusion query, 3 = transform |
| `ToggleDebugText` | TDT | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ToggleDecalRendering` | TDR | Toggle decal rendering |
| `ToggleDepthBias` | tdb | toggles depth bias for decals on or off |
| `ToggleDetection` | TDETECT |  |
| `ToggleDetectionStats` | tds | Show the detection stats of the current seletected Ref. |
| `ToggleEmotions` | temo | Toggle NPC facial emotions. |
| `ToggleEOFImageSpace` | teofis | Toggles end of frame imagespace effects |
| `ToggleEventLog` | TEL | Show a log of misc. events for the selected debug REFR. |
| `ToggleFlyCam` | tfc | Toggles the Free Fly camera (UFO cam). |
| `ToggleFogOfWar` | TFOW | Turns fog of war on or off. |
| `ToggleFootIK` | tfik |  |
| `ToggleFullHelp` | TFH | Toggle Full Help |
| `ToggleFullScreenMotionBlur` | tfsmb | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to toggle full-screen motion blurring. |
| `ToggleGodMode` | TGM | Toggle God mode |
| `ToggleGrabIK` | tgik | Toggles Grab IK system |
| `ToggleGrass` | TG | Toggle grass display. |
| `ToggleGrassUpdate` | TGU | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ToggleGUIOverlay` | TGO | Toggles the graphical overlay |
| `ToggleHDRDebug` | THD | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to toggle HDR debug textures. |
| `ToggleHeapTracking` | THT | Toggle Heap Tracking |
| `ToggleHighProcess` | THIGHPROCESS |  |
| `ToggleImmortalMode` | TIM | Toggle Immortal mode |
| `ToggleLiteBrite` | tlb | Toggles lite brite render mode. |
| `ToggleLODLand` | TLL |  |
| `ToggleLookIK` | tlik | Toggles Look IK system |
| `ToggleLowProcess` | TLOWPROCESS |  |
| `ToggleMagicStats` | TMS |  |
| `ToggleMapCam` | tmc | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed, it would have toggled a view mode similar to the world map camera. |
| `ToggleMapEffect` | TME |  |
| `ToggleMarkers` | TMK | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed from the game, this command would've toggled visibility of editor markers. |
| `ToggleMaterialGeometry` | TMG | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to toggle the display of material geometry. |
| `ToggleMenus` | TM | Hide all the menus. Used for taking screen shots. |
| `ToggleMiddleHighProcess` | TMHIGHPROCESS |  |
| `ToggleMiddleLowProcess` | TMLOWPROCESS |  |
| `ToggleMotionBlur` | tmb | Toggle Motion Blur for the selected reference |
| `ToggleMotionDriven` | TMD | Toggles motion driven animation |
| `ToggleMovement` | TMOVE | Toggles all actor movement |
| `ToggleMultiboundCheck` | mbc | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to toggle all Multibound check functionality. |
| `ToggleNavMesh` | TNM | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Its built-in description is, "Toggle blocked display." |
| `ToggleNavmeshInfo` | tni | toggle a view mode similar to the map camera and displays navmesh infos |
| `ToggleOcclusion` | tocc | toggle occlusion query for geometry |
| `TogglePapyrusLog` | TPLog | No-op. Before it was removed from the game, this command would've toggled the Papyrus Log Overlay. |
| `TogglePathingInfoFunction` | TPI | Toggle pathing information. |
| `TogglePathLine` | TPL | In release builds of Skyrim, this command is a no-op and does absolutely nothing. In debug builds, it would have toggled a path display. |
| `TogglePoolTracking` | TPT | Toggle Pool Tracking |
| `TogglePrimitives` | TPR | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `ToggleRagdollAnim` | tra | Toggles Ragdoll Anim system |
| `ToggleRefractionDebug` | trd | Toggles refraction debug render texture |
| `Toggles Foot IK system` | SetVel | Sets Velocity on a reference |
| `ToggleSafeZone` | TSZ | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to display the television 85%% safe zone. |
| `ToggleScripts` | TSCR | Turn Script processing on/off |
| `ToggleShadowVolumes` | TSV |  |
| `ToggleSky` | TS |  |
| `ToggleSPUCulling` | tSPUC | toggles the SPU culling on or off |
| `ToggleSPUMovement` | tSPUM | toggles the SPU movement on or off |
| `ToggleSPURenderBatch` | tSPURB | toggles the SPU render batch on or off |
| `ToggleSPUTransformUpdate` | tSPUTU | toggles the SPU transform update on or off |
| `ToggleStairsGeometry` | TSG | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to display stairs geometry. |
| `ToggleTestLight` | TTL | Toggle test light (radius, magnitude). |
| `ToggleTrees` | TT | Turn trees on/off |
| `ToggleVerletDebug` | tvd | In release builds of Skyrim, this command is a no-op and does absolutely nothing. Before it was removed from the game, it may have been used to test physics for the Dawnguard DLC's vampire lord cape, which uses the term "verlet" internally. |
| `ToggleWaterCurrentGeometry` | twcg |  |
| `ToggleWaterRadius` | TWR |  |
| `ToggleWaterSystem` | TWS | Toggles the water system |
| `ToggleWireframe` | TWF | Show the world as wireframe. |
| `TrapUpdate` |  | In release builds of Skyrim, this command is a no-op and does absolutely nothing. |
| `TriggerHitShader` | ths |  |
| `TriggerHUDShudder` | hudsh | Trigger shudder effect on HUD. Params=Intensity/Duration. |
| `TriggerScreenBlood` | tsb |  |
| `UnequipAll` |  |  |
| `UnequipItem` |  |  |
| `UnEquipObject` |  |  |
| `UninstallMemoryTracker` | UMT | Uninstall Memory Tracker |
| `UnLock` |  |  |
| `UnlockWord` |  |  |
| `UnusedFunction1` |  |  |
| `UnusedFunction2` |  |  |
| `UnusedFunction3` |  |  |
| `UnusedFunction4` |  |  |
| `UnusedFunction5` |  |  |
| `UnusedFunction6` |  |  |
| `UpdateLevel` |  | Update the player's level based on current skill usage amounts. |
| `UpdateQuestInstanceGlobal` |  |  |
| `UseWeapon` |  |  |
| `VisualRefPosition` | VRP | In release builds of Skyrim, this command is a no-op and does absolutely nothing. It was originally intended to place an axis object at the position of the selected reference. |
| `Wait` |  |  |
| `WakeUpPC` |  |  |
| `WasteMemory` | wm | Allocates some memory (in MB). |
| `WaterColor` | mwc | Modifies water color |
| `WornApparelHasKeywordCount` |  |  |
| `WornHasKeyword` |  |  |

### Commands (grouped section only)

| Command | Short | Notes |
|---|---|---|
| `Toggle Commands [ edit ]` |  | These commands toggle settings on and off. |
| `animcam` | Toggle animator camera | Toggles a 3rd person camera mode that lets you rotate and zoom the camera around the player without changing the direction the player model is facing. |
| `psb` | Player Spell Book | Gives the character a complete spell book, including the shouts, and unlocks bestial abilities. Dragon souls are still required for shouts. This can crash Skyrim. |
| `s1st` | Shows 1st person model in 3rd person | This only works in 3rd person. It shows your 1st person arms behind your character in 3rd person. You control the 3rd person model, but the 1st person arms mimic your swings. It looks like you're controlling a character that's controlling another character. |
| `sucsm <number>` | Changes the speed of the free-flying camera (UFO cam) | Example: sucsm 50 after typing tfc will allow the camera to move about five times faster than its default speed. The full command name is " SetUFOCamSpeedMult ". |
| `tai` | Toggle AI | Toggles AI (Artificial Intelligence) processing off or on. This command is targeted ; if no actor is selected it will turn off/on AI processing globally. |
| `tb` | Toggle Borders | Toggles cell border visibility. Borders appear as a thin white line on the terrain. |
| `tc` | Toggle controls driven | If used when highlighting an NPC, will transfer control to said NPC, but any command input will be passed in addition to the player unless player.tc is used to remove control. |
| `tcai` | Toggle Combat AI | Toggles Combat AI processing off or on. |
| `tcl` | Toggle collision (clipping, noclip) | Essentially, you can fly. Point in a direction and move wherever you want. You can also move through buildings and even the landscape. This command is targeted ; if no actor is selected it will turn off collision for the player while keeping other actors stuck in place. It is possible to deselect any target reference by double clicking the same object or area in the landscape, which will cause "tcl" to default itself to target the player. |
| `tdetect` | Toggle AI Detection | Disables and enables AI detection, meaning if it is toggled off, NPCs won't be able to "see" you, or anyone else, even if you're right in front of them or attacking them. Note: NPCs will still react to you and turn hostile if you unsuccessfully try to pickpocket them. |
| `teofis` | Toggle End-Of-Frame ImageSpace | Disables blur, contrast adjustment, fades back in from a black screen, and a few other things. Will give a huge frame rate boost on "weak" video cards, at the expense of some prettiness. |
| `tfc <1>` | Freeflying camera | Sets your controls to move the camera around, instead of the player. Use with 3rd person view to get a good look at your character. Adding the "1" tag at the end freezes all the environment, but still allows you to move around with the camera. |
| `tfow` | Toggle Fog of War | Despite the name, this simply disables the local map, leaving the player and door markers on a black void. Has no effect on the world map. Note: There seems to be a bug when activating this when mining or woodcutting that causes your character to disappear and not be able to attack or go in to third person. Loading a previous save before this happened seems to fix this. |
| `tg` | Toggle grass | Toggles display of grass. |
| `tgm` | Toggle god mode | No damage taken, no magicka consumed, no stamina used, no encumbrance, unlimited arrows, no shout cooldown. You can only use this on yourself. Note: God mode will not protect you from scripted damage, such as that from lightning in the Soul Cairn , or damaging light or darkness in Twilight Sepulcher and Apocrypha , respectively. It also will not prevent you from contracting a disease . |
| `tim` | Toggle immortal mode | Everything behaves as normal except you cannot die as a result of being reduced to 0 health. You can only use this on yourself. If you are decapitated or bitten and thrown by a dragon while using this, it can have some quite frustrating results (e.g. you will walk around with your head cut off). These effects can be avoided by setting the character as essential. |
| `tll` | Toggle LOD | Hides/shows all LOD meshes, the lower-quality versions of faraway objects and land. Functionally looks as if draw distance has been dramatically reduced, with a similarly dramatic gain in performance. Will have no effect indoors. May also help deal with bugs related to LOD. |
| `tm` | Toggle menus (HUD) | "Menus" refers to the Heads-Up Display (HUD) on the screen: the health/magicka/fatigue meters, your current weapon and spell, the compass, etc. This also removes the cross-hair if it's present. This command is useful for taking screenshots without all the clutter. Note: the tm command will toggle off ALL menus, including the console menu itself! To avoid confusion: Press ~. Type 'tm' and press ENTER. At this point, your console is still open but you cannot see it! Press ~ again to close it. When you wish to toggle menus on again, press ~ to open the console (you will not see anything, but the game action will pause). Type 'tm' and press ENTER. Also see csb . |
| `tmm <show?>(,<discovered?>,<includehidden?>)` | Show/hide all map markers | &lt;show?&gt; should be 1 to show all markers, or 0 to hide all markers. Hiding markers hides all markers - including the city markers that are automatically visible at the beginning of the game. When adding markers, the 2nd parameter &lt;discovered?&gt; determines if the ones you add are set as discovered (1, default) or not (0), and the 3rd parameter &lt;includehidden?&gt; is all (1) or all but hidden (0,default) (e.g., to add all undiscovered markers without fast travel, enter tmm 1,0,0 ). |
| `tmove` | Toggle Player Movement | Toggles ability of player to move. |
| `ts` | Toggle sky | Toggles display of the sky. |
| `tscr` | Toggle script processing. | Toggles script processing off or on globally. |
| `tt` | Toggle trees | Toggles display of trees. |
| `twf` | Toggle wireframe | Shows wireframe in red or opaque. |
| `tws` | Toggle water system | Toggles display of water (display underwater remains unchanged). |
| `Targeted Commands [ edit ]` |  | These commands require a target reference. Select one with the mouse in the console, use the prid command, prefix the command with player to target the player character or prefix the command with a RefID to target something else. |
| `xx004290` | PotentialChildrenFaction | Gives the NPC child necessary dialogue to be adopted. (May not always work, some children will disappear all day and just sleep at your home.) xx = Hearthfire loading order number |

### Appendix — reference form-IDs carried in grouped-section tables

| ID | Note |
|---|---|
| `0005C84D` | PotentialFollowerFaction Gives the NPC all necessary dialogue to be selected as a new follower. |
| `00019809` | PotentialMarriageFaction Gives the NPC all necessary dialogue to be available as a spouse. (Will not work with all races or NPCs with unique voices.) |
| `0005A1A4` | Player Ally Faction Will turn the selected NPC into a friendly character. |
| `000E0CD9` | Bandit Ally Faction If used on the player, most bandits will no longer attack. |
| `000E0CDA` | Warlock Ally Faction If used on the player, most warlocks and necromancers will no longer attack. |
| `000E0CDB` | Draugr Ally Faction If used on the player, most draugr will no longer attack. |

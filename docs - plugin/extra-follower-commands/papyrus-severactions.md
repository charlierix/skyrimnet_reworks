# SeverActions — Papyrus Scripts and YAML Action Cross-Reference

> Source: `sources/SeverActions-4.9.2/` — **69 scripts** in `00 Core` and `Severs Hearth` (3528 function declarations), plus the **146** shipped action YAMLs mapped to their implementing scripts.
> Siblings: [papyrus-vanilla-api.md](./papyrus-vanilla-api.md) · [papyrus-skyrimnetapi.md](./papyrus-skyrimnetapi.md) · [papyrus-ostimnet.md](./papyrus-ostimnet.md) · [skyrim-console-commands.md](./skyrim-console-commands.md)
> Parents: [../extra-follower-commands.md](../extra-follower-commands.md) · [../looped-agent.md](../looped-agent.md) · [../README.md](../README.md)

Kept as its own doc per the merge rule: a distinct mod API — the callable action surface that extra follower commands either wrap, extend, or must not collide with. `SeverActionsNative.psc`, `SeverActionsNativeExt.psc` and `SeverActionsNativeExt2.psc` are Papyrus stubs implemented in `SeverActionsNative.dll`; YAML eligibility rules using its custom decorators fail closed when the DLL is missing, so YAML and DLL ship together. Third-party scripts under `Patches/` are excluded.

## YAML action → script/function cross-reference

Every shipped action YAML, one row per action name; `Area` is the FOMOD module folder under `Actions/`:

| Area | Action | Script | Function |
|---|---|---|---|
| Adult-OSLAroused | Arousal | - | - |
| Adult-OSLAroused | ModifyArousal | SeverActions_Arousal | ModifyArousal_Execute |
| Adult-SLOAroused | ArousalSLO | - | - |
| Adult-SLOAroused | ModifyArousalSLO | SeverActions_SLOArousal | ModifyArousal_Execute |
| Ambush | AmbushStandoff | - | - |
| Ambush | ThugAttack | SeverActions_Ambush | ThugAttack_Execute |
| Ambush | ThugStandDown | SeverActions_Ambush | ThugStandDown_Execute |
| Arrest | AcceptEscortPlea | SeverActions_Arrest | AcceptEscortPlea_Internal |
| Arrest | AcceptPersuasion | SeverActions_ArrestPlayer | AcceptPersuasion_Internal |
| Arrest | AddBountyToNPC | SeverActions_ArrestBounty | AddBountyToNPC_Internal |
| Arrest | AddBountyToPlayer | SeverActions_ArrestBounty | AddBountyToPlayer_Internal |
| Arrest | AppealDuringEscort | SeverActions_Arrest | AppealDuringEscort_Internal |
| Arrest | Arrest | - | - |
| Arrest | ArrestNPC | SeverActions_Arrest | ArrestNPC_Internal |
| Arrest | ArrestPlayer | SeverActions_ArrestPlayer | ArrestPlayer_Internal |
| Arrest | DispatchGuardToArrest | SeverActions_Arrest | DispatchGuardToArrest_Execute |
| Arrest | DispatchGuardToHome | SeverActions_Arrest | DispatchGuardToHome_Execute |
| Arrest | DropTheCharge | SeverActions_ArrestPlayer | DropTheCharge_Internal |
| Arrest | FreeFromJail | SeverActions_Arrest | FreeNPC_Internal |
| Arrest | GoQuietly | SeverActions_ArrestPlayer | GoQuietly_Internal |
| Arrest | OrderArrest | SeverActions_Arrest | OrderArrest_Execute |
| Arrest | OrderJailed | SeverActions_ArrestJudgment | OrderJailed_Execute |
| Arrest | OrderRelease | SeverActions_ArrestJudgment | OrderRelease_Execute |
| Arrest | PardonPrisoner | SeverActions_Arrest | PardonPrisoner_Internal |
| Arrest | PayNpcBountyToGuard | SeverActions_ArrestBounty | PayNpcBountyToGuard_Internal |
| Arrest | PayOffCharge | SeverActions_ArrestPlayer | PayOffCharge_Internal |
| Arrest | PressTheCharge | SeverActions_ArrestPlayer | PressTheCharge_Internal |
| Arrest | RefuseArrest | SeverActions_ArrestPlayer | RefuseArrest_Internal |
| Arrest | RejectEscortPlea | SeverActions_Arrest | RejectEscortPlea_Internal |
| Arrest | RejectPersuasion | SeverActions_ArrestPlayer | RejectPersuasion_Internal |
| Arrest | TakeThemIn | SeverActions_ArrestPlayer | TakeThemIn_Internal |
| Brawl | AcceptBrawl | SeverActions_Brawl | AcceptBrawl_Execute |
| Brawl | Brawl | - | - |
| Brawl | ChallengeBrawl | SeverActions_Brawl | ChallengeBrawl_Execute |
| Brawl | DeclineBrawl | SeverActions_Brawl | DeclineBrawl_Execute |
| Brawl | ForfeitBrawl | SeverActions_Brawl | ForfeitBrawl_Execute |
| Combat | AttackTarget | SeverActions_Combat | AttackTarget_Execute |
| Combat | CampChallenge | - | - |
| Combat | CeaseFighting | SeverActions_Combat | CeaseFire_Execute |
| Combat | Combat | - | - |
| Combat | LetThemPass | SeverActions_Combat | LetThemPass_Execute |
| Combat | RunThemOff | SeverActions_Combat | RunThemOff_Execute |
| Combat | TendWound | SeverActions_Combat | TendWound |
| Combat | Yield | SeverActions_Combat | Yield_Execute |
| Crafting | BrewPotion | SeverActions_Crafting | BrewPotion_Internal |
| Crafting | CollectCommission | SeverActions_Crafting | CollectCommission_Internal |
| Crafting | CommissionItem | SeverActions_Crafting | CommissionItem_Internal |
| Crafting | CookMeal | SeverActions_Crafting | CookMeal_Internal |
| Crafting | CraftItem | SeverActions_Crafting | CraftItem_Internal |
| Crafting | Crafting | - | - |
| Economy | AddToDebt | SeverActions_Debt | AddToDebt_Execute |
| Economy | BuyItem | SeverActions_Currency | BuyItem_Execute |
| Economy | CollectPayment | SeverActions_Currency | CollectPayment_Execute |
| Economy | CreateDebt | SeverActions_Debt | CreateDebt_Execute |
| Economy | CreateRecurringDebt | SeverActions_Debt | CreateRecurringDebt_Execute |
| Economy | Economy | - | - |
| Economy | ExtortGold | SeverActions_Currency | ExtortGold_Execute |
| Economy | ForgiveDebt | SeverActions_Debt | ForgiveDebt_Execute |
| Economy | GiveGold | SeverActions_Currency | GiveGold_Execute |
| Economy | ReduceDebt | SeverActions_Debt | ReduceDebt_Execute |
| Economy | RepayDebt | SeverActions_Currency | RepayDebt_Execute |
| Economy | SellItem | SeverActions_Currency | SellItem_Execute |
| Enterprises | BrushOffRetainer | SeverActions_Enterprises | BrushOffRetainer |
| Enterprises | CollectAuthorizedTaxes | SeverActions_Enterprises | CollectAuthorizedTaxes |
| Enterprises | CollectFromRetainer | SeverActions_Enterprises | CollectFromRetainer |
| Enterprises | CollectFromSteward | SeverActions_Enterprises | CollectFromSteward |
| Enterprises | DismissRetainer | SeverActions_Enterprises | DismissRetainer |
| Enterprises | DismissSteward | SeverActions_Enterprises | DismissSteward |
| Enterprises | Employment | - | - |
| Enterprises | ForgiveLoan | SeverActions_Enterprises | ForgiveLoan |
| Enterprises | GrantLoan | SeverActions_Enterprises | GrantLoan |
| Enterprises | GrantRetainerRaise | SeverActions_Enterprises | GrantRetainerRaise |
| Enterprises | GrantTaxRelief | SeverActions_Enterprises | GrantTaxRelief |
| Enterprises | HireRetainer | SeverActions_Enterprises | HireRetainer |
| Enterprises | HireSteward | SeverActions_Enterprises | HireSteward |
| Enterprises | NegotiateTerms | SeverActions_Enterprises | NegotiateTerms |
| Enterprises | PayArrears | SeverActions_Enterprises | PayArrears |
| Enterprises | PressTheDemand | SeverActions_Enterprises | PressTheDemand |
| Enterprises | RaiseHoldTaxes | SeverActions_Enterprises | RaiseHoldTaxes |
| Enterprises | ReassureRetainer | SeverActions_Enterprises | ReassureRetainer |
| Enterprises | RefuseLoan | SeverActions_Enterprises | RefuseLoan |
| Enterprises | Taxes | - | - |
| Enterprises-Camps | MusterCamp | SeverActions_Enterprises | MusterCamp |
| Enterprises-Camps | OutlawCamp | - | - |
| Enterprises-Camps | RecruitLeaderlessCamp | SeverActions_Enterprises | RecruitLeaderlessCamp |
| Enterprises-Camps | ReleaseCampFromService | SeverActions_Enterprises | ReleaseCampFromService |
| Enterprises-Camps | RenounceCampOath | SeverActions_Enterprises | RenounceCampOath |
| Enterprises-Camps | SendCampHome | SeverActions_Enterprises | SendCampHome |
| Enterprises-Camps | SwearCampToPlayer | SeverActions_Enterprises | SwearCampToPlayer |
| FollowWait | ResumeFollowing | SeverActions_FollowerManager | CompanionFollowWith |
| FollowWait | WaitForPlayerHere | SeverActions_FollowerManager | CompanionWaitWith |
| FollowWait-Casual | StartFollowing | SeverActions_Follow | TagAlong_Execute |
| FollowWait-Casual | StopFollowing | SeverActions_Follow | StopFollowing |
| FollowWait-Casual | TagAlong | - | - |
| Followers | Companionship | - | - |
| Followers | DeclineCompanionRequest | SeverActions_FollowerManager | DeclineCompanionRequest |
| Followers | DismissFollower | SeverActions_FollowerManager | DismissCompanion |
| Followers | FollowerLeaves | SeverActions_FollowerManager | FollowerLeaves |
| Followers | SetCompanion | SeverActions_FollowerManager | RegisterFollower |
| Furniture | Furniture | - | - |
| Furniture | SitOrLayDown | SeverActions_Furniture | UseFurniture_Execute |
| Homes | AssignHome | SeverActions_FollowerManager | AssignHome |
| Homes | AttendSomeone | SeverActions_FollowerManager | AttendSomeone_Execute |
| Homes | StopAttending | SeverActions_FollowerManager | StopAttending_Execute |
| Items | BringItem | SeverActions_Loot | BringItem_Execute |
| Items | GiveItem | SeverActions_Loot | GiveItem_Execute |
| Items | Items | - | - |
| Items | LootContainer | SeverActions_Loot | LootContainer_Execute |
| Items | LootCorpse | SeverActions_Loot | LootCorpse_Execute |
| Items | PickUpItem | SeverActions_Loot | PickUpItem_Execute |
| Items | ReadBook | SeverActions_Loot | ReadBook_Execute |
| Items | SearchContainer | SeverActions_Loot | SearchContainer_Execute |
| Items | SearchCorpse | SeverActions_Loot | SearchCorpse_Execute |
| Items | StopReading | SeverActions_Loot | StopReading_Execute |
| Items | TakeItem | SeverActions_Loot | TakeItem_Execute |
| Items | UseItem | SeverActions_Loot | UseItem_Execute |
| Kidnap | Captives | - | - |
| Kidnap | ReleaseCaptive | SeverActions_Kidnap | ReleaseCaptive |
| Kidnap | RestrainNPC | SeverActions_Kidnap | RestrainNPC |
| Kidnap | TieCaptiveToFurniture | SeverActions_Kidnap | TieCaptiveToFurniture |
| Kidnap-Companion | DemandRansom | SeverActions_Kidnap | DemandRansom |
| Kidnap-Companion | InterrogateCaptive | SeverActions_Kidnap | InterrogateCaptive |
| Kidnap-Companion | KidnapNPC | SeverActions_Kidnap | KidnapNPC |
| Kidnap-Companion | MoveCaptive | SeverActions_Kidnap | MoveCaptive |
| Kidnap-Companion | UntieCaptive | SeverActions_Kidnap | UntieCaptive |
| Magic | CastSpell | SeverActions_SpellCast | CastSpell_Execute |
| Magic | LearnSpell | SeverActions_SpellTeach | learnspell |
| Magic | Magic | - | - |
| Magic | StudySpellTome | SeverActions_SpellTeach | StudySpellTome |
| Magic | TeachShout | SeverActions_SpellTeach | TeachShout |
| Magic | TeachSpell | SeverActions_SpellTeach | TeachSpell |
| Magic | TeachSpellTo | SeverActions_SpellTeach | TeachSpellTo |
| Outfit | ApplyOutfitPreset | SeverActions_Outfit | ApplyOutfitPreset_Execute |
| Outfit | ClearSituationOutfit | SeverActions_Outfit | ClearSituationPreset_Execute |
| Outfit | EquipArmor | SeverActions_Outfit | EquipMultipleItems_Execute |
| Outfit | GetDressed | SeverActions_Outfit | Dress_Execute |
| Outfit | Outfit | - | - |
| Outfit | SaveOutfitPreset | SeverActions_Outfit | SaveOutfitPreset_Execute |
| Outfit | SetSituationOutfit | SeverActions_Outfit | SetSituationPreset_Execute |
| Outfit | Undress | SeverActions_Outfit | Undress_Execute |
| Outfit | UnequipArmor | SeverActions_Outfit | UnequipMultipleItems_Execute |
| Property | TransferOwnership | SeverActions_Property | TransferOwnership |
| Travel | CancelTravel | SeverActions_Travel | CancelTravel |
| Travel | ChangeTravelSpeed | SeverActions_Travel | SetTravelSpeedNatural |
| Travel | Journeys | - | - |
| Travel | TravelToPlace | SeverActions_Travel | TravelToPlaceWith |

Category-style YAMLs (no quest/script/function trio, e.g. the Arousal and Furniture category headers) show dashes; their concrete sibling actions carry the calls.

## SeverActionsNative (446)

| Signature | Flags | Doc |
|---|---|---|
| `String GetPluginVersion()` | native/global |  |
| `String StringToLower(String text)` | native/global | Version string of the native plugin. === STRING UTILITIES === |
| `Int HexToInt(String hexString)` | native/global | Lowercase copy of text. |
| `String TrimString(String text)` | native/global | Parse a hex string, with or without "0x" ("0x12EB7" or "12EB7"). |
| `String EscapeJsonString(String text)` | native/global | text without leading and trailing whitespace. |
| `Bool StringContains(String haystack, String needle)` | native/global | Escape quotes, backslashes and control characters for a JSON string. |
| `Bool StringEquals(String a, String b)` | native/global | Case-insensitive substring test. |
| `Form FindItemByName(Actor akActor, String itemName)` | native/global | Case-insensitive equality. === INVENTORY === |
| `Form FindItemInContainer(ObjectReference akContainer, String itemName)` | native/global |  |
| `Bool ActorHasItemByName(Actor akActor, String itemName)` | native/global | The same match in a container, base names only. |
| `Form FindWornItemByName(Actor akActor, String itemName)` | native/global | True if akActor holds an item matching itemName. |
| `Int GetFormGoldValue(Form akForm)` | native/global | Worn armor or equipped weapon whose name (a player-given one included) matches itemName, or None. |
| `Int GetInventoryItemCount(ObjectReference akContainer)` | native/global | Gold value of a form of any type. |
| `Bool IsConsumable(Form akForm)` | native/global | Number of distinct item types in akContainer. |
| `Bool IsFood(Form akForm)` | native/global | True for any potion, food, drink, poison or ingredient. |
| `Bool IsPoison(Form akForm)` | native/global | True if akForm is food. |
| `Bool IsGoldName(String itemName)` | native/global | True if akForm is a poison. |
| `Form[] FindValuableItems(ObjectReference akContainer, Int minValue = 50)` | native/global |  |
| `Int ProcessLoot(Actor akActor, ObjectReference akSource, String itemsToTake, Int maxItems = 30)` | native/global | Items in akContainer worth at least minValue gold. |
| `String GetLastLootDescription()` | native/global |  |
| `Form GetLastLootedForm()` | native/global | Description of the last ProcessLoot transfer (e.g. "Iron Sword, Gold x12"). |
| `Int GetLastLootedCount()` | native/global | Last form ProcessLoot moved (one slot), or None if the last call moved nothing. |
| `ObjectReference GetMerchantContainer(Actor akMerchant)` | native/global | Count of the last form moved by ProcessLoot. |
| `ObjectReference FindNearbyItemOfType(Actor akActor, String itemType, Float radius = 1000.0)` | native/global | Merchant chest of akMerchant's first vendor faction, or None. Cached 5 s per actor. === NEARBY SEARCH === |
| `ObjectReference FindNearbyContainer(Actor akActor, String containerType, Float radius = 1000.0)` | native/global | Nearest pickupable item within radius matching itemType, or None. |
| `ObjectReference FindNearbyForge(Actor akActor, Float radius = 2000.0)` | native/global | Nearest container matching containerType; "" or "any" = any container with items. |
| `String GetDirectionString(Actor akActor, ObjectReference akTarget)` | native/global | Nearest forge / smithing station. |
| `ObjectReference FindSuspiciousItem(Actor akActor, Float radius = 1000.0)` | native/global | Where akTarget is from akActor: "ahead", "to the right", "to the left" or "behind". |
| `Form GenerateContextualEvidence(Actor akTargetNPC)` | native/global | Nearest suspicious item within radius (crime investigation). |
| `Form GenerateEvidenceForReason(String reason, Actor akTargetNPC)` | native/global | An evidence form suited to akTargetNPC. |
| `Int FindSearchContainers(Actor akGuard, Float radius = 3000.0)` | native/global | An evidence form for a crime reason, targeting akTargetNPC. === HOME SEARCH & EVIDENCE === |
| `ObjectReference GetSearchContainer(Int index)` | native/global |  |
| `String GetContainerDescription(ObjectReference akContainer)` | native/global | Container at index from the last FindSearchContainers. |
| `Form ScanContainerForEvidence(ObjectReference akContainer, String crimeCategory)` | native/global | The last search's description of a container (e.g. "a chest near the bed"), else "a <name>". |
| `PlantEvidenceInContainer(ObjectReference akContainer, Form akItem, Int count = 1)` | native/global | Most suspicious item in akContainer for crimeCategory (finds player-planted evidence), or None. |
| `RemoveEvidenceFromContainer(ObjectReference akContainer, Actor akGuard, Form akItem, Int count = 1)` | native/global | Put an evidence item into a container for the guard to find. |
| `Int ScoreEvidenceQuality(Form akItem, ObjectReference akContainer, String crimeReason)` | native/global | Move evidence from a container into the guard's inventory (destroyed when akGuard is None). |
| `String SelectEvidenceFromPool(String reason, Actor akTargetNPC)` | native/global |  |
| `Int GetEvidenceCount()` | native/global |  |
| `Form GetEvidenceAtIndex(Int index)` | native/global | Number of items the last SelectEvidenceFromPool picked. |
| `Bool RegisterFurnitureUser(Actor akActor, Package akPackage, ObjectReference akFurniture, Keyword akLinkedRefKeyword, Float autoStandDistance = 500.0)` | native/global | Evidence form at index from the last SelectEvidenceFromPool. === FURNITURE MANAGER === |
| `UnregisterFurnitureUser(Actor akActor)` | native/global |  |
| `ForceAllFurnitureUsersStandUp()` | native/global | Unregister akActor (they stood up normally). |
| `Bool IsFurnitureUserRegistered(Actor akActor)` | native/global | Clear the registry and send cleanup for every registered actor. |
| `Float GetDefaultAutoStandDistance()` | native/global | True if akActor is registered. |
| `SetDefaultAutoStandDistance(Float distance)` | native/global | The auto-stand distance every registered user is checked against. |
| `ObjectReference FindFurnitureByFormID(String formIdStr, Actor nearActor)` | native/global |  |
| `Int GetFurnitureUserCount()` | native/global |  |
| `ObjectReference GetFactionJailMarker(Faction akFaction)` | native/global | Number of registered furniture users. === CRIME FACTION DATA === |
| `ObjectReference GetFactionWaitMarker(Faction akFaction)` | native/global | Interior jail marker of a crime faction (where prisoners are sent), or None. |
| `ObjectReference GetFactionStolenGoodsContainer(Faction akFaction)` | native/global | Exterior jail marker (where the released appear), or None. |
| `ObjectReference GetFactionPlayerInventoryContainer(Faction akFaction)` | native/global | Stolen-goods container of a crime faction, or None. |
| `Outfit GetFactionJailOutfit(Faction akFaction)` | native/global | Container a crime faction holds the player's inventory in, or None. |
| `Bool IsRecipeDBLoaded()` | native/global | Jail outfit of a crime faction, or None. === RECIPE DATABASE (smithing, cooking, smelting) === |
| `Form FindSmithingRecipe(String itemName)` | native/global | True once the recipe database is loaded. |
| `Form FindCookingRecipe(String itemName)` | native/global | Smithing recipe result by item name (case-insensitive). |
| `Bool IsOvenRecipe(String itemName)` | native/global | Cooking recipe result by item name (case-insensitive). |
| `String GetRecipeDBStats()` | native/global | True if the cooking recipe needs a Hearthfire oven (BYOHCraftingOven), not a cooking pot. |
| `Bool IsAlchemyDBLoaded()` | native/global | Recipe database counts (smithing / cooking / smelting). === ALCHEMY DATABASE === |
| `Potion FindPotion(String itemName)` | native/global | True once the alchemy database is loaded. |
| `Potion FindPoison(String itemName)` | native/global | Potion by name. |
| `String GetAlchemyDBStats()` | native/global | Poison by name. |
| `ObjectReference FindNearbyCookingPot(Actor akActor, Float radius = 2000.0)` | native/global | Alchemy database counts (potions / poisons). === NEARBY WORKSTATIONS === |
| `ObjectReference FindNearbyOven(Actor akActor, Float radius = 2000.0)` | native/global | Nearest cooking pot / spit within radius. |
| `ObjectReference FindNearbyAlchemyLab(Actor akActor, Float radius = 2000.0)` | native/global | Nearest Hearthfire oven (BYOHCraftingOven) within radius, for the baked goods IsOvenRecipe names. |
| `Bool RegisterSandboxUser(Actor akActor, Package akPackage, Float autoStandDistance = 500.0)` | native/global | Nearest alchemy lab within radius. === SANDBOX MANAGER === |
| `UnregisterSandboxUser(Actor akActor)` | native/global |  |
| `ForceAllSandboxUsersStop()` | native/global | Unregister akActor. |
| `Bool IsSandboxUserRegistered(Actor akActor)` | native/global | Clear the registry and send cleanup for every registered actor. |
| `Int GetSandboxUserCount()` | native/global | True if akActor is registered. |
| `SetDialogueAnimEnabled(Bool enabled)` | native/global | Number of registered sandbox users. === DIALOGUE ANIMATION === |
| `Bool IsDialogueAnimEnabled()` | native/global | Enable or disable dialogue animations. |
| `Bool Survival_StartTracking(Actor akActor)` | native/global | True if dialogue animations are enabled. === SURVIVAL === --- Follower Tracking --- |
| `Survival_StopTracking(Actor akActor)` | native/global | Start tracking akActor's survival needs; true on success. |
| `Bool Survival_IsTracked(Actor akActor)` | native/global | Stop tracking akActor. |
| `Int Survival_GetTrackedCount()` | native/global | True if akActor is tracked. |
| `Actor[] Survival_GetTrackedFollowers()` | native/global | Number of tracked actors. |
| `Actor[] Survival_GetCurrentFollowers()` | native/global | Every tracked actor. |
| `Bool Survival_IsFoodItem(Form akForm)` | native/global | --- Food Detection --- |
| `Int Survival_GetFoodRestoreValue(Form akForm)` | native/global | True if akForm is food. |
| `Float Survival_GetWeatherColdFactor()` | native/global | Restore value of a food item. --- Weather & Cold --- |
| `Int Survival_GetWeatherClassification()` | native/global | Current weather's cold factor (0.0 warm to 1.0 freezing). |
| `Bool Survival_IsSnowingWeather()` | native/global | Current weather: 0 clear or none, 1 cloudy, 2 rain, 3 snow. |
| `Bool Survival_IsInColdRegion(Actor akActor)` | native/global | True if it is snowing. |
| `Float Survival_CalculateColdExposure(Actor akActor)` | native/global | True in a cold region (Winterhold, the Pale, ...). |
| `Float Survival_GetArmorWarmthFactor(Actor akActor)` | native/global | Cold exposure (0.0 to 1.0) from akActor's surroundings, less what akActor wears. |
| `Bool Survival_IsNearHeatSource(Actor akActor, Float radius = 512.0)` | native/global | Warmth of what akActor wears, 0.0 to 1.0, where 1.0 = a full set of Survival Mode warm gear (a lit torch and warming food included). --- Heat Sources (akActo... |
| `Float Survival_GetDistanceToNearestHeatSource(Actor akActor, Float maxRadius = 512.0)` | native/global | True within radius of a heat source. |
| `Bool Survival_IsNearCampfire(Actor akActor, Float radius = 512.0)` | native/global | Distance to the nearest heat source, or -1.0 if none is within maxRadius. |
| `Bool Survival_IsNearForge(Actor akActor, Float radius = 512.0)` | native/global | True within radius of a campfire. |
| `Bool Survival_IsNearHearth(Actor akActor, Float radius = 512.0)` | native/global | True within radius of a forge. |
| `Bool Survival_IsInWarmInterior(Actor akActor)` | native/global | True within radius of a hearth / fireplace. |
| `Float Survival_GetLastAteTime(Actor akActor)` | native/global | True in a warm interior (heat sources included). --- Per-actor need state (times in Survival_GetGameTimeInSeconds units) --- |
| `Survival_SetLastAteTime(Actor akActor, Float gameTime)` | native/global | Game time akActor last ate. |
| `Float Survival_GetLastSleptTime(Actor akActor)` | native/global | Set the game time akActor last ate. |
| `Survival_SetLastSleptTime(Actor akActor, Float gameTime)` | native/global | Game time akActor last slept. |
| `Float Survival_GetLastWarmedTime(Actor akActor)` | native/global | Set the game time akActor last slept. |
| `Survival_SetLastWarmedTime(Actor akActor, Float gameTime)` | native/global | Game time akActor was last warmed. |
| `Int Survival_GetHungerLevel(Actor akActor)` | native/global | Set the game time akActor was last warmed. |
| `Survival_SetHungerLevel(Actor akActor, Int level)` | native/global | Hunger level (0 = full, higher = hungrier). |
| `Int Survival_GetFatigueLevel(Actor akActor)` | native/global | Set the hunger level. |
| `Survival_SetFatigueLevel(Actor akActor, Int level)` | native/global | Fatigue level (0 = rested, higher = more tired). |
| `Int Survival_GetColdLevel(Actor akActor)` | native/global | Set the fatigue level. |
| `Survival_SetColdLevel(Actor akActor, Int level)` | native/global | Cold level (0 = warm, higher = colder). |
| `Survival_ClearActorData(Actor akActor)` | native/global | Set the cold level. |
| `Float Survival_GetGameTimeInSeconds()` | native/global | Clear all of akActor's survival data. --- Utility --- |
| `Bool FM_Initialize()` | native/global | Current game time as game hours x 3631 (the scripts' SECONDS_PER_GAME_HOUR, not 3600). === FERTILITY MODE BRIDGE === |
| `Bool FM_IsInstalled()` | native/global | Initialize the Fertility Mode bridge; true if Fertility Mode is available. |
| `FM_RefreshCache()` | native/global | True if Fertility Mode is installed. |
| `FM_ClearActorData(Actor akActor)` | native/global | Refresh the fertility cache from game data. |
| `FM_ClearAllCache()` | native/global | Clear akActor's cached fertility data. |
| `Int FM_GetCachedActorCount()` | native/global | Clear all cached fertility data. |
| `FM_SetActorData(Actor akActor, Float lastConception, Float lastBirth, Float babyAdded, Float lastOvulation, Float lastGameHours, Int lastGameHoursDelta, String currentFather)` | native/global | Number of actors with cached fertility data. |
| `String FM_GetFertilityState(Actor akActor)` | native/global | Push an actor's fertility data to the native cache the decorators read. |
| `String FM_GetFertilityFather(Actor akActor)` | native/global | Fertility state string. |
| `String FM_GetCycleDay(Actor akActor)` | native/global | Father's name for a pregnant actor. |
| `String FM_GetPregnantDays(Actor akActor)` | native/global | Current cycle day. |
| `String FM_GetHasBaby(Actor akActor)` | native/global | Days pregnant. |
| `String FM_GetFertilityDataBatch(Actor akActor)` | native/global | Whether akActor has a baby. |
| `Bool IsDBFInstalled()` | native/global | All of the above in one call: "state\|father\|cycleDay\|pregnantDays\|hasBaby". === DYNAMIC BOOK FRAMEWORK (soft dependency; see GetBookText) === |
| `ReloadDBFMappings()` | native/global | True if Dynamic Book Framework is active. The DBF-backed natives are safe to call without it. |
| `Actor FindActorByName(String name)` | native/global | Re-read DBF's INI book mappings, e.g. after DBF's AppendToFile made a book. No-op without DBF. === ACTOR FINDER === The name index is built at kDataLoaded, t... |
| `String GetActorLocationName(Actor akActor)` | native/global |  |
| `ObjectReference FindActorHome(Actor akActor)` | native/global | Name of akActor's current location or cell, or "unknown". |
| `String GetActorHomeCellName(Actor akActor)` | native/global |  |
| `Bool IsActorFinderReady()` | native/global | Home cell name from the home index, or "". |
| `String GetActorIndexedCellName(Actor akActor)` | native/global | True once the name index and the cell mapping are both built. |
| `String GetActorFinderStats()` | native/global | akActor's cell name as stored in the index, or "". |
| `Int GetUnmappedNPCCount()` | native/global | Mapping coverage by source (diagnostic). |
| `ActorFinder_ForceRescan()` | native/global | Number of unique NPCs without a location mapping. |
| `Float[] GetActorLastKnownPosition(Actor akActor)` | native/global | Rebuild the whole actor index (expensive). |
| `String GetActorWorldspaceName(Actor akActor)` | native/global |  |
| `Bool IsActorInExterior(Actor akActor)` | native/global | akActor's worldspace name (live, else from the snapshot); "" in an interior. |
| `Float GetActorSnapshotGameTime(Actor akActor)` | native/global | True in an exterior (live, else from the snapshot). |
| `Bool HasPositionSnapshot(Actor akActor)` | native/global | Game time of akActor's last snapshot, or 0. |
| `Float GetDistanceBetweenActors(Actor actor1, Actor actor2)` | native/global | True if akActor has a snapshot. |
| `Int GetPositionSnapshotCount()` | native/global |  |
| `String GetBookText(Form akForm)` | native/global | Number of stored snapshots. === BOOKS === |
| `Form FindBookInInventory(Actor akActor, String bookName)` | native/global |  |
| `Bool HasBooks(Actor akActor)` | native/global | Book in akActor's inventory matching bookName (case-insensitive partial match), or None. |
| `String ListBooks(Actor akActor)` | native/global | True if akActor carries any book. |
| `SetActorBumpable(Actor akActor, Bool bumpable)` | native/global | Comma-separated names of the books akActor carries. === COLLISION === |
| `Bool IsActorBumpable(Actor akActor)` | native/global | Set whether other actors can bump akActor (false keeps an NPC from being pushed during a scene). |
| `ObjectReference ResolveDestination(Actor akActor, String destination)` | native/global | True if akActor can be bumped. === LOCATION RESOLVER (place names to markers and doors) === |
| `String GetLocationName(String destination)` | native/global | Travel marker for a destination name, resolved in akActor's context, or None. |
| `Bool IsLocationResolverReady()` | native/global | Canonical display name for a destination string. |
| `Int GetLocationCount()` | native/global | True once the resolver is initialized. |
| `String GetLocationResolverStats()` | native/global | Number of locations in the resolver database. |
| `String GetDisambiguatedCellName(Actor akActor)` | native/global | Resolver statistics (diagnostic). |
| `ObjectReference FindDoorToActorCell(Actor akActor)` | native/global | akActor's cell name, with context (e.g. the hold) added when the name is generic. |
| `ObjectReference FindDoorToActorHome(Actor akActor)` | native/global | A door leading into akActor's current cell (to path to them). |
| `ObjectReference FindExitDoorFromCell(Actor akActor)` | native/global | A door leading into akActor's home cell, or None. |
| `ObjectReference FindHomeInteriorMarker(Actor akActor)` | native/global | The door out of akActor's interior cell; None in an exterior. |
| `ObjectReference FindInteriorMarkerForDoor(ObjectReference doorRef, Actor akActor = None)` | native/global | An interior marker in akActor's home cell, or None. |
| `RegisterYieldedActor(Actor akActor, Float originalAggression, Faction surrenderedFaction)` | native/global | The interior marker on the far side of doorRef, or None. === YIELD MONITOR === |
| `UnregisterYieldedActor(Actor akActor)` | native/global |  |
| `Bool IsYieldMonitored(Actor akActor)` | native/global | Stop watching a yielded actor (ReturnToCrime, FullCleanup, dismissal); the aggro radius comes back once no hold needs it. |
| `Int GetYieldHitCount(Actor akActor)` | native/global | True while akActor is watched. |
| `SetYieldHitThreshold(Int threshold)` | native/global | Player hits a watched actor has taken. |
| `Ceasefire_Register(Actor akActor, Float originalAggression)` | native/global | Player hits that break a surrender (default 3, minimum 1). === CEASEFIRE MONITOR === |
| `Ceasefire_Unregister(Actor akActor)` | native/global |  |
| `Bool Ceasefire_IsMonitored(Actor akActor)` | native/global | Stop watching akActor. |
| `Ceasefire_ClearAll()` | native/global | True while akActor is watched. |
| `Actor[] Ceasefire_FindNearbyAllies(Actor akActor, Float radius)` | native/global | Clear all ceasefire tracking. |
| `Float OffScreen_InitTracking(Actor akActor, ObjectReference akDestination, Float minHours, Float maxHours)` | native/global | === OFF-SCREEN TRAVEL ESTIMATE (unloaded NPCs, ~18000 units per game hour) === |
| `Int OffScreen_CheckArrival(Actor akActor, Float currentGameTime)` | native/global |  |
| `OffScreen_StopTracking(Actor akActor)` | native/global | 1 once the estimated arrival has passed (teleport them), else 0. Pass Utility.GetCurrentGameTime(). |
| `Float OffScreen_GetEstimatedArrival(Actor akActor)` | native/global | Stop tracking akActor (dispatch finished or cancelled). |
| `OffScreen_ClearAll()` | native/global | Estimated arrival (game days) of a tracked actor, or 0. |
| `Actor FindNearestGuard(Actor akNearActor, Float searchRadius = 3000.0)` | native/global | Clear all off-screen tracking. === GUARD FINDER === |
| `Actor FindNearestGuardWithLOS(Actor akNearActor, Float searchRadius = 3000.0)` | native/global | Nearest guard within searchRadius of akNearActor, or None. |
| `Bool Native_MoveToNearestNavmesh(ObjectReference akRef, Float minOffset = 0.0)` | native/global |  |
| `Bool Native_IsActorInScene(Actor akActor)` | native/global |  |
| `Int Native_GetActorProcessLevel(Actor akActor)` | native/global |  |
| `Native_SetActorArrested(Actor akActor, Bool arrested)` | native/global |  |
| `Bool Native_IsActorArrested(Actor akActor)` | native/global |  |
| `Native_ArrestSession_Begin(Actor akPrisoner, Actor akGuard, ObjectReference akJailMarker, Faction akCrimeFaction, Int aiState, Int aiDispatchPhase, Int aiFlags)` | native/global | The engine's arrested flag, whoever set it (us, vanilla guards, another mod). === ARREST SESSION STORE ('ARST' cosave) === In-flight arrests keyed by prisone... |
| `Native_ArrestSession_EnsureBegin(Actor akPrisoner, Actor akGuard, ObjectReference akJailMarker, Faction akCrimeFaction, Int aiState, Int aiDispatchPhase, Int aiFlags)` | native/global | Open a session keyed on the prisoner, replacing any existing one. |
| `Native_ArrestSession_UpdateState(Actor akPrisoner, Int aiNewState, Int aiNewDispatchPhase)` | native/global |  |
| `Native_ArrestSession_End(Actor akPrisoner)` | native/global |  |
| `Native_ArrestSession_EndAll()` | native/global | Close the prisoner's session. Idempotent. |
| `Bool Native_ArrestSession_HasSession(Actor akPrisoner)` | native/global | Close every session (new game, full cleanup). |
| `Bool Native_ArrestSession_IsActorInArrest(Actor akActor)` | native/global | True if the prisoner has a session. |
| `Int Native_ArrestSession_GetCount()` | native/global |  |
| `Int Native_ArrestSession_GetState(Actor akPrisoner)` | native/global | Number of active sessions. |
| `Float Native_ArrestSession_GetAgeHours(Actor akPrisoner)` | native/global | The prisoner's session state (1-9), or 0 without a session. |
| `Native_ArrestSession_CaptureAVs(Actor akPrisoner, Float afAggression, Float afConfidence)` | native/global | Game hours since the session began, or 0. |
| `Float Native_ArrestSession_GetOrigAggression(Actor akPrisoner)` | native/global |  |
| `Float Native_ArrestSession_GetOrigConfidence(Actor akPrisoner)` | native/global | The captured pre-arrest Aggression, or -1.0 without a session or a capture. |
| `Native_Persuasion_Begin(Actor akGuard, Actor akPlayer, Float afTimeLimitSec, Float afDistanceLimit)` | native/global | The captured pre-arrest Confidence, or -1.0 without a session or a capture. === PERSUASION MONITOR === Once a real second checks each open persuasion window ... |
| `Native_Persuasion_End()` | native/global |  |
| `Bool Native_Persuasion_IsActive()` | native/global |  |
| `Native_BrawlChallenge_Begin(Actor akChallenger, Actor akTarget, Float afTimeLimitSec, Float afDistanceLimit)` | native/global | True while any persuasion window is open. Diagnostic: Papyrus's InPersuasionMode is canonical. === BRAWL CHALLENGE MONITOR === Pending NPC<->NPC challenges, ... |
| `Native_BrawlChallenge_End(Actor akChallenger)` | native/global | Start a pending challenge (SeverActions_Brawl's NPC<->NPC ChallengeBrawl). |
| `Native_BrawlChallenge_EndForActor(Actor akActor)` | native/global | Clear the challenge keyed by this challenger. Idempotent. |
| `Bool Native_BrawlChallenge_IsActive(Actor akChallenger)` | native/global | Clear any challenge naming akActor as challenger or target (the brawl began, or was declined). |
| `Actor Native_BrawlChallenge_GetLastExpiredChallenger()` | native/global | True if akChallenger has a pending challenge. |
| `Bool Magelight_OpenBrawlPrompt(Actor akChallenger, String asChallengerName, Int aiTimeoutMs)` | native/global | === BRAWL PROMPT (UI host card) === Non-pausing Accept / Decline card for a challenge aimed at the player. The answer arrives as SeverActions_BrawlChallengeC... |
| `Magelight_CloseBrawlPrompt()` | native/global |  |
| `Bool Magelight_IsBrawlPromptOpen()` | native/global | Close the card without a choice (load cleanup). Safe when none is open. |
| `Bool Magelight_IsBrawlPromptAvailable()` | native/global | True while the card shows. |
| `Bool Magelight_OpenArrestPrompt(Actor akGuard, String asGuardName, String asHoldName, Int aiBounty, Int aiBribeCost, Bool abPaymentFailed, Bool abPersuadeAttempted, Bool abLowBounty, Int aiTimeoutMs)` | native/global | True when the host view is ready (or VR immersive mode is on), so the card can replace SkyMessage. === ARREST PROMPT (UI host card) === Non-pausing card for ... |
| `Magelight_CloseArrestPrompt()` | native/global |  |
| `Bool Magelight_IsArrestPromptOpen()` | native/global | Close the card without a choice, when the confrontation ended out of band (guard died, player fled). |
| `Bool Magelight_IsArrestPromptAvailable()` | native/global | True while the card shows. |
| `Native_Resist_Begin(Float afMaxWaitSeconds)` | native/global | True when the host view is ready, so the card can replace SkyMessage. === RESIST ARREST MONITOR === While the player resists arrest, fires SeverActions_Resis... |
| `Native_Resist_End()` | native/global |  |
| `Bool Native_Resist_IsActive()` | native/global | Stop watching. Idempotent. |
| `Native_EscortReapply_Begin(Actor akGuard, Actor akPrisoner)` | native/global | True while a resist is watched. === ESCORT PACKAGE REAPPLIER === The engine drops package overrides on a cell change or combat end; on either, for the tracke... |
| `Native_EscortReapply_End()` | native/global | Track the escort pair, replacing any previous one (StartEscortPhase, RecoverActiveArrest). |
| `Bool Native_EscortReapply_IsActive()` | native/global | Stop tracking (ClearArrestState). Idempotent. |
| `Native_Arrest_Log(String msg)` | native/global | True while a pair is tracked (diagnostic). |
| `Bool Native_SkyrimNet_SetActorBusy(Actor akActor, String asReason)` | native/global | Write msg to SeverActionsNative.log with an [Arrest] prefix, readable without bPapyrusLog. === SKYRIMNET ACTOR BUSY STATE (PublicAPI v6+) === Drives the is_b... |
| `Bool Native_SkyrimNet_ClearActorBusy(Actor akActor)` | native/global | Mark akActor busy; asReason is what busy_reason() returns (e.g. "arrest"). |
| `Bool Native_SkyrimNet_IsActorBusy(Actor akActor)` | native/global | Clear akActor's busy state. Idempotent. |
| `TeammateMonitor_SetEnabled(Bool enabled)` | native/global | True while akActor is busy. === TEAMMATE MONITOR === Detects actors becoming or ceasing to be player teammates (~1 s scan) and sends SeverActions_NewTeammate... |
| `Bool TeammateMonitor_IsEnabled()` | native/global | Enable or disable the monitor (on by default). |
| `Int TeammateMonitor_GetTrackedCount()` | native/global | True if the monitor is enabled. |
| `TeammateMonitor_ClearTracking()` | native/global | Number of tracked teammates. |
| `Bool Magelight_IsAvailable()` | native/global | Clear all tracking. The DLL does this at every session start. === CONFIG MENU (Magelight UI host; no-ops without one) === |
| `Bool Magelight_IsMenuOpen()` | native/global | True if the UI host is present and the config menu can open. |
| `Magelight_ToggleMenu()` | native/global | True while the config menu is open. |
| `Magelight_SetMenuKey(Int keyCode, Bool requireShift)` | native/global | Open or close the config menu. |
| `Magelight_SendData(String jsonData)` | native/global |  |
| `Magelight_CloseMenu()` | native/global | Send JSON to the config view. |
| `String Magelight_ExtractJsonValue(String json, String key)` | native/global | Close the config menu. |
| `Magelight_SetPauseOnOpen(Bool enabled)` | native/global |  |
| `Magelight_SetYieldPromptEnabled(Bool enabled)` | native/global | Set whether opening the menu pauses the game (restored on load by SeverActions_Follow). |
| `Magelight_SetTravelPopupEnabled(Bool enabled)` | native/global |  |
| `Bool Magelight_IsTravelPopupEnabled()` | native/global | Set the travel-destination popup toggle (restored on load by SeverActions_Follow). |
| `Magelight_SetTravelPopupFollowersOnly(Bool enabled)` | native/global | True (default): show the confirm popup; false: travel starts at once. |
| `Bool Magelight_IsTravelPopupFollowersOnly()` | native/global | Set the popup's followers-only scope (restored on load by SeverActions_Follow). |
| `Bool Magelight_IsPauseOnOpen()` | native/global | True: only the player's followers get the popup. Default false (everyone). |
| `Magelight_SetQuestRefs(Quest mcm, Quest followerMgr, Quest survival, Quest arrest, Quest debt, Quest travel, Quest outfit, Quest loot, Quest spellTeach, Quest hotkeys)` | native/global | The pause-on-open setting. --- Config menu data: the DLL reads script properties straight from the VM --- |
| `Magelight_RefreshPage(String page)` | native/global |  |
| `Magelight_OpenDiaryViewerForBook(Form bookForm, Actor reader)` | native/global | Rebuild a page's data and send it to the config view, after a change to game state. --- Diary viewer: a standalone popup (MagelightDiaryBridge) to pick a dia... |
| `Magelight_CloseDiaryViewer()` | native/global |  |
| `Bool Magelight_IsDiaryViewerOpen()` | native/global | Close the diary viewer. |
| `String Magelight_GetSelectedDiaryContent()` | native/global | True while the diary viewer is open. |
| `String Magelight_GetSelectedDiaryTitle()` | native/global |  |
| `Bool Magelight_OpenPaymentPrompt(Actor akCollector, Int aiAmount, String asCollectorName, Int aiTimeoutMs)` | native/global | Title / date of the entry the player picked; valid only after the selection event. --- Collect Payment prompt (non-pausing card, MagelightCollectPaymentBridg... |
| `Magelight_ClosePaymentPrompt()` | native/global |  |
| `Bool Magelight_IsPaymentPromptOpen()` | native/global | Close the card without a choice. No event fires, so no payment happened. |
| `Bool Magelight_IsPaymentPromptAvailable()` | native/global | True while the card shows. |
| `LinkedRef_Set(Actor akActor, ObjectReference akTarget, Keyword akKeyword)` | native/global | True when the host view is ready (or VR immersive mode is on), so the card can replace SkyMessage. === LINKED REFS AND PACKAGE RE-EVALUATION === Linked refs ... |
| `LinkedRef_Clear(Actor akActor, Keyword akKeyword)` | native/global | Set akActor's linked reference for akKeyword. |
| `LinkedRef_ClearAll(Actor akActor)` | native/global | Clear akActor's linked reference for akKeyword. |
| `Int LinkedRef_GetTrackedCount()` | native/global | Clear akActor's tracked linked references, except permanent ones (LinkedRef_SetPermanent). |
| `Bool LinkedRef_HasAny(Actor akActor)` | native/global | Number of actors with tracked linked references. |
| `NativeEvaluatePackage(Actor akActor)` | native/global | True if akActor has a tracked linked reference. |
| `NativeResetAI(Actor akActor)` | native/global |  |
| `EnqueueDeferredForceEval(Actor akActor, Int delayMs)` | native/global |  |
| `EnqueueDeferredResetAI(Actor akActor, Int delayMs)` | native/global |  |
| `EscalatedReEvaluate(Actor akActor, Int resetDelayMs = 1500)` | global | NativeResetAI after delayMs, on the same queue. Clears combat / alert state. |
| `HomeVerifier_ForceScan()` | native/global | === HOME SANDBOX VERIFIER === An input-heartbeat scan (every 10 s by default, from plugin init) that resets the AI of dismissed home-sandboxed NPCs stuck on ... |
| `HomeVerifier_SetEnabled(Bool enabled)` | native/global | Scan and reset now. |
| `Bool HomeVerifier_IsEnabled()` | native/global | Pause or resume the scan (on by default). |
| `HomeVerifier_SetScanIntervalSeconds(Int seconds)` | native/global | True while the scan runs. |
| `Bool PluginConfig_IsAvailable()` | native/global | Set the scan interval, clamped to 1-600 s (default 10). === SKYRIMNET PLUGIN CONFIG (the plugin's WebUI settings; each getter returns defaultVal without it) === |
| `String PluginConfig_GetString(String path, String defaultVal)` | native/global | True if SkyrimNet's plugin config is available. |
| `Bool PluginConfig_GetBool(String path, Bool defaultVal)` | native/global |  |
| `Int PluginConfig_GetInt(String path, Int defaultVal)` | native/global |  |
| `Float PluginConfig_GetFloat(String path, Float defaultVal)` | native/global |  |
| `Bool IsPublicAPIReady()` | native/global | === SKYRIMNET PUBLIC API === |
| `String GetFollowerEngagement(Actor akActor)` | native/global | True if SkyrimNet's public API is available. |
| `Bool IsNote(Form akForm)` | native/global | A follower's engagement stats as JSON. Never hold raw SkyrimNet memory JSON (tens of KB) in a Papyrus string: one caught in a save left it unloadable. Memory... |
| `Form FindSpellOnActor(Actor akActor, String spellName)` | native/global | True if akForm is a note rather than a regular book. === SPELL DATABASE === |
| `Form GetLearnableSpellVariant(Form akSpell)` | native/global | A spell akActor knows, matched by name case-insensitively, or None. |
| `Bool IsSpellHandLocked(Form akSpell)` | native/global |  |
| `String GetTeachableSpells(Actor akTeacher, Actor akLearner)` | native/global | True when akSpell's equip slot is RightHand or LeftHand (EitherHand, BothHands, Voice: false). |
| `Bool IsSpellDBLoaded()` | native/global | JSON of the spells akTeacher knows and akLearner does not. |
| `String GetSpellDBStats()` | native/global | True once the spell database is built. |
| `Native_SetHome(Actor akActor, String location)` | native/global | Spell database statistics for logging. Native_EvaluateActorPackage (CastSpell's package re-evaluation) is on SeverActionsNativeExt: the DLL registers it ther... |
| `String Native_GetHome(Actor akActor)` | native/global | Store akActor's home location. |
| `Native_ClearHome(Actor akActor)` | native/global | akActor's home location, or "". |
| `Bool Native_BedAssignment_Claim(Actor akActor)` | native/global | Clear akActor's home location. --- Home bed: the follower owns a bed in the home cell so their sleep package uses it; the bed and its original owner are cosa... |
| `Native_BedAssignment_Release(Actor akActor)` | native/global |  |
| `Int Native_BedAssignment_GetBedFormID(Actor akActor)` | native/global | Release akActor's bed to its original owner; a no-op without one. |
| `Native_SetCombatStyle(Actor akActor, String style)` | native/global | FormID of akActor's claimed bed, or 0. Native_AmbientBanter_* are on SeverActionsNativeExt. --- Combat style --- |
| `String Native_GetCombatStyle(Actor akActor)` | native/global | Store akActor's combat style. |
| `Native_ClearCombatStyle(Actor akActor)` | native/global | akActor's combat style, or "". |
| `Native_SetRelationship(Actor akActor, Float rapport, Float trust, Float loyalty, Float mood)` | native/global | Clear akActor's combat style. --- Relationship values --- |
| `Float Native_GetRapport(Actor akActor)` | native/global | Set all four relationship values. |
| `Float Native_GetTrust(Actor akActor)` | native/global | Rapport; 0.0 when unset. |
| `Float Native_GetLoyalty(Actor akActor)` | native/global | Trust; 25.0 when unset. |
| `Float Native_GetMood(Actor akActor)` | native/global | Loyalty; 50.0 when unset. |
| `Native_SetSandboxing(Actor akActor, Bool val)` | native/global | Mood; 50.0 when unset. --- State flags --- |
| `Native_SetInForcedCombat(Actor akActor, Bool val)` | native/global |  |
| `Native_SetSurrendered(Actor akActor, Bool val)` | native/global |  |
| `Native_SetTravelState(Actor akActor, String travelState, String destination)` | native/global | --- Travel state --- |
| `Native_SetPackageState(Actor akActor, Bool hasFollow, Bool hasTalkPlayer, Bool hasTalkNPC)` | native/global | Set travel state and destination; empty strings clear them. --- Package state --- |
| `Bool Native_GetHasFollowPkg(Actor akActor)` | native/global |  |
| `Native_SetOffscreenExcluded(Actor akActor, Bool excluded)` | native/global |  |
| `Bool Native_GetOffscreenExcluded(Actor akActor)` | native/global | Exclude a follower from off-screen life events. |
| `Native_SetOutfitExcluded(Actor akActor, Bool excluded)` | native/global | --- Outfit exclusion --- |
| `Bool Native_GetOutfitExcluded(Actor akActor)` | native/global | Exclude akActor from the whole outfit system (lock, DefaultOutfit suppression, auto-switch, alias re-equip), so another outfit mod can manage them. |
| `Native_SetIsFollower(Actor akActor, Bool val)` | native/global | --- Roster flag --- |
| `Actor[] Native_GetAllTrackedFollowers()` | native/global | Mark a registered follower (true) or a plain NPC row with home/data (false). True also stamps the sticky everFollower bit. |
| `Native_SetPairRelationship(Actor akActor, Actor akTarget, Float affinity, Float respect, String blurb = "")` | native/global | Every living actor whose row is a registered follower or holds a home, in any cell. --- Pair relationships (inter-follower) --- |
| `Float Native_GetPairAffinity(Actor akActor, Actor akTarget)` | native/global | Set how akActor feels about akTarget; blurb is the LLM's one-line summary. |
| `Float Native_GetPairRespect(Actor akActor, Actor akTarget)` | native/global | How much akActor likes akTarget (-100 to 100); 0.0 when unset. |
| `String Native_GetAllPairJson(Actor akActor)` | native/global | How much akActor respects akTarget (0 to 100); 30.0 when unset. Native_GetPairBlurb is on SeverActionsNativeExt. |
| `Int Native_AcquireHomeMarkerSlot(Actor akActor)` | native/global | akActor's inter-follower opinions as a JSON array. --- Home marker slots --- |
| `Int Native_GetHomeMarkerSlot(Actor akActor)` | native/global | akActor's home marker slot (0-39), acquiring the first free one if needed; -1 when all 40 are in use. |
| `Native_ReleaseHomeMarkerSlot(Actor akActor)` | native/global | akActor's home marker slot, or -1. |
| `Native_SetWorkLoc(Actor akActor, ObjectReference marker)` | native/global | --- Work / Play markers --- |
| `ObjectReference Native_GetWorkLoc(Actor akActor)` | native/global |  |
| `Native_ClearWorkLoc(Actor akActor)` | native/global | akActor's Work marker, or None. An Actor here means guard mode (duty on that person). |
| `Native_SetPlayLoc(Actor akActor, ObjectReference marker)` | native/global |  |
| `ObjectReference Native_GetPlayLoc(Actor akActor)` | native/global |  |
| `Native_ClearPlayLoc(Actor akActor)` | native/global | akActor's Play marker, or None. |
| `Native_SetEssential(Actor akActor)` | native/global | --- Essential status (the flag on the actor's BASE record, marked for the save) --- |
| `Native_ClearEssential(Actor akActor)` | native/global |  |
| `Bool Native_IsEssential(Actor akActor)` | native/global |  |
| `Native_ClearFollowerData(Actor akActor)` | native/global | --- Cleanup --- |
| `Native_RemoveFollowerData(Actor akActor)` | native/global | Clear transient state on dismiss. Home, combat style, relationships, work/schedule assignments and the player's per-NPC choices stay for a re-recruit. |
| `Bool Native_Blacklist_IsBlacklisted(Form item)` | native/global | Erase akActor's row and every pair relationship naming them (force-remove, death). === EQUIPMENT BLACKLIST ('BLKL' cosave, global) === Items, or whole plugin... |
| `Native_Blacklist_AddPlugin(String pluginName)` | native/global | True if item, or its source plugin, is blacklisted. |
| `Native_Blacklist_RemovePlugin(String pluginName)` | native/global |  |
| `Native_Blacklist_AddItem(Form item)` | native/global |  |
| `Native_Blacklist_RemoveItem(Form item)` | native/global |  |
| `Native_Outfit_BeginLock(Actor akActor)` | native/global | === OUTFIT DATA STORE ('OTFT' cosave) === Per-actor outfit lock and named presets. Item lists are staged with Begin / Add / Commit, which avoids marshalling ... |
| `Native_Outfit_AddLockedItem(Actor akActor, Form item)` | native/global | Start staging akActor's lock: AddLockedItem per item, then CommitLock. |
| `Native_Outfit_CommitLock(Actor akActor)` | native/global |  |
| `Native_Outfit_ClearLock(Actor akActor)` | native/global | Commit the staged items as akActor's active lock. |
| `Native_Outfit_ClearLockForUndress(Actor akActor)` | native/global | Clear the lock and restore the DefaultOutfit it suppressed; drops the row when nothing else is stored. |
| `Native_Outfit_RemoveLockedItem(Actor akActor, Form item)` | native/global |  |
| `Native_Outfit_RemoveActor(Actor akActor)` | native/global | Remove one item from an existing lock. |
| `Form[] Native_Outfit_GetLockedItems(Actor akActor)` | native/global | Erase akActor from the store (force-remove). |
| `Bool Native_Outfit_IsNativeSuspended(Actor akActor)` | native/global | The locked items: the source of truth. Use it rather than a GetWornForm snapshot, which lags an async unequip. |
| `Native_Outfit_ClearBurstSuppression(Actor akActor)` | native/global | True while C++ has akActor's lock suspended mid-equip (read by the OutfitAlias). More Native_Outfit_* natives (the migration scalars, DressStash) are on Seve... |
| `Bool Native_Outfit_IsBurstSuppressed(Actor akActor)` | native/global | End burst suppression (when the outfit system takes control back). |
| `Bool Native_Outfit_IsInAnimationScene(Actor akActor)` | native/global |  |
| `Form[] Native_Outfit_GetPresetItems(Actor akActor, String presetName)` | native/global |  |
| `Form[] Native_Outfit_GetWornArmor(Actor akActor)` | native/global | The items of a named preset. |
| `Native_Outfit_BeginPreset(Actor akActor, String presetName)` | native/global | Every armor akActor wears, in one call (replaces an 18-slot GetWornForm loop). --- Presets --- |
| `Native_Outfit_AddPresetItem(Actor akActor, Form item)` | native/global | Start staging a preset: AddPresetItem per item, then CommitPreset. |
| `Native_Outfit_CommitPreset(Actor akActor)` | native/global |  |
| `Native_Outfit_DeletePreset(Actor akActor, String presetName)` | native/global | Commit the staged items as the named preset. |
| `Native_Outfit_SetActivePreset(Actor akActor, String presetName)` | native/global | Delete a preset and the active / situation references to it; drops the row when no lock or preset remains. --- Situations (town, adventure, home, sleep) --- |
| `String Native_Outfit_GetActivePreset(Actor akActor)` | native/global | Set the active preset's name ("" = a manual outfit). |
| `Native_Outfit_SetCurrentSituation(Actor akActor, String situation)` | native/global | The active preset's name, or "" for a manual outfit. |
| `String Native_Outfit_GetCurrentSituation(Actor akActor)` | native/global |  |
| `Native_Outfit_SetAutoSwitchEnabled(Actor akActor, Bool enabled)` | native/global |  |
| `Bool Native_Outfit_GetAutoSwitchEnabled(Actor akActor)` | native/global |  |
| `Native_Outfit_SetSituationPreset(Actor akActor, String situation, String presetName)` | native/global |  |
| `String Native_Outfit_GetSituationPreset(Actor akActor, String situation)` | native/global | The preset akActor wears automatically in a situation. |
| `Native_Outfit_ClearSituationPreset(Actor akActor, String situation)` | native/global | The preset assigned to a situation, or "". |
| `Native_Survival_SetNeeds(Actor akActor, Float hunger, Float fatigue, Float cold)` | native/global | === SURVIVAL DATA STORE ('SURV' cosave; what the UI reads) === |
| `Native_Survival_AdjustNeeds(Actor akActor, Float hungerDelta, Float fatigueDelta, Float coldDelta)` | native/global |  |
| `Magelight_SetPinnedRestStop(String label)` | native/global |  |
| `Magelight_SetCampStatus(Bool active, String location, Int occupants)` | native/global | Set the dashboard's "where you'll rest next" label for an external caller (camp, bedroll); "" clears it. |
| `Float Native_Survival_GetHunger(Actor akActor)` | native/global | Magelight_SetCampMeta / SetCampThreats / SetCampMarked are on SeverActionsNativeExt. |
| `Float Native_Survival_GetFatigue(Actor akActor)` | native/global |  |
| `Float Native_Survival_GetCold(Actor akActor)` | native/global |  |
| `Native_Survival_SetExcluded(Actor akActor, Bool excluded)` | native/global |  |
| `Bool Native_Survival_IsExcluded(Actor akActor)` | native/global | Exclude akActor from survival tracking. |
| `Native_Survival_RemoveFollower(Actor akActor)` | native/global |  |
| `Native_Survival_MarkFed(Actor akActor)` | native/global | Erase akActor from the survival store. |
| `Bool Native_IsPromptAvailable(String promptName)` | native/global | Stamp lastFedGameTime (EatFood / OnFollowerAteFood) for the care sheet's "fed N hours ago". === PROMPT AVAILABILITY === |
| `Int ArmorCatalog_GetArmorCount()` | native/global | === ARMOR CATALOG === |
| `Form ArmorCatalog_SearchByName(String query)` | native/global | Number of indexed armor records across all plugins. |
| `Int ArmorCatalog_GetPluginCount()` | native/global | The first armor matching query by name, or None. |
| `Native_OffScreen_AddEvent(Actor akActor, String summary, String eventType, Float gameTime, Bool hasConsequence, String consequenceType, Int consequenceAmount, String consequenceCrime, String involvedName)` | native/global | Number of plugins that contain armor. === OFF-SCREEN LIFE DATA STORE ('OSLD' cosave) === Dismissed followers' life events, their consequences, and per-hold g... |
| `Native_OffScreen_AddGossip(String locationName, String gossipText, Float gameTime)` | native/global | Add a life event (ring buffer, 20 per actor). |
| `Native_OffScreen_ClearActor(Actor akActor)` | native/global | Add a gossip entry to locationName's hold (the newest 5 unpinned per hold are kept; a town or inn name is kept as the venue). |
| `Native_OffScreen_IncrementBounty(Actor akActor, Int amount)` | native/global | Erase akActor's off-screen life data. |
| `Native_OffScreen_IncrementDebt(Actor akActor, Int amount)` | native/global |  |
| `Native_OffScreen_IncrementGoldEarned(Actor akActor, Int amount)` | native/global |  |
| `Native_OffScreen_IncrementGoldLost(Actor akActor, Int amount)` | native/global |  |
| `Native_OffScreen_IncrementArrestCount(Actor akActor)` | native/global |  |
| `Native_OffScreen_ClearBounty(Actor akActor)` | native/global |  |
| `Native_OffScreen_ClearDebt(Actor akActor)` | native/global |  |
| `String Native_OffScreen_ParseLLMResponse(Actor akActor, String response, Float gameTime)` | native/global |  |
| `Bool Native_OffScreen_RequestLifeEventLLM(Actor akActor, String contextJson, Float gameTime)` | native/global |  |
| `String Native_OffScreen_BuildContext(Actor akActor, Bool consequencesEnabled, Float consequenceCooldownSec, Float lastConsequenceGT, Float currentGameTime)` | native/global |  |
| `String Native_OffScreen_GetRecentLifeEvents(Actor akActor, Int maxEvents, Float currentGameTime)` | native/global |  |
| `Float Native_OffScreen_GetCooldownOverride(Actor akActor)` | native/global |  |
| `Native_OffScreen_SetCooldownOverride(Actor akActor, Float hours)` | native/global | akActor's off-screen life cooldown in game hours; 0 = none (the global min/max window applies). |
| `Int Native_AddMemory(Actor akActor, String content, Float importance, String memoryType, String emotion, String location, String tagsJSON, String relatedActorsJSON)` | native/global | Set akActor's cooldown in game hours; 0 clears it. === MEMORY CREATION (SkyrimNet PublicAPI v5+) === |
| `Bool Native_TransferCellOwnership(Actor akNewOwner, String propertyName, Faction akFaction)` | native/global | === PROPERTY OWNERSHIP === |
| `Int Native_Property_GetOwnedCount()` | native/global |  |
| `String Native_Property_GetOwnedNames()` | native/global | Number of properties the player owns. |
| `Int Native_Knowledge_GetCount()` | native/global | The owned properties' names, pipe-delimited. --- Knowledge store: conditional knowledge entries (edited in the UI), shown by faction --- |
| `String Native_GetCellOwnerName(ObjectReference akRef)` | native/global | --- Cell ownership --- |
| `Bool Native_IsCellOwner(Actor akSpeaker, String propertyName)` | native/global | Display name of the owner of akRef's cell, or "" when unowned. |
| `Bool Native_GiveItemByName(Actor akActor, String itemName, String category, Int count)` | native/global | === ITEM RESOLVER (fuzzy name lookup, Skyrim.esm forms preferred) === |
| `String Native_ResolveItemName(String itemName, String category)` | native/global |  |
| `Native_OnFollowerRecruited(Actor akActor)` | native/global | The in-game name a fuzzy (LLM-supplied) item name resolves to, or "". === QUEST AWARENESS ('QAWR' cosave) === Firsthand quest tracking per follower from ques... |
| `Actor Native_PopReputationAssessRequestActor()` | native/global | A no-op (awareness is firsthand only); kept because FollowerManager.RegisterFollower calls it. |
| `Native_QuestAwareness_SetOutputCap(Int n)` | native/global |  |
| `Int Native_QuestAwareness_GetOutputCap()` | native/global | Quest entries shown to the LLM per follower per render, clamped 1-15 (default 5). Storage is not capped by it. |
| `Native_QuestAwareness_FilterDeny(String editorID)` | native/global | --- User filters (cosaved): userAllow > userDeny > built-in defaults; editor IDs match case-insensitively --- |
| `Native_QuestAwareness_FilterAllow(String editorID)` | native/global | Deny a quest for every follower, overriding the default, and purge its existing entries. |
| `Native_QuestAwareness_FilterClear(String editorID)` | native/global |  |
| `Int Native_QuestAwareness_FilterState(String editorID)` | native/global | Drop the quest from both lists (back to the default). |
| `Native_QuestAwareness_RemoveQuest(Actor akActor, String editorID)` | native/global | 0 = default, 1 = allowed, 2 = denied. |
| `String Native_QuestAwareness_ListAll()` | native/global | Drop one quest from one follower's awareness; filters and other followers are untouched. |
| `String Native_QuestAwareness_ListForActor(Actor akActor)` | native/global |  |
| `FriendlyFireMonitor_SetEnabled(Bool enabled)` | native/global | ListAll for akActor only (the Companions page's Quest Awareness tab). === FRIENDLY FIRE MONITOR === |
| `Bool FriendlyFireMonitor_IsEnabled()` | native/global | Turn follower-vs-follower damage prevention on or off (Follow pushes the saved value on load). |
| `Int Native_OutfitSlot_AssignSlot(Actor akActor)` | native/global | === OUTFIT SLOT SYSTEM === 200 slots x 8 presets, each an Outfit + LeveledItem + Container triple scaffolded in the ESP (GenerateOutfitSlots / esp generate-o... |
| `Native_OutfitSlot_ReleaseSlot(Actor akActor)` | native/global |  |
| `Int Native_OutfitSlot_GetSlot(Actor akActor)` | native/global | Release the native slot row only (no DefaultOutfit restore, chests untouched). SeverActions_OutfitSlot.ReleaseSlotFromActor is the full teardown and calls th... |
| `Outfit Native_OutfitSlot_GetOutfitForm(Int slotIdx, Int presetIdx)` | native/global | akActor's slot (0-199), or -1. |
| `LeveledItem Native_OutfitSlot_GetLvlItem(Int slotIdx, Int presetIdx)` | native/global | The slot's Outfit record, or None (out of range, ESP not scaffolded). Nothing is worn through it; ApplyPresetBySlot uses it as a scaffold check. |
| `ObjectReference Native_OutfitSlot_GetContainer(Int slotIdx, Int presetIdx)` | native/global | The slot's LeveledItem, filled and Reverted by SeverActions_OutfitSlot; SA equips nothing through it. |
| `ObjectReference Native_OutfitSlot_GetSatchel(Int slotIdx)` | native/global | The (slot, preset) chest, or None until spawned (PlaceAtMe, then SetContainerRef). |
| `Container Native_OutfitSlot_GetChestBase()` | native/global | The slot's satchel, or None until spawned. |
| `Native_OutfitSlot_SetContainerRef(Actor akActor, Int presetIdx, ObjectReference chest)` | native/global | The ESP's CONT record every chest and satchel is spawned from. |
| `Native_OutfitSlot_SetSatchelRef(Actor akActor, ObjectReference satchel)` | native/global | Record a spawned chest for akActor's slot and preset; None clears it. |
| `Outfit Native_OutfitSlot_GetBlankOutfit()` | native/global | Record a spawned satchel for akActor's slot; None clears it. |
| `Outfit Native_OutfitSlot_GetNakedOutfit()` | native/global | The empty sentinel Outfit a preset teardown sets to break outfit enforcement before restoring the original. |
| `Native_OutfitSlot_SaveOriginalOutfit(Actor akActor)` | native/global | The empty sentinel Outfit for a sleepOutfit override. |
| `Outfit Native_OutfitSlot_GetOriginalOutfit(Actor akActor)` | native/global | Record, once per slot, the base's sleepOutfit and DefaultOutfit (or the one OutfitDataStore parked). Never the Blank or Naked sentinel as the DefaultOutfit: ... |
| `Outfit Native_OutfitSlot_GetOriginalSleepOutfit(Actor akActor)` | native/global | The recorded original DefaultOutfit, or None. |
| `Native_OutfitSlot_SetPresetName(Actor akActor, Int presetIdx, String name)` | native/global | The recorded original sleepOutfit, or None. |
| `String Native_OutfitSlot_GetPresetName(Actor akActor, Int presetIdx)` | native/global |  |
| `Native_OutfitSlot_SetPresetItemCount(Actor akActor, Int presetIdx, Int count)` | native/global | The preset's display name; "" = an unused preset. |
| `Int Native_OutfitSlot_GetPresetItemCount(Actor akActor, Int presetIdx)` | native/global | Cache a preset's item count for the UI. |
| `Native_OutfitSlot_ClearPreset(Actor akActor, Int presetIdx)` | native/global | The cached item count; 0 = empty or unused. |
| `Native_OutfitSlot_SetActivePreset(Actor akActor, Int presetIdx)` | native/global | Clear a preset's name, count and situation mappings. The caller empties the chest and LeveledItem. |
| `Int Native_OutfitSlot_GetActivePreset(Actor akActor)` | native/global | Set the active preset index (-1 = none). |
| `Bool Native_OutfitSlot_IsPresetActive(Actor akActor)` | native/global | The active preset index, or -1. |
| `Int Native_OutfitSlot_DirectEquipPreset(Actor akActor, Int presetIdx)` | native/global | True if any preset is active (the OutfitAlias short-circuit). |
| `Native_OutfitSlot_AddCatalogSupplied(Actor akActor, Int presetIdx, Form item)` | native/global | --- Catalog-supplied items --- FormIDs a preset got from the UI catalog rather than from the actor's inventory at build time. A preset's teardown takes back ... |
| `Bool Native_OutfitSlot_IsCatalogSupplied(Actor akActor, Int presetIdx, Form item)` | native/global |  |
| `Native_OutfitSlot_ClearCatalogSupplied(Actor akActor, Int presetIdx)` | native/global |  |
| `Form[] Native_OutfitSlot_PopPendingCatalog(Actor akActor, String presetName)` | native/global | Clear a preset's catalog list (on overwrite or delete). |
| `Native_OutfitSlot_SetSituationPreset(Actor akActor, String situation, Int presetIdx)` | native/global |  |
| `Int Native_OutfitSlot_GetSituationPreset(Actor akActor, String situation)` | native/global | Map a situation to a preset index; -1 clears it. |
| `Native_OutfitSlot_SetAutoSwitch(Actor akActor, Bool enabled)` | native/global | The preset index mapped to a situation, or -1. |
| `Bool Native_OutfitSlot_GetAutoSwitch(Actor akActor)` | native/global |  |
| `Actor[] Native_OutfitSlot_GetAssignedActors()` | native/global | Per-actor auto-switch (default true). |
| `ReferenceAlias Native_OutfitSlot_FindAliasByName(String aliasName)` | native/global | Every actor holding a slot (SeverActions_OutfitSlot.GetAllAssignedActors). |
| `ReferenceAlias Native_OutfitSlot_GetAliasForSlot(Int slotIdx)` | native/global | The SeverActions quest alias with this ALID name, or None. |
| `Actor[] Native_Outfit_GetActorsWithPresets()` | native/global | The "OutfitSlotNN" alias for a slot; only slots 0-99 have one, so None for 100-199 or an invalid slot. |
| `Int Native_Outfit_GetPresetCount(Actor akActor)` | native/global | Every actor with a user-named preset in OutfitDataStore (the slot migration's source). |
| `String Native_Outfit_GetPresetNameAt(Actor akActor, Int idx)` | native/global | Number of akActor's user-named presets in OutfitDataStore (internal _* presets excluded). |
| `Native_OutfitSlot_Log(String msg)` | native/global | The idx-th user-named preset (see Native_Outfit_GetPresetCount), or "". |
| `Bool Native_OutfitSlot_AddGuardian(Actor akActor, ObjectReference guardianContainer)` | native/global | Write msg to SeverActionsNative.log with an [OutfitSlot] prefix (seen without Papyrus logging). === GUARDIAN CONTAINERS === Some custom followers' mods (Daeg... |
| `Native_OutfitSlot_RemoveGuardian(Actor akActor, ObjectReference guardianContainer)` | native/global | Register a guardian container; false if already registered or akActor has no slot. |
| `ObjectReference[] Native_OutfitSlot_GetGuardians(Actor akActor)` | native/global |  |
| `Native_OutfitSlot_SetStowedItems(Actor akActor, ObjectReference guardianContainer, Form[] items)` | native/global |  |
| `Form[] Native_OutfitSlot_GetStowedItems(Actor akActor, ObjectReference guardianContainer)` | native/global | Record the items stowed out of a guardian container, to restore on clear. |
| `Native_OutfitSlot_ClearStowedItems(Actor akActor, ObjectReference guardianContainer)` | native/global |  |

## SeverActionsNativeExt (494)

| Signature | Flags | Doc |
|---|---|---|
| `Native_RegisterHealer(Actor akActor)` | native/global | === HEALER POLL: the "healer" combat style === Ticks ~1s in combat per registered healer: picks a target (player > self > ally), gates on cooldowns, magicka ... |
| `Native_UnregisterHealer(Actor akActor)` | native/global | Add an actor to the healer poll. Idempotent. |
| `Bool Native_IsHealer(Actor akActor)` | native/global | Remove an actor from the healer poll. |
| `Int Native_GetHealerCount()` | native/global | Returns true if the actor is currently in the healer poll roster. |
| `Native_ClearAllHealers()` | native/global | Returns the number of registered healers. |
| `Native_SetHealerThresholds(Float playerThresh, Float selfThresh, Float allyThresh)` | native/global | Clear the entire healer roster. |
| `Native_SetHealerMult(Float mult)` | native/global | Health-fraction trigger per tier, clamped 0.0-0.95; 0 disables the tier. |
| `Native_SetHealerChance(Int chance)` | native/global | Bonus-heal multiplier, clamped 0.05-2.0. Default 1.0. |
| `Native_SetHealerCooldowns(Int targetMs, Int healerMs, Int voiceMs)` | native/global | Per-tick attempt chance, 0-100. Default 75. |
| `Native_SetBleedoutCheatHeal(Bool enabled)` | native/global |  |
| `Bool Native_IsBleedoutCheatHealEnabled()` | native/global | Toggle the bleedout fail-safe heal for healer-mode followers. |
| `Float Native_ComputeBonusHeal(Actor akCaster)` | native/global | Read the bleedout fail-safe toggle. |
| `Native_NotifyHealApplied(Actor akHealer, Actor akTarget)` | native/global |  |
| `Bool Native_ShouldEmitVoiceLine(Actor akHealer)` | native/global | Start the per-target cooldown after a heal lands. |
| `Native_SetCellCatchupEnabled(Bool enabled)` | native/global | True (and restarts the per-healer voice cooldown) when a voice line may play. === CELL CATCHUP === After a load door or fast travel, and a grace period that ... |
| `Bool Native_IsCellCatchupEnabled()` | native/global | Master toggle for the event-armed sweeps (TriggerNow ignores it). Default true. |
| `Native_SetCellCatchupGracePeriodMs(Int ms)` | native/global | Read the cell-catchup master toggle. |
| `Native_SetCellCatchupMaxFollowers(Int n)` | native/global | Delay after a cell load before the sweep. Default 1500 ms. |
| `Native_SetCellCatchupOffsetRadius(Float radius)` | native/global |  |
| `Native_CellCatchup_TriggerNow()` | native/global |  |
| `Hold_Register(Faction akCrimeFaction, ObjectReference akJailMarker, String asHoldName, String asBountyKey, String asJailName)` | native/global | Run the sweep now, skipping the grace period. === HOLD RESOLVER: crime faction -> jail marker, hold name, jail name, bounty key === The kernel seeds the nine... |
| `Bool Hold_Resolve(Actor akGuard)` | native/global |  |
| `Faction Hold_GetCrimeFaction(Actor akGuard)` | native/global | Returns true if akGuard is in any registered crime faction. |
| `ObjectReference Hold_GetJailMarker(Actor akGuard)` | native/global | Return the crime faction for akGuard's hold, or None if no match. |
| `String Hold_GetHoldName(Actor akGuard)` | native/global | Jail marker for akGuard's hold (registered, else crimeData.factionJailMarker), or None. |
| `String Hold_GetJailName(Actor akGuard)` | native/global | Return the display name of akGuard's hold, or "" if no match. |
| `String Hold_GetBountyKey(Actor akGuard)` | native/global | Return the display name of the jail in akGuard's hold, or "" if no match. |
| `String Hold_GetBountyKeyForCrime(Faction akCrimeFaction)` | native/global | Return the storage key for tracked bounty in akGuard's hold, or "" if no match. |
| `ObjectReference Hold_GetJailMarkerForCrime(Faction akCrimeFaction)` | native/global | Return the storage key for tracked bounty in a crime faction's hold, or "" if no match. |
| `Hold_Clear()` | native/global |  |
| `Int Hold_Count()` | native/global |  |
| `Native_Jailed_Add(Actor akPrisoner, ObjectReference akJailMarker, Faction akCrimeFaction, Int aiFlags)` | native/global | Return the number of registered hold tuples. === JAILED NPC STORE: cosaved roster of jailed NPCs; dead prisoners drop out on TESDeathEvent === |
| `Bool Native_Jailed_Remove(Actor akPrisoner)` | native/global | Add or overwrite a jailed NPC. aiFlags bit 0 = was Disabled (DisablePrisonerOnArrival). |
| `Native_Jailed_RemoveAll()` | native/global | Remove a jailed NPC. Returns true if was tracked. |
| `Bool Native_Jailed_IsJailed(Actor akPrisoner)` | native/global | Clear every entry. |
| `ObjectReference Native_Jailed_GetMarker(Actor akPrisoner)` | native/global | True if akPrisoner is in the roster. |
| `Faction Native_Jailed_GetCrimeFaction(Actor akPrisoner)` | native/global | Return the prisoner's jail marker, or None if not tracked. |
| `Float Native_Jailed_GetAgeHours(Actor akPrisoner)` | native/global | Return the crime faction the prisoner was jailed under, or None if not tracked. |
| `Int Native_Jailed_GetCount()` | native/global | Return in-game hours elapsed since the prisoner was jailed, or 0 if not tracked. |
| `Actor[] Native_Jailed_GetAll()` | native/global | Return the size of the roster. |
| `Int Craft_Begin(Actor akActor, Form akItemForm, ObjectReference akWorkstation, Actor akRecipient, Int itemCount, String workstationType, String actionVerb)` | native/global | The roster, capped at 128 (the Papyrus array limit). === CRAFTING ORCHESTRATOR (state machine: CraftingOrchestrator.h) === One session runs at a time because... |
| `Craft_Cancel(Int handle)` | native/global |  |
| `Bool Craft_IsActive(Int handle)` | native/global | Cancel a session; fires the TermCancelled phase event. No-op for an unknown handle. |
| `Int Craft_GetActiveCount()` | native/global | Returns true while the handle is in a non-terminal state. |
| `Int Craft_GetState(Int handle)` | native/global | Number of non-terminal sessions, queued ones included. |
| `String Craft_GetStateName(Int stateCode)` | native/global | Returns the current CraftState as an int. See Craft_GetStateName. |
| `Actor Craft_GetActor(Int handle)` | native/global |  |
| `ObjectReference Craft_GetWorkstation(Int handle)` | native/global | Returns the crafter for the given handle, or None. |
| `Actor Craft_GetRecipient(Int handle)` | native/global | Returns the workstation ref for the given handle, or None. |
| `String Craft_GetWorkstationType(Int handle)` | native/global | The recipient (the player when Begin got None), or None for an unknown handle. |
| `Bool Craft_SpikePackageOverride(Actor akActor, Package akPackage, Int priority, Int flags)` | native/global | The workstation label ("forge"/"cooking pot"/"oven"/"alchemy lab"), or "". Console probe only, not on the orchestrator's path. |
| `Bool Native_Outfit_IsLockActive(Actor akActor)` | native/global | === OUTFIT (OutfitDataStore) === |
| `Bool Native_Outfit_IsExternallyControlled(Actor akActor)` | native/global | True if the actor has an active outfit lock. |
| `Native_Outfit_SetDeferBondage(Bool abEnabled)` | native/global |  |
| `Bool Native_Outfit_IsActivelyManaged(Actor akActor)` | native/global |  |
| `Bool Native_IsDeviousDevice(Form akForm)` | native/global |  |
| `Native_UnequipItemNow(Actor akActor, Form akItem)` | native/global |  |
| `Native_EquipItemNow(Actor akActor, Form akItem)` | native/global |  |
| `Native_Preview_NotifyWornChanged(Actor akActor)` | native/global |  |
| `LinkedRef_SetPermanent(Actor akActor, ObjectReference akTarget, Keyword akKeyword)` | native/global |  |
| `Native_Kidnap_SetEnabled(Bool enabled)` | native/global | === KIDNAP (KidnapStore, cosave 'KDNP') === |
| `Native_Restrain_SetEnabled(Bool enabled)` | native/global |  |
| `Bool Native_Kidnap_IsEnabled()` | native/global |  |
| `Bool Native_Kidnap_BeginIfFree(Actor victim, Actor kidnapper, String destLabel, Bool abIsRestraint)` | native/global | Atomic claim: creates the entry only if the victim is free and the kidnapper holds no one; true if taken. Never create an entry unchecked - it would overwrit... |
| `Bool Native_Kidnap_RekeyIfHeld(Actor victim, Actor escort, String destLabel)` | native/global | Atomic re-key for MoveCaptive: only while HELD and the escort holds no one else. Keeps the marker and consequence state. |
| `Bool Native_Kidnap_TryAdvancePhase(Actor victim, Int fromPhase, Int toPhase)` | native/global | Atomic compare-and-set of the phase. |
| `Native_Kidnap_SetDestLabel(Actor victim, String label)` | native/global | Overwrite the narrated destination label (binds without a destination). |
| `Native_Kidnap_SetPhase(Actor victim, Int phase)` | native/global |  |
| `Native_Kidnap_SetHeld(Actor victim, ObjectReference marker)` | native/global | 1=grabbing, 2=transport, 3=held. |
| `Native_Kidnap_CaptureAVs(Actor victim, Float aggression, Float confidence)` | native/global | Phase 3 + remembers the placed BoundCaptiveMarker for release cleanup. |
| `Float Native_Kidnap_GetOrigAggression(Actor victim)` | native/global | Idempotent original-AV capture (arrest pattern) so release restores them. |
| `Float Native_Kidnap_GetOrigConfidence(Actor victim)` | native/global | -1 = never captured. |
| `Int Native_Kidnap_GetPhase(Actor victim)` | native/global |  |
| `Actor Native_Kidnap_GetKidnapper(Actor victim)` | native/global | 0 = not a kidnap victim. |
| `ObjectReference Native_Kidnap_GetMarker(Actor victim)` | native/global |  |
| `Native_Kidnap_Clear(Actor victim)` | native/global |  |
| `Actor Native_Kidnap_FindVictimOf(Actor kidnapper)` | native/global |  |
| `Actor[] Native_Kidnap_ListVictims()` | native/global |  |
| `Actor Native_Kidnap_FindActorByName(String name)` | native/global | All actors with an active kidnap entry (load-recovery iteration). |
| `Native_Kidnap_SetDestAnchor(Actor victim, ObjectReference anchor)` | native/global | -- KDNP v2 fields -- |
| `ObjectReference Native_Kidnap_GetDestAnchor(Actor victim)` | native/global | The resolved destination marker (travel arrival point). Cosaved. |
| `String Native_Kidnap_GetDestLabel(Actor victim)` | native/global |  |
| `Native_Kidnap_SetAliasMode(Actor victim, Bool aliasMode)` | native/global | The destination name given at Begin (used by the leg-2 slot fallback). |
| `Bool Native_Kidnap_GetAliasMode(Actor victim)` | native/global | True while the kidnap rides the arrest dispatch aliases. |
| `Native_Kidnap_SetLegDeadline(Actor victim, Float deadline)` | native/global |  |
| `Float Native_Kidnap_GetLegDeadline(Actor victim)` | native/global | Game-time deadline for the active leg (wait menu advances it). |
| `Native_Kidnap_SetMarkerSchema(Actor victim, Int schema)` | native/global |  |
| `Int Native_Kidnap_GetMarkerSchema(Actor victim)` | native/global | 2 = force-persistent hold marker; v1-loaded entries default 1 (heal fires). |
| `Native_Kidnap_SetAliasIndex(Actor victim, Int aliasIndex)` | native/global | -- KDNP v6: the SeverActions_CaptiveQuest slot (0..15) holding the kneel package; -1 = none (the priority-95 ActorUtil override holds them). Cosaved. |
| `Native_Kidnap_SetLeashLeader(Actor victim, Actor leader)` | native/global |  |
| `Int Native_Kidnap_GetAliasIndex(Actor victim)` | native/global |  |
| `Int Native_Kidnap_BumpOffscreenTicks(Actor victim, Bool reset)` | native/global |  |
| `Int Native_Kidnap_BumpNoTravelStrikes(Actor victim, Bool reset)` | native/global |  |
| `Native_SceneBound_Set(Actor akActor, Bool bound)` | native/global |  |
| `Bool Native_TravelExteriorIntent(Actor akActor)` | native/global | True once after a ResolveDestination whose phrase had an exterior prefix ("outside"/"beside"/"near"/"in front of"): DoTravelToPlace then stops at the entranc... |
| `Bool Native_SceneBound_IsBound(Actor akActor)` | native/global |  |
| `Bool Native_IsListedCustomAI(Actor akActor)` | native/global |  |
| `Native_Trespass_SetLLMMode(Bool enabled)` | native/global |  |
| `Bool Native_Trespass_IsLLMMode()` | native/global |  |
| `Native_Kidnap_SetGrabInfo(Actor victim, Faction crimeFaction, Float grabTime)` | native/global | Read the current LLM-trespass toggle (the value pushed by Native_Trespass_SetLLMMode). -- KDNP v3 consequences -- SetFlag/GetFlag bits are KidnapStore::Flag'... |
| `Faction Native_Kidnap_GetGrabFaction(Actor victim)` | native/global |  |
| `Float Native_Kidnap_GetGrabTime(Actor victim)` | native/global |  |
| `Native_Kidnap_SetFlag(Actor victim, Int flag, Bool value)` | native/global | 0.0 = no grab record (pre-v3 entry or never seized). |
| `Bool Native_Kidnap_GetFlag(Actor victim, Int flag)` | native/global |  |
| `Bool Native_Kidnap_IsGrabWitnessed(Actor kidnapper, Actor victim, Float radius)` | native/global |  |
| `Native_Kidnap_SetRansom(Actor victim, Int amount, Float demandTime)` | native/global | IsTheftWitnessed excluding the victim: a loaded, awake, non-follower third party with line-of-sight to the kidnapper within radius. -- KDNP v4 ransom -- Stat... |
| `Native_Kidnap_SetRansomState(Actor victim, Int aiState)` | native/global | Record a ransom demand (sets state to pending). Cosaved. |
| `Int Native_Kidnap_GetRansomState(Actor victim)` | native/global |  |
| `Int Native_Kidnap_GetRansomAmount(Actor victim)` | native/global |  |
| `Float Native_Kidnap_GetRansomTime(Actor victim)` | native/global |  |
| `Native_Kidnap_RequestRansomLetter(Actor victim, Bool paid, String stewardName = "")` | native/global |  |
| `Native_Kidnap_RequestRansomReopenLetter(Actor victim, String stewardName = "", Bool abAbandon = false)` | native/global |  |
| `Native_Kidnap_SetHomeMarker(Actor victim, ObjectReference marker)` | native/global | -- KDNP v5 captivity life -- |
| `ObjectReference Native_Kidnap_GetHomeMarker(Actor victim)` | native/global |  |
| `Float Native_Kidnap_TickUnguarded(Actor victim, Bool guarded, Float now)` | native/global |  |
| `Bool Native_Outfit_HasSituationPreset(Actor akActor, String situation)` | native/global |  |
| `Int Native_Outfit_GetSchemaVersion()` | native/global | True if the actor has a non-empty preset mapped to this situation. |
| `Native_Outfit_SetSchemaVersion(Int v)` | native/global | Legacy-importer schema version in the cosave; 0 = needs import. |
| `Actor[] Native_Outfit_GetActorsWithLocks()` | native/global | Set the schema version once the importer completes. |
| `Actor[] Native_Outfit_GetAllTrackedActors()` | native/global | Every actor with an active lock. |
| `Bool Native_Outfit_IsFollowerLock(Actor akActor)` | native/global |  |
| `Native_Outfit_SetIsFollowerLock(Actor akActor, Bool isFollower)` | native/global |  |
| `Native_Outfit_DressStashAdd(Actor akActor, Form item)` | native/global | Set the lock kind; false = non-follower explicit lock. |
| `Form[] Native_Outfit_DressStashGet(Actor akActor)` | native/global |  |
| `Native_Outfit_DressStashClear(Actor akActor)` | native/global | The stashed Undress items. |
| `Native_Outfit_DressStashSetDefaultOutfit(Actor akActor, Outfit outfit)` | native/global | Clear the stash once Dress has used it. |
| `Outfit Native_Outfit_DressStashGetDefaultOutfit(Actor akActor)` | native/global | Snapshot the actor's DefaultOutfit for Dress's fallback. |
| `Native_Outfit_SuspendLock(Actor akActor)` | native/global | The snapshotted DefaultOutfit, or None. === OUTFIT-LOCK SUSPEND / RESUME === |
| `Native_Outfit_ResumeLock(Actor akActor)` | native/global |  |
| `Native_SetRapport(Actor akActor, Float value)` | native/global | === FOLLOWER DATA (FollowerDataStore) === --- Per-field relationship setters --- |
| `Native_SetTrust(Actor akActor, Float value)` | native/global | Set rapport (clamped to -100..100). |
| `Native_SetLoyalty(Actor akActor, Float value)` | native/global | Set trust (clamped to 0..100). |
| `Native_SetMood(Actor akActor, Float value)` | native/global | Set loyalty (clamped to 0..100). |
| `Float Native_ModifyRapport(Actor akActor, Float delta)` | native/global | Set mood (clamped to -100..100). --- Atomic relationship deltas --- |
| `Float Native_ModifyTrust(Actor akActor, Float delta)` | native/global | Atomic +=delta under FollowerData's mutex; returns the new clamped value. |
| `Float Native_ModifyLoyalty(Actor akActor, Float delta)` | native/global | Atomic +=delta under FollowerData's mutex; returns the new clamped value. |
| `Float Native_ModifyMood(Actor akActor, Float delta)` | native/global | Atomic +=delta under FollowerData's mutex; returns the new clamped value. |
| `Bool Native_GetSandboxing(Actor akActor)` | native/global | Atomic +=delta under FollowerData's mutex; returns the new clamped value. --- Reads for SetSandboxing / SetIsFollower --- |
| `Actor[] Native_GetCasualFollowers()` | native/global | True if the actor is in SA's sandbox state. Every CASUAL follower (hasFollowPkg set, never registered as a companion). hasFollowPkg is SA's bookkeeping and g... |
| `Actor[] Native_GetDeadTrackedFollowers()` | native/global |  |
| `Actor[] Native_GetActiveFollowerRoster()` | native/global | Tracked followers who are dead (isFollower && IsDead): they stay tracked until Papyrus purges them after the grace period, and the active roster leaves them ... |
| `Bool Native_GetIsFollower(Actor akActor)` | native/global | The active roster: every FollowerDataStore entry with isFollower, resolved and alive, minus the player. No duplicates. |
| `Bool Native_HasFollowerData(Actor akActor)` | native/global | True if the actor is on the roster. |
| `Native_SetInteractionTime(Actor akActor, Float gameTimeSec)` | native/global | True iff actor has ANY FollowerData entry, even with isFollower=false. Survives soft-dismiss; only cleared by explicit Purge. NOT a follower test (travel, fo... |
| `Float Native_GetInteractionTime(Actor akActor)` | native/global | Record the player's last interaction with this follower (drives rapport neglect). |
| `Native_SetPlayerBlurb(Actor akActor, String blurb)` | native/global | Read the last-interaction time. 0.0 = never interacted (no neglect penalty). |
| `String Native_GetPlayerBlurb(Actor akActor)` | native/global | Store the LLM-written blurb for how this follower feels about the player (shown on the Companions page). "" clears it. |
| `Actor[] Native_TickAllRelationships(Float moodChange, Float rapportLossOnNeglect, Float currentTimeSec, Float neglectSecondsThreshold, Float leavingThreshold, Bool allowLeaving)` | native/global | The player-relationship blurb, or "" if never assessed. |
| `Int Native_AmbientBanter_FireToLLM(Float hearingRadius, Float pairRadius, Int maxPairs)` | native/global | --- Ambient banter: the request and the gamemaster_dialogue event JSON are built in C++ so non-ASCII names survive (Papyrus string concat mangled them). |
| `Form Native_FindShoutOnActor(Actor akTeacher, String shoutName)` | native/global | Scan for banter pairs and send the LLM request. Returns >0 pairs sent, 0 no candidates / hostile cell, -1 bridge unavailable. The reply fires SeverActions_Am... |
| `Form Native_Shout_GetNextWord(Form akShout)` | native/global |  |
| `String Native_Shout_WordName(Form akWord)` | native/global |  |
| `Int Native_Shout_KnownWordCount(Form akShout)` | native/global |  |
| `Bool Magelight_OpenTradePrompt(Actor counterparty, Int gold, String counterpartyName, String itemName, Int qty, Bool playerBuys, Int timeoutMs)` | native/global | How many of the Shout's three words the player knows (0-3). |
| `Magelight_CloseTradePrompt()` | native/global |  |
| `Bool Magelight_IsTradePromptOpen()` | native/global | Force-close the trade prompt (silent). |
| `Bool Magelight_IsTradePromptAvailable()` | native/global | True while a trade prompt is on screen. |
| `Bool Native_LLM_Dispatch(String promptName, String contextJson, String modEventName)` | native/global | True when the trade prompt view is created and ready. |
| `String Native_AmbientBanter_GetReadyEventJson()` | native/global |  |
| `Actor Native_AmbientBanter_GetReadySpeaker()` | native/global | After SeverActions_AmbientBanterReady with numArg 1.0: the gamemaster_dialogue event JSON for SkyrimNetApi.RegisterEvent. "" = nothing ready. |
| `Actor Native_AmbientBanter_GetReadyTarget()` | native/global | Speaker actor for the prepared event. None if not ready. |
| `Native_AmbientBanter_ClearReady()` | native/global | Target actor for the prepared event. None if not ready. |
| `Int Travel_Begin(Actor akActor, ObjectReference akDestination, Keyword akKeyword, Float arrivalThreshold, String callbackTag, Int options, Int maxDurationSeconds, Int speed)` | native/global | Clear the ready slot after Papyrus consumes it. Idempotent. --- Travel Orchestrator (TravelOrchestrator.h) --- A session ticks ~1/s (arrival, stuck escalatio... |
| `Int Travel_BeginXY(Actor akActor, Float destX, Float destY, Float destZ, Keyword akKeyword, Float arrivalThreshold, String callbackTag, Int options, Int maxDurationSeconds)` | native/global |  |
| `Travel_Cancel(Int handle)` | native/global | Begin travel to raw coordinates (no destination ref). Otherwise same as Travel_Begin. |
| `Int Travel_CancelByActor(Actor akActor)` | native/global | Cancel a travel session. Fires the completion event with status 'cancelled'. |
| `Bool Travel_IsActive(Int handle)` | native/global | Cancel all active travels for this actor. Returns the count cancelled. |
| `Int Travel_GetState(Int handle)` | native/global |  |
| `String Travel_GetStateName(Int stateCode)` | native/global |  |
| `Float Travel_GetDistance(Int handle)` | native/global | idle\|preflight\|departing\|traveling\|recovering\|waiting\|arrived\|aborted\|gaveup\|timedout\|cancelled\|waitdone\|waittimeout\|stayended. |
| `Int Travel_GetActiveCount()` | native/global | Live 2D distance from actor to destination, or -1 if unavailable. |
| `Bool Travel_SetSpeed(Int handle, Int speed)` | native/global |  |
| `Int Travel_GetSpeed(Int handle)` | native/global | Update a live session's speed preset; the caller still swaps the package. |
| `Travel_RegisterSpeedPackages(Package akWalk, Package akJog, Package akRun, Package akDefault)` | native/global |  |
| `Package Travel_GetSpeedPackage(Int speed)` | native/global | Register the four speed packages once at init. Any slot may be None. |
| `Int Travel_ParseSpeedFromText(String text)` | native/global | Resolve a speed preset (0-3) to the registered Package; falls back to default. |
| `String Travel_GetSpeedName(Int speed)` | native/global | Parse natural-language ("hurry up", "slow down", "run") to a speed preset. |
| `Bool Magelight_OpenRetainerAssignPrompt(Actor akNpc, String asNamedPlace, String asJob, String asArrangement, Int aiTimeoutMs)` | native/global | Human name: 0->"walking", 1->"jogging", 2->"running", else "moving". --- Assign-retainer popup: a non-pausing card offered when the player marks work for a n... |
| `Magelight_CloseRetainerAssignPrompt()` | native/global |  |
| `Bool Magelight_IsRetainerAssignPromptOpen()` | native/global | Silently dismiss the assign-retainer popup (no hire). |
| `Bool Magelight_IsRetainerAssignPromptAvailable()` | native/global | True while the assign-retainer popup is showing. |
| `Bool Magelight_OpenTravelPrompt(Actor akNpc, String asNamedPlace, Int aiTimeoutMs)` | native/global | True if the assign-retainer popup view is created and ready to open, and always True in VR immersive mode (the open call resolves it). --- Travel prompt (non... |
| `Magelight_CloseTravelPrompt()` | native/global | Open the travel popup for this NPC; asNamedPlace prefills the destination. Confirm fires SeverActions_TravelPromptResult (sender = NPC, strArg = place). Fals... |
| `Bool Magelight_IsTravelPromptOpen()` | native/global | Silently dismiss the travel popup (no travel). |
| `Bool Magelight_IsTravelPromptAvailable()` | native/global | True while the travel popup is showing. |
| `Magelight_SetCampMeta(Float hoursEstablished, Float distanceUnits)` | native/global | True if the travel popup view is created and ready to open. --- Camp pushers for Sever's Hearth (Magelight_SetPinnedRestStop and Magelight_SetCampStatus are ... |
| `Magelight_SetCampThreats(String warning)` | native/global |  |
| `Magelight_SetCampMarked(Bool marked)` | native/global | Push a short threats warning to the Survival page's camp section; "" clears it. |
| `Magelight_SetCampSandboxPref(Bool enabled)` | native/global | Push whether the camp has a world-map marker (the Mark/Unmark button label). |
| `Stuck_StartTracking(Actor akActor)` | native/global | --- StuckDetector, ArrivalMonitor, the page JSON builder, ambient banter pair queries --- |
| `Stuck_StopTracking(Actor akActor)` | native/global | Begin tracking an actor for stuck detection |
| `Int Stuck_CheckStatus(Actor akActor, Float checkInterval, Float moveThreshold)` | native/global | Stop tracking an actor for stuck detection |
| `Float Stuck_GetTeleportDistance(Actor akActor)` | native/global |  |
| `Bool Stuck_IsTracked(Actor akActor)` | native/global | Recommended teleport distance for the actor's escalation level. |
| `Stuck_ResetEscalation(Actor akActor)` | native/global | True if the actor is tracked for stuck detection. |
| `Stuck_ClearAll()` | native/global | Reset the actor's escalation level (after a successful unstick). |
| `Int Stuck_GetTrackedCount()` | native/global | Clear all stuck tracking. |
| `Int Stuck_CheckDeparture(Actor akActor, Float departureThreshold)` | native/global | Number of actors tracked for stuck detection. |
| `Bool Stuck_PreflightReachable(Actor akActor, ObjectReference akDestination, Float speed = 2.0, Float slop = 64.0)` | native/global |  |
| `Bool Stuck_PreflightReachableXYZ(Actor akActor, Float destX, Float destY, Float destZ, Float speed = 2.0, Float slop = 64.0)` | native/global |  |
| `Bool Stuck_ShouldAbort(Actor akActor)` | native/global | Same as Stuck_PreflightReachable but for raw coordinates (no ref). |
| `Bool Stuck_GiveUpToEditorLocation(Actor akActor)` | native/global |  |
| `Arrival_Register(Actor akActor, ObjectReference akDestination, Float distanceThreshold, String callbackTag)` | native/global |  |
| `Arrival_RegisterXY(Actor akActor, Float destX, Float destY, Float distanceThreshold, String callbackTag)` | native/global |  |
| `Arrival_Cancel(Actor akActor)` | native/global | Arrival_Register for an X/Y point. |
| `Bool Arrival_IsTracked(Actor akActor)` | native/global | Cancel arrival monitoring for an actor. |
| `Float Arrival_GetDistance(Actor akActor)` | native/global | True if the actor is watched for arrival. |
| `Int Arrival_GetTrackedCount()` | native/global | Current distance from a watched actor to their destination, or -1 if not watched. |
| `Arrival_RegisterLOS(Actor akActor, ObjectReference akDestination, Float distanceThreshold, String callbackTag)` | native/global | Number of actors watched for arrival. |
| `Arrival_RegisterLOSXY(Actor akActor, Float destX, Float destY, Float distanceThreshold, String callbackTag)` | native/global | Arrival_Register that also needs line of sight. |
| `Arrival_ClearAll()` | native/global | Arrival_RegisterXY that also needs line of sight. |
| `Magelight_BeginPage(String page)` | native/global | Clear all arrival monitoring data. |
| `Magelight_AddString(String key, String value)` | native/global | Start building JSON for a page. Resets any in-progress build. |
| `Magelight_AddBool(String key, Bool value)` | native/global | Add a string key-value to the current object. |
| `Magelight_AddInt(String key, Int value)` | native/global | Add a boolean key-value (C++ writes true/false, not TRUE/FALSE). |
| `Magelight_AddFloat(String key, Float value)` | native/global | Add an integer key-value to the current object. |
| `Magelight_BeginArray(String key)` | native/global | Add a float key-value to the current object. |
| `Magelight_EndArray()` | native/global | Start a JSON array under the given key. |
| `Magelight_BeginObject()` | native/global | End the current array. |
| `Magelight_BeginNamedObject(String key)` | native/global | Start an anonymous object (typically inside an array). |
| `Magelight_EndObject()` | native/global | Start a named object under the given key. |
| `Magelight_PushString(String value)` | native/global | End the current object (named or anonymous). |
| `Magelight_PushInt(Int value)` | native/global | Push a bare string value into the current array. |
| `Magelight_PushFloat(Float value)` | native/global | Push a bare integer value into the current array. |
| `Magelight_PushBool(Bool value)` | native/global | Push a bare float value into the current array. |
| `Magelight_SendPage()` | native/global | Push a bare boolean value into the current array. |
| `Int Native_AmbientBanter_ScanAndCache(Float hearingRadius, Float pairRadius, Int maxPairs)` | native/global | Serialize the built JSON and send it to the UI. |
| `Int Native_AmbientBanter_GetPairFormA(Int idx)` | native/global |  |
| `Int Native_AmbientBanter_GetPairFormB(Int idx)` | native/global |  |
| `String Native_AmbientBanter_GetPairNameA(Int idx)` | native/global |  |
| `String Native_AmbientBanter_GetPairNameB(Int idx)` | native/global |  |
| `String Native_AmbientBanter_GetPairRaceA(Int idx)` | native/global |  |
| `String Native_AmbientBanter_GetPairRaceB(Int idx)` | native/global |  |
| `Float Native_AmbientBanter_GetPairDistance(Int idx)` | native/global |  |
| `Native_EvaluateActorPackage(Actor akActor)` | native/global | --- SpellCastManager, SituationMonitor --- (Native_GetActorProcessLevel is on SeverActionsNative, where GuardFinder registers it.) |
| `Bool Native_InjectSpellIntoPackage(Package akPackage, Spell akSpell)` | native/global |  |
| `Bool Native_IsSelfDeliveredSpell(Spell akSpell)` | native/global |  |
| `Bool Native_IsHealingSpell(Spell akSpell)` | native/global | True if the spell's delivery type is Self (costliest effect targets the caster). |
| `Int Native_GetEffectiveMagickaCost(Actor akCaster, Spell akSpell, Bool bDualCasting)` | native/global |  |
| `Bool Native_IsCasterStillCasting(Actor akCaster)` | native/global | Magicka cost the caster will actually pay, post skill/perk modifiers. Doubled for dual cast. |
| `Native_ForceReleaseCast(Actor akCaster)` | native/global | True while the caster's graph reports IsCastingLeft/IsCastingRight (the stuck-charge watchdog). |
| `Native_DiagnoseCastSetup(Actor akActor, Spell akSpell)` | native/global | Interrupt + fire animation release events on both hands. Recovers a caster stuck in ChargeLoop. |
| `Native_EquipSpellOnActor(Actor akActor, Spell akSpell, Int aiSlot)` | native/global |  |
| `Spell Native_CloneSpellForCast(Actor akActor, Spell akSource, Bool abDualCasting)` | native/global |  |
| `Bool Native_ForceFireSpell(Actor akActor, Spell akSpell, ObjectReference akTarget)` | native/global |  |
| `SituationMonitor_SetEnabled(Bool enabled)` | native/global |  |
| `Bool SituationMonitor_IsEnabled()` | native/global |  |
| `String SituationMonitor_GetSituation(Actor akActor)` | native/global | Check if the outfit auto-switch half of the situation monitor is enabled. |
| `SituationMonitor_ForceEvaluate(Actor akActor)` | native/global | Get the current detected situation for an actor (adventure, town, home, sleep). |
| `SituationMonitor_SetScanInterval(Int ms)` | native/global | Force immediate situation re-evaluation for an actor, bypassing stability delay. |
| `Int SituationMonitor_GetScanInterval()` | native/global | Set the scan interval in milliseconds (1000-30000, default 3000). |
| `SituationMonitor_SetStabilityThreshold(Int ms)` | native/global | Get the current scan interval in milliseconds. |
| `Int SituationMonitor_GetStabilityThreshold()` | native/global | Set the stability threshold in milliseconds (1000-30000, default 5000). |
| `SituationMonitor_RescueSandboxers()` | native/global | Get the current stability threshold in milliseconds. |
| `SituationMonitor_SetSafeInteriorEnabled(Bool enabled)` | native/global | Bring auto-sandboxing followers left in a previous cell to the player (call on cell load). |
| `Bool SituationMonitor_IsSafeInteriorEnabled()` | native/global | Enable or disable the safe-interior auto-sandbox. Session-only; SeverActions_Follow re-pushes it on load. |
| `Int Native_Bounty_Get(Faction crimeFaction)` | native/global | Check if safe interior auto-sandbox is currently enabled in C++. === BOUNTY STORE: tracked bounty per crime faction, cosave 'BNTY' === Set <= 0 and Clear dro... |
| `Native_Bounty_Set(Faction crimeFaction, Int amount)` | native/global | Return the tracked bounty for the given crime faction (0 if none). |
| `Int Native_Bounty_Mod(Faction crimeFaction, Int delta)` | native/global | Set absolute bounty for the faction. amount <= 0 removes the entry and its events. |
| `Int Native_Bounty_ModFor(Actor akOffender, Faction crimeFaction, Int delta)` | native/global | Atomically add delta; returns the new total (0 once it reaches <= 0). BNTY v3 offender axis: an NPC's own tracked bounty. akOffender None (or the player) mea... |
| `Int Native_Bounty_GetFor(Actor akOffender, Faction crimeFaction)` | native/global |  |
| `Native_Bounty_AddEventFor(Actor akOffender, Faction crimeFaction, Int delta, String crimeType, String holdName)` | native/global |  |
| `Native_Bounty_Clear(Faction crimeFaction)` | native/global |  |
| `Native_Bounty_ClearAll()` | native/global | Remove the bounty entry for this faction. |
| `Int Native_Bounty_GetCount()` | native/global | Wipe the whole store, NPC offenders' entries included. |
| `Int Native_Bounty_GetTotal()` | native/global | Number of entries in the store, NPC offenders' included. |
| `Int Native_Bounty_SnapshotAll()` | native/global | The player's tracked bounty summed over every hold. --- Paired snapshot (player entries, at most 32): call SnapshotAll, then the two getters, which read that... |
| `Faction[] Native_Bounty_GetSnapshotFactions()` | native/global | Capture the player's bounty entries into the snapshot. Returns the count. |
| `Int[] Native_Bounty_GetSnapshotAmounts()` | native/global | Read the factions from the snapshot captured by Native_Bounty_SnapshotAll. Index-aligned with GetSnapshotAmounts. |
| `Native_Bounty_AddEvent(Faction crimeFaction, Int delta, String crimeType, String hold)` | native/global | Read the amounts from the snapshot captured by Native_Bounty_SnapshotAll. Index-aligned with GetSnapshotFactions. --- Bounty event log (the Law & Crime timel... |
| `Int GetLastStolenValue()` | native/global | === LOOT THEFT (InventoryUtils.h) === ProcessLoot / PickUpItemSilent leave the theft result for the getters below; read it right after. Owned takes never rai... |
| `Faction GetLastStolenCrimeFaction()` | native/global | Summed gold value of OWNED items taken by the most recent ProcessLoot / PickUpItemSilent. 0 if the source was unowned (no theft). |
| `Bool IsRefOwnedByNonPlayer(ObjectReference ref)` | native/global | Crime faction the theft bounty should be charged to (owner NPC's crime faction, else the player's current-location crime faction). None if unresolved. |
| `Bool IsTheftWitnessed(Actor thief, Float radius)` | native/global | True if ref is owned by someone other than the player / a player-allied faction. Used to route owned pickups through the silent path. |
| `String Native_Loot_DescribeContents(ObjectReference source, Int maxNotable)` | native/global | True if a loaded, alive, awake, non-follower actor within radius has line-of-sight to the thief. Gates the SA theft bounty so unseen looting is free. |
| `Int PickUpItemSilent(Actor akActor, ObjectReference itemRef)` | native/global |  |
| `Actor FindNearestDeadByName(Actor origin, String name, Float radius)` | native/global | Move a world item into akActor's inventory WITHOUT Activate (no vanilla theft alarm), best-effort flag it stolen and record the theft. Returns the count move... |
| `Ceasefire_SetSurrenderedFaction(Faction f)` | native/global | Nearest DEAD actor named `name` within radius of origin, so a living namesake can't shadow the corpse. Falls back to the global index when no loaded corpse m... |
| `Ceasefire_SetHostileFactionsList(FormList l)` | native/global | The faction pacified actors are put INTO. |
| `Bool Ceasefire_ApplyToActor(Actor akActor, Actor akPartner)` | native/global | The "normally hostile" factions: an actor's membership in any is stashed for restore on break and sets wasNormallyHostile. The ESP never fills this list; uns... |
| `Actor[] Ceasefire_PropagateGroup(Actor akInitiator, Actor akPartner, Float radius)` | native/global | Zero aggression, faction-swap, stop combat, register. True if newly applied, false if already monitored. |
| `Ceasefire_ForceBreak(Actor akActor)` | native/global | Ceasefire the initiator, the partner and the initiator's faction allies nearby: those in the fight and idle aggressive outlaws, never a companion. Returns ev... |
| `Bool Ceasefire_IsWasNormallyHostile(Actor akActor)` | native/global | Restore aggression, factions and relationship rank WITHOUT the broken ModEvent (FullCleanup, so the prompt sees no yield-broken transition). |
| `Yield_SetSurrenderedFaction(Faction f)` | native/global | The entry's wasNormallyHostile flag (Papyrus mirrors it to StorageUtil for prompts). === YIELD (YieldMonitor, cosave 'YLDD') === The monitor converts a yield... |
| `Yield_SetHostileFactionsList(FormList l)` | native/global | The faction yielded actors are put INTO. |
| `Bool Yield_ConvertToSurrendered(Actor akActor)` | native/global | The "normally hostile" factions: an actor's membership in any is stashed for restore on revert / return-to-crime and sets wasNormallyHostile. Same TruceEligi... |
| `Yield_ReturnToCrime(Actor akActor)` | native/global | Zero aggression, swap hostile factions for SeverSurrenderedFaction, hold the base's aggro radius off, and store the originals in the entry. True if a hostile... |
| `Yield_ForceBreak(Actor akActor)` | native/global | Deliberate revert: restore aggression and hostile factions, leave SeverSurrenderedFaction, unregister (the aggro radius comes back once no hold needs it). Si... |
| `Bool Yield_IsWasNormallyHostile(Actor akActor)` | native/global | Same as Yield_ReturnToCrime (named for FullCleanup's call site). |
| `Bool Brawl_Begin(Actor a, Actor b)` | native/global | The entry's wasNormallyHostile flag, for the prompt-side StorageUtil mirror. === BRAWL MANAGER: fist-fight pairs (player-NPC and NPC-NPC) === Vanilla DGIntim... |
| `Brawl_End(Actor actor, Int reason)` | native/global |  |
| `Bool Brawl_IsActive(Actor a)` | native/global |  |
| `Actor Brawl_GetOpponent(Actor a)` | native/global | True iff `a` is in an active brawl. |
| `Brawl_SetDGFaction(Faction f)` | native/global | Returns the other participant in `a`'s active brawl, or None if not brawling. |
| `Brawl_SetBrawlerCS(CombatStyle cs)` | native/global |  |
| `Actor Brawl_GetLastWinner()` | native/global |  |
| `Actor Brawl_GetLastLoser()` | native/global |  |
| `Int Brawl_GetLastReason()` | native/global |  |
| `Cooldown_Set(Actor akActor, Float durationSeconds)` | native/global | Reason code of the last brawl to end (see Brawl_End), 0 if none. === COMBAT COOLDOWN (cosave 'CDWN') === Per-actor cooldown set after a yield, ceasefire or b... |
| `Bool Cooldown_IsActive(Actor akActor)` | native/global |  |
| `Cooldown_Clear(Actor akActor)` | native/global | True while the actor's cooldown runs. Drops an expired entry. |
| `Int Native_Debt_Add(Actor creditor, Actor debtor, Int amount, String reason, Float dueGameDays, Bool isRecurring, Float intervalDays, Int creditLimit, Int recurringCharge)` | native/global | Clear the actor's cooldown. === DEBT STORE (cosave 'DEBT'): gold owed between actors === Ids are monotonic Ints (>= 1) assigned at Add and never recycled, so... |
| `Bool Native_Debt_Remove(Int id)` | native/global |  |
| `Bool Native_Debt_Exists(Int id)` | native/global | Remove the debt. True if it existed. |
| `Int Native_Debt_GetCount()` | native/global | True while the debt is in the store. |
| `Int[] Native_Debt_GetAllIDs()` | native/global | Number of debts in the store. |
| `Actor Native_Debt_GetCreditor(Int id)` | native/global | All live debt ids, unordered. |
| `Actor Native_Debt_GetDebtor(Int id)` | native/global |  |
| `Int Native_Debt_GetAmount(Int id)` | native/global |  |
| `String Native_Debt_GetReason(Int id)` | native/global |  |
| `Float Native_Debt_GetDueGameDays(Int id)` | native/global |  |
| `Int Native_Debt_GetCreditLimit(Int id)` | native/global | 0.0 = open-ended. |
| `Bool Native_Debt_GetIsRecurring(Int id)` | native/global | 0 = unlimited. |
| `Float Native_Debt_GetIntervalDays(Int id)` | native/global |  |
| `Float Native_Debt_GetLastRecurredGameDays(Int id)` | native/global |  |
| `Int Native_Debt_GetRecurringCharge(Int id)` | native/global |  |
| `Bool Native_Debt_GetOverdueNotified(Int id)` | native/global |  |
| `Bool Native_Debt_GetReportedToGuards(Int id)` | native/global |  |
| `Int Native_Debt_ModifyAmount(Int id, Int delta)` | native/global |  |
| `Native_Debt_MarkRecurred(Int id, Float gameDays)` | native/global |  |
| `Native_Debt_SetOverdueNotified(Int id, Bool value)` | native/global | Stamp lastRecurredGameDays, the recurring-cycle cursor. |
| `Native_Debt_SetReportedToGuards(Int id, Bool value)` | native/global |  |
| `Int Native_Debt_FindByTriple(Actor creditor, Actor debtor, String reason)` | native/global |  |
| `Int Native_Debt_FindFirstPair(Actor creditor, Actor debtor)` | native/global | A creditor + debtor + reason match (reason case-insensitive), or 0. |
| `Int Native_Debt_FindRecurringPair(Actor creditor, Actor debtor)` | native/global |  |
| `Int Native_Debt_SumOwed(Actor creditor, Actor debtor)` | native/global | A recurring creditor -> debtor debt, or 0. |
| `Int Native_Debt_SumOwedBy(Actor debtor)` | native/global | Total gold debtor owes creditor across all their debts. |
| `Int Native_Debt_SumOwedTo(Actor creditor)` | native/global |  |
| `Bool Native_Debt_HasAnyDebt(Actor actor)` | native/global |  |
| `Bool Native_Debt_IsCreditorOnAnyDebt(Actor actor)` | native/global |  |
| `Int Native_Debt_ReduceForPayment(Actor creditor, Actor debtor, Int amountPaid)` | native/global |  |
| `Int Native_Debt_FindBestForGiveItem(Actor giver, Actor receiver)` | native/global |  |
| `Int Native_Debt_Tick(Bool overdueEnabled, Float graceGameDays, Float reportGameDays)` | native/global | --- Debt tick + event drain --- Native_Debt_Tick applies recurring charges and overdue / guard-report changes and queues SkyrimNet events. SkyrimNet's event ... |
| `Int Native_Debt_PendingEventCount()` | native/global |  |
| `Int Native_Debt_PendingEvent_Kind(Int index)` | native/global |  |
| `String Native_Debt_PendingEvent_Name(Int index)` | native/global |  |
| `String Native_Debt_PendingEvent_Content(Int index)` | native/global |  |
| `String Native_Debt_PendingEvent_Key(Int index)` | native/global |  |
| `Int Native_Debt_PendingEvent_TTL(Int index)` | native/global |  |
| `Actor Native_Debt_PendingEvent_Creditor(Int index)` | native/global |  |
| `Actor Native_Debt_PendingEvent_Debtor(Int index)` | native/global |  |
| `Native_Debt_ClearPendingEvents()` | native/global |  |
| `String Native_GetPairBlurb(Actor akActor, Actor akTarget)` | native/global | === Follower pair relationships === |
| `Int Native_GetLastAssessEventId(Actor akActor)` | native/global | The LLM-written blurb of how akActor feels about akTarget, or "". === Per-follower scalars on FollowerData (FLWD v10) === An unset value reads 0 / false / No... |
| `Native_SetLastAssessEventId(Actor akActor, Int value)` | native/global |  |
| `Int Native_GetLastAssessMemoryId(Actor akActor)` | native/global |  |
| `Native_SetLastAssessMemoryId(Actor akActor, Int value)` | native/global |  |
| `Int Native_GetLastAssessDiaryId(Actor akActor)` | native/global |  |
| `Native_SetLastAssessDiaryId(Actor akActor, Int value)` | native/global |  |
| `Int Native_GetLastInterAssessEventId(Actor akActor)` | native/global | Dedup watermarks for the inter-follower (pair) opinions assess loop. |
| `Native_SetLastInterAssessEventId(Actor akActor, Int value)` | native/global |  |
| `Int Native_GetLastInterAssessMemoryId(Actor akActor)` | native/global |  |
| `Native_SetLastInterAssessMemoryId(Actor akActor, Int value)` | native/global |  |
| `Int Native_GetLastInterAssessDiaryId(Actor akActor)` | native/global |  |
| `Native_SetLastInterAssessDiaryId(Actor akActor, Int value)` | native/global |  |
| `Bool Native_GetHomeSceneSuspended(Actor akActor)` | native/global | Suppresses home behaviour re-entry until cleared. |
| `Native_SetHomeSceneSuspended(Actor akActor, Bool value)` | native/global |  |
| `Bool Native_GetLeaveWarned(Actor akActor)` | native/global | Set once the "wants to leave" warning has fired (dedup). |
| `Native_SetLeaveWarned(Actor akActor, Bool value)` | native/global |  |
| `Float Native_GetDeathTime(Actor akActor)` | native/global | Game-time seconds when the follower's death was detected; 0 = none recorded. |
| `Native_SetDeathTime(Actor akActor, Float value)` | native/global |  |
| `Form Native_GetOrigCombatStyleForm(Actor akActor)` | native/global | Pre-recruitment combat style, restored on dismiss. |
| `Native_SetOrigCombatStyleForm(Actor akActor, Form combatStyle)` | native/global |  |
| `Bool Native_GetEssentialOff(Actor akActor)` | native/global | Essential-flag tracking. |
| `Native_SetEssentialOff(Actor akActor, Bool value)` | native/global |  |
| `Bool Native_GetWasEssential(Actor akActor)` | native/global |  |
| `Native_SetWasEssential(Actor akActor, Bool value)` | native/global |  |
| `Bool Native_GetRecruitedViaSerana(Actor akActor)` | native/global | Recruited through Serana's vampire-companion route (a custom-AI signal). |
| `Native_SetRecruitedViaSerana(Actor akActor, Bool value)` | native/global |  |
| `String Native_GetCompanionOpinions(Actor akActor)` | native/global | === Per-follower text (FLWD v11) === companionOpinions: markdown built by FollowerSystemHydrator. lifeEventHistory: "- [when] summary" lines of recent off-sc... |
| `Native_SetCompanionOpinions(Actor akActor, String value)` | native/global |  |
| `String Native_GetLifeEventHistory(Actor akActor)` | native/global |  |
| `Native_SetLifeEventHistory(Actor akActor, String value)` | native/global |  |
| `String Native_GetLifeSummary(Actor akActor)` | native/global | === Life summary and work / play marker labels (FLWD v12) === |
| `Native_SetLifeSummary(Actor akActor, String value)` | native/global |  |
| `String Native_GetWorkLocationName(Actor akActor)` | native/global |  |
| `Native_SetWorkLocationName(Actor akActor, String value)` | native/global |  |
| `String Native_Truce_ExplainActor(Actor akActor, Bool abNecromancers, Bool abForsworn, Bool abVampires)` | native/global | === Truce probes (read-only diagnostics) === Would this actor be pacified ("held by the truce" when it already is), and if not, which gate refused it: quest ... |
| `String Native_Truce_ExplainTarget(Bool abNecromancers, Bool abForsworn, Bool abVampires)` | native/global | Same, for the actor under the crosshair. Vampires count only with abVampires AND a vampire PLAYER. |
| `String Native_Truce_ExplainNearby(Float afRadius, Bool abNecromancers, Bool abForsworn, Bool abVampires)` | native/global | Log a verdict for every in-scope or held loaded actor within afRadius (<= 0 = 3000; a held one counts as eligible, reason "held"), skipping the rest, so one ... |
| `String Native_Camp_Probe()` | native/global | === Camp probes (diagnostics) === Every camp the sweep has found: name, state, member count and leader. |
| `String Native_Camp_FreezeHere()` | native/global | Freeze respawn for the camp the player stands in: kNeverResets on its encounter zone (what actually stops repopulation) plus Location.cleared (the map only).... |
| `String Native_Camp_ThawHere()` | native/global | Undo Native_Camp_FreezeHere for the camp the player stands in. |
| `Native_Truce_SetEnabled(Bool abEnabled)` | native/global | === Truce controls === Master switch. OFF restores every pacified actor at once. |
| `Native_Truce_SetScope(Bool abNecromancers, Bool abForsworn, Bool abVampires)` | native/global | The opt-in faction groups (bandits are always in scope). Vampires count only while the PLAYER is one. |
| `Native_Truce_SetIncludeLeaders(Bool abInclude)` | native/global | Include named camp leaders / bosses (default ON: the chief is the one worth negotiating with). The quest, essential and frenzied gates still apply. |
| `Native_Truce_SetIncludeQuestNPCs(Bool abInclude)` | native/global | Include actors a RUNNING quest is using (default ON: camp chiefs are often radiant targets). An attack still breaks the truce, so kill objectives play out as... |
| `Native_Truce_SetRadius(Float afRadius)` | native/global | Sweep radius in units, clamped 512-12000 (default 8000). |
| `Int Native_Truce_PacifiedCount()` | native/global | How many actors are pacified now (the restore ledger's size). |
| `Native_Truce_RestoreAll()` | native/global | Panic button / uninstall path: restore every pacified actor now. |
| `String Native_GetPlayLocationName(Actor akActor)` | native/global | The play-marker label (FLWD v12, with Native_GetWorkLocationName above). |
| `Native_SetPlayLocationName(Actor akActor, String value)` | native/global |  |
| `Int Native_GetSchedAliasIndex(Actor akActor, Int aiSchedType)` | native/global | === Schedule alias pools (FLWD v16) === The NPC's alias index in each of the three 200-alias schedule quests (SeverActions_SchedHome/Work/RelaxQuest). aiSche... |
| `Native_SetSchedAliasIndex(Actor akActor, Int aiSchedType, Int aiIndex)` | native/global |  |
| `Bool Native_GetAliasesMigrated()` | native/global | One-way Route B -> alias migration flag (store-global, cosaved), set once before the first migration fill batch. |
| `Native_SetAliasesMigrated(Bool abMigrated)` | native/global |  |
| `Int[] Native_GetSchedPoolUsage()` | native/global | Pool usage for the MCM / board: Int[3] {homeUsed, workUsed, relaxUsed}. |
| `Native_SetWorkHoursOverride(Actor akActor, Float afStart, Float afEnd)` | native/global | === Work-hours override (FLWD v17) === Game hours 0-24, -1 = inherit the global WORK window. start > end wraps past midnight; 0-24 is round the clock. Work b... |
| `Native_ClearWorkHoursOverride(Actor akActor)` | native/global |  |
| `Float Native_GetWorkHoursOverrideStart(Actor akActor)` | native/global |  |
| `Float Native_GetWorkHoursOverrideEnd(Actor akActor)` | native/global |  |
| `Int Native_GetFollowAliasIndex(Actor akActor)` | native/global | === Follow alias pool (FLWD v18) === The companion's alias in the 200-alias SeverActions_FollowQuest (Follower_000..199); -1 = not alias-held (legacy slot, o... |
| `Native_SetFollowAliasIndex(Actor akActor, Int aiIndex)` | native/global |  |
| `Int Native_GetGuardAliasIndex(Actor akActor)` | native/global | === Guard alias pool (FLWD v19) === A guard-mode retainer's alias in the 100-alias SeverActions_GuardQuest (Guard_00..99); -1 = not alias-held. The alias's G... |
| `Native_SetGuardAliasIndex(Actor akActor, Int aiIndex)` | native/global |  |
| `Native_Arrest_SetActiveArrest(Int arrestState, Actor guard, Actor prisoner, ObjectReference jailMarker, String jailName, Float approachStart, Float escortStart)` | native/global | === Active player arrest: the arrest quest's FSM state (cosave 'AARS') === |
| `Native_Arrest_ClearActiveArrest()` | native/global |  |
| `Int Native_Arrest_GetActiveArrestState()` | native/global |  |
| `Actor Native_Arrest_GetActiveArrestGuard()` | native/global |  |
| `Actor Native_Arrest_GetActiveArrestPrisoner()` | native/global |  |
| `ObjectReference Native_Arrest_GetActiveArrestJailMarker()` | native/global |  |
| `String Native_Arrest_GetActiveArrestJailName()` | native/global |  |
| `Native_Arrest_SetDispatchContext(Actor guard, Int phase, Actor target, ObjectReference returnMarker, Actor sender, ObjectReference homeMarker, String reason, Bool isHome, Float origAggro, Float origConf)` | native/global | === Per-guard dispatch context + the active dispatch guard (cosave 'ARDC') === |
| `Native_Arrest_SetDispatchPhase(Actor guard, Int phase)` | native/global |  |
| `Native_Arrest_ClearDispatchContext(Actor guard)` | native/global |  |
| `Int Native_Arrest_GetDispatchPhase(Actor guard)` | native/global |  |
| `Actor Native_Arrest_GetDispatchTarget(Actor guard)` | native/global |  |
| `ObjectReference Native_Arrest_GetDispatchReturnMarker(Actor guard)` | native/global |  |
| `Actor Native_Arrest_GetDispatchSender(Actor guard)` | native/global |  |
| `ObjectReference Native_Arrest_GetDispatchHomeMarker(Actor guard)` | native/global |  |
| `String Native_Arrest_GetDispatchReason(Actor guard)` | native/global |  |
| `Bool Native_Arrest_GetDispatchIsHome(Actor guard)` | native/global |  |
| `Float Native_Arrest_GetDispatchOrigAggro(Actor guard)` | native/global |  |
| `Float Native_Arrest_GetDispatchOrigConf(Actor guard)` | native/global |  |
| `Native_Arrest_SetActiveDispatchGuard(Actor guard)` | native/global |  |
| `Actor Native_Arrest_GetActiveDispatchGuard()` | native/global |  |
| `Native_Arrest_SetPendingEvidence(Actor sender, String narration, Actor guard)` | native/global | === Pending evidence (cosave 'ARPE') === Keyed by the SENDER (the crime reporter); the deferred-sender singleton tracks the current sender through the dispat... |
| `Native_Arrest_ClearPendingEvidence(Actor sender)` | native/global |  |
| `Bool Native_Arrest_HasPendingEvidence(Actor sender)` | native/global |  |
| `String Native_Arrest_GetPendingNarration(Actor sender)` | native/global |  |
| `Actor Native_Arrest_GetPendingGuard(Actor sender)` | native/global |  |
| `Native_Arrest_SetDeferredSender(Actor sender)` | native/global |  |
| `Actor Native_Arrest_GetDeferredSender()` | native/global |  |
| `Int Native_Survival_GetLastEatAttempt(Actor akActor)` | native/global | === Survival: last eat attempt (SurvivalDataStore v3) === The hunger bracket (a multiple of 10) of the follower's last auto-eat attempt; the survival tick re... |
| `Native_Survival_SetLastEatAttempt(Actor akActor, Int bracket)` | native/global |  |
| `Native_ArrestSession_SetOriginalOutfit(Actor prisoner, Form outfit)` | native/global | === Arrest: the prisoner's original outfit ('ARST' v3) === |
| `Form Native_ArrestSession_GetOriginalOutfit(Actor prisoner)` | native/global |  |
| `Native_Ledger_RecordEvent(Int amount, Bool isOut, String source, Actor counterparty, String hold, String reason, Int debtId)` | native/global | The prisoner's jail marker is Native_Jailed_GetMarker (JailedNPCStore). === Ledger (LedgerStore): the World page's gold transaction log === source: a stable ... |
| `Int Native_Ledger_RawCount()` | native/global |  |
| `Int Native_Ledger_DailyCount()` | native/global | Raw entries held (the last ~30 game days). |
| `Native_Ledger_ClearAll()` | native/global | Daily aggregate buckets (capped at ~10 game years). |
| `Bool Native_HydrateFollowerSystem_DidRun()` | native/global | Wipe the whole ledger (raw entries, daily buckets, names, lifetime totals). A reset hook; nothing calls it yet. === FollowerSystemHydrator === Native twin of... |
| `Int Native_HydrateFollowerSystem_Run()` | native/global |  |
| `Actor[] Native_ScanPlayerCellForLiveActors()` | native/global |  |
| `Native_Survival_SetEnabled(Bool abEnabled)` | native/global | Alive, non-player, non-commanded actors in the player's parent cell. === Survival switch and the Fertility cell scan === |
| `Actor[] Native_ScanPlayerCellFemales3DLoaded()` | native/global |  |
| `Int Native_Commission_Add(Actor crafter, Actor customer, Form item, Int count, String itemName, String crafterName, String customerName, Int priceTotal, Int depositPaid, Float etaDays)` | native/global | === CommissionStore (cosave 'CMSN'): deferred crafting orders === CommissionItem takes a 50% deposit and records the smith's ETA; Native_Commission_Tick flip... |
| `Bool Native_Commission_Remove(Int id)` | native/global |  |
| `Bool Native_Commission_Exists(Int id)` | native/global | Remove the commission. True if it existed. |
| `Int Native_Commission_GetCount()` | native/global | True while the commission is in the store. |
| `Int[] Native_Commission_GetAllIDs()` | native/global | Number of active commissions across all crafters. |
| `Actor Native_Commission_GetCrafter(Int id)` | native/global | All live commission ids, unordered. |
| `Actor Native_Commission_GetCustomer(Int id)` | native/global |  |
| `Form Native_Commission_GetItem(Int id)` | native/global |  |
| `Int Native_Commission_GetItemCount(Int id)` | native/global |  |
| `String Native_Commission_GetItemName(Int id)` | native/global |  |
| `Int Native_Commission_GetPriceTotal(Int id)` | native/global |  |
| `Int Native_Commission_GetDepositPaid(Int id)` | native/global |  |
| `Int Native_Commission_GetBalanceDue(Int id)` | native/global |  |
| `Float Native_Commission_GetReadyAtDays(Int id)` | native/global |  |
| `Int Native_Commission_GetStatus(Int id)` | native/global |  |
| `Int Native_Commission_FindReadyForCrafter(Actor crafter)` | native/global | 0 = Ordered (smith still working), 1 = Ready (waiting for collection), -1 = no such id. |
| `Bool Native_Commission_HasReadyForCrafter(Actor crafter)` | native/global |  |
| `Int Native_Commission_CountForCrafter(Actor crafter)` | native/global |  |
| `Float Native_Commission_ParseEtaDays(String text)` | native/global | Active commissions (any status) for this crafter; drives the smith's backlog line. |
| `Int Native_Commission_Tick()` | native/global | --- Commission tick + event drain --- Native_Commission_Tick flips matured orders to Ready and queues a commission_ready event for each (kind 1, ShortLived).... |
| `Int Native_Commission_PendingEventCount()` | native/global |  |
| `Int Native_Commission_PendingEvent_Kind(Int index)` | native/global |  |
| `String Native_Commission_PendingEvent_Name(Int index)` | native/global |  |
| `String Native_Commission_PendingEvent_Content(Int index)` | native/global |  |
| `String Native_Commission_PendingEvent_Key(Int index)` | native/global |  |
| `Int Native_Commission_PendingEvent_TTL(Int index)` | native/global |  |
| `Actor Native_Commission_PendingEvent_Crafter(Int index)` | native/global |  |
| `Actor Native_Commission_PendingEvent_Customer(Int index)` | native/global |  |
| `Native_Commission_ClearPendingEvents()` | native/global |  |
| `Native_Commission_RecordCompleted(Int id)` | native/global | Copy a commission into the completed-history log (World -> Ledger), stamped with the collection time. Call just before removing it on collection. |
| `Bool Magelight_OpenCommissionPrompt(Actor akSmith, Int aiAmountNow, String asSmithName, String asItemName, Int aiTotal, Int aiDeposit, Int aiBalance, String asMode, Int aiTimeoutMs)` | native/global | --- Commission confirm overlay (deposit at order, balance at pickup) --- Non-pausing, on the SeverActionsPrompt view like Magelight_OpenPaymentPrompt. asMode... |
| `Magelight_CloseCommissionPrompt()` | native/global | Open the overlay. True if shown (then wait for SeverActions_CommissionPromptChoice). False if the UI is unavailable, another prompt is open or another view h... |
| `Bool Magelight_IsCommissionPromptOpen()` | native/global | Close the overlay without firing a choice (a decline). |
| `Bool Magelight_IsCommissionPromptAvailable()` | native/global | True while the overlay is shown. |
| `Int Native_PayHoldBountyByName(Actor akGuard, String asOffenderName)` | native/global | True once the bridge is up and the view has finished its DOM-ready handshake. Check before Magelight_OpenCommissionPrompt. Pay a NAMED offender's bounty thro... |
| `Int Native_ResolveHoldBountyByName(Actor akGuard, String asOffenderName)` | native/global | Read-only: what the named offender owes in the guard's hold (0 = nothing). Seeds the confirm popup. |
| `Bool Magelight_OpenBountyPrompt(Actor akGuard, Int aiAmount, String asOffenderName, Int aiTimeoutMs)` | native/global | Non-pausing bounty-payment confirm. True if it opened (the choice arrives as the SeverActions_BountyPayChoice ModEvent); False = the caller pays directly. |
| `Magelight_CloseBountyPrompt()` | native/global |  |
| `Bool Magelight_IsBountyPromptOpen()` | native/global |  |
| `Bool Magelight_IsBountyPromptAvailable()` | native/global |  |
| `Native_QuestAwareness_SetEnabled(Bool abEnabled)` | native/global | === Quest awareness === |
| `Form Letter_DeliverToCourier(Actor akSender, Actor akCourier, String asSubject, String asBody, String asReason, String asSenderName = "")` | native/global | AutoQuestAwareness master toggle. Off: stage events are still tracked, but no sever_quest_awareness summary LLM call is made. The prompt-presence check is na... |
| `Int Letter_Count()` | native/global |  |
| `Int Letter_LatestId()` | native/global | Number of archived letters. |
| `Int Letter_DebugDeliverTest()` | native/global | Id of the last delivered letter (0 if none). |
| `Form Native_Survival_PullFoodFromParty(Actor akFollower)` | native/global | DEBUG: deliver a hardcoded test letter on a vanilla note, to test the reading loop from the console. === Survival: party-larder auto-eat === Move one of the ... |
| `Actor Courier_Spawn(Actor akTarget, Float afDistance)` | native/global | === Courier (letter-delivery NPC) === |
| `Courier_Release(Actor akCourier)` | native/global | Bring the courier (one WICourierNPC, placed on first use and reused) on navmesh beside akTarget (afDistance <= 1) or afDistance units behind it, to walk up. ... |

## SeverActionsNativeExt2 (447)

| Signature | Flags | Doc |
|---|---|---|
| `Bool Native_GetLLMCallsEnabled()` | native/global | ── Enterprises (see ENTERPRISES.md), mixed with other toggles ────────────── |
| `Native_SetLLMCallsEnabled(Bool abEnabled)` | native/global |  |
| `Bool Native_GetFollowersCanTravel()` | native/global |  |
| `Native_SetFollowersCanTravel(Bool abEnabled)` | native/global |  |
| `Actor Native_GetKillerOf(Actor akActor)` | native/global |  |
| `Venture_SetTaxEnabled(Bool abEnabled)` | native/global |  |
| `Venture_SetTaxMult(Int aiPercent)` | native/global | Master toggle for hold taxes on weekly enterprise income. |
| `Int Venture_AdjustHoldTaxForJarl(Actor akJarl, Int aiDeltaPct)` | native/global | Scale on the marginal hold-tax brackets, 0-200 percent (100 = baseline). |
| `Int Venture_GetHoldTaxForJarl(Actor akJarl)` | native/global |  |
| `Venture_DebugAdd(Actor akAssignee, Int job, Int arrangement, Int wageWeekly)` | native/global | The jarl's hold tax rate at a 250g take (-1 = no crime faction). |
| `Venture_DebugRemove(Actor akAssignee)` | native/global | Hire a test retainer. job: 0 Miner 1 Merchant 2 Alchemist 3 Farmer 4 Fence 5 Mercenary 6 Courtesan 7 Guard 8 Lumberjack 9 Custom 10 Blacksmith 11 Hunter 12 B... |
| `Venture_ForceSettle()` | native/global | Remove a retainer (debug cleanup / re-hire). |
| `Venture_Collect(Actor akAssignee)` | native/global | Force every active venture due and run a settlement pass now (logs each step). |
| `Venture_CollectInPerson(Actor akAssignee)` | native/global | Pay one retainer's pending escrow (gold + goods) to the player, remotely (board/MCM). Refuses a defiant Tribute retainer; dialogue uses Venture_CollectInPerson. |
| `Venture_CollectAll()` | native/global | Face-to-face collect (dialogue): the only route to a DEFIANT Tribute retainer's withheld escrow; answering the dare makes them back down until the next settle. |
| `Venture_PayAllArrears()` | native/global | Collect pending escrow from every retainer. |
| `Actor[] Venture_ListCourtesans()` | native/global | Pay back-wages across the roster, cheapest-first, clearing as many retainers as the player's purse can fully cover. |
| `Venture_BookClientCoin(Actor akCourtesan, Int aiAmount)` | native/global |  |
| `Venture_Bail(Actor akAssignee)` | native/global |  |
| `Venture_SettleBounty(Actor akAssignee)` | native/global | Pay a JAILED fence retainer's bounty from the player's gold to free them from the cell early. No-op unless the retainer is actually jailed. Pay an ACTIVE fen... |
| `Venture_ForceArrest(Actor akAssignee)` | native/global |  |
| `Venture_Reassure(Actor akAssignee)` | native/global | Debug: deterministically arrest+jail a retainer now (seeds a test bounty if none). |
| `Venture_BrushOff(Actor akAssignee)` | native/global | Temper hearing SUCCESS (heard out face to face). Consensual terms: morale up, any standing notice withdrawn. Coerced terms: cowed for one settle, no morale r... |
| `Venture_GrantRaiseInPerson(Actor akAssignee)` | native/global | Temper hearing FAILURE (grievance dismissed to their face): a bigger morale drop than a no-show; a resentful/aggrieved consensual retainer gives notice at on... |
| `Venture_SetTemperEnabled(Bool abEnabled)` | native/global | Temper hearing: the player agrees in conversation to raise pay (or ease coerced terms). Grants the pending ask, re-grants refused terms, or synthesizes stand... |
| `Venture_SetLevyEnabled(Bool abEnabled)` | native/global | Master toggle for the Temper consequence ladder. Off = morale still tracks, but no complaint letters, pilfering, notices, defiance, betrayal or escapes; stan... |
| `Bool Venture_GetLevyEnabled()` | native/global |  |
| `Bool Native_LeashHasHandLeash()` | native/global | Current state of the Imperial Levy master switch. |
| `Bool Familiarity_SetBlurb(Actor akActor, String asText)` | native/global |  |
| `Bool Familiarity_ImportBlurb(Actor akActor, String asText)` | native/global |  |
| `Native_Familiarity_SetTier(Actor akActor, String asTier)` | native/global |  |
| `Bool Native_IsLeashFrameworkInstalled()` | native/global |  |
| `Bool Native_IsSkyMessageInstalled()` | native/global |  |
| `Bool Native_IsIEDInstalled()` | native/global |  |
| `Bool Venture_Hire(Actor akAssignee, String asJob, String asArrangement)` | native/global |  |
| `Venture_PayArrears(Actor akAssignee)` | native/global | Hire an NPC as a retainer. Job/arrangement are free text (normalized natively). Returns false on unparseable job or if already a retainer. |
| `Bool Venture_ClaimsJailThisWeek(Actor akAssignee)` | native/global | Pay a retainer's owed back-wages from the player's gold; clearing it restores good standing. |
| `Venture_GrantLoan(Actor akAssignee)` | native/global | True while this actor's venture already put them in custody this settle week. The off-screen life sim checks it before its own arrest/bounty consequence, so ... |
| `Int Venture_MigrateCampCuts()` | native/global | Grant the loan this retainer asked for - gold leaves the player's purse, a DebtStore entry backs it, and repayment is garnished from THEIR weekly take. No-op... |
| `Venture_RefuseLoan(Actor akAssignee)` | native/global |  |
| `Venture_ForgiveLoan(Actor akAssignee)` | native/global | Refuse the loan this retainer asked for. Costs loyalty and starts an ask cooldown. No-op if no ask is pending. |
| `Bool Venture_Dismiss(Actor akAssignee)` | native/global | Write off what this retainer still owes on a loan - clears the balance and the backing DebtStore entry, and buys real loyalty. No-op if they owe nothing. |
| `Int Venture_Count()` | native/global | End a retainer's service (amicable - no exit theft). Returns false if not a retainer. |
| `Bool Venture_IsRetainer(Actor akActor)` | native/global | Number of venture records, whatever their status. |
| `Actor Venture_GetAssigneeAt(Int index)` | native/global | True if this actor has a venture record, whatever its status (a deserter or a hostile ex-retainer included). See Venture_IsActiveRetainer. |
| `String Venture_LetterSubject(Actor akRetainer)` | native/global | The retainer at an index (0..Venture_Count()-1); the order holds only while the roster is unchanged. None if out of range or not loadable. |
| `String Venture_LetterBody(Actor akRetainer)` | native/global | Pending courier-letter subject for this retainer ("" if none). Queued by the worklife story gen; pull on the SeverActions_VentureLetter ModEvent. |
| `String Venture_LetterReason(Actor akRetainer)` | native/global | Pending courier-letter body for this retainer ("" if none). |
| `Venture_ClearLetter(Actor akRetainer)` | native/global | Pending courier-letter reason tag for this retainer. |
| `Venture_DebugRequestLetter(Actor akRetainer)` | native/global | Drop the pending courier letter for this retainer (call after dispatching). |
| `Bool Venture_DebugForceAmbush()` | native/global | DEBUG: force an LLM-generated letter from this retainer; a courier goes out when the model returns (the real settle->letter->courier path). |
| `Venture_RegisterAmbushThug(Actor akThug)` | native/global | DEBUG: force a retainer-grudge ambush now, skipping the delay/cooldown/location gates (an armed grudge, else one armed on a deserter, else any venture entry;... |
| `Venture_ClearAmbushThugs()` | native/global | Mark a spawned actor as part of the live ambush standoff, so the is_ambush_thug decorator offers them Stand Down / Attack. Cleared on resolve. |
| `String Venture_AmbushTaunt(Actor akDeserter)` | native/global | Clear the live-ambush thug roster when the standoff resolves (stood down, attacked or failed). |
| `Venture_StageThugDirective(Actor akThug, Actor akDeserter)` | native/global | The lead thug's spoken opener: who sent them and why (templated from the deserter's grievance). |
| `Venture_Dump()` | native/global | Give a spawned thug a high-importance memory to hold and parley until the player answers, then resolve by stand-down or attack, so they don't swing on the fi... |
| `Venture_SetEnabled(Bool abEnabled)` | native/global | Log a summary of every venture (escrow, purse, arrears, heat, loyalty, status). |
| `Bool Camp_Swear(Actor akSpeaker, Bool abViaLeader)` | native/global | Enable/disable the autonomous weekly settlement heartbeat. ─── Camp takeover ────────────────────────────────────────────────────────── The speaker's camp sw... |
| `Actor Camp_LeaderAtPlayer()` | native/global | The leader of the camp the player is standing in (None if none). |
| `Actor Camp_AnyMemberAtPlayer()` | native/global | Any living member of the camp the player is standing in. |
| `Bool Camp_Release(Actor akMember)` | native/global | Let a camp go: closes its books, thaws the respawn freeze and drops it back to wild. |
| `Bool Camp_Renounce(Actor akLeader)` | native/global | The chief renounces the oath (hostile Camp_Release): books close, the camp reverts to wild and the whole crew turns on the player. Refuses non-leaders. |
| `Int Camp_State(Actor akMember)` | native/global | 0 wild / 1 leaderless / 2 sworn / -1 not in a camp. |
| `Bool Camp_IsLeader(Actor akActor)` | native/global | Is this actor the leader of their camp? |
| `Int Camp_CampIdOf(Actor akActor)` | native/global | ── War-band muster ────────────────────────────────────────────────────── Camp ids cross as Int, bit-exact (ESL-range ids come out negative). |
| `Actor[] Camp_GetMembers(Int aiCampId)` | native/global |  |
| `Int Camp_RosterCount(Int aiCampId)` | native/global | Full roster size, including members whose refs do not resolve right now (detached cell); Camp_GetMembers returns only the resolvable ones. |
| `Bool Camp_SetMustered(Int aiCampId, Bool abOn)` | native/global |  |
| `Bool Camp_IsMustered(Int aiCampId)` | native/global |  |
| `Bool Camp_IsSworn(Int aiCampId)` | native/global |  |
| `Bool Faction_RemoveClean(Actor akActor, Faction akFaction)` | native/global | True removal of a runtime-added faction membership. RemoveFromFaction only writes rank -1, a second entry beside any later membership, which rank-blind reade... |
| `Bool Native_ArrestSession_IsGuardOnTask(Actor akActor)` | native/global | True while akActor is the guard of a live arrest or dispatch; false once their part ends (jailing, a release, a cancel), though a jailed prisoner's session s... |
| `Faction Native_ArrestSession_GetCrimeFaction(Actor akPrisoner)` | native/global | The prisoner's arrest session's crime faction (the jurisdiction the arrest resolved); None without a session. |
| `Faction Hold_GetCrimeFactionForRef(ObjectReference akRef)` | native/global | ── Hold sites: the hold a place belongs to (its location chain's LCTN FNAM) ── The registered hold's crime faction akRef stands in; None when the place maps ... |
| `Int Hold_SiteStatusForRef(ObjectReference akRef)` | native/global | Where akRef stands: 0 = in no hold, 1 = in a registered hold, 2 = in a hold SA cannot map (Solstheim, an unregistered modded hold). |
| `String Hold_GetJailNameForCrime(Faction akCrimeFaction)` | native/global | The registered jail name ("Riften Jail") / hold name ("The Rift") of a crime faction; "" if it is not a registered hold's. |
| `String Hold_GetHoldNameForCrime(Faction akCrimeFaction)` | native/global |  |
| `Bool FriendlyFire_IsProtected(Actor akActor)` | native/global | True for a player teammate, a rostered follower or a retainer on guard duty: the companions the friendly-fire guard keeps from fighting the player or each ot... |
| `Bool FriendlyFire_TakeForgiven(Actor akActor, Float afSeconds)` | native/global | True, once, when the friendly-fire guard caught akActor turning on the player within the last afSeconds of real time: the mark is used up. |
| `Actor Combat_FindAllyAttacker(Actor akAttacker, Actor akAlly)` | native/global | Whom a companion told to attack akAlly means to fight: akAlly's combat target, else the nearest actor fighting akAlly; None when akAlly is in no fight. Never... |
| `Bool Bond_ApplyAssessment(Actor akActor, Int aiRapport, Int aiTrust, Int aiLoyalty, Int aiMood, String asBlurb, String asCause)` | native/global | A relationship assessment's reply: adds the deltas inside the bond ranges, sets a non-empty summary, and puts what moved (with asCause) in the Companions pag... |
| `Bool Bond_NoteSources(Actor akActor, String asReply)` | native/global | After Bond_ApplyAssessment: the lines the reply's "sources" cite (only those the assessment was shown), onto the history entry it wrote and as what the read ... |
| `Bond_NoteTurn(Actor akActor, Actor akTarget)` | native/global | Notes on the Companions page's history that akActor turned on akTarget and left the player's service. |
| `Native_SetForcedCombatPartner(Actor akActor, Actor akPartner)` | native/global | Records who akActor's SA forced fight is against (ForceAttack), so the friendly-fire guard exempts that pair only. Cleared with the forced-combat flag. |
| `Bool WalkWithMe_Leads(Actor akActor)` | native/global | True while Walk With Me leads akActor (seated in its quest alias now or within 30 s): SA's follow upkeep stands down for them. False without Walk With Me. |
| `ObjectReference Camp_HomeMarker(Int aiCampId)` | native/global |  |
| `Float Camp_TravelHoursTo(Actor akMember)` | native/global |  |
| `Camp_SetTakeoverEnabled(Bool abEnabled)` | native/global | Master toggle for camp takeover (the Truce has its own). Off removes the takeover actions from eligibility. |
| `Camp_SetFreezeRespawn(Bool abEnabled)` | native/global | Toggle (default on): freeze a camp's encounter zone on takeover so it stops repopulating. |
| `Venture_SetLoansEnabled(Bool abEnabled)` | native/global | Master toggle for retainer LOAN requests (raises have their own). |
| `Venture_SetStoryCap(Int aiCap)` | native/global |  |
| `Venture_SetProductionMult(Int aiPercent)` | native/global | Max work-life vignettes (LLM calls) per settle batch. -1 = Auto (~40% of the active roster, min 1, cap 12); 0 = off (income still settles); 1-12 = fixed. Ski... |
| `Venture_NegotiateRaise(Actor akActor)` | native/global | Meet a pending raise ask halfway, in person (the NegotiateTerms action). No-op when nothing is pending. Also settles an armed hearing. |
| `Venture_SetRaisesEnabled(Bool abEnabled)` | native/global |  |
| `Venture_SetAmbushesEnabled(Bool abEnabled)` | native/global | Master toggle for retainer raise requests. Off = no raise asks, so no refusal skim; the resentment skim follows the Temper toggle. |
| `Venture_SetRenownCapEnabled(Bool abEnabled)` | native/global | Master toggle for retainer grudges: off = a wronged desertion arms no grudge and sends no thugs. |
| `String Steward_Appoint(Actor akActor, Int aiWeeklyWage, String asHoldName = "")` | native/global | Master toggle for the Renown roster cap: off = renown and tier still track, but hiring is never capped. ── Stewards ─────────────────────────────────────────... |
| `Int Steward_Dismiss(Actor akActor)` | native/global | Appoint a retainer steward of asHoldName ("" = their own hold) and sweep the hold's escrow in now. Returns the hold name, or "" if refused (not a retainer, n... |
| `Int Steward_DismissHold(String asHoldName)` | native/global | Dismiss this steward: the vault remainder is paid to the player and returned; hold retainers keep their own escrow again. 0 if not a steward. |
| `Int Steward_Collect(Actor akActor)` | native/global | Dismiss the named hold's steward (board/UI path). Returns the vault remainder paid to the player; 0 if no steward. |
| `Int Steward_CollectHold(String asHoldName)` | native/global | Pay the player this steward's whole vault and write the cash-book line. Returns the amount; 0 if not a steward or the vault is empty. |
| `String Steward_HoldNameOf(Actor akActor)` | native/global | Collect a hold's steward vault by hold name (board/UI path). Returns the amount paid to the player. |
| `Steward_VisitLegDone(Actor akSteward, Bool abArrived)` | native/global | The hold this actor stewards ("" if none). Cheap gate for dialogue/UI. ── Steward visits (ai_docs/STEWARD_VISITS.md) ────────────────────────── A steward wal... |
| `Venture_Audit_TravelLegDone(Bool abArrived)` | native/global | ── The Final Audit's approach (a real journey, not a teleport) ───────── |
| `Bool Venture_Audit_IsTraveling()` | native/global |  |
| `Native_Truce_SetDungeons(Bool abOn)` | native/global | ── Truce scope ───────────────────────────────────────────────────────── |
| `Sandbox_SetCylinder(Bool abEnabled, Float afHeight)` | native/global | ── Engine tweaks ─────────────────────────────────────────────────────── |
| `Bool Venture_FireKidnapSearch(Actor victim)` | native/global | Multi-floor sandboxing: widens the sandbox search cylinder GMSTs (fSandboxCylinderTop/Bottom) so sandboxing NPCs use other floors, at runtime with no ESP ove... |
| `Bool Venture_IsAmbushThug(Actor akActor)` | native/global | Fire a search-party standoff for a held captive (event sender = victim; the grudge-ambush machinery, its toggle and global cooldown). True if queued. SeverAc... |
| `Int Venture_AmbushThugCount()` | native/global | True while the actor is a live Venture ambush thug (mutex-guarded set). |
| `Bool Venture_RearmAbandonedGrudge(Actor akDeserter)` | native/global |  |
| `Camp_ChallengeAllow()` | native/global | ── Camp challenge ───────────────────────────────────────────────────────── In a WILD camp's interior, the first outlaw who detects the player comes over to ... |
| `Camp_ChallengeRefuse(String asWhy = "")` | native/global |  |
| `Camp_ChallengeSetEnabled(Bool abEnabled)` | native/global |  |
| `Camp_ChallengeSetCard(Bool abEnabled)` | native/global | Master toggle for the challenge encounter. |
| `Bool Camp_ChallengeCardEnabled()` | native/global |  |
| `Camp_ChallengeSetSeconds(Float afSeconds)` | native/global |  |
| `Float Camp_ChallengeGetSeconds()` | native/global | Seconds the player has to answer before the challenger gives up (clamped 10-600). |
| `Camp_ChallengeEngaged()` | native/global |  |
| `Bool Camp_ChallengeNoteAttack(Actor akAttacker)` | native/global |  |
| `Bool Camp_ChallengeIsPending(Actor akActor)` | native/global |  |
| `String Camp_Name(Actor akMember)` | native/global |  |
| `Bool Magelight_OpenChallengePrompt(Actor akChallenger, String asCampName, Int aiTimeoutMs)` | native/global | Display name of this actor's camp, or "" when they are in no registered camp. ── Challenge card ────────────────────────────────────────────────────────── |
| `Magelight_CloseChallengePrompt()` | native/global |  |
| `Bool Magelight_IsChallengePromptOpen()` | native/global |  |
| `Bool Magelight_IsChallengePromptAvailable()` | native/global |  |
| `Chrono_Request(String asEventName, Float afSeconds)` | native/global | ─── Chronometer (per-script tick service) ──────────────────────────────── Replaces RegisterForSingleUpdate on quest 0D62, whose one pending timer is shared ... |
| `Chrono_Cancel(String asEventName)` | native/global |  |
| `Int Chrono_TickCountSinceLoad(String asEventName)` | native/global | Drop a pending tick; no-op when none is pending under that name. |
| `Int Kernel_AbiVersion()` | native/global | --- Kernel session (plan 3.4 K0, R15) ------------------------------------- |
| `Bool Kernel_OnSessionStart()` | native/global |  |
| `Int Kernel_SkyrimNetApiVersion()` | native/global |  |
| `Int Kernel_SkyrimNetPackageApi()` | native/global |  |
| `Float Kernel_RealTime()` | native/global |  |
| `Bool Module_IsUsable(String asModuleId)` | native/global | --- Module registry (plan 6.2, M-R) --------------------------------------- Which modules this install carries, from the FOMOD's marker files (SKSE/Plugins/S... |
| `String Module_State(String asModuleId)` | native/global |  |
| `String Module_Name(String asModuleId)` | native/global |  |
| `String Module_Option(String asModuleId)` | native/global | The module's display name ("" for an unknown id). |
| `Bool Module_IsModular()` | native/global |  |
| `String[] Module_ListInstalled()` | native/global | True when the Modular install-mode marker (and only it) is present. |
| `Module_ReportBound(String[] asModuleIds)` | native/global | The ids of every Installed module, in manifest order. |
| `Bool Migration_TryClaim(String asName, Int aiVersion)` | native/global | --- Migration ledger (plan 3.0 M-H, DR14) --------------------------------- Claim, then copy or re-derive, then MarkDone. Claims are per session (cleared on ... |
| `Bool Migration_IsDone(String asName, Int aiVersion)` | native/global |  |
| `Migration_MarkDone(String asName, Int aiVersion)` | native/global | True when the migration is recorded done at aiVersion or later. |
| `Bool Migration_AdoptSentinel(String asName, Int aiVersion, Bool abSentinelDone)` | native/global |  |
| `Bool Script_IsBound(String asScript)` | native/global | --- Script access (plan 6.3, B-38) ---------------------------------------- Declared properties of a script bound to quest 0x000D62, through the ScriptObject... |
| `Bool Script_GetBool(String asScript, String asProp, Bool abDefault)` | native/global |  |
| `Int Script_GetInt(String asScript, String asProp, Int aiDefault)` | native/global |  |
| `Float Script_GetFloat(String asScript, String asProp, Float afDefault)` | native/global | The declared Int property's value, or aiDefault on a refusal (as GetBool). |
| `String Script_GetString(String asScript, String asProp, String asDefault)` | native/global | The declared Float property's value, or afDefault on a refusal (as GetBool). |
| `Bool Script_SetBool(String asScript, String asProp, Bool abValue)` | native/global | The declared String property's value, or asDefault on a refusal (as GetBool). |
| `Bool Script_SetInt(String asScript, String asProp, Int aiValue)` | native/global |  |
| `Bool Script_SetFloat(String asScript, String asProp, Float afValue)` | native/global | Write the declared Int property; true when written, false on a refusal. |
| `Bool Script_SetString(String asScript, String asProp, String asValue)` | native/global | Write the declared Float property; true when written, false on a refusal. |
| `Bool Settings_GetBool(String asKey)` | native/global | Write the declared String property; true when written, false on a refusal. --- Settings Authority (plan 3.5 M-S, DR18) ------------------------------- One pe... |
| `Int Settings_GetInt(String asKey)` | native/global |  |
| `Float Settings_GetFloat(String asKey)` | native/global | As Settings_GetBool, for an Int row (0 for an unknown key). |
| `String Settings_GetString(String asKey)` | native/global | As Settings_GetBool, for a Float row (0.0 for an unknown key). |
| `Settings_NoteLegacyWrite(String asKey, String asValue)` | native/global | As Settings_GetBool, for a String row ("" for an unknown key). |
| `Settings_Set(String asKey, String asValue)` | native/global |  |
| `String[] Mcm_Pages()` | native/global | The MCM row server (plan 3.0 M-D): SeverActions_MCM draws from Native/data/mcm_layout.json (compiled in as McmLayout.h) through these six. |
| `String[] Mcm_PageRows(String asPageId)` | native/global |  |
| `String[] Mcm_MenuOptions(String asListId)` | native/global |  |
| `String Mcm_Contract(String asKey)` | native/global |  |
| `String[] Mcm_Sources()` | native/global |  |
| `String[] Mcm_ModuleRows()` | native/global |  |
| `String[] Settings_PendingSeeds()` | native/global |  |
| `Bool Settings_SeedFromStorageUtil(String asKey, String asValue)` | native/global |  |
| `String[] Settings_MirrorRows()` | native/global |  |
| `Int Depot_Count()` | native/global | --- Stock & Trade depots -------------------------------------------------- Per-hold trade stock: 9 depot chests + 9 fence caches in the never-loaded SeverAc... |
| `String Depot_HoldName(Int aiIndex)` | native/global | Number of holds with depots (9). |
| `ObjectReference Depot_GetChest(Int aiIndex, Bool abFence)` | native/global | Display name for a depot index ("" out of range). |
| `Int Depot_Value(Int aiIndex, Bool abFence)` | native/global |  |
| `Int Depot_IndexForCrimeFaction(Int aiRuntimeFactionId)` | native/global | Sellable value of the hold's stock (legit depots exclude stolen-flagged stacks). |
| `Bool Travel_SetSpeedByActor(Actor akNPC, Int speed)` | native/global | Hold index for a runtime crime-faction FormID, -1 if none. ─── Travel ─────────────────────────────────────────────────────────────── |
| `Bool Travel_HasAlias(Int handle)` | native/global |  |
| `Int Native_AmbientAction_FireToLLM(Float hearingRadius, Float pairRadius, Int maxCandidates)` | native/global | ─── Ambient Actions (promote half) ─────────────────────────────────────── See ai_docs/AMBIENT_ACTIONS.md. Pumped by SeverActions_Ambient (CheckAmbientAction... |
| `Int Native_AmbientAction_GetReadyKind()` | native/global |  |
| `Actor Native_AmbientAction_GetInitiator()` | native/global | IntentKind of the pending intent (0 none, 1 solo, 2 social) or 0 if none ready. |
| `Actor Native_AmbientAction_GetAddressee()` | native/global | The NPC who will take the action (None if no intent ready). |
| `String Native_AmbientAction_GetActionName()` | native/global | The NPC the initiator announces to (social intents only; None otherwise). |
| `String Native_AmbientAction_GetDestination()` | native/global | Whitelisted action name, e.g. "TravelToPlace" (empty if none ready). |
| `Actor Native_AmbientAction_GetTarget()` | native/global | TravelToPlace only: the chosen place name. |
| `String Native_AmbientAction_GetItemName()` | native/global | Brawl opponent / give-buy-craft counterparty. None for travel/sit. |
| `Int Native_AmbientAction_GetQuantity()` | native/global | GiveItem / BuyItem / CookMeal / BrewPotion / CraftItem: the item or recipe name. |
| `Int Native_AmbientAction_GetGold()` | native/global | Item count, clamped 1..10 natively. |
| `Bool Native_AmbientAction_GetWaitForPlayer()` | native/global | GiveGold amount / BuyItem price, clamped 1..500 natively. |
| `String Native_AmbientAction_GetAnnounceEventJson()` | native/global | waitForPlayer flag for the travel intent. |
| `Native_AmbientAction_ClearReady()` | native/global |  |
| `Int Native_AmbientAction_PollGate(Actor akInitiator)` | native/global | Clear the ready slot; also resets the social gate once it has resolved. Idempotent. |
| `Native_AmbientAction_AbortGate(Actor akInitiator)` | native/global |  |
| `String Native_BuildGMDialogueEventJson(String asSpeaker, String asTarget, String asTopic, String asDirection)` | native/global | Force-abort the ambient social gate (player interrupt / poll ceiling). |
| `Int Marker_DropHere(Actor akPlacer, String asName)` | native/global | ─── Named Travel Markers (ai_docs/NAMED_MARKERS.md) ────────────────────── |
| `String Marker_GetName(Int aiId)` | native/global |  |
| `Bool Marker_Rename(Int aiId, String asName)` | native/global | The marker's user-facing name ("" = unknown id). |
| `Bool Marker_Delete(Int aiId)` | native/global | Rename a marker (names clamp to 64 chars; empty refused). |
| `Int Marker_Count()` | native/global | Remove the registry row AND disable+delete the placed marker ref. |
| `String Marker_ListJson()` | native/global | How many named markers exist. |
| `Bool Travel_ReleaseStaleAliasFor(Actor akActor)` | native/global | JSON array of id/name/ref/loc/cell rows for UI and debugging. Names JSON-escaped. |
| `ObjectReference Marker_PickRotationTarget(Actor akNpc, ObjectReference akAnchor)` | native/global |  |
| `Bool Travel_IsTravelingByActor(Actor akActor)` | native/global |  |
| `Bool Travel_ArmWait(Int handle, Float waitUntilGameTime, Bool waitForPlayer, String placeLabel)` | native/global | ─── The arrival wait (SeverActions_TravelCore) ───────────────────────── |
| `Int Travel_AdoptWaiting(Actor akActor, ObjectReference akDest, Keyword akKeyword, Float waitUntilGameTime, Bool waitForPlayer, String placeLabel, Int pinAliasId)` | native/global |  |
| `Bool Travel_HasAliasByActor(Actor akActor)` | native/global |  |
| `Bool Travel_SlotHasLiveOwner(Int slot)` | native/global | Actor-keyed Travel_HasAlias: the live journey holds a Traveler_NN pool alias. |
| `Bool Travel_NotifySpokenTo(Actor akActor)` | native/global |  |
| `Int Travel_GetPhaseByActor(Actor akActor)` | native/global |  |
| `Actor[] Travel_GetWaitingActors()` | native/global | 0 = no live journey, 1 = on the road, 2 = waiting at the destination. |
| `Actor[] Travel_GetOrderedJourneyActors()` | native/global | Every actor in a live arrival wait (the load-time sandbox re-apply). |
| `String Travel_GetPlaceLabelByActor(Actor akActor)` | native/global |  |
| `Bool Travel_SharesDestination(Actor akA, Actor akB)` | native/global | The place label of the actor's live journey ("" when none). |
| `Actor[] Travel_ResolveGroup(Actor akSpeaker, String asNames)` | native/global | True when both are on a live journey, on the road or waiting, to the same place. ─── TravelToPlace's group order (TravelGroup.h; the card in MagelightTravelP... |
| `Actor[] Travel_KeepEligible(Actor[] akActors)` | native/global |  |
| `Bool Magelight_OpenTravelPromptGroup(Actor akLead, Actor[] akOthers, String asNamedPlace, Int aiTimeoutMs)` | native/global | The living ones of akActors that TravelToPlace's eligibility rules still let go, in order. |
| `Actor[] Follow_ResolveGroup(Actor akSpeaker, String asNames, Bool abWait)` | native/global | ─── WaitForPlayerHere / ResumeFollowing's group order (CompanionGroup.h) ─── |
| `String ItemList_Plan(Actor akOwner, Actor akDefaultRecipient, String asList, Int aiDefaultCount, Int aiTotalGold, Bool abHandOver, Bool abCapToStock)` | native/global | ─── Item lists: one trade or hand-over carrying several items, each optionally for someone else (ItemList.h) ─── |
| `Form[] ItemList_Items(String asPlan)` | native/global |  |
| `Actor[] ItemList_Recipients(String asPlan)` | native/global | The plan's items, one per line in order. |
| `String ItemList_Shortfall(Actor akSeller, String asPlan)` | native/global | The plan's recipients, one per line in order. |
| `Int ItemList_HandOver(Actor akOwner, Actor akTo, Form akItem, Int aiCount, Bool abShopStock)` | native/global | What akSeller no longer has of a trade plan's lines, in English; "" when every line is still in stock. |
| `Bool Magelight_OpenTradePromptBasket(Actor akCounterparty, Int aiGold, String asCounterpartyName, String asPlan, Bool abPlayerBuys, Int aiTimeoutMs)` | native/global |  |
| `Bool Travel_JourneySetInt(Actor akActor, String asKey, Int aiValue)` | native/global | ─── The travel core's journey record (cosaved in TRVL; outlives the journey's entry until its teardown) ─── Keys: "handle", "wasFollower", "sbxOwned" (Int) a... |
| `Int Travel_JourneyGetInt(Actor akActor, String asKey, Int aiMissing)` | native/global | Record an Int field of the actor's journey record. False for a key that is not an Int field. |
| `Bool Travel_JourneySetForm(Actor akActor, String asKey, Form akValue)` | native/global | The Int field of the actor's journey record, aiMissing when the record does not hold it. |
| `Form Travel_JourneyGetForm(Actor akActor, String asKey)` | native/global | Record a Form field of the actor's journey record (None included). False for a key that is not a Form field. |
| `Travel_JourneyUnset(Actor akActor, String asKey)` | native/global | The Form field of the actor's journey record, None when it holds None or nothing. |
| `Int Craft_CancelByActor(Actor akActor)` | native/global | Forget one field of the actor's journey record, or the whole record when asKey is "". |
| `Form Craft_FindClothing(String asName)` | native/global |  |
| `Bool Venture_SyncPremisesFromWork(Actor akActor, ObjectReference akMarker)` | native/global |  |
| `Bool Magelight_IsMenuOpen()` | native/global |  |
| `String Venture_Audit_State()` | native/global | == The Imperial Final Audit ================================================== |
| `Int Venture_Audit_Demand()` | native/global |  |
| `Bool Venture_Audit_IsCollector(Actor akActor)` | native/global |  |
| `Bool Venture_IsActiveRetainer(Actor akActor)` | native/global |  |
| `Bool Native_Outfit_RecordExternalChange(Actor akActor, Form akItem, Bool abIsUnequip)` | native/global | ── Combat-gear yield ───────────────────────────────────────────────────────── |
| `Native_Outfit_RecordIntrusionEquip(Actor akActor, Form akItem)` | native/global |  |
| `Int Native_Outfit_ResolveBurst(Actor akActor)` | native/global |  |
| `Int Native_Outfit_UndressWeapons(Actor akActor)` | native/global |  |
| `Int Native_Outfit_DressWeapons(Actor akActor)` | native/global |  |
| `Bool Native_Outfit_HasUndressWeapons(Actor akActor)` | native/global |  |
| `Bool Native_Outfit_ShouldYieldCombatGear(Actor akActor)` | native/global | True while an Undress holds the actor's weapons or ammo off. |
| `Bool Native_Outfit_IsSystemEnabled()` | native/global |  |
| `Bool Venture_Audit_Collect()` | native/global |  |
| `Bool Venture_Audit_Refuse()` | native/global |  |
| `Actor Venture_Audit_Collector(Int aiIndex)` | native/global |  |
| `Native_SettingsRecord(String asPage, String asKey, String asValue)` | native/global |  |
| `String Native_SettingsGetValue(String asKey, String asDefault)` | native/global |  |
| `Native_ClearSAFollowOwnership(Actor akActor)` | native/global |  |
| `Bool Native_IsNFFManaged(Actor akActor)` | native/global |  |
| `Bool Native_WasEverFollower(Actor akActor)` | native/global |  |
| `Int Sched_AliasIndexIn(Actor akActor, Quest akQuest)` | native/global |  |
| `Bool Native_IsNFFInstalled()` | native/global |  |
| `Int Native_GetFollowerOwner(Actor akActor)` | native/global | TRUE when nwsFollowerFramework.esp is in the load order. == Follower ownership - the single source of truth ========================= 0 None \| 1 SeverActions... |
| `String Native_GetFollowerOwnerName(Actor akActor)` | native/global |  |
| `Bool Native_IsTrackOnlyFollower(Actor akActor)` | native/global |  |
| `Int Follow_HeldState(Actor akActor, Faction akWaitingFaction, Faction akActiveFaction)` | native/global |  |
| `Actor[] Native_ScanPlayerCellFollowerCandidates(Faction akOurFaction)` | native/global |  |
| `Int Native_HydrateFollowerSystem_RebuildOpinions()` | native/global |  |
| `String Camp_ConsentTally(Actor akActor)` | native/global |  |
| `Actor[] Sched_GetTransitionDue(Float afGameHour, Float afWorkStart, Float afWorkEnd, Float afPlayStart, Float afPlayEnd)` | native/global | ── Schedule tick pre-filter (ScheduleTickFilter.h) ────────────────────────── Return only the actors the 30s FollowerManager schedule pass must touch. The fi... |
| `Actor[] Sched_GetSceneSuspendMismatched()` | native/global |  |
| `Int Sched_HoldYield(Actor akActor)` | native/global | The schedule's other natives, not filters: Sched_HoldYield, Sched_GetAssignedRows and Sched_GetHomedRoster (ScheduleTickFilter.h), Sched_NoteHold (HomeSandbo... |
| `Int Sched_NoteHold(Actor akActor, Int aiReason)` | native/global |  |
| `Actor[] Sched_GetAssignedRows()` | native/global |  |
| `Actor[] Sched_GetHomedRoster(Bool abLoadedOnly)` | native/global | Every living actor whose row holds a home, a work spot or a relax spot, follower or not, sorted by FormID. |
| `Int Sched_BlockInputs(Actor akActor)` | native/global |  |
| `Actor[] Sched_SleepersToRouse(Actor[] akSleepers)` | native/global |  |
| `Native_IntimateHistory_SetEnabled(Bool abEnabled)` | native/global | --- Intimacy gates ---------------------------------------------------------- Main tracks no intimate history (that is the NSFW sibling's SexualHistoryStore)... |
| `Native_IntimateHistory_SetGenderGate(Int aiGate)` | native/global |  |
| `String Native_ClosestInventoryNames(Actor akActor, String asQuery, Int aiMaxCount)` | native/global |  |
| `Bool Magelight_OpenDebtPrompt(Actor akCounterparty, Int aiAmount, String asReason, Int aiDueDays, Int aiCreditLimit, Bool abPlayerIsCreditor, Int aiTimeoutMs)` | native/global | ── Debt confirm prompt (non-pausing overlay) ─────────────────────────────── Replaces a SkyMessage modal, which does not render while the dialogue menu is up... |
| `Bool Magelight_OpenDebtPromptMode(Actor akCounterparty, String asMode, Int aiAmount, String asReason, Int aiDays, Int aiCreditLimit, Int aiCurrentAmount, Bool abPlayerIsCreditor, Int aiTimeoutMs)` | native/global | The same card for CreateRecurringDebt / ForgiveDebt / AddToDebt: asMode = recurring\|forgive\|add (anything else = the CreateDebt card). aiDays = interval (rec... |
| `Magelight_CloseDebtPrompt()` | native/global |  |
| `Bool Magelight_IsDebtPromptOpen()` | native/global |  |
| `Bool Magelight_IsDebtPromptAvailable()` | native/global |  |
| `Int Magelight_OpenTagAlongPrompt(Actor akNpc, Int aiTimeoutMs)` | native/global | The "wants to tag along" card for an NPC's own StartFollowing (setting followersTagAlongAsk). Returns 0 = follow now (the setting is off, or VR immersive mod... |
| `String[] Native_BioBlock_TabList()` | native/global | ── Bio Blocks: MCM apply / faction-rule surface (for VR) ─────────────────── SeverActions' own MCM natives, not a public API: they may change in any release.... |
| `String[] Native_BioBlock_BlockTitlesInTab(String tab)` | native/global |  |
| `Int[] Native_BioBlock_BlockIdsInTab(String tab)` | native/global |  |
| `Bool Native_BioBlock_Apply(Actor akActor, Int blockId)` | native/global |  |
| `Bool Native_BioBlock_Unapply(Actor akActor, Int blockId)` | native/global |  |
| `String[] Native_BioBlock_AssignedTitles(Actor akActor)` | native/global |  |
| `Int[] Native_BioBlock_AssignedIds(Actor akActor)` | native/global |  |
| `String[] Native_BioBlock_TargetFactionNames(Actor akActor)` | native/global |  |
| `Bool Native_BioBlock_GrantTargetFaction(Actor akActor, Int factionIndex, Int blockId)` | native/global |  |
| `String[] Native_BioBlock_FactionRuleNames()` | native/global |  |
| `Bool Native_BioBlock_RemoveFactionRule(Int index)` | native/global |  |
| `Int BioApi_Version()` | native/global | ── Bio Blocks PUBLIC API (v1; v2 added ListApplied and the SeverActions_BioBlockChanged ModEvent; v3 one-block tabs; v4 ListBlocks, GetContent and keys on Se... |
| `Bool BioApi_Define(String asKey, String asTitle, String asContent, String asTab)` | native/global | Create or update the keyed block; call it on every load (an unchanged call writes nothing). Title and content are the provider's; asTab applies only when the... |
| `Bool BioApi_Exists(String asKey)` | native/global | True while a block with this key is in the player's library. |
| `Bool BioApi_Apply(Actor akActor, String asKey)` | native/global | Apply the keyed block to an NPC; already applied is True, an unknown or deleted key False. In a one-block tab (v3) it replaces the NPC's other blocks of that... |
| `Bool BioApi_Unapply(Actor akActor, String asKey)` | native/global | Remove the keyed block from an NPC in this save; False when it was not applied in it. An every-save one stays. |
| `Bool BioApi_IsApplied(Actor akActor, String asKey)` | native/global | True when the keyed block is applied to this NPC, in this save or every save (a faction grant does not count). |
| `String[] BioApi_ListApplied(Actor akActor)` | native/global | v2. Every block the NPC's bio shows (v3: one per one-block tab), one TAB-separated record each (split with StringUtil.Split(s, "\t")): "direct" or "faction",... |
| `Bool BioApi_SetTabExclusive(String asTab, Bool abExclusive)` | native/global | v3. Mark a tab one-block: a bio shows at most one block of it, Apply replaces the one the NPC had, and a faction rule grants one. Call it on every load after... |
| `Bool BioApi_IsTabExclusive(String asTab)` | native/global | v3. True when the tab is one-block. |
| `String[] BioApi_ListBlocks(Bool abIncludeIntimate)` | native/global | v4. Every block a mod can apply (each with a key: other mods' and SeverActions' shipped ones, never the player's own), one TAB-separated record each: "intima... |
| `String BioApi_GetContent(String asKey)` | native/global | v4. The keyed block's text as the bio shows it, "" when the key names no block. |
| `Native_SetCustomAIOverride(Actor akActor, Bool abForceNormal)` | native/global | Custom-AI override: classify an NPC as a normal follower even when the curated custom-AI list matches them. Cosaved in 'CAIO', so the owner verdict is right ... |
| `Bool Native_HasCustomAIOverride(Actor akActor)` | native/global |  |
| `Bool CustomAI_SeedOverride(Actor akActor)` | native/global | Init K1's one-time seed of 'CAIO' from the StorageUtil list, add only, under the migration claim "CustomAIOverrideSeed". True when the actor was not in it yet. |
| `Bool Native_IsCustomFollowerDismissed(Actor akActor)` | native/global | True when a custom-AI follower shows a positive dismiss signal (vanilla DismissedFollowerFaction, WaitingForPlayer = -1, or any *dismiss*-named faction), as ... |
| `Actor[] Native_OutfitSlot_GetActorsWithActivePreset()` | native/global | Actors currently wearing a slot preset (the slot registry, replacing the legacy lock registry). |
| `Bool Native_OutfitSlot_HoldActivePreset(Actor akActor)` | native/global | Hold the active slot preset after an ad-hoc per-item change (Equip/ UnequipMultipleItems). It stays active, its pieces stay on and every teardown still recla... |
| `Bool Native_OutfitSlot_IsActivePresetHeld(Actor akActor)` | native/global | True while the active slot preset is held. An older DLL leaves it unbound, which reads False (enforce). |
| `Int Spell_GetRequiredSkill(Spell akSpell)` | native/global | The spell facts (SpellFactsCore): one reading for teaching, learning, the pages and the prompts. The required skill is the higher of the spell's vanilla cast... |
| `Int Spell_GetTier(Spell akSpell)` | native/global |  |
| `String Spell_GetSchool(Spell akSpell)` | native/global |  |
| `Bool Spell_IsUnteachable(Spell akSpell)` | native/global | True for a power, an ability or a disease: never taught or learned. |
| `Int Spell_GetReach(Actor akLearner, Spell akSpell)` | native/global | The learning rule (SpellLearnCore). Reach: 0 within the learner's skill, 1 a stretch (up to 25 below the requirement), 2 far beyond them (they may still try)... |
| `Int Spell_LessonFailChance(Actor akLearner, Spell akSpell, Actor akTeacher, Float afDifficultyMult)` | native/global |  |
| `Spell_MarkUnstable(Actor akActor, Spell akSpell)` | native/global | A spell learned from beyond the learner's skill is unstable (an NPC only). |
| `Int Spell_MisfireChance(Actor akActor, Spell akSpell, Float afDifficultyMult)` | native/global | 0 stable; -1 it was unstable and the caster has now mastered it; otherwise the chance (0..60) that casting it misfires, scaled by afDifficultyMult (0 = never). |
| `Bool Spell_NotePractice(Actor akActor, Spell akSpell)` | native/global | A cast of an unstable spell went right: True when practice settled it. |
| `Int Spell_GetMishapTier(Actor akLearner, Spell akSpell)` | native/global | The tier a lesson's mishap plays out at: the spell's own, one harsher on a stretch or beyond (capped at Master). |
| `Book Spell_FindTomeOnActor(Actor akActor, String asName)` | native/global | Studying a spell tome (an NPC reads a tome they carry over game hours of quiet reading; SpellLearnStore). FindTomeOnActor: the carried tome whose spell or ti... |
| `Int Spell_StartStudy(Actor akActor, Book akTome)` | native/global |  |
| `Actor Spell_StudyDue()` | native/global |  |
| `Book Spell_StudyBook(Actor akActor)` | native/global |  |
| `Float Spell_StudyHoursLeft(Actor akActor)` | native/global |  |
| `Spell_EndStudy(Actor akActor)` | native/global |  |
| `Int Spell_StudyCount()` | native/global |  |
| `Spell_ForgetTomes(Actor akActor)` | native/global | The actor's carried tomes changed (the sever_spell_tomes decorator's cache). |
| `Actor[] Spell_StudentsNearPlayer(Float afRadius)` | native/global | The actors studying a tome who are alive, loaded and within afRadius units of the player. |
| `Bool Spell_OnReadingSeat(Actor akActor)` | native/global | True while akActor sits on a seat a book can be read on (a chair, stool, bench, throne or writing chair; never a workbench, bed or lean marker). |
| `Spell_NoteLearning(Actor akLearner, Actor akTeacher, Spell akSpell, Book akTome, Int aiOutcome, Int aiReach, Bool abUnstable)` | native/global | Record a lesson's or tome study's outcome in the learning history (the sever_spell_history decorator): aiOutcome 0 failed, 1 learned roughly, 2 learned; akTe... |
| `Int Native_Outfit_PieceGuard(Form akItem)` | native/global | Why the outfit system leaves a piece alone, as bits (a piece can be several): 1 a Devious Device, 2 on the undress blacklist (any item), 4 body-mod gear (its... |
| `Bool Native_Outfit_Reconcile(Actor akActor)` | native/global | Hand an actor with an active slot preset to the outfit reconciler (the outfitReconciler setting): it looks at them at once and re-applies the preset where ne... |
| `Native_OutfitSlot_RememberWornCopies(Actor akActor, String presetName)` | native/global | Remember which copies of their armor the actor wears now for their slot preset presetName, so applying it wears those copies (NpcPresetIdentity). |
| `String Native_OutfitSlot_TakenAwayNotice(Actor akActor)` | native/global | The player-facing line naming the pieces of the actor's active preset that another mod takes away (the preset cannot go back on), or "" when none. |
| `Bool Native_Outfit_ReleaseDefaultOutfitSuppression(Actor akActor)` | native/global | Release the DefaultOutfit a lock, Undress or slot preset parked: restore it onto the base when nothing holds the suppression any more and forget the parking,... |
| `Native_Outfit_ResumeLockKeepGrace(Actor akActor, Int aiMs)` | native/global | Resume after a native apply or synchronous equip loop: drops the hard suspend and the watchdog like Native_Outfit_ResumeLock, then keeps the actor suspended ... |
| `SituationMonitor_ResetActorSituation(Actor akActor)` | native/global | Forget the situation monitor's tracked situation for akActor, so the next scan sees a change and a rule for the situation they are already in applies at once. |
| `SituationMonitor_YieldSafeInterior(Actor akActor)` | native/global | A wait took akActor over from the safe-interior relax: the monitor keeps the visit's claim but yields it, so neither its exit nor a rescue moves them. |
| `Int Native_Outfit_SuspendLockOwned(Actor akActor)` | native/global | Owned suspend for a long outfit op (BuildPreset, ApplyPresetBySlot, ClearPreset): the Native_Outfit_SuspendLock watchdog (5 min), plus an owner. While live, ... |
| `Bool Native_Outfit_ResumeLockOwned(Actor akActor, Int aiToken, Int aiGraceMs)` | native/global | End the owned suspend for aiToken: drops owner, hard suspend and watchdog, and leaves a grace of aiGraceMs ms (0 = none; 2000 after equips, as ResumeLockKeep... |
| `Int Native_Outfit_WornProtectedSlotMask(Actor akActor)` | native/global | The OR of the slot masks of every worn piece outfit enforcement leaves alone (a blacklisted piece or a Devious Device). A Papyrus re-equip must skip an item ... |
| `String[] Native_Debt_GetPlayerViewLines(Bool abPlayerIsCreditor)` | native/global | The MCM Economy page's debt lines (D34): one per resolvable debt between the player and a counterparty, in store order, "Name: <amount>g" plus " (rate, reaso... |
| `String Native_Survival_GetSeverityLabel(Int aiNeedType, Int aiValue)` | native/global | The survival word for a 0-100 need value (D34), matching SeverActions_Survival's Get<Need>LevelName word for word (thresholds 25/50/75). aiNeedType 0 hunger,... |
| `Bool Survival_PenaltiesAdopted(Actor akActor)` | native/global | Survival's stat penalties, kept in the cosave (SurvivalPenaltyCore.h kinds: 0 SpeedMult, 1 StaminaRateMult, 2 MagickaRateMult, 3 HealRateMult; amounts 0-100)... |
| `Int Survival_AdoptPenalties(Actor akActor, Int aiSpeed, Int aiStaminaRegen, Int aiMagickaRegen, Int aiHealthRegen)` | native/global |  |
| `Int Survival_SetPenalty(Actor akActor, Int aiKind, Int aiPenalty)` | native/global |  |
| `Float Survival_TakeBedRest(Actor akActor, Float afMaxHours)` | native/global | The game hours a tracked follower lay in a bed since the last call, at most afMaxHours (SurvivalRestCore.h): each hour is returned once, a Wait or Sleep skip... |
| `Bool Survival_HasNeeds(Actor akActor)` | native/global | Whether the actor's needs were ever set: a follower at 0/0/0 is rested and fed, not new. False on an older DLL. |
| `Bool Survival_IsFoodBlacklisted(Form akFood)` | native/global | Whether the food is on the party's food blacklist (FoodBlacklistCore.h): no follower eats it unless told to. False on an older DLL. |
| `Bool Wheel_IsNative()` | native/global | Quick wheel (QuickWheelBridge), the only wheel (D8). The DLL owns the key/chord and routes a pick through HotkeySink (SeverActions_Hotkey_<Name>, strArg whee... |
| `Wheel_SetKey(Int dxScanCode)` | native/global | Push a wheel key (DX scancode, -1 = none) to the sink and record it in the global settings file. No script caller (a rebind is the settings handler's keybind... |
| `Int Wheel_SyncKey(Int savedKey)` | native/global | Load-time sync: returns the key in force, the global file's when it holds one, else the save's (then recorded). Never 0, so 0 = an older DLL. The DLL now run... |
| `Int Magelight_SyncMenuKey(Int savedKey, Bool savedShift)` | native/global | The config-menu key's load-time sync: same contract, same native caller, kept for an older pex. |
| `Bool Magelight_GetMenuKeyShift()` | native/global |  |
| `Wheel_Open()` | native/global | Open (or close) the wheel now, as the key/chord does. |
| `Actor Native_GetLastDialoguePartner()` | native/global |  |
| `Native_SettingsApply(String asPage, String asKey, String asValue)` | native/global | Write a setting through the settings handler, applying it live (a VR chord rebinds at once) and recording it. Native_SettingsRecord only records. Queued to t... |
| `Int Native_GetVRChord(String asWhich)` | native/global | The VR chords as the DLL holds them (Magelight button codes: 1 B/Y, 2 Grip, 7 A/X, 32 stick click, 33 trigger, 35 touchpad; 0 = no modifier). asWhich: menuBu... |
| `Bool Native_IsVRRuntime()` | native/global | True on Skyrim VR - gates the MCM's controller-chord section. |
| `String Native_GetGameLanguage()` | native/global | The game's language (Skyrim.ini sLanguage: ENGLISH, FRENCH, GERMAN, ITALIAN, SPANISH, RUSSIAN, POLISH, CZECH, JAPANESE, CHINESE), the value SkyUI uses to pic... |
| `String Native_L10n(String asKey)` | native/global | String localization (SeverActions_L10n.json) for notification / MessageBox / HUD text SkyUI translation files cannot reach. Resolves the UI language where th... |
| `String Native_L10nFmt(String asKey, String asArg0 = "", String asArg1 = "")` | native/global |  |
| `Bool StackHasPlayerWork(Actor akActor, Form akItem)` | native/global | ── Instance-aware inventory ────────────────────────────────────────────── A base FormID does not identify an item: enchanting, tempering and renaming live o... |
| `Int CountPlainCopies(Actor akActor, Form akItem)` | native/global |  |
| `Int RemovePlainCopies(Actor akActor, Form akItem, Int aiCount, ObjectReference akDest = None)` | native/global | How many of the actor's copies of akItem are not player-modified (safe to take). |
| `String GetCustomItemName(Actor akActor, Form akItem)` | native/global |  |
| `Magelight_SetBaseStatus(Bool active, String location, Int tier, Int occupants)` | native/global | ── Hearth's base (the persistent command camp) on the Survival page ────── The second camp slot's twins of Magelight_SetCampStatus / SetCampMeta, called by S... |
| `Magelight_SetBaseMeta(Float hoursEstablished, Float distanceUnits)` | native/global |  |
| `Magelight_SetBaseBeds(Int bedrolls)` | native/global |  |
| `Magelight_SetCampFactionSkin(Int skin)` | native/global | Hearth mirrors its cosaved tent/banner skin here for the Settings page: 0 auto (follows the civil war), 1 Nord, 2 Imperial. |
| `Magelight_SetCampKit(Int kit)` | native/global | Hearth's camp kit for the Survival page's camp card: 0 a full camp, 1 small, 2 small and indoors. |
| `Bool LLM_DispatchBanter(Actor[] followers, String[] recentBanter, String modEventName)` | native/global | ── LLM relays ── |
| `Bool Native_LLM_DispatchRelationshipAssess(Actor akActor, String modEventName)` | native/global |  |
| `Int Json_GetInt(String asJson, String asPointer)` | native/global | --- Kernel natives (plan 6.3: M-J JSON, M-G LLM lanes, M-T travel, M-W follow pool, M-K hotkey codes) --- |
| `Float Json_GetFloat(String asJson, String asPointer)` | native/global |  |
| `String Json_GetString(String asJson, String asPointer)` | native/global | The number at a JSON pointer, same rules; 0.0 when absent. |
| `Int Json_ArrayCount(String asJson, String asPointer)` | native/global |  |
| `String Bounty_CleanCrime(String asCrime)` | native/global |  |
| `Bool Custody_IsHeld(Actor akActor)` | native/global |  |
| `Bool Parley_Arm(Actor akSuspect, Actor akGuard, Faction akCrimeFaction, Int aiQuote, Int aiCost, Bool abBribe, Int aiFlags)` | native/global |  |
| `Parley_Disarm(Actor akSuspect)` | native/global |  |
| `Parley_SetFlags(Actor akSuspect, Int aiFlags)` | native/global | Stop the parley's driver. Idempotent. |
| `Bool Parley_Protect(Actor akActor, Bool abOn)` | native/global | The parley's whole flag set (ParleyCore.h: 1 plea refused, 2 no more coin, 4 demand, 8 resisting). |
| `Bool LLMLane_TryClaim(String asLane, Float afTtlSeconds)` | native/global |  |
| `Bool LLMLane_Release(String asLane)` | native/global |  |
| `Bool LLMLane_IsHeld(String asLane)` | native/global | Release a lane; false when it was not held (already released or expired). |
| `String Native_GetTravelState(Actor akActor)` | native/global |  |
| `Int FollowPool_Claim(Actor akActor, String asOwner)` | native/global |  |
| `Bool FollowPool_Release(Int aiIndex)` | native/global |  |
| `String FollowPool_OwnerOf(Int aiIndex)` | native/global | Release the claim on an alias index; false when none was held. |
| `Int FollowPool_ReleaseEmptyClaims()` | native/global | The owner tag of the claim on an alias index, "" when free. |
| `Int[] Pool_FilledIndices(Quest akQuest, ObjectReference akHolder = None)` | native/global |  |
| `ReferenceAlias[] Pool_AliasesAt(Quest akQuest, Int[] aiIndices)` | native/global |  |
| `Actor[] Pool_KeepableHoldersAt(Quest akQuest, Int[] aiIndices)` | native/global |  |
| `Int Hotkey_GetCode(String asId)` | native/global |  |
| `Bool Hotkey_SetCode(String asId, Int aiCode)` | native/global |  |
| `Int[] Hotkey_BoundCodes()` | native/global |  |
| `Bool Hotkey_SinkInstalled()` | native/global | The distinct bound codes over every int keybind row, ascending (diagnostics). |
| `String Hotkey_AbsentModule(String asHotkeyId)` | native/global |  |
| `Bool Verb_Send(String asModule, String asActionId, String asArgs, Form akSender)` | native/global |  |
| `Native_Persuasion_EndFor(Actor akGuard)` | native/global |  |
| `ObjectReference Furniture_SeatFor(Actor akActor, ObjectReference akFurniture, Float afRedirectRadius)` | native/global | ── Furniture occupancy (FurnitureOccupancy.h) ───────────────────────────── |
| `Bool Native_OutfitSlot_UsesPresetOutfit(Actor akActor)` | native/global | ── Outfit slots (OutfitSlotStore.h) ─────────────────────────────────────── |
| `Actor[] Native_OutfitSlot_GetActorsUsingPresetOutfit()` | native/global |  |
| `Bool Native_OutfitSlot_GivesPieces(Actor akActor, Int presetIdx)` | native/global | The outfit slot owners Native_OutfitSlot_UsesPresetOutfit is true for, in one call. Usually empty. |
| `Bool Native_OutfitSlot_IsGivenPiece(Actor akActor, Form akItem)` | native/global |  |
| `Bool RecruitRequest_ShouldAsk(Actor akActor)` | native/global | True when a given preset of akActor lists akItem: her copy is never taken back by any preset. ── Recruit requests (RecruitRequests.h) ───────────────────────... |
| `Int RecruitRequest_Open(Actor akActor)` | native/global |  |
| `Bool RecruitRequest_Close(Actor akActor, Bool abDeclined)` | native/global |  |
| `String RecruitRequest_DeclinesText(Actor akActor)` | native/global |  |
| `Attend_Set(Actor akAttendant, Actor akPrincipal, String asRole)` | native/global | ── Attendance (Attendance.h) ── |
| `Attend_Clear(Actor akAttendant)` | native/global |  |
| `LivingDismember_Restore(Actor akActor)` | native/global | Forgets akAttendant's attendance and its role. ── Survivable dismemberment (LivingDismember.h) ─────────────────────────── |
| `Int LivingDismember_Tend(Actor akTender, Actor akTarget)` | native/global |  |
| `Int LivingDismember_TendPose(Actor akTender, Actor akTarget)` | native/global |  |
| `Int Duel_ApiVersion()` | native/global | ── Duel PUBLIC API (v1) ─────────────────────────────────────────────────── For other mods: a sanctioned fight between two actors, a companion included. Froz... |
| `Int Duel_Begin(Actor akA, Actor akB, Float afMaxSeconds)` | native/global | Starts a duel between akA and akB lasting at most afMaxSeconds of unpaused play: a handle above 0, or 0 when refused (the same actor twice, dead, unloaded, a... |
| `Bool Duel_End(Int aiHandle)` | native/global | Ends the duel and puts everything back. False when the handle names no live duel (it already ended). |
| `Bool Duel_IsActive(Actor akActor)` | native/global | True while akActor is in a duel. |
| `Int Native_Duel_HandleOf(Actor akActor)` | native/global | Not part of the API (SeverActions_Brawl's duel handlers): the handle of akActor's duel, 0 for none. |
| `Brawl_StripMark(Actor akActor, Int aiBits, Faction akSparFaction = None)` | native/global | ── Brawl teammate strip (BrawlManager.h, BrawlStripCore.h; saved in 'BRWU') ── What SeverActions_Brawl's teammate strip took from an actor, per actor, beside... |
| `Brawl_StripUnmark(Actor akActor, Int aiBits)` | native/global | Adds aiBits to akActor's record, making one when they have none; akSparFaction, when given, is the spar faction. |
| `Int Brawl_StripBits(Actor akActor)` | native/global | Clears aiBits from akActor's record; a record left with no bits is dropped. None: nothing. |
| `Faction Brawl_StripSparFaction(Actor akActor)` | native/global | akActor's bits, 0 for no record. None: the bits any record holds. |
| `Actor[] Brawl_StripActors(Int aiBits)` | native/global | The spar faction akActor's record joined, None for none. |
| `Float Assess_GetTime(Actor akActor, Int aiSlot)` | native/global | Every actor whose record holds any of aiBits. The assessments' clocks, in game seconds, 0 = never: slot 0 last sent, 1 next due, 2 the bond's Start over, 3 a... |
| `Assess_SetTime(Actor akActor, Int aiSlot, Float afGameSeconds)` | native/global |  |
| `CombatUndo_Set(Actor akActor, Int aiField, Float afValue)` | native/global | A forced fight's or a surrender's undo record ('CBUN'), kept where StorageUtil drops values. aiField: 0 the original Confidence, 1 the original Aggression, 2... |
| `Bool CombatUndo_Has(Actor akActor, Int aiField)` | native/global |  |
| `Float CombatUndo_Get(Actor akActor, Int aiField)` | native/global | The recorded value, 0.0 when none (test CombatUndo_Has first). |
| `CombatUndo_Clear(Actor akActor, Int aiField)` | native/global | aiField -1 clears the whole record, the partner included. |
| `CombatUndo_SetPartner(Actor akActor, Actor akPartner)` | native/global | The forced fight's partner; None clears it. |
| `Actor CombatUndo_GetPartner(Actor akActor)` | native/global |  |
| `Bool SceneYield_Defer(Actor akActor, Package akPackage, Int aiPriority, Int aiFlags)` | native/global | SA's sandbox overrides and SexLab / OStim scenes ('SCYD', SceneYield.h). Called by SeverActions_ModuleBase's AddSandboxOverride, RemoveSandboxOverride and _S... |
| `Bool SceneYield_Release(Actor akActor, Package akPackage)` | native/global | Records the override. True when akActor is in a scene: add nothing now, the DLL adds it when the scene is over. |
| `Bool SceneYield_IsOn(Actor akActor, Package akPackage)` | native/global | Drops the override's record. True when a scene had it off (the owner still held it). |
| `Follower_SetUndo(Actor akActor, Int aiField, Float afValue)` | native/global | True while the record says the override should be on. What a recruit or a turn on the player changed (FollowerData, FLWD v23), put back at dismissal or Start... |
| `Bool Follower_HasUndo(Actor akActor, Int aiField)` | native/global |  |
| `Float Follower_GetUndo(Actor akActor, Int aiField)` | native/global | The recorded value, 0.0 when none (test Follower_HasUndo first). |
| `Follower_ClearUndo(Actor akActor, Int aiField)` | native/global |  |
| `Actor[] OffScreen_StorySubjects()` | native/global | Off-screen life's story subjects (OffScreenLifeDataStore, 'OSLD' v7): NPCs whose days off-screen life writes without a home, so SA never seats, moves or pack... |
| `Bool OffScreen_MarkStorySubject(Actor akActor)` | native/global |  |
| `Bool OffScreen_UnmarkStorySubject(Actor akActor)` | native/global | Marks akActor (never the player, the dead or a child) and says so on the HUD; true when they are a subject after it. |
| `String OffScreen_StoryPlace(Actor akActor)` | native/global | Unmarks akActor and says so on the HUD; true when they were a subject. Their letters stay. |
| `String OffScreen_StoryHold(Actor akActor)` | native/global | Where akActor's off-screen story is told from: their home, a subject's last place, or "". |
| `Int OffScreen_DispatchLifeEvent(Actor akActor, Bool consequencesEnabled, Float consequenceCooldownSec, Float lastConsequenceGT, Float currentGameTime)` | native/global | The hold their rumors go under and an off-screen arrest jails them in: their home, a subject's hold, or "". |
| `OffScreen_StoreLifeEventHistory(Actor akActor, Int maxEvents, Float currentGameTime)` | native/global |  |
| `String Book_TextPart(Form akBook, Int part)` | native/global | A text too long for one script string, in parts of at most 3500 bytes: part 0, 1, 2... until "". Each line break is "<br>", which no part is cut inside: the ... |
| `String Magelight_SelectedDiaryPart(Int part)` | native/global |  |
| `String Letter_PackText(String asText, Bool abOneLine = False)` | native/global | PapyrusUtil reads a saved StorageUtil string back only up to its first line break or tab, and misreads what the save held after it. Pack a text that may hold... |
| `SunHelm_LeaveNextWaterskin(Actor akDrinker, Form akDrunk)` | native/global | SunHelm Survival swaps a waterskin only for a drink it sees: after a RemoveItem of one, the next emptier skin goes to whoever the larder took it from, else t... |

## SeverActions_Ambient (11)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `Float GetGameTimeInSeconds()` | - |  |
| `Bool SpeakingWouldInterruptScene(Actor akSpeaker, Actor akTarget)` | - |  |
| `CheckAmbientBanter()` | - |  |
| `FireAmbientBanter(Int pairCount)` | - |  |
| `CheckAmbientAction()` | - |  |
| `PollAmbientGate()` | - |  |
| `_FinishAmbientGate()` | - |  |
| `DispatchAmbientAction(Actor akActor, String actionName, String destination, Actor akTarget, String itemName, Int aiQty, Int aiGold, Bool waitForPlayer)` | - |  |
| `String _VerbTail(Actor akTarget2, String asStr, Int aiInt, String asStr2)` | - |  |

## SeverActions_Ambush (22)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `_RegisterEvents()` | - |  |
| `_AbandonStandoffOnLoad()` | - |  |
| `Keyword _TravelKW()` | - |  |
| `ChronoArm(Float afSeconds)` | - | The tick |
| `Actor GetNearestThug(Actor player)` | - |  |
| `CheckAmbushApproach()` | - |  |
| `BeginAmbushStandoff()` | - |  |
| `Int _HoldPriority(Actor t)` | - |  |
| `Actor _NearestBlade(Actor player)` | - |  |
| `Faction GetBanditFaction()` | - |  |
| `Faction GetHiredBladeFaction()` | - |  |
| `StripThugPackages(Actor t)` | - |  |
| `ThugStandDown_Execute(Actor akActor)` | - |  |
| `ProcessDepartingThugs()` | - |  |
| `ThugAttack_Execute(Actor akActor)` | - |  |
| `ResolveAmbushCombat()` | - |  |
| `ReleaseAmbushLeader(Actor t)` | - |  |
| `MarkKidnapSteelSpent()` | - |  |
| `ResetAmbushBookkeeping()` | - |  |
| `ClearAmbushState()` | - |  |
| `ReassertThugStance()` | - |  |

## SeverActions_Arousal (8)

| Signature | Flags | Doc |
|---|---|---|
| `String GetArousalState(Actor akActor)` | global | No longer registered as a decorator; kept for old frames and third-party callers. Its JSON shape differs from the native decorator's, and nothing in this tre... |
| `String GetArousalDescription(float arousal)` | global |  |
| `String GetLibidoDescription(float libido)` | global |  |
| `String BoolToString(bool value)` | global |  |
| `Bool ModifyArousal_IsEligible(Actor akActor, float amount)` | - | Action: ModifyArousal. |
| `ModifyArousal_Execute(Actor akActor, float amount)` | - |  |
| `Bool SetArousal_IsEligible(Actor akActor, float value)` | - | SetArousal (value 0-100). |
| `SetArousal_Execute(Actor akActor, float value)` | - |  |

## SeverActions_Arrest (131)

| Signature | Flags | Doc |
|---|---|---|
| `ResetSessionCooldowns()` | - |  |
| `Maintenance()` | - |  |
| `OnGameLoaded()` | - |  |
| `HealOrphanedCaptivitySandboxes()` | - |  |
| `JailFenceDirect(Actor akFence, Faction akCrime)` | - |  |
| `Bool ClearStaleArrestState(Actor akActor, String asWhy)` | - |  |
| `_BeginGuardTask(Actor akGuard)` | - |  |
| `_GuardOffSchedule(Actor akGuard)` | - |  |
| `_PrisonerOffSchedule(Actor akPrisoner)` | - |  |
| `_LeaveTaskFaction(Actor akActor)` | - |  |
| `_LeaveFactionClean(Actor akActor, Faction akFaction)` | - |  |
| `Bool ArrestNPC_Internal(Actor akGuard, Actor akTarget)` | - | ============================================================================= MAIN API - ArrestNPC ==========================================================... |
| `Bool _ParleyBlocksDispatch(Actor akGuard, Actor akTarget)` | - |  |
| `Bool StartArrestFromParley(Actor akGuard, Actor akTarget, Faction akCrimeFaction, ObjectReference akJailMarker)` | - |  |
| `Bool _StartArrest(Actor akGuard, Actor akTarget, Faction crimeFaction, ObjectReference jailMarker, String jailName)` | - |  |
| `StartApproachPhase()` | - | ============================================================================= APPROACH PHASE - Guard walks to target ========================================... |
| `ChronoArm(Float afSeconds)` | - |  |
| `CheckApproachProgress()` | - |  |
| `UnfreezePrisonerMovement()` | - |  |
| `PerformArrest()` | - | ============================================================================= ARREST PHASE - Subdue and restrain target =====================================... |
| `StartEscortPhase()` | - | ============================================================================= ESCORT PHASE - Guard travels to jail, prisoner follows ========================... |
| `Bool _IsOurLeashSubject(Actor akActor)` | - |  |
| `_ArrestLeash(Actor akPrisoner, Actor akGuard, Bool abOn)` | - |  |
| `CheckEscortProgress()` | - |  |
| `Bool AppealDuringEscort_Internal(Actor akPrisoner)` | - | ============================================================================= ESCORT PLEA - the NPC prisoner's one mid-march appeal (ArrestState 3 -> 4). The... |
| `CheckEscortPleaProgress()` | - |  |
| `_EndPleaOutOfPatience()` | - |  |
| `Bool AcceptEscortPlea_Internal(Actor akGuard)` | - |  |
| `Bool RejectEscortPlea_Internal(Actor akGuard)` | - |  |
| `ResumeEscortFromPlea()` | - |  |
| `OnArrivedAtJail()` | - | ============================================================================= ARRIVAL - Process prisoner at jail ============================================... |
| `JailPrisonerAt(Actor guard, Actor prisoner, ObjectReference jailMarker, String jailName, Bool abSameCell)` | - |  |
| `JailPrisonerAtFor(Actor guard, Actor prisoner, ObjectReference jailMarker, String jailName, Bool abSameCell, Faction akCrimeFaction)` | - |  |
| `CancelTravelFor(Actor akActor)` | - |  |
| `ChangeToJailClothes(Actor akPrisoner, Faction akCrimeFaction)` | - |  |
| `Faction ResolveArrestJurisdiction(Actor akGuard, Actor akTarget, Actor akSender = None)` | - | ============================================================================= JURISDICTION - the hold an arrest happens in decides its jail =================... |
| `Bool _HasJurisdictionJail(Actor akGuard, Actor akTarget, Actor akSender = None)` | - |  |
| `_RegisterNoJurisdiction(Actor akGuard, Actor akTarget)` | - |  |
| `String JailNameForCrime(Faction akCrimeFaction)` | - |  |
| `Faction _CurrentJurisdiction()` | - |  |
| `Faction _DispatchJurisdiction()` | - |  |
| `Faction SessionOrGuardJurisdiction(Actor akPrisoner, Actor akGuard)` | - |  |
| `ObjectReference GetJailMarkerForGuard(Actor akGuard)` | - | ============================================================================= JAIL LOOKUP - by the guard's own hold =========================================... |
| `String GetJailNameForGuard(Actor akGuard)` | - |  |
| `CancelCurrentArrest()` | - | ============================================================================= CANCEL / CLEANUP ==============================================================... |
| `ClearPrisonerCommonArtifacts(Actor akActor)` | - |  |
| `Bool _CustodyRelease(Actor akActor)` | - |  |
| `_CustodyHold(Actor akPrisoner)` | - |  |
| `ReleasePrisoner(Actor akPrisoner)` | - |  |
| `ReleaseFromJailCore(Actor akTarget)` | - |  |
| `_ReequipHeldRuntimeOutfit(Actor akActor)` | - |  |
| `RestorePrisonerStats(Actor akActor)` | - |  |
| `Actor GetDispatchGuard()` | - | ============================================================================= CROSS-SCRIPT ACCESSORS for the sub-scripts (JudgmentScript, PlayerScript). The ... |
| `Actor GetDispatchTarget()` | - |  |
| `Actor GetDispatchSender()` | - |  |
| `Int GetDispatchPhase()` | - |  |
| `Int GetArrestState()` | - |  |
| `SetCurrentArrestSlots(Actor akGuard, Actor akPrisoner, ObjectReference akJailMarker, String asJailName)` | - |  |
| `SetCurrentArrestSlotsFor(Actor akGuard, Actor akPrisoner, ObjectReference akJailMarker, String asJailName, Faction akCrimeFaction)` | - |  |
| `ClearArrestState()` | - |  |
| `RemoveAllArrestPackages(Actor akActor)` | - | ============================================================================= CLEANUP HELPERS - the package strip and alias clear every exit path shares, so ... |
| `Bool _DispatchAliasesBorrowed()` | - |  |
| `Bool IsSameCellArrestActive()` | - |  |
| `ClearDispatchExitAliases()` | - |  |
| `JailDispatchPrisonerNow(Actor akGuard, Actor akPrisoner, ObjectReference akJailMarker, String asJailName)` | - |  |
| `JailDispatchPrisonerNowFor(Actor akGuard, Actor akPrisoner, ObjectReference akJailMarker, String asJailName, Faction akCrimeFaction)` | - |  |
| `ClearAllArrestAliases(Bool abKeepDispatch = false)` | - |  |
| `_ClearDispatchAliases()` | - |  |
| `ReapplyEscortPackages(Actor akGuard, Actor akPrisoner, ObjectReference akJailMarker)` | - |  |
| `Faction GetCrimeFactionForGuard(Actor akGuard)` | - | ============================================================================= HOLD HELPERS (AddBountyToPlayer_Internal lives in SeverActions_ArrestBounty.psc... |
| `String GetHoldNameForGuard(Actor akGuard)` | - |  |
| `DebugMsg(String msg)` | - | ============================================================================= UTILITY =======================================================================... |
| `ClearAllDispatchLinkedRefs(Actor akActor)` | - |  |
| `ClearDispatchState()` | - |  |
| `ClearDeferredNarration()` | - |  |
| `InitDispatchCommon(Actor akGuard, ObjectReference akDestination)` | - |  |
| `ApplyDispatchArrestEffects()` | - |  |
| `Bool FreeNPC_Internal(Actor akGuard, Actor akTarget)` | - | Tracked bounty (Get/Set/Mod/ClearTrackedBounty and friends): SeverActions_ArrestBounty.psc, called through BountyScript. ====================================... |
| `Bool PardonPrisoner_Internal(Actor akAuthority, String prisonerName)` | - |  |
| `Actor _FindJailedInHold(Faction akCrime, String asName)` | - |  |
| `_UnlockCellDoorNear(Actor akPrisoner)` | - |  |
| `FreePrisonerDirect(Actor akTarget)` | - |  |
| `FreeAllPrisoners()` | - |  |
| `MigrateJailedNPCsToNative()` | - | ============================================================================= JAILED NPC TRACKING ===========================================================... |
| `AddJailedNPC(Actor akNPC)` | - |  |
| `AddJailedNPCAt(Actor akNPC, ObjectReference akJailMarker, Faction akCrimeFaction = None)` | - |  |
| `RemoveJailedNPC(Actor akNPC)` | - |  |
| `Actor[] GetJailedNPCs()` | - |  |
| `Int GetJailedCount()` | - |  |
| `Bool IsNPCJailed(Actor akNPC)` | - |  |
| `VerifyJailedNPCs()` | - |  |
| `Bool DispatchGuardToArrest(Actor akGuard, String targetName, Actor akSender = None)` | - | Player confrontation and persuasion FSM: SeverActions_ArrestPlayer.psc (PlayerScript, with its own chronometer tick). Outside code uses its public queries: I... |
| `Bool OrderArrest_Execute(Actor akAuthority, String targetName)` | - |  |
| `Bool DispatchGuardToArrest_Execute(Actor akGuard, String targetName, String senderName = "")` | - |  |
| `Bool DispatchGuardToHome(Actor akGuard, String targetName, Actor akSender = None, String reason = "")` | - |  |
| `Bool DispatchGuardToHome_Execute(Actor akGuard, String targetName, String senderName, String reason = "")` | - |  |
| `CheckDispatchProgress()` | - | ============================================================================= DISPATCH PROGRESS MONITORING Phases: 1 travel (to the target actor or home mark... |
| `CheckDispatchOffScreen()` | - |  |
| `PerformOffScreenArrest()` | - |  |
| `StartDispatchReturnPhase()` | - |  |
| `ReapplyReturnPackages()` | - |  |
| `CheckDispatchPhase1_Travel()` | - |  |
| `RestoreGuardCombatAI()` | - |  |
| `TransitionToApproachPhase()` | - |  |
| `CheckDispatchPhase2_Approach()` | - |  |
| `TransitionToSandboxPhase()` | - |  |
| `FallbackSandboxSearch(String guardName, String targetName)` | - |  |
| `CheckDispatchPhase3_Sandbox()` | - |  |
| `CompleteRemainingContainersInstantly()` | - |  |
| `_TakeEvidence(ObjectReference akContainer, Form akEvidence)` | - |  |
| `TransitionToEvidenceComplete()` | - |  |
| `CheckDispatchPhase4_Evidence()` | - |  |
| `BuildEvidenceSummary(String targetName)` | - |  |
| `SuppressTrespass()` | - |  |
| `RestoreTrespass()` | - |  |
| `CheckDispatchPhase5_Return()` | - |  |
| `CompleteDispatch()` | - |  |
| `CancelDispatch()` | - |  |
| `Actor FindNearestGuard(Actor akNearActor)` | - |  |
| `String GetNPCLocation(String npcName)` | - |  |
| `PersistArrestState()` | - | Judgment hold (phase 6): SeverActions_ArrestJudgment.psc (JudgmentScript); CheckDispatchProgress routes the tick to it, and the OrderRelease / OrderJailed ac... |
| `ClearPersistedArrestState()` | - |  |
| `RecoverActiveArrest()` | - |  |
| `PersistDispatchState()` | - | ============================================================================= SAVE/LOAD DISPATCH RECOVERY ===================================================... |
| `ClearPersistedDispatchState()` | - |  |
| `RecoverActiveDispatch()` | - |  |
| `OffScreenJail(Actor akNPC, String asHome)` | - |  |
| `ClearBountyForHold(String hold)` | - |  |
| `ClearAllBounties()` | - |  |
| `Faction GetCrimeFactionForHold(String hold)` | - |  |
| `Faction GetCrimeFactionForHoldName(String asPlace)` | - |  |

## SeverActions_ArrestBounty (14)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `MigrateLegacyStorage()` | - |  |
| `Int DrainLegacyFaction(Actor akPlayer, Faction akCrimeFaction)` | - |  |
| `Int GetTrackedBounty(Faction akCrimeFaction)` | - | --- Tracked bounty: wrappers over the native BountyStore --- The store drops an entry whose amount falls to <= 0. |
| `SetTrackedBounty(Faction akCrimeFaction, Int aiAmount)` | - |  |
| `ModTrackedBounty(Faction akCrimeFaction, Int aiAmount)` | - |  |
| `ClearTrackedBounty(Faction akCrimeFaction)` | - |  |
| `ApplyTrackedBountyToVanilla(Faction akCrimeFaction)` | - |  |
| `Int GetTrackedBountyForGuard(Actor akGuard)` | - |  |
| `String NormalizeCrimeType(String asRaw)` | - | --- SkyrimNet action (addbountytoplayer.yaml) --- |
| `AddBountyToPlayer_Internal(Actor akGuard, Int bountyAmount, String crimeType)` | - |  |
| `AddBountyToNPC_Internal(Actor akGuard, Actor akSuspect, Int bountyAmount, String crimeType)` | - |  |
| `PayNpcBountyToGuard_Internal(Actor akGuard, String offenderName)` | - |  |
| `_DoPayBounty(Actor akGuard, String offenderName)` | - |  |

## SeverActions_ArrestJudgment (11)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - | --- Lifecycle --- |
| `StartJudgment()` | - |  |
| `ResetState()` | - |  |
| `Actor ResolveBusyTarget()` | - |  |
| `CheckJudgmentProgress()` | - | --- Per-tick router (SeverActions_Arrest.CheckDispatchProgress, phase 6) --- |
| `DefaultToJail()` | - |  |
| `Bool _ClaimEnd()` | - |  |
| `Bool OrderRelease_Execute(Actor akSender)` | - | --- SkyrimNet actions (orderrelease.yaml / orderjailed.yaml) --- |
| `Bool OrderJailed_Execute(Actor akSender)` | - |  |
| `EndJudgment(Bool released)` | - | --- Terminal cleanup --- |
| `_EndJudgmentClaimed(Bool released)` | - |  |

## SeverActions_ArrestPlayer (52)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - | ===== LIFECYCLE ===== |
| `OnGameLoaded()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `ResetCooldowns()` | - |  |
| `Bool ArrestPlayer_Internal(Actor akGuard)` | - | ===== ARRESTPLAYER (arrestplayer.yaml) ===== |
| `ShowPlayerArrestMenu()` | - |  |
| `HandlePayFine()` | - | ===== MENU CHOICES ===== |
| `HandleSubmitToArrest()` | - |  |
| `HandleResistArrest()` | - |  |
| `HandleBribe()` | - |  |
| `HandlePersuade()` | - |  |
| `HandleNoSelection()` | - |  |
| `Bool CanUsePersuasionAction(Actor akGuard)` | - | ===== PERSUASION (acceptpersuasion.yaml, rejectpersuasion.yaml) ===== |
| `Bool AcceptPersuasion_Internal(Actor akGuard)` | - |  |
| `Bool RejectPersuasion_Internal(Actor akGuard)` | - |  |
| `OnPersuasionFailed(String reason)` | - |  |
| `StopPersuasionFollow()` | - | ===== CLEANUP ===== |
| `CancelPlayerConfrontation()` | - |  |
| `ClearPlayerConfrontationState()` | - |  |
| `Bool IsPlayerInConfrontation()` | - | ===== PUBLIC QUERIES ===== |
| `Bool IsPlayerInPersuasion()` | - |  |
| `Actor GetConfrontingGuard()` | - |  |
| `Bool BeginParley(Actor akGuard, Actor akSuspect, Faction akJurisdiction, ObjectReference akJailMarker)` | - | ===== PARLEY ===== |
| `EndParley(String asWhy)` | - |  |
| `_ParleyToCustody(String asWhy, String asNarration)` | - |  |
| `_StopParleyFight(Actor akGuard, Actor akSuspect)` | - |  |
| `Bool _ParleyPay()` | - |  |
| `_ParleyWaive()` | - |  |
| `_ParleyResist(String asWhy)` | - |  |
| `_ParleyIntervened(Actor akGuard, Actor akSuspect)` | - |  |
| `_UndoParleyResist(Actor akSuspect)` | - |  |
| `_ParleyProtect(Actor akSuspect)` | - |  |
| `ReleaseParleyProtection(Actor akSuspect)` | global |  |
| `TakeParleySuspect(Actor akPrisoner)` | global |  |
| `ReturnParleySuspect(Actor akSuspect)` | global |  |
| `_ResumeParley()` | - |  |
| `_HoldParleyGuard()` | - |  |
| `_ReleaseParleyGuard(Actor akGuard)` | - |  |
| `_ParleyNarrate(String asText, Actor akSpeaker, Actor akTarget)` | - |  |
| `Int _ParleyFlags()` | - |  |
| `_SyncParleyFlags()` | - |  |
| `_ClearParleySlot()` | - |  |
| `Bool _IsParleyParty(Actor akSpeaker, Bool abGuard)` | - |  |
| `Bool PayOffCharge_Internal(Actor akSuspect)` | - | ----- The parley actions (Arrest category); each refuses unless the speaker holds that side ----- |
| `Bool GoQuietly_Internal(Actor akSuspect)` | - |  |
| `Bool RefuseArrest_Internal(Actor akSuspect)` | - |  |
| `Bool DropTheCharge_Internal(Actor akGuard)` | - |  |
| `Bool PressTheCharge_Internal(Actor akGuard)` | - |  |
| `Bool TakeThemIn_Internal(Actor akGuard)` | - |  |
| `Bool IsParleyLive()` | - |  |
| `Bool IsParleyGuard(Actor akActor)` | - |  |
| `Bool IsParleySuspect(Actor akActor)` | - |  |

## SeverActions_Brawl (34)

| Signature | Flags | Doc |
|---|---|---|
| `SeverActions_Brawl GetInstance()` | global |  |
| `RegisterEvents()` | - |  |
| `OnGameLoaded()` | - |  |
| `PushBrawlConfigToNative()` | - |  |
| `ChallengeBrawl_Execute(Actor akChallenger, Actor akTarget)` | - | ---- Challenge ---- |
| `ShowPlayerChallengePopup(Actor akChallenger, Bool abIsRetry = false)` | - | ---- Player-target popup ---- |
| `ChronoArm(Float afSeconds)` | - |  |
| `ClosePlayerChallengePopup(Bool bAccepted)` | - |  |
| `StartChallengeFollow(Actor akChallenger, Actor akTarget)` | - | ---- NPC-to-NPC follow-and-wait ---- |
| `StopChallengeFollow(Actor akChallenger)` | - |  |
| `AcceptBrawl_Execute(Actor akAccepter, Actor akChallenger = None)` | - | ---- Accept ---- |
| `DeclineBrawl_Execute(Actor akDecliner, Actor akChallenger = None)` | - | ---- Decline ---- |
| `ForfeitBrawl_Execute(Actor akForfeiter)` | - | ---- Forfeit ---- |
| `StripTeammateForBrawl(Actor a)` | - | ---- Teammate strip / restore ---- A brawling follower would draw the player's other followers in: teammate defense keys on IsPlayerTeammate, which DGIntimid... |
| `RestoreTeammateAfterBrawl(Actor a)` | - |  |
| `Int _StripBits(Actor a)` | - |  |
| `Int _StripBitsFromStorage(Actor a)` | - |  |
| `Bool _StripHas(Actor a, Int aiBit)` | - |  |
| `Bool _HasPendingRerecruit()` | - |  |
| `_ClearStrip(Actor a)` | - |  |
| `Bool _LeaveSparFaction(Actor a)` | - |  |
| `_QueueRerecruit(Actor a, Bool abNFF)` | - |  |
| `ProcessPendingRerecruit()` | - |  |
| `_RerecruitOne(Actor a)` | - |  |
| `RestoreStrippedTeammatesAfterReload()` | - |  |
| `_RestoreAfterReload(Actor a)` | - |  |
| `Bool _InDuel(Actor akActor, Int aiHandle)` | - |  |
| `Bool _PrepareStillLive(Actor a, Actor b, Int aiHandle)` | - |  |
| `_RestoreDuelFighter(Actor akActor)` | - |  |
| `_ArmRerecruit()` | - |  |
| `_ReleaseVanillaSeatForDuel(Actor akActor)` | - |  |
| `_ReseatVanillaAfterDuel(Actor akActor)` | - |  |
| `ClearChallengeState(Actor a, Actor b)` | - |  |
| `ClearActiveMirror(Actor a)` | - |  |

## SeverActions_Combat (59)

| Signature | Flags | Doc |
|---|---|---|
| `String TruceProbe(Float afRadius = 3000.0, Bool abNecromancers = false, Bool abForsworn = false, Bool abVampires = false)` | - | === TRUCE PROBE (read-only test hooks) === MEMBER functions on purpose: the natives are Globals on the unattached SeverActionsNativeExt, and SkyrimNet's exec... |
| `String CampProbe()` | - |  |
| `String CampFreezeHere()` | - |  |
| `String CampSwearHere(Bool abViaLeader = true)` | - |  |
| `String CampThawHere()` | - |  |
| `String TruceProbeTarget(Bool abNecromancers = false, Bool abForsworn = false, Bool abVampires = false)` | - | TruceProbe for the actor under the crosshair. |
| `SeverActions_Combat GetInstance()` | global | === STORAGEUTIL KEYS (per actor) === SeverCombat_CeasefireTime - Float (game hours x 3631 at the ceasefire, not gameTimeNumeric; 0160 expires it) SeverCombat... |
| `PushCeasefireConfigToNative()` | - |  |
| `PushTruceConfigToNative()` | - |  |
| `AttackTarget_Execute(Actor akAttacker, Actor akTarget)` | - | === MAIN ATTACK FUNCTION === |
| `_AttackTarget(Actor akAttacker, Actor akTarget, Bool abLeaveService)` | - |  |
| `Bool TurnRefused(Actor akAttacker, Actor akTarget)` | - |  |
| `LeaveServiceToAttack(Actor akAttacker, Actor akTarget)` | - |  |
| `Bool AttackOnCooldown(Actor akAttacker, Actor akTarget)` | - |  |
| `ForceAttack(Actor akAttacker, Actor akTarget)` | - |  |
| `Bool AttackTarget_IsEligible(Actor akAttacker, Actor akTarget)` | - |  |
| `CeaseFire_Execute(Actor akActor1, Actor akActor2)` | - | === CEASEFIRE FUNCTION === |
| `Bool CeaseFire_IsEligible(Actor akActor1, Actor akActor2)` | - |  |
| `Yield_Execute(Actor akYielder)` | - | === YIELD / SURRENDER FUNCTION === |
| `_DismemberUnequipSpell(Actor akActor, Int aiSpellFormId, Int aiHand)` | - |  |
| `TendWound(Actor akTender, Actor akTarget)` | - |  |
| `_TendByHand(Actor akTender, Actor akTarget)` | - |  |
| `Bool Yield_IsEligible(Actor akYielder)` | - |  |
| `RestoreHostileFactions(Actor akActor, String storageKey)` | - | === FACTION CONVERSION SYSTEM === |
| `ReturnToCrime_Execute(Actor akActor)` | - |  |
| `Bool ReturnToCrime_IsEligible(Actor akActor)` | - |  |
| `Bool IsSurrendered(Actor akActor)` | - |  |
| `ClearAllCombatState(Actor akActor)` | - | === HELPER FUNCTIONS === |
| `PrepareForCombat(Actor akActor)` | - |  |
| `_StoreUndo(Actor akActor, Int aiField, Float afValue)` | - | === THE UNDO RECORD === Each original value lives in the native record ('CBUN') and its old StorageUtil key (an older pex reads the key); the record is read ... |
| `Bool _HasUndo(Actor akActor, Int aiField)` | - |  |
| `Float _GetUndo(Actor akActor, Int aiField, Float afMissing)` | - |  |
| `_ClearUndo(Actor akActor, Int aiField)` | - |  |
| `_SetCombatPartner(Actor akActor, Actor akPartner)` | - |  |
| `Actor _GetCombatPartner(Actor akActor)` | - |  |
| `_ClearCombatPartner(Actor akActor)` | - |  |
| `Bool _InForcedCombatWith(Actor akActor, Actor akPartner)` | - |  |
| `StoreOriginalValues(Actor akActor)` | - |  |
| `RestoreOriginalValues(Actor akActor)` | - |  |
| `_DropFactionClean(Actor akActor, Faction akFaction)` | - |  |
| `ApplyCooldown(Actor akActor, Actor akPartner)` | - | === COOLDOWN === |
| `Bool IsActorInCooldown(Actor akActor)` | - |  |
| `ClearCooldownState(Actor akActor)` | - |  |
| `FullCleanup(Actor akActor)` | - |  |
| `Bool FullCleanup_IsEligible(Actor akActor)` | - |  |
| `HealPlayerAggression()` | - |  |
| `RegisterEvents()` | - |  |
| `OnGameLoaded()` | - |  |
| `AssignYieldSlot(Actor akActor)` | - | === YIELD PERSISTENCE (alias slots for generic NPCs) === |
| `ClearYieldSlot(Actor akActor)` | - |  |
| `ReassignYieldSlots()` | - |  |
| `Package ChallengeFollowPackage()` | global | === CAMP CHALLENGE === Flow: native CampChallenge   -> SeverActions_CampChallenge  (challenger picked) OnCampChallenge        -> walk them to the player     ... |
| `Keyword ChallengeFollowKeyword()` | global |  |
| `CleanUpChallengeWalk(Actor akChallenger)` | - |  |
| `Bool _WalkClaimedElsewhere(Actor akActor)` | - |  |
| `HandleChallengeArrived(Actor akChallenger)` | - |  |
| `BeginChallengeParley(Actor akChallenger)` | - |  |
| `LetThemPass_Execute(Actor akSpeaker)` | - | --- The verdict, given by the CHALLENGER in dialogue --- Both actions gate on the camp_challenge_pending decorator, so only the challenger is offered them. |
| `RunThemOff_Execute(Actor akSpeaker)` | - |  |

## SeverActions_CompanionLife (30)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `DebugMsg(String msg)` | - |  |
| `Bool _IsFollower(Actor akActor)` | - |  |
| `Float GetGameTimeInSeconds()` | - |  |
| `String WrapPersistentEvent(String line)` | - |  |
| `Bool SpeakingWouldInterruptScene(Actor akSpeaker, Actor akTarget)` | - |  |
| `CheckFollowerBanter(Actor[] followers)` | - | ---- Banter and off-screen life ---- |
| `FireFollowerBanter(Actor[] eligible, Int count)` | - |  |
| `OnFollowerBanter(String response, Int success)` | - |  |
| `RecordBanterTopic(String speakerName, String targetName, String topicText)` | - |  |
| `CheckOffScreenLifeEvents()` | - |  |
| `Float _LifeEventOverdue(Actor akActor, Float now)` | - |  |
| `FireOffScreenLifeEvent(Actor akActor)` | - |  |
| `String PipeField(String data, Int fieldIndex)` | - |  |
| `AppendGossip(String locationName, String gossipText)` | - |  |
| `Bool IsOffScreenExcluded(Actor akActor)` | - |  |
| `SetOffScreenExcluded(Actor akActor, Bool excluded)` | - |  |
| `ToggleOffScreenExcluded(Actor akActor)` | - |  |
| `Actor[] GetDismissedFollowersInHold(String holdName)` | - |  |
| `Actor FindFollowerByName(String targetName)` | - |  |
| `ProcessOffScreenConsequence(Actor akActor, String home, String conseqType, Int amount, String reason, String crime)` | - |  |
| `ProcessOffScreenArrest(Actor akActor, String home, String crime, Int bounty)` | - |  |
| `ProcessOffScreenBounty(Actor akActor, String home, String crime, Int bounty)` | - |  |
| `ProcessOffScreenGoldChange(Actor akActor, Int amount, String reason)` | - |  |
| `ProcessOffScreenDebt(Actor akActor, Int amount, String reason)` | - |  |
| `ProcessOffScreenPurchase(Actor akActor, Int cost, String reason, String itemName, String category, Int count)` | - |  |
| `ProcessOffScreenItemAcquired(Actor akActor, String itemName, String category, Int count)` | - |  |
| `String GetCombatStyle(Actor akActor)` | - |  |
| `Actor ResolveFollowerByName(String targetName, Actor[] followers)` | - |  |

## SeverActions_CompanionMind (17)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `_MigrateAssessTimes()` | - |  |
| `_CopyAssessTime(Actor akActor, Int aiSlot, String asKey)` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `Bool AssessmentBusy()` | - |  |
| `DebugMsg(String msg)` | - |  |
| `Bool _IsFollower(Actor akActor)` | - |  |
| `Float GetGameTimeInSeconds()` | - |  |
| `Bool SpeakingWouldInterruptScene(Actor akSpeaker, Actor akTarget)` | - |  |
| `CheckRelationshipAssessments(Actor[] followers)` | - | === Assessments === |
| `FireRelationshipAssessment(Actor akActor)` | - |  |
| `OnRelationshipAssessment(String response, Int success)` | - |  |
| `CheckInterFollowerAssessments(Actor[] followers)` | - |  |
| `FireInterFollowerAssessment(Actor akActor, Actor[] followers)` | - |  |
| `OnInterFollowerAssessment(String response, Int success)` | - |  |
| `Actor ResolveFollowerByName(String targetName, Actor[] followers)` | - |  |
| `Int ClampAssessDelta(Int value, Int limit)` | - |  |

## SeverActions_Courier (18)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `_RegisterEvents()` | - |  |
| `Keyword _TravelKW()` | - |  |
| `DebugMsg(String msg)` | - |  |
| `ChronoArm(Float afSeconds)` | - | The tick |
| `_ClearCourierHolds(Actor akCourier)` | - | The courier |
| `Int DispatchCourier(Actor akSender, String asSubject, String asBody, String asReason)` | - |  |
| `Bool ActiveCourierLive()` | - |  |
| `Bool QueueHasUrgent()` | - |  |
| `Bool TryDispatchQueuedCourier()` | - |  |
| `Bool _DispatchFirstLetter()` | - |  |
| `Bool CourierBlockedWorldspace(Actor akPlayer)` | - |  |
| `QueueCourierLetter(Actor akSender, String asSubject, String asBody, String asReason)` | - |  |
| `_LockQueue()` | - |  |
| `_UnlockQueue()` | - |  |
| `_LevelQueueList(String asKey, Int aiCount, String asFill)` | - |  |
| `Bool ProcessCourierQueue()` | - |  |
| `DeliverCourierLetter(Actor akCourier)` | - |  |

## SeverActions_Crafting (24)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `EnsureRegistered()` | - | Called by Maintenance and by the five entry points (for a frame that runs before Maintenance); RegisterForModEvent is idempotent. |
| `ObjectReference FindNearbyForge(Actor akActor)` | - | WORKSTATION FINDERS (native wrappers) |
| `ObjectReference FindNearbyCookingPot(Actor akActor)` | - |  |
| `ObjectReference FindNearbyOven(Actor akActor)` | - |  |
| `ObjectReference FindNearbyAlchemyLab(Actor akActor)` | - |  |
| `CraftItem_Internal(Actor akActor, string itemName, Actor akRecipient, int itemCount = 1)` | - | SKYRIMNET ENTRY POINTS (action YAMLs): resolve item + workstation, then Craft_Begin and return; the orchestrator drives the phases through SACraft_PhaseChange. |
| `CookMeal_Internal(Actor akActor, string recipeName, Actor akRecipient, int itemCount = 1)` | - |  |
| `BrewPotion_Internal(Actor akActor, string potionName, Actor akRecipient, int itemCount = 1)` | - |  |
| `DispatchToOrchestrator(Actor akActor, Form itemForm, ObjectReference workstation, string workstationType, string actionVerb, Actor akRecipient, int itemCount, string originalName)` | - |  |
| `Form ResolveCraftableForm(string itemName)` | - | DEFERRED COMMISSIONS (CommissionItem / CollectCommission) The smith or tailor works off-screen, no workstation. State lives in the native CommissionStore ('C... |
| `Form ResolveCommissionForm(Actor akCrafter, string itemName)` | - |  |
| `string _BracketName(string itemName)` | - |  |
| `string DescribeEta(Float etaDays)` | - |  |
| `Bool _CommConfirmBusy(Actor akActor, String asMode, Form akItem)` | - |  |
| `String _CommLabel(String asName, Int aiCount)` | - |  |
| `_ClearCommPending()` | - |  |
| `_PlaceCommission()` | - | Deposit mode: take the deposit, record the order, narrate (overlay accept or SkyMessage fallback). |
| `_CollectBalanceAndHandover()` | - | Balance mode: take the balance (if any), hand over the item, clear the record (overlay accept, SkyMessage fallback, or the fully-paid path). |
| `CommissionItem_Internal(Actor akActor, string itemName, string etaText, int itemCount = 1, int quotedTotal = 0)` | - |  |
| `CollectCommission_Internal(Actor akActor)` | - |  |
| `TickCommissions()` | - |  |
| `string GetDatabaseStats()` | - | UTILITY |

## SeverActions_Currency (73)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `OnGameLoaded()` | - |  |
| `ApplyFinalAuditCourtPackage()` | - |  |
| `Int FinalAuditEscortSize()` | global |  |
| `Int FinalAuditGarrisonFirst()` | global |  |
| `Int FinalAuditGarrisonLast()` | global |  |
| `PostFinalAuditGarrisons()` | - |  |
| `EnsureFinalAuditEscort()` | - |  |
| `SetFinalAuditEscortSandbox(Bool abSandbox)` | - |  |
| `ApplyFinalAuditApproachPackages()` | - |  |
| `StandDownFinalAudit()` | - |  |
| `DisbandFinalAudit()` | - |  |
| `PlayGiveAnimation(Actor akActor)` | - | ===== HELPERS ===== |
| `PlayTakeAnimation(Actor akActor)` | - |  |
| `PlayThreatenAnimation(Actor akActor)` | - |  |
| `PlayGoldSound(Actor akActor)` | - |  |
| `_LogToLedger(Actor akSender, Actor akReceiver, Int aiAmount, String asSource, String asReason = "")` | - | Records a currency action's gold in the player's ledger, only when the player is a party (NPC-to-NPC trades stay out). isOut follows the player's gold: True ... |
| `Int TransferGold(Actor akFrom, Actor akTo, Int aiAmount, Bool abAllowConjure = False)` | - | Moves up to aiAmount of akFrom's gold to akTo and returns what moved. With abAllowConjure and allowConjuredGold on, it mints the whole sum for akTo WITHOUT d... |
| `Bool GiveGold_IsEligible(Actor akGiver, Actor akRecipient, Int aiAmount)` | - | ============================================================================= ACTION: GiveGold - NPC voluntarily gives gold to another actor Use for: gifts, ... |
| `GiveGold_Execute(Actor akGiver, Actor akRecipient, Int aiAmount)` | - |  |
| `RepayDebt_Execute(Actor akDebtor, Actor akCreditor, Int aiAmount)` | - | ============================================================================= ACTION: RepayDebt - the DEBTOR pays back what they owe (CollectPayment is the c... |
| `Bool CollectPayment_IsEligible(Actor akCollector, Actor akPayer, Int aiAmount)` | - | ============================================================================= ACTION: CollectPayment - the COLLECTOR (speaker) receives gold owed by the PAYE... |
| `CollectPayment_Execute(Actor akCollector, Actor akPayer, Int aiAmount)` | - |  |
| `_ApplyCollectPaymentChoice(Actor akCollector, Actor akPayer, Int aiAmount, String asChoice, String asCollectorName)` | - | The player's CollectPayment choice, from both prompt paths (Magelight -> OnCollectPaymentChoice, SkyMessage -> _CollectPaymentPlayerModal). asChoice: "accept... |
| `_CollectPaymentPlayerModal(Actor akCollector, Int aiAmount, String asCollectorName)` | - | Fallback when the Magelight prompt is unavailable or already open: a SkyMessage modal with the same three options. Without SkyMessage the result is empty and... |
| `Bool ExtortGold_IsEligible(Actor akExtorter, Actor akVictim, Int aiAmount)` | - | ============================================================================= ACTION: ExtortGold - NPC forcibly takes gold through intimidation/threats Use f... |
| `ExtortGold_Execute(Actor akExtorter, Actor akVictim, Int aiAmount)` | - |  |
| `Form ResolveItemForTransaction(Actor akSeller, String itemName)` | - | ============================================================================= ACTIONS: BuyItem / SellItem - one atomic item-for-gold action, so the gold and ... |
| `Int GetTransactionAvailableQty(Actor akSeller, Form akItemForm)` | - |  |
| `Int TransferItemForTransaction(Actor akSeller, Actor akBuyer, Form akItemForm, Int aiCount = 1)` | - |  |
| `Bool _WalkAndOffer(Actor akSeller, Actor akTo)` | - |  |
| `_EndOffer(Actor akSeller)` | - |  |
| `Int _MoveFromStock(Actor akSeller, Actor akTo, Form akItemForm, Int aiCount)` | - |  |
| `Bool BuyItem_IsEligible(Actor akBuyer, Actor akSeller, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `BuyItem_Execute(Actor akBuyer, Actor akSeller, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `Bool SellItem_IsEligible(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `SellItem_Execute(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `_ClearTradeSlot()` | - |  |
| `_BeginItemTransaction(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `_ApplyTradeChoice(String asChoice)` | - |  |
| `_ResolveTrade(String asChoice, Actor tSeller, Actor tBuyer, String tItem, Int tQty, Int tGold)` | - |  |
| `_ResolveTradePlan(String asChoice, Actor tSeller, Actor tBuyer, String asPlan, Int tGold)` | - |  |
| `_NarrateDecline(Actor tSeller, Actor tBuyer, String asGoods)` | - |  |
| `Bool _Transaction_IsEligible(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `Bool _TradeEligibleOrReport(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `String _PlanTrade(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `_DoItemTransaction(Actor akSeller, Actor akBuyer, String asItemName, Int aiQuantity, Int aiTotalGold)` | - |  |
| `_CommitTrade(Actor akSeller, Actor akBuyer, String asPlan, Int aiTotalGold)` | - |  |
| `Int[] _HandOverLines(Actor akSeller, Form[] akItems, Actor[] akTakers, Int[] aiWanted)` | - |  |
| `Bool HireRetainer(Actor akActor, String job, String arrangement)` | - | ============================================================================= ENTERPRISES - safe-exit stubs: the retainer economy's 24 LLM entry points moved... |
| `Bool SwearCampToPlayer(Actor akActor)` | - |  |
| `Bool RecruitLeaderlessCamp(Actor akActor)` | - |  |
| `Bool ReleaseCampFromService(Actor akActor)` | - |  |
| `Bool RenounceCampOath(Actor akActor)` | - |  |
| `Bool MusterCamp(Actor akActor)` | - |  |
| `Bool SendCampHome(Actor akActor)` | - |  |
| `Bool CollectFromRetainer(Actor akActor)` | - |  |
| `Bool HireSteward(Actor akActor, Int aiWeeklyWage = 100)` | - |  |
| `Bool DismissSteward(Actor akActor)` | - |  |
| `Bool CollectFromSteward(Actor akActor)` | - |  |
| `Bool PayArrears(Actor akActor)` | - |  |
| `Bool DismissRetainer(Actor akActor)` | - |  |
| `Bool GrantLoan(Actor akActor)` | - |  |
| `Bool RefuseLoan(Actor akActor)` | - |  |
| `Bool ForgiveLoan(Actor akActor)` | - |  |
| `Bool ReassureRetainer(Actor akActor)` | - |  |
| `Bool GrantTaxRelief(Actor akActor)` | - |  |
| `Bool RaiseHoldTaxes(Actor akActor)` | - |  |
| `Bool CollectAuthorizedTaxes(Actor akActor)` | - |  |
| `Bool PressTheDemand(Actor akActor)` | - |  |
| `Bool BrushOffRetainer(Actor akActor)` | - |  |
| `Bool NegotiateTerms(Actor akActor)` | - |  |
| `Bool GrantRetainerRaise(Actor akActor)` | - |  |

## SeverActions_Debt (41)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `DrainLegacySummaryKeys()` | - |  |
| `Int _ParseDebtIdFromPrisma(String strArg)` | - |  |
| `MigrateFromStorageUtilIfNeeded()` | - | ===== MIGRATION: legacy StorageUtil slots -> the native store ===== |
| `String GetLegacyKey(Int index, String suffix)` | - |  |
| `ClearLegacySlot(Int index)` | - |  |
| `Float GetGameTimeInSeconds()` | - | ===== INTERNAL HELPERS ===== |
| `Float DaysFromSeconds(Float seconds)` | - |  |
| `Float SecondsFromDays(Float days)` | - |  |
| `DebugMsg(String msg)` | - |  |
| `Int GetDebtCount()` | - | ===== PUBLIC API: thin wrappers around the native store ===== |
| `Int GetAmountOwed(Actor creditor, Actor debtor)` | - |  |
| `Int GetTotalOwedBy(Actor debtor)` | - |  |
| `Int GetTotalOwedTo(Actor creditor)` | - |  |
| `Bool HasAnyDebt(Actor akActor)` | - |  |
| `Bool IsCreditorOnAnyDebt(Actor akActor)` | - |  |
| `Int AddDebt(Actor creditor, Actor debtor, Int amount, String reason, Float dueTimeSeconds, Bool isRecurring, Float recurringIntervalHours, Int creditLimit = 0)` | - |  |
| `Bool RemoveDebt(Int debtId)` | - |  |
| `Bool ModifyDebtAmount(Int debtId, Int deltaAmount)` | - |  |
| `String FormatRecurringRate(Int amount, Float intervalHours)` | - | ===== FORMATTING HELPERS ===== |
| `String FormatTimeRemaining(Float dueTime, Float currentTime)` | - |  |
| `String[] GetPlayerDebtDetails(Bool abPlayerIsCreditor)` | - | ===== SUMMARY API (no SeverActions caller; kept for old saves and third parties) ===== |
| `String[] GetPlayerOwesDetails()` | - |  |
| `String[] GetOwedToPlayerDetails()` | - |  |
| `SyncDebtFactionsForActor(Actor akActor)` | - | ===== FACTION MEMBERSHIP SYNC ===== SeverActions_DebtorFaction / _CreditorFaction mirror the debt store for readers outside SA; no shipped YAML gates on them... |
| `TickDebts()` | - | ===== TICK PROCESSING (OnChronoTick_Debt) ===== |
| `CreateDebt_Execute(Actor akSpeaker, Actor akCreditor, Actor akDebtor, Int aiAmount, String asReason, Int aiDueDays, Int aiCreditLimit)` | - | ===== ACTION EXECUTION (YAML actions) ===== |
| `Bool _OpenDebtConfirm(Int aiMode, Actor akCreditor, Actor akDebtor, Int aiAmount, String asReason, Int aiDays, Int aiCreditLimit, Int aiCurrentAmount, Float afTimeValue, String asIntervalDesc, Int aiDebtId)` | - |  |
| `CreateRecurringDebt_Execute(Actor akSpeaker, Actor akCreditor, Actor akDebtor, Int aiAmount, String asReason, Int aiIntervalDays, Int aiCreditLimit)` | - |  |
| `_CommitRecurringDebt(Actor akCreditor, Actor akDebtor, Int aiAmount, String asReason, Float afIntervalHours, Int aiCreditLimit, String asIntervalDesc)` | - |  |
| `ReduceDebtByPayment(Actor akCollector, Actor akPayer, Int aiAmountPaid)` | - |  |
| `ReduceDebt_Execute(Actor akSpeaker, Actor akTarget, Int aiAmount)` | - |  |
| `ForgiveDebt_Execute(Actor akSpeaker, Actor akTarget)` | - |  |
| `_CommitForgiveDebt(Actor akSpeaker, Actor akTarget)` | - |  |
| `AddToDebt_Execute(Actor akSpeaker, Actor akTarget, Int aiAmount, String asReason)` | - |  |
| `_CommitAddToDebt(Int aiDebtId, Actor akSpeaker, Actor akTarget, Int aiAmount)` | - |  |
| `AutoAddToDebt(Actor akGiver, Actor akReceiver, Int goldValue)` | - | ===== AUTO-GROWTH (GiveItem) ===== |
| `Bool CreateDebt_IsEligible(Actor akSpeaker)` | - | ===== ELIGIBILITY ===== |
| `Bool ForgiveDebt_IsEligible(Actor akSpeaker)` | - |  |
| `SeverActions_Debt GetInstance()` | global | ===== INSTANCE ===== |

## SeverActions_EatingAnimations (6)

| Signature | Flags | Doc |
|---|---|---|
| `String GetESPName()` | global | Eating animations from TaberuAnimation.esp (Eating Animations and Sounds), a soft dependency: PlayEatingAnimation returns false without it. Its EASkey_* / EA... |
| `Bool IsInstalled()` | global |  |
| `Bool PlayEatingAnimation(Actor akActor, Form foodItem)` | global | Casts the food's eating-animation spell on akActor; true if one played. |
| `Bool IsDrinkItem(Form foodItem)` | global | Drinks get the shorter duration in GetAnimationDuration. |
| `Spell GetAnimationSpell(Form foodItem)` | global | The animation spell (in TaberuAnimation.esp) for the food's EASkey_* keyword, or None. |
| `Float GetAnimationDuration(Form foodItem)` | global | Seconds the caller should wait for the animation: drinks 4, soups and stews 6, the rest 5. |

## SeverActions_Enterprises (61)

| Signature | Flags | Doc |
|---|---|---|
| `MiscObject _Gold()` | - |  |
| `Maintenance()` | - |  |
| `Keyword _TravelKW()` | - |  |
| `SeverActions_FollowerManager _FM()` | - |  |
| `DebugMsg(String msg)` | - |  |
| `Quest _FollowQuest()` | - |  |
| `ReferenceAlias _FollowAlias(Int aiIndex)` | - |  |
| `_DisengageForTravel(Actor akNPC, String asTag)` | - |  |
| `_ClearTravelQuietly(Actor akNPC)` | - |  |
| `_MigrateRenownCap()` | - |  |
| `_MigrateCampCuts()` | - |  |
| `ApplyFinalAuditCourtPackage()` | - | ===== FINAL AUDIT / IMPERIAL LEVY - the detail's packages ===== |
| `Int FinalAuditEscortSize()` | global |  |
| `Int FinalAuditGarrisonFirst()` | global |  |
| `Int FinalAuditGarrisonLast()` | global |  |
| `PostFinalAuditGarrisons()` | - |  |
| `EnsureFinalAuditEscort()` | - |  |
| `SetFinalAuditEscortSandbox(Bool abSandbox)` | - |  |
| `ApplyFinalAuditApproachPackages()` | - |  |
| `StandDownFinalAudit()` | - |  |
| `DisbandFinalAudit()` | - |  |
| `Bool HireRetainer(Actor akActor, String job, String arrangement)` | - | ===== SkyrimNet dialogue actions ===== The LLM-callable entry points named by the YAMLs under Actions/Enterprises and Actions/Enterprises-Camps; the retainer... |
| `Bool SwearCampToPlayer(Actor akActor)` | - | Camp takeover Camp_Swear owns the guards (a non-leader on the agree route, a living chief on the recruit route); the YAML gates mirror them so the actions su... |
| `Bool RecruitLeaderlessCamp(Actor akActor)` | - |  |
| `Bool ReleaseCampFromService(Actor akActor)` | - |  |
| `Bool RenounceCampOath(Actor akActor)` | - |  |
| `Bool MusterCamp(Actor akActor)` | - |  |
| `Bool SendCampHome(Actor akActor)` | - |  |
| `Bool CollectFromRetainer(Actor akActor)` | - |  |
| `Bool HireSteward(Actor akActor, Int aiWeeklyWage = 100)` | - |  |
| `Bool DismissSteward(Actor akActor)` | - |  |
| `Bool CollectFromSteward(Actor akActor)` | - |  |
| `Bool PayArrears(Actor akActor)` | - |  |
| `Bool DismissRetainer(Actor akActor)` | - |  |
| `Bool GrantLoan(Actor akActor)` | - |  |
| `Bool RefuseLoan(Actor akActor)` | - |  |
| `Bool ForgiveLoan(Actor akActor)` | - |  |
| `Bool ReassureRetainer(Actor akActor)` | - |  |
| `Bool GrantTaxRelief(Actor akActor)` | - |  |
| `Bool RaiseHoldTaxes(Actor akActor)` | - |  |
| `Bool CollectAuthorizedTaxes(Actor akActor)` | - |  |
| `Bool PressTheDemand(Actor akActor)` | - |  |
| `Bool BrushOffRetainer(Actor akActor)` | - |  |
| `Bool NegotiateTerms(Actor akActor)` | - |  |
| `Bool GrantRetainerRaise(Actor akActor)` | - |  |
| `PostStewardVisit(Actor akSteward, Actor akTarget)` | - |  |
| `EndStewardVisit(Actor akSteward)` | - |  |
| `MusterCampById(Int aiCampId)` | - |  |
| `Int _MusterOne(Actor m, Actor akPlayer)` | - |  |
| `SendCampHomeById(Int aiCampId)` | - |  |
| `Int _UnmusterOne(Actor akMember, ObjectReference akHome)` | - |  |
| `Int _PumpMusterArrivals()` | - |  |
| `Quest GetCampPersistQuest()` | - | ===== Camp and retainer persistence pools: the free side ===== |
| `ReferenceAlias GetCampPersistAlias(Int aiIndex)` | - |  |
| `_UnpersistOne(Actor akMember)` | - |  |
| `SweepCampPersistPool()` | - |  |
| `Quest GetRetainerPersistQuest()` | - |  |
| `ReferenceAlias GetRetainerPersistAlias(Int aiIndex)` | - |  |
| `_UnpersistOneRetainer(Actor akRetainer)` | - |  |
| `SweepRetainerPersistPool()` | - |  |
| `SyncAllPremisesFromWork()` | - |  |

## SeverActions_Familiarity (5)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `DebugMsg(String msg)` | - |  |
| `Bool _IsFollower(Actor akActor)` | - |  |
| `ProcessNextReputationAssessment()` | - |  |
| `OnReputationAssessResult(String response, Int success)` | - |  |

## SeverActions_FertilityMode_Bridge (13)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterDecorators()` | - | Load path (a Quest script gets no OnPlayerLoadGame): SeverActions_Mod_Fertility calls RegisterDecorators + InitializeNative at stage 0 and Maintenance at sta... |
| `InitializeNative()` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `Maintenance()` | - |  |
| `UpdateActorFertilityData(Actor akActor, Form[] akTrackedActors = None)` | - | --- Scan: FM arrays -> native cache + StorageUtil --- |
| `UpdateNearbyActors()` | - |  |
| `String GetFertilityStateFromData(Actor akActor, float lastConception, float lastBirth, float babyAdded, float lastOvulation, float lastGameHours, int lastGameHoursDelta)` | - | The state token written to SkyrimNet_FM_State. Pregnancy wins, then post-birth recovery, then the cycle phase; FM's own globals override the defaults below, ... |
| `String GetFertilityState(Actor akActor)` | global | --- SkyrimNet decorators (see RegisterDecorators) --- Female actors only; the native cache answers, and handles FM being absent. |
| `String GetFertilityFather(Actor akActor)` | global |  |
| `String GetCycleDay(Actor akActor)` | global |  |
| `String GetPregnantDays(Actor akActor)` | global |  |
| `String GetHasBaby(Actor akActor)` | global |  |
| `String GetFertilityDataBatch(Actor akActor)` | global | fertility_data_batch: "state\|father\|cycleDay\|pregnantDays\|hasBaby", the five fields of FM_GetFertilityDataBatch. |

## SeverActions_Follow (72)

| Signature | Flags | Doc |
|---|---|---|
| `Int HeldState(Actor akActor)` | - |  |
| `Bool Held(Int aiHeld, Int aiBit)` | global |  |
| `Bool HeldSure(Int aiHeld, Int aiBit)` | global |  |
| `Package GetSafeInteriorPackage()` | - | The safe-interior relax's package: SandboxPackage, also the manual wait's while Wait In Place is off. |
| `Package ResolveWaitInPlacePackage()` | - |  |
| `Package GetWaitSandboxPackage()` | - |  |
| `_ApplyWaitPackage(Actor akActor, Package akWaitPkg)` | - |  |
| `_ListWaitRow(Actor akActor, String asName)` | - |  |
| `RemoveWaitSandboxPackages(Actor akActor)` | - |  |
| `_ListPoolFollow(Actor akActor)` | - |  |
| `_UnlistPoolFollow(Actor akActor)` | - |  |
| `_ListPoolSeats(Quest akPool)` | - |  |
| `Bool VerifyCasualFollowPackage(Actor akActor)` | - |  |
| `Int VerifyCasualFollowPackages()` | - |  |
| `Maintenance()` | - | Load recovery (SeverActions_Mod_Followers stage 1, before FollowerManager.Maintenance): re-registers events and restores state. |
| `Bool ResolveGlobalToggle(Form akHolder, String asStorageKey, String asSettingsKey, Int aiDefault)` | - |  |
| `Bool IsSandboxing(Actor akActor)` | - | ============================================================================= SANDBOX STATE HELPERS Native FollowerDataStore.isSandboxing is the source of tr... |
| `SetSandboxFlag(Actor akActor, Bool active)` | - |  |
| `ExitSafeInteriorSandbox(Actor akActor)` | - |  |
| `StripSafeInteriorForFollow(Actor akActor)` | - |  |
| `StripSafeInteriorHeld(Actor akActor, Int aiHeld, Bool abFinish)` | - |  |
| `Bool YieldSafeInteriorToWait(Actor akActor, Package akWaitPackage)` | - |  |
| `Bool HasFollowPackage(Actor akActor)` | - | ============================================================================= HELPER - Check if actor has follow package ====================================... |
| `SetActivelyFollowing(Actor akActor, Bool active)` | - | ============================================================================= ACTIVELY FOLLOWING FACTION — dynamic state for SkyrimNet prompt integration ===... |
| `ClearWaitingFaction(Actor akActor)` | - |  |
| `Quest GetFollowQuest()` | - | ============================================================================= FOLLOW ALIAS POOL =============================================================... |
| `ReferenceAlias GetFollowAlias(Int aiIndex)` | - |  |
| `ReferenceAlias[] _PoolAliasesAt(Quest akPool, Int[] aiSeats)` | global | A pool's filled seats in one read, for the load sweeps here and in SeverActions_FollowerManager (Global: they keep no state) |
| `Actor[] _PoolKeepableHoldersAt(Quest akPool, Int[] aiSeats)` | global |  |
| `ReferenceAlias _PoolSeatAlias(Quest akPool, Int aiIndex, ReferenceAlias[] akAliases, Int aiSeat)` | global |  |
| `Bool _SeatHolderGone(Actor akHolder, Actor[] akKeepable, Int aiSeat)` | global |  |
| `ReferenceAlias _FollowAliasIn(Int aiIndex, Int[] aiSeats, ReferenceAlias[] akAliases)` | - |  |
| `AssignFollowerSlot(Actor akActor)` | - |  |
| `_AssignLegacyFollowerSlot(Actor akActor)` | - |  |
| `_ClearLegacyFollowerSlot(Actor akActor)` | - |  |
| `ApplyOverflowFollow(Actor akActor)` | - |  |
| `RemoveOverflowFollow(Actor akActor)` | - |  |
| `ClearFollowerSlot(Actor akActor)` | - |  |
| `Bool IsInFollowerSlot(Actor akActor)` | - |  |
| `SweepFollowAliasesOnLoad(Actor[] followers)` | - | ============================================================================= FOLLOW POOL — load-time adoption + reconciliation sweep =======================... |
| `_DropFollowIndexAt(Actor akHolder, Int aiIndex)` | - |  |
| `Bool _IsWarBandSeat(Actor akHolder, Int aiIndex)` | - |  |
| `MusterCampById(Int aiCampId)` | - | ============================================================================= CAMP MUSTER AND PERSISTENCE POOLS - moved to SeverActions_Enterprises (P9-03, p... |
| `Int _MusterOne(Actor m, Actor akPlayer)` | - |  |
| `Quest GetCampPersistQuest()` | - |  |
| `ReferenceAlias GetCampPersistAlias(Int aiIndex)` | - |  |
| `_UnpersistOne(Actor akMember)` | - |  |
| `SweepCampPersistPool()` | - |  |
| `Quest GetRetainerPersistQuest()` | - |  |
| `ReferenceAlias GetRetainerPersistAlias(Int aiIndex)` | - |  |
| `_UnpersistOneRetainer(Actor akRetainer)` | - |  |
| `SweepRetainerPersistPool()` | - |  |
| `SendCampHomeById(Int aiCampId)` | - |  |
| `Int _UnmusterOne(Actor akMember, ObjectReference akHome)` | - |  |
| `Int _PumpMusterArrivals()` | - |  |
| `ReapplyFollowTracking(Actor[] followers)` | - | ============================================================================= SAVE/LOAD PERSISTENCE (Companions only) =======================================... |
| `SetFollowDistance(Actor akActor, String distance)` | - | ============================================================================= CASUAL FOLLOW — pool-seated (guards, random NPCs, temporary) Called by startfol... |
| `StartFollowing(Actor akActor)` | - |  |
| `TagAlong_Execute(Actor akActor)` | - |  |
| `StopFollowing(Actor akActor)` | - |  |
| `CompanionStartFollowing(Actor akActor)` | - | ============================================================================= COMPANION FOLLOW (roster companions; called by FollowerManager) ===============... |
| `CompanionStartFollowingHeld(Actor akActor, Int aiHeld)` | - |  |
| `ReleaseFollowHold(Actor akActor, Int aiHeld, Bool abRefill)` | - |  |
| `CompanionStopFollowing(Actor akActor, Bool evaluateAfter = true)` | - |  |
| `Sandbox(Actor akActor)` | - | ============================================================================= MANUAL WAIT SANDBOX (casual and companion follow) =============================... |
| `SandboxHeld(Actor akActor, Int aiHeld, Bool abStateEvent)` | - |  |
| `StopSandbox(Actor akActor)` | - |  |
| `Bool StartFollowing_IsEligible(Actor akActor)` | global | ============================================================================= ELIGIBILITY AND EXTERNAL WAIT =================================================... |
| `Bool _SALeads(Actor akActor)` | - |  |
| `Bool ReseatFollow(Actor akActor)` | - |  |
| `RegisterFollowStateEvent(Actor akActor, String asType, String asText)` | - | How long a follow-state line stays in scene context (ms). |
| `Int FindFreeFollowAlias()` | - | ----------------------------------------------------------------------------- Safe-exit stubs (M-I, check 20): removed functions a saved frame may still call... |

## SeverActions_FollowerFrameworkLib (12)

| Signature | Flags | Doc |
|---|---|---|
| `Bool HasSFF()` | global |  |
| `Bool IsSerana(Actor akActor)` | global | === Vanilla DialogueFollower + Serana mental model: recruit/dismiss through the NPC's own quest === |
| `Bool RecruitViaVanillaDialogue(Actor akActor)` | global |  |
| `Bool SeatViaVanillaDialogue(Actor akActor, Bool abStripAliasKit)` | global |  |
| `Bool DismissViaVanillaDialogue(Actor akActor)` | global |  |
| `ReferenceAlias VanillaFollowerAlias()` | global |  |
| `Bool ReleaseVanillaSeat(Actor akActor)` | global |  |
| `Bool RecruitSerana(Actor akActor)` | global |  |
| `Bool DismissSerana(Actor akActor)` | global |  |
| `Bool WaitSerana(Actor akActor)` | global |  |
| `Bool ResumeSerana(Actor akActor)` | global |  |
| `Bool ReseatExternal(Actor akActor, Bool abWasNFF)` | global |  |

## SeverActions_FollowerManager (396)

| Signature | Flags | Doc |
|---|---|---|
| `Bool _MigrationDue(String asName, Int aiVersion, String asSentinelKey)` | - |  |
| `_MigrationDone(String asName, Int aiVersion, String asSentinelKey)` | - |  |
| `Maintenance()` | - |  |
| `RunDeferredMaintenance()` | - | Deferred maintenance: the heavy per-follower load passes, run from the chrono tick 0.1s after Maintenance(). |
| `DetectExistingFollowers()` | - | ============================================================================= AUTO-DETECTION OF EXISTING FOLLOWERS ==========================================... |
| `Actor[] _FollowerCandidatesInCell()` | - |  |
| `RecoverCustomAIFollowers()` | - |  |
| `OnboardExternalTeammate(Actor akActor, Bool abSkipOpinionRebuild = false)` | - |  |
| `Bool _TeammateResumeEnlisted(Actor akActor)` | - |  |
| `PollTeammateResume()` | - |  |
| `_RunTeammateResumeStrips(Actor akActor, Int aiGap, Int aiWaitedSec)` | - |  |
| `ReposeBoundCaptivesOnCellLoad()` | - |  |
| `Actor ResolvePrismaTarget(Form akSender, String asActorName)` | - | The target of a PrismaUI per-actor ModEvent: the exact sender ref (set from the UI's FormID, so same-named followers resolve), else a lookup by name. |
| `SyncNearbyExcludedToStorageUtil()` | - |  |
| `SyncUIScaleToStorageUtil()` | - |  |
| `Bool HasNFF()` | - | ============================================================================= FOLLOWER FRAMEWORK ROUTING - forwarders to the fwlib support bundle (P3-05) ===... |
| `Bool HasSFF()` | - |  |
| `InvalidateTrackOnlyCache(Actor akActor)` | - |  |
| `Bool NFFWait(Actor akActor)` | - |  |
| `Bool NFFResume(Actor akActor)` | - |  |
| `Faction NFFSparFaction()` | - |  |
| `Bool NFFDismiss(Actor akActor, Bool abSilent = false)` | - |  |
| `Bool NFFRecruit(Actor akActor)` | - |  |
| `Bool IsSerana(Actor akActor)` | - |  |
| `Bool RecruitViaVanillaDialogue(Actor akActor)` | - |  |
| `Bool DismissViaVanillaDialogue(Actor akActor)` | - |  |
| `Bool RecruitSerana(Actor akActor)` | - |  |
| `Bool DismissSerana(Actor akActor)` | - |  |
| `ReconcileTrackOnlyOwnership()` | - |  |
| `AdoptUnrosteredNFFFollowers()` | - |  |
| `Bool IsTrackOnlyFollower(Actor akActor)` | - |  |
| `Bool IsFollowHandsOff(Actor akActor)` | - |  |
| `Bool _UnledInTracking(Actor akActor)` | - |  |
| `Bool _NffLostSeat(Actor akActor)` | - |  |
| `_ReleaseCasualFollow(Actor akActor)` | - |  |
| `_ReleaseSAWait(Actor akActor)` | - |  |
| `_SetRecruitUndo(Actor akActor, Int aiField, Float afValue)` | - | === THE RECRUIT UNDO RECORD === What a recruit or a turn on the player changed, in FollowerData (FLWD v23) and in the old StorageUtil key (an older pex reads... |
| `Bool _HasRecruitUndo(Actor akActor, Int aiField)` | - |  |
| `Float _GetRecruitUndo(Actor akActor, Int aiField, Float afMissing)` | - |  |
| `_ClearRecruitUndo(Actor akActor, Int aiField)` | - |  |
| `_CopyRecruitUndoToNative(Actor[] akRoster)` | - |  |
| `Int _CopyRecruitUndoFor(Actor[] akActors)` | - |  |
| `Bool WasHandsOffAtRecruit(Actor akActor)` | - |  |
| `Bool WasSALedRecruit(Actor akActor)` | - |  |
| `Bool ComputeIsTrackOnly(Actor akActor)` | - |  |
| `SetCustomAIOverride(Actor akActor, Bool abForceNormal)` | - |  |
| `Bool HasCustomAIKeyword(Actor akActor)` | - |  |
| `ChronoArm(Float afSeconds)` | - | ============================================================================= UPDATE LOOP (the 30 s chronometer tick) =======================================... |
| `_OnUpdatePass()` | - |  |
| `TraceTickTimings(Int followerCount, Int homedCount, Float tPrologue, Float tHomedRoster, Float tSchedPasses, Float tHomeSleep, Float tRoomHops, Float tFollowerRoster, Float tSceneSuspend, Float tFFFlags, Float tEnd)` | - |  |
| `RefreshFriendlyFireFlags(Actor[] followers)` | - |  |
| `TickRelationships(Float hoursPassed)` | - |  |
| `TickFollowerRelationship(Actor akFollower, Float hoursPassed)` | - |  |
| `EnsureOutfitAliasOwnership(Bool abRebuild = false)` | - |  |
| `Bool IsOwnNativeOutfitAlias(Actor akActor, ReferenceAlias akAlias)` | - |  |
| `Bool IsBoundToOwnNativeOutfitAlias(Actor akActor)` | - |  |
| `AssignOutfitSlot(Actor akActor)` | - |  |
| `ReapplyLockedOutfitIfLoaded(Actor akActor)` | - |  |
| `ClearOutfitSlot(Actor akActor)` | - |  |
| `ReassignOutfitSlots(Actor[] followers)` | - |  |
| `EnsureEssentialSlots()` | - | ============================================================================= ESSENTIAL SLOTS - ReferenceAlias-based essential status =======================... |
| `MakeActorEssential(Actor akActor)` | - |  |
| `ClearActorEssential(Actor akActor)` | - |  |
| `Bool IsActorEssentialBySlot(Actor akActor)` | - |  |
| `ReassignEssentialSlots(Actor[] followers)` | - |  |
| `CheckDeadFollowers()` | - | ============================================================================= DEATH CLEANUP & FORCE-REMOVE ==================================================... |
| `Bool IsStillFollowingByEvidence(Actor akActor)` | - |  |
| `CheckTrackOnlyFollowerStatus()` | - |  |
| `PurgeFollower(Actor akActor)` | - |  |
| `ForceRemoveFollower(Actor akActor)` | - |  |
| `SoftResetFollower(Actor akActor)` | - |  |
| `_OnboardTrackingMode(Actor akActor, Bool isFirstRecruit)` | - |  |
| `AddBardAudienceExclusion(Actor akActor)` | - | ============================================================================= BARD-AUDIENCE EXCLUSION =======================================================... |
| `RemoveBardAudienceExclusion(Actor akActor)` | - |  |
| `RequestCompanion(Actor akActor)` | - | ============================================================================= ROSTER MANAGEMENT =============================================================... |
| `DeclineCompanionRequest(Actor akActor)` | - |  |
| `RegisterFollower(Actor akActor)` | - |  |
| `UnregisterFollower(Actor akActor, Bool sendHome = true, Bool abDeliberateExit = false)` | - |  |
| `Bool IsRegisteredFollower(Actor akActor)` | - |  |
| `Int GetFollowerCount()` | - |  |
| `Bool CanRecruitMore()` | - |  |
| `Actor[] GetAllFollowers()` | - |  |
| `Actor[] GetDismissedWithHomes()` | - |  |
| `Bool ActorInArray(Actor[] arr, Actor target)` | - |  |
| `ModifyRapport(Actor akActor, Float amount)` | - | ============================================================================= RELATIONSHIP SYSTEM ===========================================================... |
| `ModifyTrust(Actor akActor, Float amount)` | - |  |
| `ModifyLoyalty(Actor akActor, Float amount)` | - |  |
| `ModifyMood(Actor akActor, Float amount)` | - |  |
| `SetRapport(Actor akActor, Float value)` | - |  |
| `SetTrust(Actor akActor, Float value)` | - |  |
| `SetLoyalty(Actor akActor, Float value)` | - |  |
| `SetMood(Actor akActor, Float value)` | - |  |
| `SyncRelationshipToNative(Actor akActor)` | - |  |
| `SyncAllRelationshipsOnLoad(Actor[] followers)` | - |  |
| `Float GetRapport(Actor akActor)` | - |  |
| `Float GetTrust(Actor akActor)` | - |  |
| `Float GetLoyalty(Actor akActor)` | - |  |
| `Float GetMood(Actor akActor)` | - |  |
| `CheckRelationshipAssessments(Actor[] followers)` | - | ============================================================================= AUTOMATIC RELATIONSHIP ASSESSMENT (LLM-based) =================================... |
| `FireRelationshipAssessment(Actor akActor)` | - |  |
| `OnRelationshipAssessment(String response, Int success)` | - |  |
| `ProcessNextReputationAssessment()` | - | ============================================================================= NPC REPUTATION ASSESSMENT (LLM-based, milestone-triggered) ====================... |
| `OnReputationAssessResult(String response, Int success)` | - |  |
| `CheckInterFollowerAssessments(Actor[] followers)` | - | ============================================================================= INTER-FOLLOWER RELATIONSHIP ASSESSMENT ========================================... |
| `FireInterFollowerAssessment(Actor akActor, Actor[] followers)` | - |  |
| `OnInterFollowerAssessment(String response, Int success)` | - |  |
| `String WrapPersistentEvent(String line)` | - |  |
| `Actor ResolveFollowerByName(String targetName, Actor[] followers)` | - |  |
| `SyncAllPairRelationshipsOnLoad(Actor[] followers)` | - |  |
| `SyncFollowerScalarsOnLoad(Actor[] followers)` | - |  |
| `SyncFollowerStringBlobsOnLoad(Actor[] followers)` | - |  |
| `SyncFollowerStringLabelsOnLoad(Actor[] followers)` | - |  |
| `CheckFollowerBanter(Actor[] followers)` | - | ============================================================================= FOLLOWER BANTER ===============================================================... |
| `FireFollowerBanter(Actor[] eligible, Int count)` | - |  |
| `Bool SpeakingWouldInterruptScene(Actor akSpeaker, Actor akTarget)` | - |  |
| `OnFollowerBanter(String response, Int success)` | - |  |
| `RecordBanterTopic(String speakerName, String targetName, String topicText)` | - |  |
| `CheckAmbientBanter()` | - | ============================================================================= AMBIENT NPC BANTER — non-follower / non-player pairs in the player's cell =====... |
| `FireAmbientBanter(Int pairCount)` | - |  |
| `CheckAmbientAction()` | - | AMBIENT ACTIONS - moved to SeverActions_Ambient (P7-02); safe-exit stubs below. |
| `PollAmbientGate()` | - |  |
| `_FinishAmbientGate()` | - |  |
| `DispatchAmbientAction(Actor akActor, String actionName, String destination, Actor akTarget, String itemName, Int aiQty, Int aiGold, Bool waitForPlayer)` | - |  |
| `CheckOffScreenLifeEvents()` | - | ============================================================================= OFF-SCREEN LIFE EVENTS ========================================================... |
| `FireOffScreenLifeEvent(Actor akActor)` | - |  |
| `String PipeField(String data, Int fieldIndex)` | - |  |
| `AppendGossip(String locationName, String gossipText)` | - |  |
| `Bool IsOffScreenExcluded(Actor akActor)` | - |  |
| `SetOffScreenExcluded(Actor akActor, Bool excluded)` | - |  |
| `ToggleOffScreenExcluded(Actor akActor)` | - |  |
| `Actor[] GetDismissedFollowersInHold(String holdName)` | - | ============================================================================= OFF-SCREEN CONSEQUENCES =======================================================... |
| `Actor FindFollowerByName(String targetName)` | - |  |
| `Faction GetCrimeFactionForHoldName(String holdName)` | - |  |
| `ProcessOffScreenConsequence(Actor akActor, String home, String conseqType, Int amount, String reason, String crime)` | - |  |
| `ProcessOffScreenArrest(Actor akActor, String home, String crime, Int bounty)` | - |  |
| `ProcessOffScreenBounty(Actor akActor, String home, String crime, Int bounty)` | - |  |
| `ProcessOffScreenGoldChange(Actor akActor, Int amount, String reason)` | - |  |
| `ProcessOffScreenDebt(Actor akActor, Int amount, String reason)` | - |  |
| `ProcessOffScreenPurchase(Actor akActor, Int cost, String reason, String itemName, String category, Int count)` | - |  |
| `ProcessOffScreenItemAcquired(Actor akActor, String itemName, String category, Int count)` | - |  |
| `Float GetCurrentGameHour()` | - | ============================================================================= SCHEDULE SYSTEM (home/work/play marker routing) ===============================... |
| `Int DetermineScheduleTypeForNow()` | - |  |
| `Bool HourInWindow(Float h, Float s, Float e)` | - |  |
| `Int DetermineScheduleTypeFor(Actor akActor)` | - |  |
| `ObjectReference GetScheduleAnchorForNPC(Actor akActor, Int slot, Int scheduleType)` | - |  |
| `Form GetWorkMarkerBase()` | - |  |
| `Package GetWorkSandboxPackage()` | - |  |
| `Keyword GetWorkAnchorKeyword()` | - |  |
| `Package GetWorkGuardPackage()` | - |  |
| `Keyword GetGuardAnchorKeyword()` | - |  |
| `Package GetActiveWorkPackage(Actor akActor)` | - |  |
| `GuardNPC(Actor akActor, Actor akProtectee)` | - |  |
| `AttendNPC(Actor akActor, Actor akProtectee, String asRole)` | - |  |
| `AttendSomeone_Execute(Actor akActor, Actor akPrincipal, String asRole = "")` | - |  |
| `StopAttending_Execute(Actor akActor)` | - |  |
| `String _CleanAttendRole(String asRole)` | - |  |
| `String _AttendRoleLead(Int i)` | - |  |
| `ObjectReference EnsureWorkMarker(Actor akActor, ObjectReference akTarget)` | - |  |
| `ApplyWorkSandbox(Actor akActor)` | - |  |
| `RemoveWorkSandbox(Actor akActor)` | - |  |
| `_RemoveWorkSandboxHeld(Actor akActor, Int aiHeld, Bool abFinish)` | - |  |
| `StripScheduleForJail(Actor akActor)` | - |  |
| `Bool _IsMakingArrest(Actor akActor)` | - |  |
| `Bool _OnJourney(Actor akActor)` | - |  |
| `ClearWorkSandboxForFollow(Actor akActor)` | - |  |
| `_ClearWorkSandboxForFollowHeld(Actor akActor, Int aiHeld)` | - |  |
| `StripSandboxesForFollow(Actor akActor)` | - |  |
| `_StripSandboxesForFollowHeld(Actor akActor, Int aiHeld)` | - |  |
| `Faction GetActivelyFollowingFaction()` | - |  |
| `Bool IsActorActivelyFollowing(Actor akActor)` | - |  |
| `ReinforceWorkPackage(Actor akActor)` | - |  |
| `_AddWorkOverride(Actor akActor, Package akWorkPkg)` | - |  |
| `String ResolveRoutineLocName(ObjectReference target, String asNameOverride)` | - |  |
| `SetRoutineLocHere(Actor akActor, String kind, ObjectReference akDest = None, String asNameOverride = "")` | - |  |
| `_EndGuardAssignment(Actor akActor)` | - |  |
| `ClearRoutineLoc(Actor akActor, String kind)` | - |  |
| `EnsureTrueHomeAnchorMigrated(Actor npc, Int slot)` | - |  |
| `ProcessScheduleSwapsRouteB()` | - |  |
| `ProcessWorkOnlySwapsRouteB()` | - |  |
| `MigrateWorkPoolOnLoad()` | - |  |
| `Keyword GetHomeBAnchorKeyword()` | - |  |
| `Keyword GetPlayBAnchorKeyword()` | - |  |
| `Package GetHomeSandboxBPackage()` | - |  |
| `Package GetPlaySandboxBPackage()` | - |  |
| `ObjectReference GetHomeMarkerB(Actor akActor)` | - |  |
| `ApplyPlaySandboxB(Actor akActor)` | - |  |
| `RemovePlaySandboxB(Actor akActor)` | - |  |
| `_RemovePlaySandboxHeld(Actor akActor, Bool abFinish)` | - |  |
| `Bool EnsureSchedQuests()` | - |  |
| `Bool SchedSystemActive()` | - |  |
| `Quest GetSchedQuestForType(Int aiType)` | - |  |
| `Package GetSchedPackageForType(Int aiType)` | - |  |
| `String GetSchedTypeName(Int aiType)` | - |  |
| `ReferenceAlias GetSchedAlias(Int aiType, Int aiIndex)` | - |  |
| `Int _GetSchedCursor(Int aiType)` | - |  |
| `_SetSchedCursor(Int aiType, Int aiValue)` | - |  |
| `_NoteSchedPoolExhausted(Int aiType)` | - |  |
| `_ClearSchedPoolExhausted(Int aiType)` | - |  |
| `Int FindFreeSchedAlias(Int aiType)` | - |  |
| `Bool HoldsAnySchedAlias(Actor akActor)` | - |  |
| `Bool IsSchedAliasContentValid(Actor akActor, Int aiType)` | - |  |
| `Quest GetGuardQuest()` | - | Guard-duty alias pool |
| `ReferenceAlias GetGuardAlias(Int aiIndex)` | - |  |
| `Int FindFreeGuardAlias()` | - |  |
| `Bool FillGuardAlias(Actor akActor)` | - |  |
| `_FreeGuardAlias(Actor akActor)` | - |  |
| `Int _SchedHoldBlock(Actor akActor, Bool abParkTeammate = false)` | - |  |
| `Int _BlockInputsByReads(Actor akActor)` | - |  |
| `Bool _HeldByAnotherMod(Actor akActor)` | - |  |
| `Int _NoteForYield(Int aiYield)` | - |  |
| `Bool _HasRoutineSpot(Actor akActor)` | - |  |
| `_NoteSchedHold(Actor akActor, Int aiWhy)` | - |  |
| `String _SchedHoldText(Int aiWhy)` | - |  |
| `Int _EnsureSchedAnchor(Actor akActor, Int aiType)` | - |  |
| `_EnsureHeldSchedAnchors(Actor akActor)` | - |  |
| `_EmptyExtraSchedAliases(Actor akActor, Int aiKeep)` | - |  |
| `YieldSchedule(Actor akActor)` | - |  |
| `Bool FillSchedAlias(Actor akActor, Int aiType, Bool abParkTeammate = false)` | - |  |
| `EmptySchedAlias(Actor akActor, Int aiType)` | - |  |
| `EmptyAllSchedAliases(Actor akActor)` | - |  |
| `Int ReconcileSchedAliasesFor(Actor akActor)` | - |  |
| `Bool _DropSchedOverrides(Actor akActor)` | - |  |
| `ReinforceSchedWorkGuard(Actor akActor)` | - |  |
| `ReferenceAlias _GuardAliasIn(Int aiIndex, Int[] aiSeats, ReferenceAlias[] akAliases)` | - | Load sweeps: an alias from the sweep's one read of its pool (the reads are SeverActions_Follow's _Pool* Globals) |
| `_AdoptOverrideGuardsFromList(String listKey)` | - | Guard pool: load-time adoption and reconciliation sweep |
| `_DropStaleGuardIndicesFromList(String listKey)` | - |  |
| `_DropStaleGuardIndicesFromListIn(String listKey, Int[] aiSeats, ReferenceAlias[] akAliases)` | - |  |
| `SweepGuardAliasesOnLoad()` | - |  |
| `ProcessSchedulePasses(Bool schedActive)` | - |  |
| `ProcessSchedSlowLane()` | - |  |
| `ProcessScheduleSwapsDispatch(Bool schedActive)` | - | The caller passes the era gate (SchedSystemActive) so it is read once per tick. |
| `ProcessWorkOnlySwapsDispatch(Bool schedActive)` | - |  |
| `ProcessHomeMarkerHops(Actor[] homed, Bool sleepOpen)` | - |  |
| `ProcessHomeSleep(Actor[] homed, Bool windowOpen)` | - |  |
| `SchedAliasStepFor(Actor npc)` | - |  |
| `ProcessScheduleSwapsAliases()` | - |  |
| `ProcessScheduleDueAliases()` | - |  |
| `ProcessWorkOnlySwapsAliases()` | - |  |
| `Int ReclaimSchedAliasesByEngine(Actor akActor)` | - | Follow-system hooks |
| `Int ReclaimSchedAliasesHeld(Actor akActor, Bool abEngineSeats)` | - |  |
| `EmptySchedAliasesForFollow(Actor akActor)` | - |  |
| `EmptySchedAliasesForFollowHeld(Actor akActor, Int aiHeld, Bool abCheckStamp)` | - |  |
| `RefillSchedAliasesAfterStop(Actor akActor)` | - |  |
| `BeginSchedAliasMigration()` | - | Route B -> alias migration |
| `ProcessSchedMigrationBatch()` | - |  |
| `MigrateOneNpcToAliases(Actor npc)` | - |  |
| `SweepSchedAliasesOnLoad()` | - | Per-load maintenance |
| `ReferenceAlias _SchedAliasIn(Int aiType, Int aiIndex, Int[] aiSeats, ReferenceAlias[] akAliases)` | - |  |
| `_DropStaleSchedIndices(Actor npc)` | - |  |
| `_DropStaleSchedIndicesIn(Actor npc, Int[] aiHomeSeats, ReferenceAlias[] akHomeAliases, Int[] aiWorkSeats, ReferenceAlias[] akWorkAliases, Int[] aiRelaxSeats, ReferenceAlias[] akRelaxAliases)` | - |  |
| `ReapplyTrackOnlySchedAssists()` | - |  |
| `_ReassertSchedAssistsFor(Actor npc)` | - |  |
| `Int GetSchedPoolUsed(Int aiType)` | - | Status helpers |
| `Bool GetSchedPoolExhausted(Int aiType)` | - |  |
| `Bool GetSchedMigrationDone()` | - |  |
| `AssignHome(Actor akActor, String locationName)` | - | ============================================================================= HOME ASSIGNMENT ===============================================================... |
| `AssignWork(Actor akActor, String locationName)` | - |  |
| `FireWorkAssignedEvent(Actor akActor)` | - |  |
| `SendHome(Actor akActor)` | - |  |
| `Package GetHomeSandboxPackage(Int slot)` | - |  |
| `ApplyHomeSandbox(Actor akActor, ObjectReference homeMarker, Int slot)` | - |  |
| `ApplyHomeSandboxB(Actor akActor)` | - |  |
| `ApplyHomeSandboxIfHomed(Actor akActor)` | - |  |
| `SuspendHomeSandbox(Actor akActor, Int slot)` | - | ============================================================================= SCENE-AWARE HOME SUSPEND/RESTORE A vanilla BGSScene can pull an NPC into script... |
| `CheckSceneSuspendedHomes(Actor[] followers, Actor[] homed, Bool schedActive)` | - |  |
| `RemoveHomeSandbox(Actor akActor)` | - |  |
| `_RemoveHomeSandboxHeld(Actor akActor, Bool abFinish)` | - |  |
| `String GetAssignedHome(Actor akActor)` | - |  |
| `ClearHome(Actor akActor)` | - |  |
| `Actor[] GetAllHomedNPCs()` | - |  |
| `Bool _RelistRoutine(Actor akActor)` | - |  |
| `_RelistAssignedRows()` | - |  |
| `_ClearRelaxRelics()` | - |  |
| `Int GetHomedNPCCount()` | - |  |
| `String NormalizeCombatStyleName(String style)` | - | ============================================================================= COMBAT STYLE ==================================================================... |
| `SetCombatStyle(Actor akActor, String style)` | - |  |
| `ApplyCombatStyleValues(Actor akActor, String style)` | - |  |
| `ReapplyCombatStyles(Actor[] followers)` | - |  |
| `ReapplyEssentialStatus(Actor[] followers)` | - | ============================================================================= ESSENTIAL STATUS ==============================================================... |
| `SyncHealerConfig()` | - | ============================================================================= NATIVE CONFIG PUSH (healer, cell catch-up) ====================================... |
| `SyncCellCatchupConfig()` | - |  |
| `ApplyHealerRole(Actor akActor)` | - | ============================================================================= HEALER ROLE ===================================================================... |
| `RemoveHealerRole(Actor akActor)` | - |  |
| `ApplyIgnoreFriendlyHits(Actor[] followers)` | - |  |
| `Perk GetLightFootPerk()` | global | ============================================================================= TRAP IMMUNITY — the vanilla LightFoot perk, granted to followers  Vanilla's Tra... |
| `ApplyTrapImmunity(Actor akActor)` | - |  |
| `RemoveTrapImmunity(Actor akActor)` | - |  |
| `RefreshTrapImmunity(Actor[] followers)` | - |  |
| `ReapplyHomeSandboxing()` | - |  |
| `PatchUpVanillaFollowerStatus(Actor[] followers)` | - |  |
| `String GetCombatStyle(Actor akActor)` | - |  |
| `AdjustRelationship(Actor akActor, Int rapportChange, Int trustChange, Int loyaltyChange, Int moodChange)` | - | ============================================================================= MEMBER ACTION FUNCTIONS (SkyrimNet YAML actions and UI verbs)  SkyrimNet member... |
| `DismissCompanion(Actor akActor)` | - |  |
| `CompanionWait(Actor akActor)` | - |  |
| `CompanionWaitWith(Actor akActor, String alsoWaiting = "")` | - |  |
| `Actor[] _ResolveCompanionGroup(Actor akSpeaker, String asNames, Bool abWait)` | - |  |
| `Bool _RefuseInCustody(Actor akActor, Bool abQuiet)` | - |  |
| `Bool _CompanionWaitCore(Actor akActor, Bool abQuiet)` | - |  |
| `CompanionFollow(Actor akActor)` | - |  |
| `CompanionFollowWith(Actor akActor, String alsoFollowing = "")` | - |  |
| `Int _CompanionFollowCore(Actor akActor, Bool abQuiet)` | - |  |
| `FollowerLeaves(Actor akActor)` | - |  |
| `Bool LeaveToAttack(Actor akActor, Actor akTarget)` | - |  |
| `RelationshipStartOver(Actor akActor)` | - |  |
| `Bool CustodyHold(Actor akActor)` | - |  |
| `Bool CustodyRelease(Actor akActor)` | - |  |
| `Bool _KeepAfterFriendlyFire(Actor akActor)` | - |  |
| `KidnapMaintenance()` | - | ============================================================================= KIDNAP SYSTEM - moved to SeverActions_Kidnap (the arrest module, P6-01). Each m... |
| `Quest GetCaptiveQuest()` | - |  |
| `ReferenceAlias GetCaptiveAlias(Int aiIndex)` | - |  |
| `Int FindFreeCaptiveAlias()` | - |  |
| `_FreeCaptiveAlias(Actor akVictim)` | - |  |
| `SweepCaptiveAliasesOnLoad()` | - |  |
| `KidnapTick(Bool abFromLoad = false)` | - |  |
| `KidnapNPC(Actor akKidnapper, String targetName, String destination)` | - |  |
| `NarrateRestrainedInPlace(Actor akVictim, Actor akCaptor)` | - | _LaunchGrabLeg has no stub (fomod/removed_functions.json): its signature named SeverActions_Travel, which this script may not name (DR2). |
| `Bool PlayerRestrainOnSpot(Actor akVictim, Bool abDeferNarration = false)` | - |  |
| `RestrainNPC(Actor akRestrainer, String targetName)` | - |  |
| `HandleRestrainArrived(Actor akRestrainer)` | - |  |
| `HandleKidnapGrabArrived(Actor akKidnapper)` | - |  |
| `_EndRestrainApproach(Actor akRestrainer)` | - |  |
| `_AbortRestrainApproach(Actor akVictim)` | - |  |
| `MoveCaptive(Actor akEscort, String targetName, String destination)` | - |  |
| `MoveCaptiveHere(Actor akEscort, String captiveName)` | - |  |
| `DemandRansom(Actor akSpeaker, String targetName, Int aiAmount = 0)` | - |  |
| `_ResolveRansom(Actor akVictim)` | - |  |
| `Actor _GetHoldSteward(Faction akCrimeFac)` | - |  |
| `_TearDownHold(Actor akVictim)` | - |  |
| `HandleKidnapTravelComplete(Actor npc, String tag, String status)` | - |  |
| `_KidnapLegWatchdog(Actor akKidnapper, Actor akVictim, ObjectReference akGoal, Bool abTimeJumped = false)` | - |  |
| `_EndDispatchAliases(Actor akKidnapper, Actor akVictim)` | - |  |
| `SyncAllPremisesFromWork()` | - |  |
| `ReconcileCustomAIOverrides()` | - |  |
| `OnGameLoaded()` | - |  |
| `_EndGuardDuty(Actor akKidnapper)` | - |  |
| `_EndKidnapTravel(Actor akKidnapper)` | - |  |
| `_OnKidnapGrabResolved(Actor akKidnapper)` | - |  |
| `_OnKidnapTransportResolved(Actor akKidnapper, String status)` | - |  |
| `_BindCaptive(Actor akVictim, Actor akKidnapper, Bool abGuard = true, Bool abSilent = false)` | - |  |
| `_FireKidnapReleaseConsequences(Actor akVictim)` | - |  |
| `Bool _IsCaptiveGuarded(Actor akVictim)` | - |  |
| `_DeleteKidnapHomeMarker(Actor akVictim)` | - |  |
| `_EscapeCaptive(Actor akVictim)` | - |  |
| `_OnCaptiveDied(Actor akVictim)` | - |  |
| `InterrogateCaptive(Actor akInterrogator, String targetName)` | - |  |
| `TieCaptiveToFurniture(Actor akSpeaker, String targetName, String furnitureFormId)` | - |  |
| `HandleTieArrived(Actor akSpeaker)` | - |  |
| `_EndTieApproach(Actor akSpeaker, Actor akVictim)` | - |  |
| `_ExpireStaleTie(Actor akVictim)` | - |  |
| `_CompleteFurnitureTie(Actor akSpeaker, Actor akVictim, ObjectReference akFurn)` | - |  |
| `Actor _ResolveCaptiveByName(String targetName)` | - |  |
| `String _NameClause(String targetName)` | - |  |
| `Bool LeashCaptive(Actor akVictim, Actor akLeader, Bool abJustBound = false)` | - |  |
| `ObjectReference _GetFurnitureTie(Actor akVictim)` | - |  |
| `Bool _PlayBoundPose(Actor akVictim)` | - |  |
| `_ClearFurnitureTie(Actor akVictim)` | - |  |
| `WarnIfLeashFrameworkOutdated()` | - | -- The rope helpers live in SeverActions_LeashLib (P3-06), the only script naming LeashFramework. These forwarders keep the old names for old frames (F7), ea... |
| `Bool LeashFrameworkActive()` | - |  |
| `Bool LeashWristAvailable()` | - |  |
| `Armor _LeashArmorForStyle(Int aiStyle)` | - |  |
| `_RemoveHandLeashFrom(Actor akHolder)` | - |  |
| `_RemoveLeashArmor(Actor akVictim)` | - |  |
| `Bool _AttachPhysicalLeash(Actor akVictim, Actor akHolder)` | - |  |
| `_DetachPhysicalLeash(Actor akVictim)` | - |  |
| `_ClearLeashMarks(Actor akVictim)` | - |  |
| `Bool _IsOurLeashSubject(Actor akActor)` | - |  |
| `_RecoverBoundPoseAfterRagdoll(Actor akVictim)` | - |  |
| `_NarrateLeashPull(Actor akVictim, Bool abRagdoll, Float afDistance)` | - |  |
| `UnleashCaptive(Actor akVictim)` | - |  |
| `UntieCaptive(Actor akSpeaker, String targetName)` | - |  |
| `_AbortKidnapForVictim(Actor akVictim, Actor akKidnapper)` | - |  |
| `_AbortKidnap(Actor akKidnapper)` | - |  |
| `Bool _RejectInvalidCaptiveTarget(Actor akActor, Actor akTarget, String verbPhrase)` | - |  |
| `Bool _RejectIfActorOccupied(Actor akActor, String verbPhrase)` | - |  |
| `_PacifyCaptive(Actor akVictim)` | - |  |
| `Bool _RejectIfBoundActor(Actor akActor, String verbPhrase)` | - |  |
| `ReleaseCaptive(Actor akActor, String targetName)` | - |  |
| `_UnbindCaptive(Actor akVictim)` | - |  |
| `Float GetGameTimeInSeconds()` | - | ============================================================================= HELPER FUNCTIONS ==============================================================... |
| `SeverActions_FollowerManager GetInstance()` | global |  |
| `SeverActions_Follow GetFollowScript()` | - |  |
| `ProcessNextSummaryRequest()` | - | GetTravelScript has no stub (fomod/removed_functions.json): SeverActions_Travel is outside the followers closure (DR2). Cancel a journey through the travelco... |
| `OnQuestSummaryGenerated(String response, Int success)` | - |  |
| `Int ClampAssessDelta(Int value, Int limit)` | - | ============================================================================= UTILITY FUNCTIONS =============================================================... |
| `Float ClampFloat(Float value, Float minVal, Float maxVal)` | - |  |
| `DebugMsg(String msg)` | - |  |
| `RegisterFollowStateEvent(Actor akActor, String asType, String asText)` | - | How long a wait/resume line stays in scene context (ms). |
| `Int ExtractJsonInt(String json, String jsonKey)` | - | ----------------------------------------------------------------------------- Safe-exit stubs (M-I, check 20): functions v3.9.14-beta25 shipped and the tree ... |
| `Int ExtractJsonIntAt(String json, String jsonKey, Int searchStart)` | - |  |
| `String ExtractJsonString(String json, String jsonKey)` | - |  |
| `String ExtractJsonStringAt(String json, String jsonKey, Int searchStart)` | - |  |
| `Int FindUnescapedQuote(String s, Int startIdx)` | - |  |
| `String UnescapeJsonString(String s)` | - |  |
| `Bool IsTrapImmunityEnabled()` | - |  |
| `LeashCaptiveByName(Actor akLeader, String targetName)` | - |  |
| `UnleashCaptiveByName(Actor akSpeaker, String targetName)` | - |  |

## SeverActions_Furniture (14)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - | The event registration, from the travel provider's stage 1 on every load. |
| `RegisterEvents()` | - |  |
| `ObjectReference GetFurnitureByFormIDForActor(String formIdStr, Actor akActor)` | - | Furniture lookup |
| `Bool UseFurniture_IsEligible(Actor akActor, String furnitureFormId)` | global | Action: UseFurniture (by FormID) |
| `UseFurniture_Execute(Actor akActor, String furnitureFormId)` | - |  |
| `UseFurnitureRef_Execute(Actor akActor, ObjectReference furnRef)` | - |  |
| `Bool StopUsingFurniture_IsEligible(Actor akActor)` | global | Stand up: kept for old frames and for an action copy a player saved in SkyrimNet's editor (the body is SeverActions_FurnitureLib.Stop, which SA's own stand-u... |
| `StopUsingFurniture_Execute(Actor akActor)` | - |  |
| `SeverActions_Furniture GetInstance()` | global | Global API for actions |
| `Bool UseFurniture_Global_IsEligible(Actor akActor, String furnitureFormId)` | global | --- UseFurniture --- |
| `UseFurniture_Global_Execute(Actor akActor, String furnitureFormId)` | global |  |
| `Bool StopUsingFurniture_Global_IsEligible(Actor akActor)` | global | --- StopUsingFurniture --- |
| `StopUsingFurniture_Global_Execute(Actor akActor)` | global |  |
| `RegisterFurnitureSceneEvent(Actor akActor, String asType, String asText, Int aiTTLMs)` | - | Scene events |

## SeverActions_FurnitureLib (13)

| Signature | Flags | Doc |
|---|---|---|
| `Package UsePackage()` | global | Literals: package priority 80, scene-event TTLs 300000 ms (using) and 60000 ms (got up) - the runtime values of the quest-script properties they replaced (DR... |
| `Keyword TargetKeyword()` | global |  |
| `ObjectReference GetFurnitureByFormIDForActor(String formIdStr, Actor akActor)` | global |  |
| `Bool CanUse(Actor akActor, String furnitureFormId)` | global |  |
| `UseRef(Actor akActor, ObjectReference furnRef)` | global |  |
| `UseRefAsSeatMate(Actor akActor, ObjectReference furnRef)` | global |  |
| `_UseRefAt(Actor akActor, ObjectReference furnRef, Int priority)` | global |  |
| `UseNearest(Actor akActor, ObjectReference furnRef)` | global |  |
| `Bool IsUsing(Actor akActor)` | global |  |
| `Bool CanStop(Actor akActor)` | global |  |
| `Stop(Actor akActor)` | global |  |
| `CleanupFor(Actor akActor)` | global |  |
| `RegisterSceneEvent(Actor akActor, String asType, String asText, Int aiTTLMs)` | global |  |

## SeverActions_Hotkeys (9)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterKeys()` | - | No OnPlayerLoadGame here: a quest script never receives it (the load-time key sync is the DLL's, see below). |
| `SyncMenuKeyOnLoad()` | - |  |
| `Actor GetTargetActor()` | - | === Target acquisition: no caller in the pack (HotkeySink resolves hotkey targets natively) === |
| `Actor GetCrosshairTarget()` | - |  |
| `Actor GetNearestNPC()` | - |  |
| `Actor GetLastTalkedTo()` | - |  |
| `SetLastTalkedTo(Actor akActor)` | - |  |
| `SeverActions_Hotkeys GetInstance()` | global |  |
| `String BoolToStr(Bool b)` | - |  |

## SeverActions_IEDLib (2)

| Signature | Flags | Doc |
|---|---|---|
| `Hide(Actor akActor)` | global |  |
| `Show(Actor akActor)` | global |  |

## SeverActions_Init (27)

| Signature | Flags | Doc |
|---|---|---|
| `Initialize(Bool isFirstInit)` | - |  |
| `String[] DiscoverProviders()` | - |  |
| `SeverActions_ModuleBase CachedProvider(Int aiIndex, String asId)` | - |  |
| `RunProviderStages(String[] asBound, Bool abNewGame)` | - | === K3: the provider stages === |
| `SeedCustomAIOverrides()` | - | === K1: kernel seeds and prompt mirrors === |
| `SeedSettingsFromStorageUtil()` | - |  |
| `WriteSettingsMirrors()` | - |  |
| `WriteSettingsMirror(String asRow)` | - |  |
| `InitializeHotkeySystem()` | - | === Safe-exit stubs of the old shim inits (see Safe-exit stubs below) === |
| `InitializeWheelMenuSystem()` | - |  |
| `ArmWatchdog(String[] asBound)` | - | === K4: chronometer watchdog (R13) === Every periodic system re-arms from its own tick handler, so a stale or missing DLL stops them all with only a papyrus ... |
| `ArmChronoProbe()` | - |  |
| `InitializePrismaUI()` | - | === Safe-exit stubs of the old shim and MCM inits (see Safe-exit stubs below) === |
| `SyncMCMSettings()` | - |  |
| `RegisterDecorators()` | - | === Safe-exit stubs (M-I, R17) === A save made while the old Initialize was running resumes its SAVED bytecode on this alias and calls these by name (F7). Ea... |
| `InitializeBridge()` | - |  |
| `InitializeTravelSystem(Bool isFirstInit)` | - |  |
| `InitializeFurnitureSystem()` | - |  |
| `InitializeFollowSystem()` | - |  |
| `InitializeFollowerManagerSystem()` | - |  |
| `InitializeDebtSystem()` | - |  |
| `InitializeArrestSystem()` | - |  |
| `RunLoadRecovery()` | - |  |
| `InitializeSpellTeachSystem()` | - |  |
| `InitializeSurvivalSystem()` | - |  |
| `InitializeHearthCamp()` | - |  |
| `SyncPluginConfig()` | - | Removed functions that shipped in v3.9.14-beta25, kept for a suspended frame that calls them by name (F7). Never remove one; the registry is fomod/safe_exit_... |

## SeverActions_Kidnap (82)

| Signature | Flags | Doc |
|---|---|---|
| `SeverActions_Arrest _Arrest()` | - | Escape chance (%) per roll; doubled while untied. ── Local helpers ── |
| `DebugMsg(String msg)` | - |  |
| `Bool _IsFollower(Actor akActor)` | - |  |
| `ObjectReference _ResolvePlace(Actor akNPC, String placeName)` | - |  |
| `_CancelTravel(Actor akActor)` | - |  |
| `_AppendGossip(String locationName, String gossipText)` | - |  |
| `_RetractVanishedGossip(Actor akVictim, String asNews)` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |
| `Bool LeashFrameworkActive()` | - | ── Leash Framework wrappers (gated static calls into SeverActions_LeashLib) ── |
| `Bool LeashWristAvailable()` | - |  |
| `Armor _LeashArmorForStyle(Int aiStyle)` | - |  |
| `_RemoveHandLeashFrom(Actor akHolder)` | - |  |
| `_RemoveLeashArmor(Actor akVictim)` | - |  |
| `Bool _AttachPhysicalLeash(Actor akVictim, Actor akHolder)` | - |  |
| `_DetachPhysicalLeash(Actor akVictim)` | - |  |
| `ReposeBoundCaptivesOnCellLoad()` | - | ── Captivity ── |
| `KidnapMaintenance()` | - |  |
| `Quest GetCaptiveQuest()` | - | ── Captive-hold alias pool (KDNP v6) ── |
| `ReferenceAlias GetCaptiveAlias(Int aiIndex)` | - |  |
| `Int FindFreeCaptiveAlias()` | - |  |
| `_FreeCaptiveAlias(Actor akVictim)` | - |  |
| `SweepCaptiveAliasesOnLoad()` | - |  |
| `KidnapTick(Bool abFromLoad = false)` | - |  |
| `KidnapNPC(Actor akKidnapper, String targetName, String destination)` | - |  |
| `_LaunchGrabLeg(Actor akKidnapper, Actor victim, String destination)` | - |  |
| `NarrateRestrainedInPlace(Actor akVictim, Actor akCaptor)` | - |  |
| `Bool PlayerRestrainOnSpot(Actor akVictim, Bool abDeferNarration = false)` | - |  |
| `RestrainNPC(Actor akRestrainer, String targetName)` | - |  |
| `HandleRestrainArrived(Actor akRestrainer)` | - |  |
| `HandleKidnapGrabArrived(Actor akKidnapper)` | - |  |
| `_EndRestrainApproach(Actor akRestrainer)` | - |  |
| `_CloseDegradedGap(Actor akWalker, ObjectReference akTarget)` | - |  |
| `Bool _InSameSpace(ObjectReference akA, ObjectReference akB)` | - |  |
| `_AbortRestrainApproach(Actor akVictim)` | - |  |
| `MoveCaptive(Actor akEscort, String targetName, String destination)` | - |  |
| `MoveCaptiveHere(Actor akEscort, String captiveName)` | - |  |
| `DemandRansom(Actor akSpeaker, String targetName, Int aiAmount = 0)` | - |  |
| `_ResolveRansom(Actor akVictim)` | - |  |
| `Actor _GetHoldSteward(Faction akCrimeFac)` | - |  |
| `_TearDownHold(Actor akVictim)` | - |  |
| `HandleKidnapTravelComplete(Actor npc, String tag, String status)` | - |  |
| `_KidnapLegWatchdog(Actor akKidnapper, Actor akVictim, ObjectReference akGoal, Bool abTimeJumped = false)` | - |  |
| `_EndDispatchAliases(Actor akKidnapper, Actor akVictim)` | - |  |
| `_EndGuardDuty(Actor akKidnapper)` | - |  |
| `_EndKidnapTravel(Actor akKidnapper)` | - |  |
| `_OnKidnapGrabResolved(Actor akKidnapper)` | - |  |
| `_OnKidnapTransportResolved(Actor akKidnapper, String status)` | - |  |
| `_BindCaptive(Actor akVictim, Actor akKidnapper, Bool abGuard = true, Bool abSilent = false)` | - |  |
| `_FireKidnapReleaseConsequences(Actor akVictim)` | - |  |
| `Bool _IsCaptiveGuarded(Actor akVictim)` | - |  |
| `_DeleteKidnapHomeMarker(Actor akVictim)` | - |  |
| `_EscapeCaptive(Actor akVictim)` | - |  |
| `_OnCaptiveDied(Actor akVictim)` | - |  |
| `InterrogateCaptive(Actor akInterrogator, String targetName)` | - |  |
| `TieCaptiveToFurniture(Actor akSpeaker, String targetName, String furnitureFormId)` | - |  |
| `HandleTieArrived(Actor akSpeaker)` | - |  |
| `_EndTieApproach(Actor akSpeaker, Actor akVictim)` | - |  |
| `_ExpireStaleTie(Actor akVictim)` | - |  |
| `_CompleteFurnitureTie(Actor akSpeaker, Actor akVictim, ObjectReference akFurn)` | - |  |
| `Bool PlayerTieLedCaptive(ObjectReference akFurn)` | - |  |
| `Actor _ResolveCaptiveByName(String targetName)` | - |  |
| `String _NameClause(String targetName)` | - |  |
| `String _PlaceLabel(Actor akAt)` | - |  |
| `Bool LeashCaptive(Actor akVictim, Actor akLeader, Bool abJustBound = false)` | - |  |
| `ObjectReference _GetFurnitureTie(Actor akVictim)` | - |  |
| `Bool _PlayBoundPose(Actor akVictim)` | - |  |
| `_ClearFurnitureTie(Actor akVictim)` | - |  |
| `_ClearLeashMarks(Actor akVictim)` | - |  |
| `Bool _IsOurLeashSubject(Actor akActor)` | - |  |
| `_RecoverBoundPoseAfterRagdoll(Actor akVictim)` | - |  |
| `_NarrateLeashPull(Actor akVictim, Bool abRagdoll, Float afDistance)` | - |  |
| `UnleashCaptive(Actor akVictim)` | - |  |
| `UntieCaptive(Actor akSpeaker, String targetName)` | - |  |
| `_AbortKidnapForVictim(Actor akVictim, Actor akKidnapper)` | - |  |
| `_AbortKidnap(Actor akKidnapper)` | - |  |
| `Bool _RejectInvalidCaptiveTarget(Actor akActor, Actor akTarget, String verbPhrase)` | - |  |
| `Bool _RejectIfActorOccupied(Actor akActor, String verbPhrase)` | - |  |
| `_PacifyCaptive(Actor akVictim)` | - |  |
| `Bool _RejectIfBoundActor(Actor akActor, String verbPhrase)` | - |  |
| `ReleaseCaptive(Actor akActor, String targetName)` | - |  |
| `_ReleaseCaptiveHold(Actor akVictim)` | - |  |
| `_UnbindCaptive(Actor akVictim)` | - |  |

## SeverActions_LeashLib (14)

| Signature | Flags | Doc |
|---|---|---|
| `Bool Active()` | global | --- Presence and version --- |
| `Bool WristAvailable()` | global |  |
| `WarnIfOutdated()` | global |  |
| `Armor ArmorForStyle(Int aiStyle)` | global | --- The meshes --- |
| `RemoveHandLeashFrom(Actor akHolder)` | global |  |
| `RemoveLeashArmor(Actor akVictim)` | global |  |
| `Bool Attach(Actor akVictim, Actor akHolder)` | global | --- Rope from a holder to a captive --- |
| `Detach(Actor akVictim)` | global |  |
| `Bool AnchorAtPosition(Actor akVictim, Cell akCell, Float afX, Float afY, Float afZ, String asParentBone, Float afSlack, Float afLength)` | global | --- The furniture tie (holderless rope) and framework reads --- |
| `DisconnectHolderless(Actor akVictim)` | global |  |
| `Actor HolderOf(Actor akVictim)` | global |  |
| `String TetherWord(Actor akVictim)` | global | --- Pull narration --- Shared by the kidnap and arrest pull handlers. Only called from a framework event, so the framework is present. |
| `NarratePull(Actor akVictim, Bool abRagdoll, Float afDistance, Actor akFallbackHolder, String asHolderNoun)` | global |  |
| `RestoreBoundPose(Actor akVictim, Idle akBoundStanding)` | global |  |

## SeverActions_Loot (55)

| Signature | Flags | Doc |
|---|---|---|
| `InitializeDiaryEvents()` | - | No SurvivalScript property (DR2): a meal or a drink goes to Survival as the survival.ateFood / drank verbs (UseItem_Execute). ===============================... |
| `Bool WalkToReference(Actor akActor, ObjectReference akTarget, float maxWaitTime = 15.0)` | - | ============================================================================= MOVEMENT HELPER FUNCTIONS =====================================================... |
| `String EscapeJsonString(String text)` | global | ============================================================================= STRING HELPERS ================================================================... |
| `String ToLowerCase(String text)` | global |  |
| `String _StripLeadingArticle(String text)` | global |  |
| `ObjectReference GetContainerByRefID(String refIdStr)` | - | ============================================================================= CONTAINER LOOKUP BY REFID =====================================================... |
| `Bool PickUpItem_IsEligible(Actor akActor, String itemType)` | global | ============================================================================= ACTION HANDLERS ===============================================================... |
| `PickUpItem_Execute(Actor akActor, String itemType)` | - |  |
| `Bool LootContainer_IsEligible(Actor akActor, String containerName)` | global | ============================================================================= ACTION: LootContainer - loot a nearby container by name =======================... |
| `LootContainer_Execute(Actor akActor, String containerName, String itemsToTake)` | - |  |
| `Bool TryPickLock(Actor akActor, ObjectReference akContainer, String displayName)` | - |  |
| `SearchContainer_Execute(Actor akActor, String containerName)` | - | ============================================================================= ACTIONS: SearchContainer / SearchCorpse - reveal the contents, take nothing ===... |
| `SearchCorpse_Execute(Actor akActor, String corpseName)` | - |  |
| `_FireSearchEvent(Actor akActor, ObjectReference akSource, String displayName, String eventKind, String verb)` | - |  |
| `Bool LootCorpse_IsEligible(Actor akActor, String corpseName)` | global | ============================================================================= ACTION: LootCorpse - Loot a dead actor by name ================================... |
| `LootCorpse_Execute(Actor akActor, String corpseName, String itemsToTake)` | - |  |
| `ApplyTheftBounty(Actor akActor, String asWhat)` | - | Tracked bounty for the theft the last ProcessLoot / PickUpItemSilent recorded - the only consequence, as those raise no vanilla crime. No-op unless something... |
| `LootRef_Helper(Actor akActor, ObjectReference akTarget, Idle anim, Float animDuration, String displayName, String kind, String verb, String itemsToTake)` | - | Shared body of LootContainer_Execute / LootCorpse_Execute: walk, animate, native ProcessLoot, then a "<kind>_looted" or "<kind>_unreachable" event. |
| `Bool GiveItem_IsEligible(Actor akActor, Actor akTarget, String itemName, Int aiCount = 1)` | global | ============================================================================= ACTION: GiveItem - hand item(s) to another actor, from the pack or the merchant... |
| `GiveItem_Execute(Actor akActor, Actor akTarget, String itemName, Int aiCount = 1)` | - |  |
| `_GiveItem(Actor akActor, Actor akTarget, String itemName, Int aiCount, Bool abFromUi)` | - |  |
| `GiveItemForm_Execute(Actor akActor, Actor akTarget, Form akItem, Int aiCount = 1)` | - |  |
| `Form ResolveItemForTransaction(Actor akSeller, String itemName)` | global | ============================================================================= TRANSACTION HELPERS - moved to SeverActions_Currency (P5b). Safe-exit stubs (M-... |
| `Int GetTransactionAvailableQty(Actor akSeller, Form akItemForm)` | global |  |
| `Int TransferItemForTransaction(Actor akSeller, Actor akBuyer, Form akItemForm, Int aiCount = 1)` | - |  |
| `TakeItem_Execute(Actor akSpeaker, Actor akTarget, String itemName, Int aiCount = 1)` | - | ============================================================================= ACTION: TakeItem - the speaker takes item(s) from the player or any NPC =======... |
| `TakeItemFromPlayer_Execute(Actor akActor, String itemName, Int aiCount = 1)` | - |  |
| `TakeGoldFrom(Actor akSpeaker, Actor akTarget, Int aiAmount)` | - |  |
| `Bool BringItem_IsEligible(Actor akActor, Actor akTarget, String itemType)` | global | ============================================================================= ACTION: BringItem - NPC picks up a nearby item and brings it to target ========... |
| `BringItem_Execute(Actor akActor, Actor akTarget, String itemType)` | - |  |
| `int ProcessLootList(Actor akActor, ObjectReference akSource, String itemsToTake)` | - | ============================================================================= LOOT PROCESSING - native ProcessLoot; read GetLastLootDescription() right after... |
| `int GetFormValue(Form akForm)` | global | ============================================================================= VALUE HELPERS =================================================================... |
| `Bool ActorHasItemByName(Actor akActor, String itemName)` | global | ============================================================================= INVENTORY HELPERS =============================================================... |
| `Form GetItemFormByName(Actor akActor, String itemName)` | global |  |
| `Int TransferItemByName(Actor akFrom, Actor akTo, String itemName, Int aiCount = 1)` | global |  |
| `ObjectReference GetMerchantContainer(Actor akMerchant)` | global | ============================================================================= MERCHANT CHEST HELPERS ========================================================... |
| `Form FindItemInContainer(ObjectReference akContainer, String itemName)` | global |  |
| `Form FindItemInMerchantStock(Actor akMerchant, String itemName)` | global |  |
| `Bool MerchantHasItem(Actor akMerchant, String itemName)` | global |  |
| `Bool UseItem_IsEligible(Actor akActor, String itemName)` | global | ============================================================================= ACTION: UseItem - eat, drink or use a consumable from the pack or merchant ches... |
| `UseItem_Execute(Actor akActor, String itemName)` | - |  |
| `UseItemForm_Execute(Actor akActor, Form itemForm)` | - |  |
| `_ConsumeItem(Actor akActor, Form itemForm, Bool abFromInventoryPage)` | - |  |
| `Bool IsConsumable(Form akForm)` | global |  |
| `PlayConsumeAnimation(Actor akActor, Bool isFood, Form itemForm = None)` | - | TaberuAnimation (Eating Animations and Sounds) when installed, else the basic idles. |
| `Bool ReadBook_IsEligible(Actor akActor, String bookName)` | - | ============================================================================= ACTION: ReadBook - read a book from the NPC's pack or the player's ============... |
| `ReadBook_Execute(Actor akActor, String bookName)` | - |  |
| `String _ReadingTextKey(Int part)` | - |  |
| `Int _StoreReadingText(Actor akReader, Form akBook)` | - |  |
| `ClearBookReadingState()` | - |  |
| `StopReading_Execute(Actor akActor)` | - |  |
| `ChronoArm(Float afSeconds)` | - | ============================================================================= BOOK READING AUTO-CONTINUE LOOP ===============================================... |
| `PlayAnimationAndWait(Actor akActor, Idle akIdle, float waitTime = 2.0)` | - | ============================================================================= ANIMATION HELPERS (Non-Global to access properties) ===========================... |
| `ResetToDefaultIdle(Actor akActor)` | - |  |
| `SetLastLootedItem(Actor akActor, Form akItem, int count)` | - | ----------------------------------------------------------------------------- Safe-exit stubs (M-I, check 20): removed functions a suspended frame in a save ... |

## SeverActions_MCM (109)

| Signature | Flags | Doc |
|---|---|---|
| `Int GetVersion()` | - | ============================================================================= INITIALIZATION ================================================================... |
| `BuildPageList()` | - |  |
| `SeverActions_MCM GetInstance()` | global |  |
| `String PageIdForLabel(String asLabel)` | - |  |
| `TracePageDiag(String asPage)` | - |  |
| `Bool VariantActive(String asVariantId)` | - |  |
| `DrawModulesPage()` | - |  |
| `Int DrawRun(Int aiFirst)` | - |  |
| `DrawRunAt(Int aiFirst, Int aiLast, Int aiEntry)` | - |  |
| `DrawOne(Int aiRow, String asRow, String asType, Int aiEntry)` | - |  |
| `BeforeAdd()` | - | --- the ceiling bookkeeping ------------------------------------------------- Every Add* goes through these so the column jump and drop count live in one pla... |
| `Int AddHeaderOptionAt(String asLabel)` | - |  |
| `Int AddEmptyOptionAt()` | - |  |
| `Int AddTextOptionAt(String asLabel, String asValue, Int aiFlags)` | - |  |
| `Int AddToggleOptionAt(String asLabel, Bool abValue, Int aiFlags)` | - |  |
| `Int AddSliderOptionAt(String asLabel, Float afValue, String asFormat, Int aiFlags)` | - |  |
| `Int AddMenuOptionAt(String asLabel, String asValue, Int aiFlags)` | - |  |
| `Int AddKeyMapOptionAt(String asLabel, Int aiKeyCode, Int aiFlags)` | - |  |
| `AddTextOptionSlotted(Int aiRow, Int aiEntry, String asLabel, String asValue, Int aiFlags)` | - |  |
| `BindSlot(Int aiOption, Int aiRow, Int aiEntry)` | - |  |
| `Int RowAt(Int aiOption)` | - |  |
| `Int EntryAt(Int aiOption)` | - |  |
| `Int RowFlags(String asRow, String asType, Int aiEntry)` | - |  |
| `String KeymapAbsentModule(String asRow)` | - |  |
| `Bool RowDisabledNow(String asRowId)` | - |  |
| `Bool GatesOpen(String asGates, Int aiEntry)` | - | ============================================================================= GATES: a conditional row carries the atoms it is drawn under (all must hold). E... |
| `Bool GateOpen(String asGate, Int aiEntry)` | - |  |
| `Actor RowActor(Int aiEntry)` | - |  |
| `RefreshPageState()` | - | ============================================================================= PAGE STATE ====================================================================... |
| `RefreshFollowersState()` | - |  |
| `RefreshOutfitsState()` | - |  |
| `RefreshHomesState()` | - |  |
| `RefreshEconomyState()` | - |  |
| `RefreshBioState()` | - |  |
| `Bool SourcePerEntry(String asSource)` | - | ============================================================================= DYNAMIC SOURCES ===============================================================... |
| `Bool SourcePerSlot(String asSource)` | - |  |
| `Int SelectedEntryFor(String asSource)` | - |  |
| `String SourceField(String asSource, Int aiField)` | - |  |
| `Int SourceCap(String asSource)` | - |  |
| `Int EntryCount(String asSource)` | - |  |
| `Int ArrayLen(Actor[] akList)` | - |  |
| `Int StrArrayLen(String[] asList)` | - |  |
| `Faction HoldFactionAt(Int aiEntry)` | - |  |
| `String HoldNameAt(Int aiEntry)` | - |  |
| `String RowLabel(String asRow, Int aiEntry)` | - | ============================================================================= LABELS AND VALUES: a translation-key row draws straight from the table; a row b... |
| `String RowValue(String asRow, Int aiEntry)` | - |  |
| `String ComputedLabel(String asRowId, String asSource, Int aiEntry)` | - |  |
| `String SchedPoolName(Int aiEntry)` | - |  |
| `String ComputedValue(String asRowId, String asSource, Int aiEntry)` | - |  |
| `String ModuleOfRowId(String asRowId)` | - |  |
| `String ModuleNoticeLine(String asModule)` | - |  |
| `String ModuleNoticeInfo(String asModule)` | - |  |
| `Bool RowBool(String asRow, Int aiEntry)` | - | ============================================================================= THE CONTRACT: reading and writing a setting row ===============================... |
| `Float RowFloat(String asRow, Int aiEntry)` | - |  |
| `Bool SettingBool(String asKey, String asRead, String asHost)` | - |  |
| `Int SettingInt(String asKey, String asRead, String asHost)` | - |  |
| `Float SettingFloat(String asKey, String asRead, String asHost, String asValueType, Float afLiveScale)` | - |  |
| `String HostScript(String asHost)` | - |  |
| `String HostProp(String asHost)` | - |  |
| `WriteSetting(String asRow, String asValueText)` | - |  |
| `WriteProperty(String asHost, String asValueType, String asValueText)` | - |  |
| `ApplyLive(String asRow, String asValueText)` | - |  |
| `Bool ApplyClamp(String asRow, Float afValue)` | - |  |
| `WriteSettingByKey(String asKey, String asContract, String asValueText)` | - |  |
| `String FloatText(Float afValue, String asValueType)` | - |  |
| `String[] MenuEntries(String asRow)` | - | ============================================================================= MENUS =========================================================================... |
| `String[] RuntimeMenuEntries(String asSource)` | - |  |
| `String[] DisplayNames(Actor[] akList)` | - |  |
| `String MenuEntryAt(String asListId, Int aiIndex)` | - |  |
| `String MenuValueText(String asRow)` | - |  |
| `String VRChordSlot(String asKey)` | - |  |
| `Bool IsVRChordKey(String asKey)` | - |  |
| `Int MenuStartIndex(String asRow, Int aiEntry)` | - |  |
| `Int MenuDefaultIndex(String asRow)` | - |  |
| `String EntryTextAt(String asRow, Int aiIndex)` | - |  |
| `String RowTooltip(String asRow, Int aiEntry)` | - |  |
| `String CompanionName()` | - |  |
| `Bool StateBool(String asRowId, Int aiEntry)` | - | ============================================================================= BESPOKE ROWS: what an action, selector or per-entry row reads and does. The lay... |
| `Float StateFloat(String asRowId, Int aiEntry)` | - |  |
| `Int StateMenuIndex(String asRowId, Int aiEntry)` | - |  |
| `DoAction(String asRowId, Int aiEntry, Int aiOption)` | - |  |
| `DoCourierTest()` | - |  |
| `DoCourierLLMTest()` | - |  |
| `DoSliderAction(String asRowId, Int aiEntry, Int aiOption, Float afValue, String asFormat)` | - |  |
| `DoMenuAction(String asRowId, Int aiEntry, Int aiOption, Int aiIndex, String asPick)` | - |  |
| `DoDefaultAction(String asRowId, Int aiEntry, Int aiOption)` | - |  |
| `String GetBountyDisplayText(Faction akCrimeFaction)` | - | ============================================================================= HELPERS =======================================================================... |
| `CancelJourneyWithConfirm(Int aiIndex)` | - |  |
| `ClearTravelSlotWithConfirm(Int slotIndex)` | - |  |
| `ClearBountyWithConfirm(Faction akCrimeFaction, String holdName)` | - |  |
| `ClearAllBountiesWithConfirm()` | - |  |
| `String[] VisiblePresetNames(Actor akActor)` | - |  |
| `Int PresetItemCount(Actor akActor, String asPreset)` | - |  |
| `String CompanionCombatStyle(Actor akActor)` | - |  |
| `Int JourneyCount()` | - |  |
| `Int EffectiveConfigMenuKey()` | - |  |
| `Int RowKeyCode(String asRow)` | - |  |
| `Int VRChordCodeAt(Int index)` | - | --- VR controller chords ----------------------------------------------------- |
| `Int VRChordIndexOf(Int code)` | - |  |
| `String VRChordName(Int code)` | - |  |
| `String VRHandName(Int hand)` | - |  |
| `SetVRChord(String settingKey, Int code, Int oid)` | - |  |
| `String BoolToStr(Bool b)` | - |  |
| `Int CombatStyleIndexFromString(String style)` | - |  |
| `RunLoadDuties()` | - |  |
| `PullCurrencySettings()` | - |  |
| `PullNativeMenuKeys()` | - |  |
| `SyncAllSettings()` | - |  |
| `ApplyCurrencySettings()` | - |  |

## SeverActions_Mod_ArousalOsl (2)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |

## SeverActions_Mod_ArousalSlo (3)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |

## SeverActions_Mod_Arrest (6)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |
| `NoteLeashFrameworkVersion()` | - |  |

## SeverActions_Mod_Combat (3)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |

## SeverActions_Mod_Companions (5)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |

## SeverActions_Mod_Couriers (4)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Int ServiceInt(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Economy (6)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Enterprises (4)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Fertility (3)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |

## SeverActions_Mod_Followers (6)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Items (4)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Outfit (4)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Social (5)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |

## SeverActions_Mod_Survival (5)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `Int ServiceInt(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_Travel (5)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `String ServiceString(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_Mod_TravelCore (4)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - |  |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |

## SeverActions_ModuleBase (32)

| Signature | Flags | Doc |
|---|---|---|
| `String BundleId()` | - | Provider contract (overridden by SeverActions_Mod_<Name>) |
| `Int ContractVersion()` | - |  |
| `OnModuleLoad(Int aiStage, Bool abNewGame)` | - |  |
| `String[] ChronoTickNames()` | - |  |
| `OnChronoDead(String asTickName)` | - |  |
| `Bool ServiceBool(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `Int ServiceInt(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `Float ServiceFloat(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `String ServiceString(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `Form ServiceForm(String asSvc, Form akA, Form akB, String asArg, Float afArg)` | - |  |
| `Int ProbeLiveState()` | - |  |
| `_NoteUnknownService(String asSvc)` | - |  |
| `Int ProviderAliasId(String asBundle)` | global | Global helpers (name only kernel types) |
| `String[] ProviderBundleIds()` | global |  |
| `SeverActions_ModuleBase Provider(String asBundle)` | global |  |
| `Bool IsBound(String asBundle)` | global |  |
| `Bool CallBool(String asBundle, String asSvc, Form akA = None, Form akB = None, String asArg = "", Float afArg = 0.0)` | global |  |
| `Int CallInt(String asBundle, String asSvc, Form akA = None, Form akB = None, String asArg = "", Float afArg = 0.0)` | global |  |
| `Float CallFloat(String asBundle, String asSvc, Form akA = None, Form akB = None, String asArg = "", Float afArg = 0.0)` | global |  |
| `String CallString(String asBundle, String asSvc, Form akA = None, Form akB = None, String asArg = "", Float afArg = 0.0)` | global |  |
| `Form CallForm(String asBundle, String asSvc, Form akA = None, Form akB = None, String asArg = "", Float afArg = 0.0)` | global |  |
| `String StorageLine(String asText)` | global |  |
| `String Secs(Float afSeconds)` | global |  |
| `String CountLabel(Int aiCount, String asName)` | global | Item-list labels, shared by the trade (economy) and hand-over (items) actions, whose scripts may not name each other's types (DR2). |
| `String JoinLabels(String[] asLabels, Bool abLocalized = False)` | global |  |
| `String VerbField(String asData, Int aiIndex)` | global | Verb decoding (plan 3.0 M-V). The DLL sends each UI verb (Native/data/verb_table.json) to the owning module's dispatcher as SeverActions_Verb_<Name> (callbac... |
| `Actor VerbActor(Form akSender, Int aiFormId, String asName)` | global |  |
| `Bool IsFollowHandsOff(Actor akActor)` | global | The follow gate (plan D45) |
| `SetGhostFor(Actor akActor, Bool abGhost)` | global | The brawl bystanders' ghost flag |
| `AddSandboxOverride(Actor akActor, Package akPackage, Int aiPriority, Int aiFlags)` | global | SA's sandbox overrides and SexLab / OStim scenes (SceneYield.h) A scene holds its actors with a stand-still package. A sandbox override of SA's at or above i... |
| `Bool RemoveSandboxOverride(Actor akActor, Package akPackage)` | global |  |
| `Bool _SceneYieldSwap(Actor akActor, Package akPackage, Int aiPriority, Int aiFlags, Bool abRestore)` | global |  |

## SeverActions_NFFLib (7)

| Signature | Flags | Doc |
|---|---|---|
| `nwsFollowerControllerScript GetNFFController()` | global |  |
| `_InvalidateTrackOnlyCache(Actor akActor)` | global |  |
| `Bool NFFWait(Actor akActor)` | global |  |
| `Bool NFFResume(Actor akActor)` | global |  |
| `Faction NFFSparFaction()` | global |  |
| `Bool NFFDismiss(Actor akActor, Bool abSilent = false)` | global |  |
| `Bool NFFRecruit(Actor akActor)` | global |  |

## SeverActions_Outfit (83)

| Signature | Flags | Doc |
|---|---|---|
| `SeverActions_Outfit GetInstance()` | global | ============================================================================= SINGLETON =====================================================================... |
| `SeverActions_OutfitSlot GetSlotScript()` | global |  |
| `PlayEquipAnimation(Actor akActor, String slotName)` | - | ============================================================================= ANIMATION FUNCTIONS ===========================================================... |
| `PlayUnequipAnimation(Actor akActor, String slotName)` | - |  |
| `String GetEquipAnimEvent(String slotName)` | - |  |
| `String GetUnequipAnimEvent(String slotName)` | - |  |
| `Float GetAnimDelay(String slotName)` | - |  |
| `Undress_Execute(Actor akActor)` | - | ============================================================================= ACTION: Undress YAML parameterMapping: [speaker] ==============================... |
| `Bool Undress_IsEligible(Actor akActor)` | - |  |
| `Bool RefuseIfOutfitExcluded(Actor akActor, String asOp)` | - |  |
| `Bool FormArrayContains(Form[] aArr, Form akForm)` | - |  |
| `_ClearDressStash(Actor akActor)` | - |  |
| `Dress_Execute(Actor akActor)` | - | ============================================================================= ACTION: Dress YAML parameterMapping: [speaker] ================================... |
| `Bool Dress_IsEligible(Actor akActor)` | - |  |
| `EquipMultipleItems_Execute(Actor akActor, String itemNames)` | - | ============================================================================= ACTION: EquipMultipleItems YAML parameterMapping: [speaker, itemNames] (a comma... |
| `UnequipMultipleItems_Execute(Actor akActor, String itemNames)` | - | ============================================================================= ACTION: UnequipMultipleItems YAML parameterMapping: [speaker, itemNames] (a com... |
| `SaveOutfitPreset_Execute(Actor akActor, String presetName)` | - | ============================================================================= ACTION: SaveOutfitPreset YAML parameterMapping: [speaker, presetName] Snapshots... |
| `ApplyOutfitPreset_Execute(Actor akActor, String presetName)` | - | ============================================================================= ACTION: ApplyOutfitPreset YAML parameterMapping: [speaker, presetName] Removes ... |
| `_ApplyOutfitPresetResolved(Actor akActor, String presetName)` | - |  |
| `String ResolveItemName(String itemName)` | - | ============================================================================= INTERNAL HELPERS - item search and equip ======================================... |
| `String NormalizeItemSearchName(String itemName)` | - |  |
| `Form FindWearableByName(Actor akActor, String searchName)` | - |  |
| `Form EquipSingleItemAndReturn(Actor akActor, String itemName)` | - |  |
| `Form UnequipSingleItemInternal2(Actor akActor, String itemName)` | - |  |
| `RemoveFromLockedOutfit(Actor akActor, Form[] removedForms, Int count)` | - |  |
| `SuspendOutfitLock(Actor akActor)` | - |  |
| `BeginAdHocOutfitOp(Actor akActor)` | - |  |
| `ResumeOutfitLock(Actor akActor)` | - |  |
| `ResumeOutfitLockKeepGrace(Actor akActor, Int aiMs = 2000)` | - |  |
| `Bool IsOutfitOpSuspended(Actor akActor)` | - |  |
| `SnapshotLockedOutfit(Actor akActor)` | - | ============================================================================= OUTFIT LOCK SNAPSHOT & REAPPLY ================================================... |
| `ReapplyLockedOutfit(Actor akActor)` | - |  |
| `ClearLockedOutfit(Actor akActor)` | - |  |
| `ClearLockedOutfitForUndress(Actor akActor)` | - |  |
| `Int FilterDevicesInPlace(Form[] aWorn)` | - |  |
| `LockEquippedOutfit(Actor akActor, Form[] equippedItems, Int equippedCount)` | - |  |
| `String _SlotPresetNameList(Actor akActor)` | - |  |
| `_RewriteExistingLock(Actor akActor, Form[] equippedItems, Int equippedCount)` | - |  |
| `MergeIntoLockedOutfit(Actor akActor, Form[] newItems, Int newCount)` | - |  |
| `Bool IsLockEntryDisplaced(Form akLocked, Form[] newItems, Int newCount)` | - |  |
| `_PoolAcquire()` | - |  |
| `_PoolLog(String msg)` | - |  |
| `_PoolLogFor(String asBefore, Actor akActor, String asAfter)` | - |  |
| `EnsureOutfitPool()` | - |  |
| `EnsureOutfitAliasOwnership(Bool abRebuild = false)` | - |  |
| `Bool IsOwnNativeOutfitAlias(Actor akActor, ReferenceAlias akAlias)` | - |  |
| `Bool IsBoundToOwnNativeOutfitAlias(Actor akActor)` | - |  |
| `Bool ActorNeedsOutfitSeat(Actor akActor)` | - |  |
| `AssignOutfitSlot(Actor akActor)` | - |  |
| `_AssignOutfitSlotLocked(Actor akActor)` | - |  |
| `ReapplyLockedOutfitIfLoaded(Actor akActor)` | - |  |
| `ClearOutfitSlot(Actor akActor)` | - |  |
| `_ClearOutfitSlotLocked(Actor akActor)` | - |  |
| `Int _SeatEach(Actor[] actors)` | - |  |
| `Int _SeatLockedByRoster(Actor[] actors, Bool abFollowers)` | - |  |
| `ReassignOutfitSlots(Actor[] followers)` | - |  |
| `Bool IsOutfitLockEligible(Actor akActor)` | - | ============================================================================= NON-FOLLOWER OUTFIT LOCK ======================================================... |
| `SetNonFollowerOutfitLock(Actor akActor, Bool enable)` | - |  |
| `Bool HasNonFollowerOutfitLock(Actor akActor)` | - |  |
| `TrackOutfitLockedActor(Actor akActor)` | - |  |
| `UntrackOutfitLockedActor(Actor akActor)` | - |  |
| `Actor[] GetOutfitLockedActors()` | - |  |
| `String[] GetPresetNames(Actor akActor)` | - | ============================================================================= OUTFIT PRESET UTILITIES =======================================================... |
| `Int GetPresetItemCount(Actor akActor, String presetName)` | - |  |
| `DeletePreset(Actor akActor, String presetName)` | - |  |
| `SavePresetToNativeStore(Actor akActor, String presetName, Form[] items, Int itemCount)` | - |  |
| `MigrateOutfitDataToNative()` | - | ============================================================================= MIGRATION: StorageUtil -> native OutfitDataStore ==============================... |
| `Actor[] GetPresetActors()` | - |  |
| `String GetSlotNameFromMask(int slotMask)` | - | ============================================================================= HELPER FUNCTIONS ==============================================================... |
| `String[] ParseCSVTrim(String csv)` | - |  |
| `String TrimString(String text)` | - |  |
| `String StringToLower(String text)` | - |  |
| `String NormalizePresetName(String name)` | - |  |
| `String NormalizeSituation(String situation)` | - | ============================================================================= SITUATION-BASED OUTFIT SYSTEM =================================================... |
| `SetSituationPreset_Execute(Actor akActor, String situation, String presetName)` | - |  |
| `_SetSituationPresetResolved(Actor akActor, String situation, String presetName)` | - |  |
| `Int ResolveSituationPresetIndex(SeverActions_OutfitSlot slotSys, Actor akActor, String presetName)` | - |  |
| `ClearSituationPreset_Execute(Actor akActor, String situation)` | - |  |
| `Maintenance()` | - | ============================================================================= MAINTENANCE - every load and new game (the provider's stage 2) ================... |
| `Actor ResolvePrismaActor(Form akSender, String asName)` | - | ============================================================================= MENU OUTFIT EVENT HANDLERS C++ has already written the native OutfitDataStore (... |
| `_ReleaseAllOutfitState(Actor akActor)` | - |  |
| `_ReleaseChildOutfitState()` | - |  |
| `SetActorAutoSwitch(Actor akActor, Bool abEnabled)` | - |  |

## SeverActions_OutfitAlias (5)

| Signature | Flags | Doc |
|---|---|---|
| `ReequipIfLocked()` | - | ---- Re-equip on load (immediate, no debounce) ---- |
| `SeverActions_OutfitSlot GetSlotScript()` | - |  |
| `SeverActions_Outfit GetOutfitScript()` | - | ---- Helpers ---- |
| `Bool IsSlotPresetActive(Actor follower)` | - |  |
| `Bool IsSlotPresetHeld(Actor follower)` | - |  |

## SeverActions_OutfitSlot (50)

| Signature | Flags | Doc |
|---|---|---|
| `Log(String msg)` | - | Logs to Papyrus.0.log AND SeverActionsNative.log (the latter works with Papyrus logging off). |
| `SeverActions_OutfitSlot GetInstance()` | global |  |
| `Int AssignSlotToActor(Actor akActor)` | - | === SLOT LIFECYCLE === |
| `BindSlotAlias(Actor akOwner, ReferenceAlias akAlias)` | - |  |
| `String PadSlotStr(Int n)` | - |  |
| `ObjectReference EnsureContainer(Actor akActor, Int slotIdx, Int presetIdx)` | - |  |
| `ObjectReference EnsureSatchel(Actor akActor, Int slotIdx)` | - |  |
| `ReleaseSlotFromActor(Actor akActor)` | - |  |
| `Int BuildPreset(Actor akActor, Int presetIdx, Form[] items, String presetName)` | - | === PRESET BUILD === |
| `MirrorPresetToLegacyStores(Actor akActor, String presetName, Form[] items, Int itemCount)` | - |  |
| `RemovePresetItemsFromActor(Actor akActor, Int slotIdx, Int presetIdx)` | - |  |
| `PopulateLvlItemFromContainer(Int slotIdx, Int presetIdx)` | - |  |
| `RepopulateAllLvlItemsForActor(Actor akActor)` | - |  |
| `ApplyPresetBySlot(Actor akActor, Int presetIdx)` | - | === PRESET APPLY === |
| `ClearPreset(Actor akActor)` | - |  |
| `_ClearPresetForIdx(Actor akActor, Int slotIdx, Int presetIdx)` | - |  |
| `_TeardownPresetForIdx(Actor akActor, Int slotIdx, Int presetIdx, Bool abGrantedOnly, Form[] akGranted, Int[] aiHeldBefore)` | - |  |
| `Int _TakeBackGrantedCopies(Actor akActor, Form[] akItems, Int[] aiHeldBefore)` | - |  |
| `Int _BeginOwnedOutfitOp(Actor akActor)` | - |  |
| `_EndOwnedOutfitOp(Actor akActor, Int aiToken, Int aiGraceMs)` | - |  |
| `RegisterGuardianContainer(Actor akActor, ObjectReference guardianContainer)` | - | === GUARDIAN CONTAINERS === For custom followers whose mod enforces an outfit via a container-backed guardian alias (e.g. Daegon's k101DaegonCustomOutfitCont... |
| `UnregisterGuardianContainer(Actor akActor, ObjectReference guardianContainer)` | - |  |
| `StowGuardianContainers(Actor akActor, Int slotIdx)` | - |  |
| `RestoreGuardianContainers(Actor akActor, Int slotIdx)` | - |  |
| `RestoreSatchelToActor(Actor akActor, Int slotIdx)` | - | === SATCHEL === |
| `Int FindPresetIndexByName(Actor akActor, String name)` | - | === NAME <-> INDEX (LLM-facing API) === |
| `Int FindPresetIndexExact(Actor akActor, String name)` | - |  |
| `String[] TokenizeAndFilter(String s)` | - |  |
| `Bool IsFillerToken(String tok)` | - |  |
| `Int CountNonEmptyTokens(String[] arr)` | - |  |
| `Bool AnyTokenOverlap(String[] a, String[] b)` | - |  |
| `Int FindFreeOrReusableIndex(Actor akActor, String name)` | - |  |
| `Bool DeletePresetFromSlot(Actor akActor, String presetName)` | - |  |
| `_ReequipHeldRuntimeOutfit(Actor akActor)` | - |  |
| `UnequipAllExceptBlacklisted(Actor akActor)` | - |  |
| `ClearSituationsPointingTo(Actor akActor, Int presetIdx)` | - |  |
| `Bool ClearActivePresetForAdHoc(Actor akActor)` | - |  |
| `Bool IsSlotEligible(Actor akActor)` | - |  |
| `OnSituationChangedForActor(Actor akActor, String situation)` | - | === SITUATION INTEGRATION === |
| `SeverActions_Outfit GetOutfitScript()` | - | === HELPERS === |
| `MigrateToOutfitSlotSystem()` | - | === MIGRATION FROM LEGACY STORAGE (every load, per-actor sentinel) === |
| `Int FindFirstEmptyPresetIdx(Actor akActor)` | - |  |
| `Maintenance()` | - | === MAINTENANCE === |
| `Int RepairGhostPresets(Actor akActor)` | - |  |
| `Int DrainStrandedSatchelItems(Actor akActor)` | - |  |
| `AutoRegisterKnownGuardians()` | - |  |
| `Actor[] GetAllAssignedActors()` | - |  |
| `Int FindFormInArray(Form[] arr, Form needle)` | - | === ARRAY HELPERS === |
| `Actor[] MergeActorArraysUnique(Actor[] a, Actor[] b)` | - |  |
| `String[] MergeStringArraysUnique(String[] a, String[] b)` | - |  |

## SeverActions_PrismaUI (1)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterForPrismaEvents()` | - |  |

## SeverActions_Property (1)

| Signature | Flags | Doc |
|---|---|---|
| `TransferOwnership(Actor akActor, String propertyName)` | - |  |

## SeverActions_SLOArousal (10)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterDecorators()` | - |  |
| `String GetSLOArousalState(Actor akActor)` | global | Decorators: Globals, called by SkyrimNet by script and function name. |
| `String GetSLOArousal(Actor akActor)` | global |  |
| `String GetSLOArousalDesc(Actor akActor)` | global |  |
| `String GetSLOIsNaked(Actor akActor)` | global |  |
| `ModifyArousal_Execute(Actor akActor, Float amount)` | - | Actions (member functions: SkyrimNet calls instance.Function()). |
| `SetArousal_Execute(Actor akActor, Float level)` | - |  |
| `Int GetActorArousal(Actor akActor)` | global |  |
| `Bool IsActorNaked(Actor akActor)` | global |  |
| `String ArousalToDescription(Int arousal)` | global |  |

## SeverActions_SkyMessageLib (5)

| Signature | Flags | Doc |
|---|---|---|
| `String Show(String bodyText, String button1, String button2 = "", String button3 = "", String button4 = "", Bool getIndex = false)` | global |  |
| `Int ShowNonBlocking(String bodyText, String button1, String button2 = "", String button3 = "")` | global |  |
| `Bool IsResultAvailable(Int messageBoxId)` | global |  |
| `Int GetResultIndex(Int messageBoxId, Bool deleteResultOnAccess = true)` | global |  |
| `Delete(Int messageBoxId)` | global |  |

## SeverActions_SpellCast (12)

| Signature | Flags | Doc |
|---|---|---|
| `SeverActions_SpellCast GetInstance()` | global | How far in front of the caster the aim marker is placed, in game units. |
| `CastSpell_Execute(Actor akCaster, String spellName, String targetName, Bool bDualCasting, Bool bHealToFull, Bool bUseMagicka)` | - | The CastSpell action's entry (castspell.yaml). |
| `Bool _RollMisfire(Actor akCaster, Spell akSpell)` | - |  |
| `_Misfire(Actor akCaster, Spell akSpell)` | - |  |
| `Bool _DispatchOneCast(Actor akCaster, Spell akSpell, ObjectReference akTarget, Bool bDualCasting, Bool bUseMagicka, Bool bHealToFull, Bool bMarkerIsTarget)` | - | === Slot dispatch === Starts one cast on a free slot: TRUE once the alias is armed, FALSE when all slots are busy or a precondition fails. ORDER MATTERS (bos... |
| `_AbortCastCleanup(Actor akCaster, ObjectReference akTarget, Bool bMarkerIsTarget, Spell akClone)` | - | Early-return cleanup for _DispatchOneCast: until StartCastTracking arms the alias nothing else owns what we created, so delete our aim marker (a persistent X... |
| `Package GetPackageForSlot(ReferenceAlias slot)` | - | The slot's cast package, read from the ESP by FormID on every cast: the alias's SlotPackage property is baked into the save and goes stale if the packages ar... |
| `RecastSameSlot(Actor akCaster, Spell akSpell, ObjectReference akTarget, Bool bDualCasting, Bool bUseMagicka, Bool bHealToFull)` | - | SpellCastAlias calls this for the next heal-to-full pass. Takes any free slot: the finishing alias has already cleared itself. |
| `Bool _CasterHasSlot(Actor akCaster)` | - |  |
| `ReferenceAlias FindFreeSlot()` | - |  |
| `ObjectReference ResolveTarget(Actor akCaster, Spell spellToCast, String targetName)` | - | === Target resolution === |
| `ObjectReference PlaceAimMarker(Actor akCaster)` | - |  |

## SeverActions_SpellCastAlias (3)

| Signature | Flags | Doc |
|---|---|---|
| `Bool StartCastTracking(Spell akSpell, ObjectReference akTarget, Bool bDualCasting, Bool bUseMagicka, Bool bHealToFull, Bool bMarkerIsTarget)` | - | Entry point: arms the polling watchdog for a cast SeverActions_SpellCast._DispatchOneCast has set up (package bound, spell injected, both aliases filled, Eva... |
| `OnCastComplete(Actor caster)` | - | Cast completion |
| `CleanupCast()` | - | Cleanup |

## SeverActions_SpellTeach (63)

| Signature | Flags | Doc |
|---|---|---|
| `String GetSpellSchool(Spell akSpell)` | - | Optional EffectShader played on the learner on success (any EFSH). ===== Spell school and difficulty ===== |
| `String GetActorValueForSchool(String school)` | - |  |
| `Int GetSpellDifficulty(Spell akSpell)` | - |  |
| `Int GetSkillRequirement(Int difficulty)` | - |  |
| `Int _RequiredSkill(Spell akSpell)` | - |  |
| `Float GetLearningDuration(Int difficulty)` | - |  |
| `Float _LessonFailChance(Actor learner, Actor teacher, Spell akSpell)` | - | ===== Failure chance and outcome roll ===== |
| `Float CalculateFailureChance(Actor learner, Spell akSpell)` | - |  |
| `Int RollOutcome(Float failChance)` | - |  |
| `Bool _CanLearn(Actor learner, Spell akSpell)` | - | ===== Internal helpers ===== |
| `Bool _MeetsSkillRequirement(Actor learner, Spell akSpell)` | - |  |
| `_ApplyExhaustion(Actor learner, Spell akSpell)` | - |  |
| `_GrantSkillExperience(Actor learner, Spell akSpell)` | - |  |
| `_GrantSkillExperienceScaled(Actor learner, Spell akSpell, Float afScale)` | - |  |
| `_ResetIdles(Actor actor1, Actor actor2)` | - |  |
| `_StartFadeToBlack()` | - |  |
| `_HoldFadeToBlack()` | - |  |
| `_EndFadeToBlack()` | - |  |
| `_ApplyFailureConsequence(Actor teacher, Actor learner, String school, Int difficulty, Int outcome)` | - | ===== Failure consequences, per school ===== |
| `_ApplyDestructionFailure(Actor teacher, Actor learner, Int difficulty, Int outcome)` | - |  |
| `_ApplyConjurationFailure(Actor learner, Int difficulty, Int outcome)` | - |  |
| `_ApplyRestorationFailure(Actor learner, Int difficulty, Int outcome)` | - |  |
| `_ApplyIllusionFailure(Actor learner, Int difficulty, Int outcome)` | - |  |
| `_ApplyAlterationFailure(Actor learner, Int difficulty, Int outcome)` | - |  |
| `String _GetFailureNarration(String teacherName, String learnerName, String spellName, String school, Int difficulty, Int outcome)` | - | ===== Failure narration (SkyrimNet event text) ===== |
| `_CleanupSpawnedCreature()` | - | ===== Creature cleanup and the chrono tick ===== |
| `ChronoArm(Float afSeconds)` | - |  |
| `StudySpellTome(Actor akActor, String tomeName)` | - | ===== Studying a spell tome (an NPC reads a tome they carry; SpellLearnStore's sessions) ===== StudySpellTome YAML: the speaker begins studying a tome they c... |
| `StudyTome(Actor akActor, Book akTome)` | - | Begin studying akTome (StudySpellTome, and the Inventory page's Study button). The reading takes game hours (SpellLearnCore::StudyHours) while they are not f... |
| `Bool _InMenu()` | - |  |
| `Bool _CanRead(Actor akActor, SeverActions_Loot loot)` | - |  |
| `Int _ReaderSlot(Actor akActor)` | - |  |
| `_StartRead(Actor akActor, SeverActions_Loot loot, Bool abSeated)` | - |  |
| `_ClearReader(Int slot)` | - |  |
| `_BeginStudyIdle(Actor akActor)` | - |  |
| `_TendReaders()` | - |  |
| `_ProcessStudies()` | - |  |
| `_FinishStudy(Actor learner)` | - |  |
| `Maintenance()` | - | ===== Paralysis reset (see _ApplyAlterationFailure) ===== |
| `_SweepPendingParalysis(Bool abForce)` | - |  |
| `_ClearPendingParalysis(Actor akActor)` | - |  |
| `_WaitForNarrationComplete()` | - | ===== Narration sync ===== |
| `Bool TransferSpell_IsEligible(Actor teacher, Actor learner, Spell akSpell)` | - | ===== Spell transfer (shared by TeachSpell and LearnSpell) ===== |
| `TransferSpell_Execute(Actor teacher, Actor learner, Spell akSpell)` | - |  |
| `String _LessonLane(Actor akActor)` | - | ===== One lesson at a time ===== A lesson outlasts the action's cooldown (SkyrimNet times it from the dispatch; the narration waits and the practice run far ... |
| `String _LessonDoneLane(Actor learner, Spell akSpell)` | - |  |
| `Bool _InLesson(Actor teacher, Actor learner)` | - |  |
| `Bool _ClaimLesson(Actor teacher, Actor learner)` | - |  |
| `_EndLesson(Actor teacher, Actor learner, Spell akSpell)` | - |  |
| `_RefuseInLesson(Actor npc)` | - |  |
| `_RunLesson(Actor teacher, Actor learner, Spell akSpell)` | - |  |
| `Bool TeachSpell_IsEligible(Actor akActor, Actor student, Spell akSpell)` | - | ===== Older public entry points (no caller in this tree); they forward to TransferSpell_* ===== akActor = the teacher |
| `TeachSpell_Execute(Actor akActor, Actor student, Spell akSpell)` | - |  |
| `Bool LearnSpell_IsEligible(Actor akActor, Actor teacher, Spell akSpell)` | - | akActor = the learner |
| `LearnSpell_Execute(Actor akActor, Actor teacher, Spell akSpell)` | - |  |
| `TeachSpell(Actor akActor, String spellName)` | - | ===== SkyrimNet actions (teachspell/learnspell YAMLs; also the Actions-page verbs via Loot) ===== Each resolves the spell by name (native SpellDB) and runs t... |
| `TeachSpellTo(Actor akActor, Actor akStudent, String spellName)` | - | The NPC akActor teaches akStudent (the TeachSpellTo action; the player as the student = TeachSpell). |
| `Actor _BusyOne(Actor teacher, Actor learner)` | - | Which of a lesson's two actors to name as already in one: the student when their lane is held and they are not the player, else the teacher. |
| `_TeachSpellTo(Actor akActor, Actor learner, String spellName)` | - |  |
| `LearnSpell(Actor akActor, String spellName)` | - | The NPC akActor learns a spell from the player. |
| `String _BeyondWarning(Actor learner, Spell akSpell)` | - |  |
| `String _DifficultyName(Int difficulty)` | - |  |
| `TeachShout(Actor akActor, String shoutName)` | - | ===== Shout teaching ===== An NPC whose effective record carries Shouts (SpellDB::EffectiveShoutSource; the can_teach_shouts decorator gates the action) teac... |

## SeverActions_Survival (68)

| Signature | Flags | Doc |
|---|---|---|
| `Maintenance()` | - |  |
| `Bool CheckNativeAvailable()` | - |  |
| `Float GetGameTimeInSeconds()` | - |  |
| `ChronoArm(Float afSeconds)` | - | ---- Update loop ---- |
| `UpdateAllFollowers(Float hoursPassed)` | - |  |
| `UpdateFollowerSurvival(Actor akFollower, Float hoursPassed)` | - |  |
| `Float SleptHoursBetween(Float afFrom, Float afTo)` | - |  |
| `Bool TryAutoEat(Actor akFollower)` | - | ---- Hunger and auto-eat ---- |
| `Form FindFoodInInventory(Actor akActor, Bool cookedOnly)` | - |  |
| `EatFood(Actor akFollower, Form akFood, Int hungerRestore)` | - |  |
| `Float CalculateColdChange(Actor akFollower, Float hoursPassed)` | - | ---- Cold ---- |
| `Float CalculateColdChangeNative(Actor akFollower, Float hoursPassed)` | - |  |
| `Float CalculateColdChangePapyrus(Actor akFollower, Float hoursPassed)` | - |  |
| `Bool IsInWarmLocation(Actor akFollower)` | - |  |
| `Bool IsNearCampfire(Actor akFollower)` | - |  |
| `Bool IsNearCampfirePapyrus(Actor akFollower)` | - |  |
| `ApplyStatPenalties(Actor akFollower, Int hunger, Int fatigue, Int cold)` | - |  |
| `ClearAllPenalties(Actor akFollower)` | - |  |
| `MigrateRegenPenalty(Actor akFollower)` | - |  |
| `_EnsurePenaltyLedger(Actor akFollower)` | - |  |
| `ApplyColdSpeedPenalty(Actor akFollower, Int cold)` | - |  |
| `ApplyHungerDrain(Actor akFollower, Int hunger, Float hoursPassed)` | - |  |
| `ApplyFatigueDrain(Actor akFollower, Int fatigue, Float hoursPassed)` | - |  |
| `ApplyColdDamage(Actor akFollower, Int cold, Float hoursPassed)` | - |  |
| `ClearSpeedPenalty(Actor akFollower)` | - |  |
| `ApplyStaminaRegenPenalty(Actor akFollower, Int hunger)` | - | ---- Regen penalties ---- |
| `ClearStaminaRegenPenalty(Actor akFollower)` | - |  |
| `ApplyMagickaRegenPenalty(Actor akFollower, Int fatigue)` | - |  |
| `ClearMagickaRegenPenalty(Actor akFollower)` | - |  |
| `ApplyHealthRegenPenalty(Actor akFollower, Int cold)` | - |  |
| `ClearHealthRegenPenalty(Actor akFollower)` | - |  |
| `Int GetRegenPenaltyForLevel(Int survivalValue)` | - |  |
| `NotifyHungerChange(Actor akFollower, Int hunger)` | - | ---- Notifications ---- |
| `NotifyFatigueChange(Actor akFollower, Int fatigue)` | - |  |
| `NotifyColdChange(Actor akFollower, Int cold)` | - |  |
| `SyncFollowerSurvivalToNative()` | - | ---- Follower detection ---- |
| `Actor[] GetCurrentFollowers()` | - |  |
| `Actor[] GetCurrentFollowersPapyrus()` | - |  |
| `Int GetFollowerHunger(Actor akFollower)` | - | ---- Needs accessors (native SurvivalDataStore; no StorageUtil copy) ---- |
| `SetFollowerHunger(Actor akFollower, Int value)` | - | Each setter keeps the other two needs as their stored floats: bed rest leaves fatigue with a fraction, which the Int getters would cut off. |
| `Int GetFollowerFatigue(Actor akFollower)` | - |  |
| `SetFollowerFatigue(Actor akFollower, Int value)` | - |  |
| `Int GetFollowerCold(Actor akFollower)` | - |  |
| `SetFollowerCold(Actor akFollower, Int value)` | - |  |
| `Int GetSeverityLevel(Int value)` | - | ---- Utilities ---- |
| `Int ClampInt(Int value, Int minVal, Int maxVal)` | - |  |
| `String GetHungerLevelName(Int hunger)` | - |  |
| `String GetFatigueLevelName(Int fatigue)` | - |  |
| `String GetColdLevelName(Int cold)` | - |  |
| `String GetFollowerSurvivalStatus(Actor akFollower)` | - | ---- Public API ---- |
| `Bool IsFollowerSurvivalEnabled()` | - |  |
| `Bool IsFollowerExcluded(Actor akFollower)` | - | ---- Per-follower exclusion ---- |
| `SetFollowerExcluded(Actor akFollower, Bool excluded)` | - |  |
| `ToggleFollowerExcluded(Actor akFollower)` | - |  |
| `ExcludeFollower(Actor akFollower)` | - |  |
| `IncludeFollower(Actor akFollower)` | - |  |
| `_LowerAutoEatDefault()` | - |  |
| `_ClearHomedStrangerPenalties()` | - |  |
| `Int HungerRestoreFor(Form akFood)` | - |  |
| `Bool MealCounts(Actor akActor)` | - |  |
| `OnFollowerAteFood(Actor akFollower, Form akFood = None)` | - |  |
| `OnFollowerDrank(Actor akFollower, Form akPotion = None)` | - |  |
| `Bool IsBeverage(Form akItem)` | - |  |
| `Int GetTrackedFollowerCount()` | - |  |
| `StartTracking()` | - |  |
| `StopTracking()` | - |  |
| `ClearPenaltiesForEveryFollower()` | - |  |
| `DebugMsg(String msg)` | - |  |

## SeverActions_Travel (102)

| Signature | Flags | Doc |
|---|---|---|
| `OnGameLoaded()` | - |  |
| `RegisterEvents()` | - |  |
| `DisengageOverridesForTravel(Actor akNPC, String asTag)` | - | ============================================================================= TRAVELER POOL (Traveler_NN) — pre-flight teardown, map markers, seat sweep ====... |
| `Quest GetTravelPoolQuest()` | - |  |
| `SweepStalePoolSeats()` | - |  |
| `EnsureCourierEvents()` | - |  |
| `Actor GetNearestThug(Actor player)` | - |  |
| `CheckAmbushApproach()` | - |  |
| `BeginAmbushStandoff()` | - |  |
| `Faction GetBanditFaction()` | - |  |
| `Faction GetHiredBladeFaction()` | - |  |
| `StripThugPackages(Actor t)` | - |  |
| `ThugStandDown_Execute(Actor akActor)` | - |  |
| `ProcessDepartingThugs()` | - |  |
| `ThugAttack_Execute(Actor akActor)` | - |  |
| `ResolveAmbushCombat()` | - |  |
| `MarkKidnapSteelSpent()` | - |  |
| `ResetAmbushBookkeeping()` | - |  |
| `ClearAmbushState()` | - |  |
| `AbandonAmbushOnLoad()` | - |  |
| `RegisterSpeedPackages()` | - |  |
| `EnsureReady()` | - |  |
| `Int DispatchCourier(Actor akSender, String asSubject, String asBody, String asReason)` | - | ============================================================================= COURIER — SeverActions_Courier's; safe-exit stubs =============================... |
| `Bool ActiveCourierLive()` | - |  |
| `Bool QueueHasUrgent()` | - |  |
| `Bool TryDispatchQueuedCourier()` | - |  |
| `PostStewardVisit(Actor akSteward, Actor akTarget)` | - | ============================================================================= STEWARD VISITS / FINAL AUDIT WALK — SeverActions_Enterprises'; safe-exit stubs ... |
| `ClearTravelPackagesQuietly(Actor akNPC)` | - |  |
| `EndStewardVisit(Actor akSteward)` | - |  |
| `Bool CourierBlockedWorldspace(Actor akPlayer)` | - |  |
| `QueueCourierLetter(Actor akSender, String asSubject, String asBody, String asReason)` | - |  |
| `Bool ProcessCourierQueue()` | - |  |
| `DeliverCourierLetter(Actor akCourier)` | - |  |
| `ObjectReference ResolvePlace(Actor akNPC, String placeName)` | - | ============================================================================= PLACE RESOLUTION ==============================================================... |
| `Bool TravelToPlace(Actor akNPC, String placeName, Float waitHours = 0.0, Bool stopFollowing = true, Int speed = 0, Bool waitForPlayer = true)` | - | ============================================================================= MAIN API ======================================================================... |
| `Bool TravelToPlaceWith(Actor akNPC, String placeName, Float waitHours = 0.0, Bool stopFollowing = true, Int speed = 0, Bool waitForPlayer = true, String alsoSending = "")` | - |  |
| `Bool IsPopupWorthyTraveler(Actor akNPC)` | - |  |
| `ClearPendingTravel(Actor akNPC)` | - |  |
| `Bool TravelGroupToPlace(Actor akLead, Actor[] akOthers, String placeName, Float waitHours, Bool stopFollowing, Int speed, Bool waitForPlayer)` | - |  |
| `Bool DoTravelToPlace(Actor akNPC, String placeName, Float waitHours = 0.0, Bool stopFollowing = true, Int speed = 0, Bool waitForPlayer = true)` | - |  |
| `Int _StartTrip(Actor akNPC, String placeName, Float waitHours, Bool stopFollowing, Int speed, Bool waitForPlayer)` | - |  |
| `Bool TravelNPCToReference(Actor akNPC, ObjectReference akDestination, Float waitHours = 0.0, Bool stopFollowing = false, Int speed = 1, Package akSandboxOverride = None)` | - |  |
| `ChronoArm(Float afSeconds)` | - | ============================================================================= THE TICK — nothing arms it any more; kept for old frames ======================... |
| `ReassertThugStance()` | - |  |
| `CancelTravel(Actor akNPC, Bool restoreFollower = true)` | - | ============================================================================= JOURNEYS — forwarders to SeverActions_TravelCore (in this module's closure, DR2... |
| `CancelAllTravel(Bool restoreFollowers = true)` | - |  |
| `ForceResetAllSlots(Bool restoreFollowers = true)` | - |  |
| `Int GetActiveTravelCount()` | - |  |
| `String GetJourneyLine(Int aiIndex)` | - |  |
| `Actor GetJourneyActor(Int aiIndex)` | - |  |
| `CancelJourneyAt(Int aiIndex, Bool restoreFollower = true)` | - |  |
| `Bool SetTravelSpeed(Actor akNPC, Int speed)` | - |  |
| `Int GetTravelSpeed(Actor akNPC)` | - |  |
| `ShowStatus()` | - |  |
| `Bool IsNPCTraveling(Actor akNPC)` | - |  |
| `String GetNPCTravelState(Actor akNPC)` | - |  |
| `NotifyTravelSpokenTo(Actor akNPC)` | - |  |
| `Bool SetTravelSpeedNatural(Actor akNPC, String speedText)` | - | ============================================================================= SPEED CONTROL =================================================================... |
| `Package GetTravelPackageForSpeed(Int speed)` | - |  |
| `RemoveAllTravelPackages(Actor akNPC)` | - |  |
| `String GetSpeedName(Int speed)` | - |  |
| `DebugMsg(String msg)` | - | ============================================================================= UTILITIES =====================================================================... |
| `NotifyPlayer(String msg)` | - |  |
| `Float ClampFloat(Float value, Float minVal, Float maxVal)` | - |  |
| `StripStrayTravelPackages(Actor akNPC)` | - | ----------------------------------------------------------------------------- Safe-exit stubs (M-I, check 20): removed functions a saved frame may still call... |
| `SetSlotState(Int s, Int v)` | - | The five travel slots, replaced by the orchestrator's wait phase and SeverActions_TravelCore (P8-01). |
| `String GetSlotPlaceName(Int s)` | - |  |
| `SetSlotPlaceName(Int s, String v)` | - |  |
| `ObjectReference GetSlotDest(Int s)` | - |  |
| `SetSlotDest(Int s, ObjectReference v)` | - |  |
| `Float GetSlotWaitDeadline(Int s)` | - |  |
| `SetSlotWaitDeadline(Int s, Float v)` | - |  |
| `Int GetSlotSpeed(Int s)` | - |  |
| `SetSlotSpeed(Int s, Int v)` | - |  |
| `Int GetSlotHandle(Int s)` | - |  |
| `SetSlotHandle(Int s, Int v)` | - |  |
| `Package GetSlotSandbox(Int s)` | - |  |
| `SetSlotSandbox(Int s, Package v)` | - |  |
| `Int GetSlotSandboxOwned(Int s)` | - |  |
| `SetSlotSandboxOwned(Int s, Bool v)` | - |  |
| `ClearSlotData(Int s)` | - |  |
| `NoteCallerCancelledHandle(Int aiHandle)` | - |  |
| `Bool ConsumeCallerCancelledHandle(Int aiHandle)` | - |  |
| `InitializeSlotArrays()` | - |  |
| `RecoverExistingTravelers()` | - |  |
| `OnArrived(Int slot, Actor akNPC, String placeName)` | - |  |
| `CheckWaitingSlot(Int slot)` | - |  |
| `OnPlayerArrived(Int slot, Actor akNPC)` | - |  |
| `OnStayComplete(Int slot, Actor akNPC)` | - |  |
| `OnWaitTimeout(Int slot, Actor akNPC)` | - |  |
| `ReferenceAlias GetAliasForSlot(Int slot)` | - |  |
| `Int FindFreeSlot()` | - |  |
| `Int FindSlotByActor(Actor akNPC)` | - |  |
| `ClearSlot(Int slot, Bool restoreFollower = false)` | - |  |
| `ClearTravelStorage(Actor akNPC)` | - |  |
| `Int GetSlotState(Int slot)` | - |  |
| `ClearSlotFromMCM(Int slot, Bool restoreFollower = true)` | - |  |
| `String GetSlotDestination(Int slot)` | - |  |
| `String GetSlotStatusText(Int slot)` | - |  |
| `DismissFollower(Actor akNPC)` | - |  |
| `ReinstateFollower(Actor akNPC)` | - |  |
| `Keyword GetFollowerFollowKW()` | - |  |

## SeverActions_TravelCore (39)

| Signature | Flags | Doc |
|---|---|---|
| `SeverActions_TravelCore Instance()` | global | ── The static API (N2): Globals that forward to the instance's Do* members ──── |
| `Bool BeginJourney(Actor akNPC, ObjectReference akDest, String asPlaceLabel, Float afWaitHours, Bool abStopFollowing, Int aiSpeed, Bool abWaitForPlayer, Package akSandboxOverride)` | global |  |
| `CancelJourney(Actor akNPC, Bool abRestoreFollower = true)` | global |  |
| `CancelAllJourneys(Bool abRestoreFollowers = true)` | global |  |
| `Bool SetSpeed(Actor akNPC, Int aiSpeed)` | global |  |
| `Int GetSpeed(Actor akNPC)` | global |  |
| `NotifySpokenTo(Actor akNPC)` | global |  |
| `Int JourneyCount()` | global |  |
| `Actor JourneyActor(Int aiIndex)` | global |  |
| `String JourneyLine(Int aiIndex)` | global |  |
| `StripTravelOverrides(Actor akNPC)` | global |  |
| `Maintenance()` | - | ── Load recovery (the travelcore provider's stage 1) ───────────────────────── |
| `SweepWaitPins()` | - |  |
| `MigrateLegacySlots()` | - |  |
| `CopyJourneyKeysToNative()` | - |  |
| `Bool DoBeginJourney(Actor akNPC, ObjectReference akDest, String asPlaceLabel, Float afWaitHours, Bool abStopFollowing, Int aiSpeed, Bool abWaitForPlayer, Package akSandboxOverride)` | - | ── The journey primitive ───────────────────────────────────────────────────── |
| `DoCancelJourney(Actor akNPC, Bool abRestoreFollower = true)` | - |  |
| `DoCancelAllJourneys(Bool abRestoreFollowers = true)` | - |  |
| `Bool DoSetSpeed(Actor akNPC, Int aiSpeed)` | - |  |
| `_SwapWalkOverride(Actor akNPC, Int aiSpeed)` | - |  |
| `Int DoGetSpeed(Actor akNPC)` | - |  |
| `DoNotifySpokenTo(Actor akNPC)` | - |  |
| `Int DoJourneyCount()` | - | ── The journey list (the MCM's Travel page) ── |
| `Actor DoJourneyActor(Int aiIndex)` | - |  |
| `String DoJourneyLine(Int aiIndex)` | - |  |
| `_OnArrivedWaiting(Actor akNPC, String asPlace)` | - |  |
| `_ApplyArrivalSandbox(Actor akNPC)` | - |  |
| `_Teardown(Actor akNPC, Bool abRestoreFollower)` | - |  |
| `_ClearJourneyKeys(Actor akNPC)` | - |  |
| `_RemoveTravelOverrides(Actor akNPC)` | - |  |
| `Int _GetJourneyInt(Actor akNPC, String asField, String asLegacyKey)` | - | ── The journey record: the DLL's (cosaved in TRVL) first, then the StorageUtil key ── Both are written: an older pex frame resumed after a load, and outside ... |
| `_SetJourneyInt(Actor akNPC, String asField, String asLegacyKey, Int aiValue)` | - |  |
| `Int _JourneyHandle(Actor akNPC)` | - |  |
| `Bool _HasJourneyKeys(Actor akNPC)` | - |  |
| `Package _GetJourneySandbox(Actor akNPC)` | - |  |
| `_SetJourneySandbox(Actor akNPC, Package akSandbox)` | - |  |
| `_DismissForTrip(Actor akNPC)` | - | ── The follower for the trip ──────────────────────────────────────────────── |
| `_ReinstateAfterTrip(Actor akNPC)` | - |  |
| `ChronoArm(Float afSeconds)` | - |  |

## SeverActions_WalkLib (3)

| Signature | Flags | Doc |
|---|---|---|
| `Bool WalkToReference(Actor akActor, ObjectReference akTarget, float maxWaitTime = 15.0)` | global |  |
| `Bool WalkToReferenceAt(Actor akActor, ObjectReference akTarget, float maxWaitTime, int aiPriority)` | global |  |
| `Float _FlatDistance(ObjectReference a, ObjectReference b)` | global |  |

## SeverActions_WheelMenu (4)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterWheelKey()` | - | No load handler: the DLL syncs the wheel key at session start (KernelSession). |
| `bool IsUIExtensionsInstalled()` | - |  |
| `OpenWheelMenu()` | - |  |
| `SeverActions_WheelMenu GetInstance()` | global |  |

## SeverActions_YieldAlias (0)

_No Function declarations found._

## SeversHearth_Camp (hearth) (149)

| Signature | Flags | Doc |
|---|---|---|
| `RegisterCampEvents()` | - | Load recovery: a Quest script gets no OnPlayerLoadGame, so the DLL fires SeversHearth_CampTick with strArg "postload" ~3 s after kPostLoadGame and re-fires i... |
| `MarkCampOnMap()` | - |  |
| `UnmarkCampOnMap()` | - |  |
| `_PushCampMarkedToPrisma(Bool marked)` | - |  |
| `_ParkAfterJourney(Actor a)` | - |  |
| `EstablishCamp(Actor akActor)` | - | SkyrimNet action entry points. They must stay MEMBER functions: SkyrimNet calls instance.Function(args) and never reaches a Global. |
| `_DisengageForTravel(Actor akNPC, String asTag)` | - | GoToCamp / GoToBase travel through a STATIC call to SeverActions_TravelCore.BeginJourney (D7): the travel core is in hearth's install closure and the travel ... |
| `GoToCamp(Actor akNPC, Int speed = 1)` | - |  |
| `BreakCamp(Actor akActor)` | - |  |
| `EnterPlacementMode(Bool reposition, Bool smallCamp = False)` | - |  |
| `_RotatePlacement(Float degrees)` | - |  |
| `ConfirmPlacement()` | - |  |
| `CancelPlacement()` | - |  |
| `_FinishCommit(Actor PlayerRef)` | - | The tail of _EstablishCampFlow, without the fade and the speaker's sandbox. |
| `_QuietBreakForReposition()` | - | Reposition's silent teardown (no fade or sound) so the ghost replaces the camp at once. The native Break keeps the stash chest. |
| `_BeginPlacementInput()` | - |  |
| `_EndPlacementInput()` | - |  |
| `_EndPlacementMode()` | - |  |
| `_ShowPlacementBanner()` | - |  |
| `_EstablishCampFlow(Actor follower, Actor PlayerRef)` | - | Establish / break flows. A follower-initiated ("cinematic") flow runs behind a fade with narration; a player-initiated one does not. Phases: Idle -> Building... |
| `_BreakCampFlow(Actor follower, Actor PlayerRef)` | - | Breaking always fades: without it the structures vanish all at once, which reads as a script crash. The follower path adds narration so the LLM can refer to ... |
| `EstablishBase(Actor akActor)` | - | The BASE, the company's persistent command camp (ai_docs/DESIGN_HearthCommandCamp.md). The field camp above is tonight's bivouac; the base is a second, persi... |
| `BreakBase(Actor akActor)` | - |  |
| `PromoteCampToBase(Actor akActor)` | - |  |
| `GoToBase(Actor akNPC, Int speed = 1)` | - |  |
| `Int _UpgradeCostWood(Int newTier)` | - | ── Upgrading the base ─────────────────────────────────────────────────── Tier 1 bivouac -> 2 encampment -> 3 command camp (DESIGN §9). Paid in materials, st... |
| `Int _UpgradeCostLeather(Int newTier)` | - |  |
| `Int _UpgradeCostIron(Int newTier)` | - |  |
| `String _TierName(Int tier)` | - |  |
| `Int _CountMaterial(ObjectReference chest, Actor PlayerRef, Form item)` | - |  |
| `_RefundMaterial(ObjectReference chest, Actor PlayerRef, Form item, Int count)` | - |  |
| `_TakeMaterial(ObjectReference chest, Actor PlayerRef, Form item, Int count)` | - |  |
| `UpgradeBase(Actor akActor)` | - |  |
| `_UpgradeBaseImpl(Actor akActor)` | - |  |
| `EnterBasePlacementMode(Bool reposition)` | - | ── Placement (the same ghost, committed to the base slot) ─────────────── |
| `_FinishBaseCommit(Actor PlayerRef)` | - |  |
| `_QuietBreakBaseForReposition()` | - |  |
| `_PinBaseAsCamp()` | - | ── The base as THE camp ───────────────────────────────────────────────── While no field camp stands the base carries the camp surfaces: the dashboard rest-s... |
| `_ReleaseBaseAsCamp()` | - |  |
| `_PinBaseRestStop()` | - |  |
| `_MarkBaseOnMap()` | - |  |
| `_BindBaseLocationToMarker()` | - |  |
| `_EstablishBaseFlow(Actor follower, Actor PlayerRef)` | - | ── Flows (mirror the field camp's, against the base slot) ─────────────── |
| `_BreakBaseFlow(Actor follower, Actor PlayerRef)` | - |  |
| `_ApplyBaseSandbox(Actor occupant)` | - | ── Base sandbox tracking (separate list; same package) ────────────────── |
| `_ReleaseFromBaseSandbox(Actor a)` | - |  |
| `Int _TravelCoreHandle(Actor a)` | - |  |
| `_SetJourneyTracked(Actor a, Bool tracked)` | - |  |
| `Bool _IsParkedAtCamp(Actor a)` | - |  |
| `Bool _IsParkedAtBase(Actor a)` | - |  |
| `_TrackForBaseCleanup(Actor a)` | - |  |
| `Bool _BaseHasRoom()` | - |  |
| `Int _RemoveFromList(Actor[] list, Int count, Actor a)` | - |  |
| `_PruneBaseList()` | - |  |
| `_ForgetTracked(Actor a)` | - |  |
| `Bool _IsBaseSandboxed(Actor a)` | - |  |
| `_FanOutBaseSandboxToTeammates(Actor playerRef, Float maxDistance)` | - |  |
| `_ClearBaseSandbox()` | - |  |
| `_MoveFieldSandboxToBase()` | - |  |
| `_PinBaseStatus(Bool pushMeta = true)` | - | ── Base status on SA's Survival page ──────────────────────────────────── |
| `_ClearBaseStatus()` | - |  |
| `_PushBaseMetaToPrisma()` | - |  |
| `_PlayConstructionSound()` | - | Vanilla NPCHumanWoodChop (Skyrim.esm 0x0006D1CA) at the player, one-shot; the flows layer three of them behind the fade. |
| `_StartFadeToBlack()` | - | Animate to black over FadeOutSeconds; _EndFadeToBlack interrupts it. |
| `_EndFadeToBlack()` | - | Fade back in over FadeInSeconds from wherever the fade-out has reached. |
| `_ApplyCampSandbox(Actor occupant)` | - | Sandbox helpers. The package goes on through PapyrusUtil's ActorUtil override; EvaluatePackage makes the switch happen during the fade rather than on the nex... |
| `_ReleaseFromCampSandbox(Actor a)` | - |  |
| `_TrackForCleanup(Actor a)` | - |  |
| `Bool _IsAlreadySandboxed(Actor a)` | - |  |
| `_FanOutSandboxToTeammates(Actor playerRef, Float maxDistance)` | - | Sandbox every player teammate near the player. The native scan keys on IsPlayerTeammate, which every follower framework sets; PO3's GetCommandedActors would ... |
| `_ClearCampSandbox()` | - |  |
| `Bool _SeverActionsInstalled()` | - | SeverActions integration: the survival tick and the rest-stop pin. CampSurvivalTick.h's worker thread fires SeversHearth_CampTick every interval (default 60 ... |
| `_AddCampSandbox(Actor akActor, Package akPackage, Int aiPriority, Int aiFlags)` | - |  |
| `Bool _RemoveCampSandbox(Actor akActor, Package akPackage)` | - |  |
| `Bool _IntelEngineInstalled()` | - |  |
| `_BindCampLocationToMarker()` | - | Bind / unbind CampLocation to the camp marker so IntelEngine resolves "go to the camp". The worldLocMarker write is harmless without IntelEngine; only the in... |
| `_UnbindCampLocation()` | - |  |
| `_TickBase()` | - |  |
| `_PushCampMetaToPrisma()` | - |  |
| `Bool _IsActorAtCamp(Actor a, Float cx, Float cy, Float cz, Float maxDist, Bool abBase = False)` | - |  |
| `_PinCampRestStop(Bool kickThreatScan = true)` | - |  |
| `_ClearCampRestStop()` | - |  |
| `String PluralS(Int n)` | - |  |
| `Bool Native_Camp_EstablishAtPlayer(Float angleZ)` | native/global | Native bindings (SeversHearthNative.dll). |
| `Native_Camp_Break()` | native/global |  |
| `Bool Native_Camp_IsActive()` | native/global |  |
| `Int Native_Camp_GetPhase()` | native/global | Phase: 0 Idle, 1 Building (set by Establish), 2 Active, 3 Breaking; this script sets Active after the spawn and Breaking at the start of a teardown. |
| `Native_Camp_SetPhase(Int phase)` | native/global |  |
| `Float Native_Camp_GetPosX()` | native/global |  |
| `Float Native_Camp_GetPosY()` | native/global |  |
| `Float Native_Camp_GetPosZ()` | native/global |  |
| `Float Native_Camp_GetAngleZ()` | native/global |  |
| `Float Native_Camp_HoursSinceEstablished()` | native/global |  |
| `Float Native_Camp_DistanceFromPlayer()` | native/global |  |
| `String Native_Camp_GetLocationName()` | native/global |  |
| `Native_Camp_RegisterPlacedRef(ObjectReference akRef)` | native/global |  |
| `Native_Camp_DespawnPlacedRefs()` | native/global |  |
| `Int Native_Camp_GetPlacedRefCount()` | native/global |  |
| `Float Native_Camp_GetTerrainZ(Float x, Float y, Float fallbackZ)` | native/global |  |
| `String Native_Camp_GetThreatsText()` | native/global | The camp_threats_nearby decorator's text; empty with no camp or hostiles. A query only: the Survival page gets threats from CampThreatWatch. |
| `Native_Camp_KickThreatScan()` | native/global | Re-run the threat scan now and push the result to SA. |
| `ObjectReference Native_Camp_GetCenterMarker()` | native/global | The camp's XMarkerHeading at the fire, a travel target; None with no camp. The native also fires SeversHearth_CampEstablished / _CampBroken with this marker ... |
| `Bool Native_Camp_BindLocationToMarker(Form locForm, ObjectReference markerRef)` | native/global | Point a Location's worldLocMarker at the marker ("the camp" for IntelEngine and other location-aware mods). False on a failed cast or a None argument. |
| `Native_Camp_UnbindLocation(Form locForm)` | native/global | Clear worldLocMarker so nothing resolves a deleted marker between camps. |
| `Native_Camp_ForceTick()` | native/global | The survival tick (CampSurvivalTick.h worker thread). |
| `Native_Camp_AckPostLoad()` | native/global |  |
| `Bool Native_Camp_ArmControllerInput()` | native/global |  |
| `Native_Camp_SetTickIntervalSeconds(Int seconds)` | native/global |  |
| `Native_Camp_SetTickEnabled(Bool enabled)` | native/global |  |
| `Int Native_Camp_SpawnStructures(Float angleZ, Float fireBlockRadius, Float treeBlockRadius, Float tentSideOffset)` | native/global | Spawn the field camp (call Native_Camp_EstablishAtPlayer first). Returns the structure count, -1 with no player. The two block radii are unused, kept for the... |
| `Bool Native_Camp_IsClearForCamp(Float angleZ, Float fireBlockRadius, Float treeBlockRadius, Float tentSideOffset)` | native/global | No side effects: false when a tree blocks the tier-1 footprint here. |
| `Actor[] Native_Camp_FindNearbyTeammates(Float radius)` | native/global | Every living, enabled IsPlayerTeammate() actor within `radius` of the player, the player excluded; covers every follower framework. Searches the loaded area,... |
| `Bool Native_Camp_StartPreview(Float tentSideOffset)` | native/global | ── Placement preview (CampPlacement.h) ──────────────────────────────── StartPreview spawns the ghost ahead of the player; UpdatePreview re-projects and grou... |
| `Native_Camp_UpdatePreview(Float rotateOffsetDeg)` | native/global |  |
| `Int Native_Camp_CommitPreview()` | native/global |  |
| `Native_Camp_CancelPreview()` | native/global |  |
| `Bool Native_Camp_IsPreviewing()` | native/global |  |
| `Bool Native_Camp_StartSmallPreview()` | native/global | The small field camp's ghost (indoors without its tent); the commit records the kit. |
| `Bool Native_Camp_IsSmall()` | native/global | The field camp is a small one / stands in an interior cell (False with no camp). |
| `Bool Native_Camp_IsInterior()` | native/global |  |
| `Bool Native_Camp_IsActorInCampSpace(Actor akActor, Bool abBase)` | native/global | The actor stands where the field camp's (abBase: the base's) coordinates apply. |
| `Bool Native_Base_EstablishAtPlayer(Float angleZ)` | native/global | ── The base slot (CampStore.h / CampPlacement.h) ──────────────────────── Same shapes as their Native_Camp_* twins, pointed at the persistent base. |
| `Native_Base_Break()` | native/global |  |
| `Bool Native_Base_IsActive()` | native/global |  |
| `Int Native_Base_GetPhase()` | native/global |  |
| `Native_Base_SetPhase(Int phase)` | native/global |  |
| `ObjectReference Native_Base_GetCenterMarker()` | native/global |  |
| `Float Native_Base_GetPosX()` | native/global |  |
| `Float Native_Base_GetPosY()` | native/global |  |
| `Float Native_Base_GetPosZ()` | native/global |  |
| `Float Native_Base_HoursSinceEstablished()` | native/global |  |
| `Float Native_Base_DistanceFromPlayer()` | native/global |  |
| `String Native_Base_GetLocationName()` | native/global |  |
| `Native_Base_DespawnPlacedRefs()` | native/global |  |
| `Int Native_Base_GetPlacedRefCount()` | native/global |  |
| `Int Native_Base_GetTier()` | native/global | 0 none, 1 bivouac, 2 encampment, 3 command camp. |
| `Int Native_Base_GetEarnedTier()` | native/global | The highest tier ever built; it survives a break, so a new base goes up at it (or the largest tier that fits) and upgrading back to it is free. |
| `Int Native_Base_SpawnStructures(Float angleZ, Float fireBlockRadius, Float treeBlockRadius, Float tentSideOffset)` | native/global | Unlike the field spawn, uses the block radii: steps down from the earned tier to the largest one whose footprint is clear. |
| `Bool Native_Base_StartPreview(Float tentSideOffset)` | native/global |  |
| `Bool Native_Camp_PromoteFieldToBase()` | native/global | The field camp becomes the base in place (refs, marker, mask, chest). |
| `Int Native_Camp_GetFactionSkin()` | native/global | Tent/banner pattern: 0 auto (follows the civil war), 1 Nord, 2 Imperial. |
| `Native_Camp_SetFactionSkin(Int skin)` | native/global |  |
| `Int Native_Camp_ResolveFactionSkin()` | native/global |  |
| `Native_Base_BreakKeepTier()` | native/global | In order: a break that keeps the tier (reposition); the bedroll count of the last base build; the one stash chest; the upgrade's footprint check. |
| `Int Native_Base_GetBedrolls()` | native/global |  |
| `ObjectReference Native_Camp_GetChest()` | native/global |  |
| `Bool Native_Base_IsClearForUpgrade(Float fireBlockRadius, Float treeBlockRadius, Float tentSideOffset)` | native/global |  |
| `Int Native_Base_Upgrade(Float tentSideOffset)` | native/global | Returns the structure count; -1 no base / already tier 3; -2 not at the base (an interior or another worldspace) or footprint blocked. Both negatives come ba... |
| `Bool Native_Base_IsPlayerAtBase()` | native/global | Outside, in the base's own worldspace (false with no base). |

require("UnLua")
local CoroutineUtils = require("CoroutineUtils")
require("DataMgr")
local Const = require("Const")
local EMCache = require("EMCache.EMCache")
local CommonUtils = require("Utils.CommonUtils")
local BattleUtils = require("Utils.BattleUtils")
local TimeUtils = require("Utils.TimeUtils")
local GMVariable = require("BluePrints.UI.GMInterface.GMVariable")
local StoryPlayableUtils = require("BluePrints.Story.StoryPlayableUtils")
local ForgeModel = require("Blueprints.UI.Forge.ForgeDataModel")
local AllPlayerBloodState = require("BluePrints.UI.BloodBar.BloodBarUtils").AllBloodState
local ChatController = require("BluePrints.UI.WBP.Chat.ChatController")
local MiscUtils = require("Utils.MiscUtils")
local EMLuaConst = require("EMLuaConst")
local SettlementCameraData = require("SettlementCameraData")
local BattleEventName = require("BluePrints/Combat/BattleEvents/BattleEventName")
local ENABLE_AUTO_PLAY_COMPONENT = false
local BATTLE_WHEEL_TOAST_DURATION = 3
local SLIDE_HOOK_START_SOUND_PATH = "event:/sfx/common/player/action/commnon_gousuo_start"
local SLIDE_HOOK_END_SOUND_PATH = "event:/sfx/common/player/action/commnon_gousuo_end"
local SLIDE_HOOK_START_SOUND_KEY = "GousuoStart"
local SLIDE_HOOK_END_SOUND_KEY = "GousuoEnd"
local SLIDE_DEFAULT_VIEW_YAW_MIN = 0.0
local SLIDE_DEFAULT_VIEW_YAW_MAX = 359.998
local SLIDE_CLAMPED_YAW_RANGE = 350.0
local BP_PlayerCharacter_C = Class("BluePrints.Char.BP_CharacterBase_C")
BP_PlayerCharacter_C._components = {
  "BluePrints.Char.CharacterComponent.PickupComponent",
  "BluePrints.Char.CharacterComponent.CameraComponent",
  "BluePrints.Char.CharacterComponent.CamPostProcessMgrComponent",
  "BluePrints.Char.CharacterComponent.AttackInputComponent",
  "BluePrints.Char.CharacterComponent.AutoCombatInputComponent",
  "BluePrints.Char.CharacterComponent.PlayerCommonInterface",
  "BluePrints.Char.CharacterComponent.NewBDCTrackComponent",
  "BluePrints.Char.CharacterComponent.CharacterPickupUseComponent",
  "BluePrints.Char.CharacterComponent.TeamRecoveryComponent",
  "BluePrints.Char.CharacterComponent.QTEComponent",
  "BluePrints.Char.CharacterComponent.CharMoveSyncMgr",
  "BluePrints.Char.CharacterComponent.PropEffectComponent"
}
if ENABLE_AUTO_PLAY_COMPONENT then
  table.insert(BP_PlayerCharacter_C._components, "BluePrints.Char.CharacterComponent.AutoPlayComponent")
end

function BP_PlayerCharacter_C:Initialize(Initializer)
  self:PlayerCharacterInitialize()
end

function BP_PlayerCharacter_C:ReceiveBeginPlay()
  self:BeforeBeginPlay()
  self.Super.ReceiveBeginPlay(self)
  self:AfterBeginPlay()
  self.UpVector = FVector(0, 0, 1)
  self.IsNearDeath = false
  self.UpVector:Normalize()
  EventManager:AddEvent(EventID.SetDefaultWeapon, self, self.SetDefaultWeapon)
  EventManager:AddEvent(EventID.OnStartSkillFeature, self, self.OnSkillFeatureBegin)
  EventManager:AddEvent(EventID.CloseLoading, self, self.AfterLoading)
  EventManager:AddEvent(EventID.OnLevelDeliverBlackCurtainEnd, self, self.AfterLoading)
  EventManager:AddEvent(EventID.OnRepBulletNum, self, self.UpdateBulletNumUI)
  self:SetActorHideTag("login", true)
  self.DisableInputTags = TArray("")
  MiscUtils.InitializeSettings(self)
  MiscUtils.PreloadNextPassMaterials()
  self:RefreshTeamMemberInfo("ReceiveBeginPlay")
  if self:IsMainPlayer() then
    EventManager:AddEvent(EventID.ChangeRole, self, self.OnChangeRole)
    EventManager:FireEvent(EventID.OnMainCharacterBeginPlay)
    local IsOpenHelperAim = EMCache:Get("IsOpenHelperAim")
    self.IsOpenHelperAim = nil == IsOpenHelperAim and true or IsOpenHelperAim
    local IsOpenLockAim = EMCache:Get("IsOpenLockAim")
    self.IsOpenLockAim = nil == IsOpenLockAim and true or IsOpenLockAim
    self:UpdateOpenHelperAim(self.IsOpenHelperAim)
    self:InitGameSkillFaceTo()
    self:SetEnableFallAtkDir()
    self:SetEnableStrafeCircleFromCache()
    self:SetVirtualJoystickEnableMoveLockFromCache()
    self:SetRegionOnlineState()
    local ShowPlayerNameOption = EMCache:Get("ShowPlayerName") or EMainPlayerNameWidgetOption.EOnlyInRegionOnline
    self:ChangeNameWidgetOption(ShowPlayerNameOption, true)
  end
  self:SetUpAllTimer()
  self:SetGamepadFromCache()
  self:SetMobileRotationFromCache()
  self:BindControllerChangedDelegate()
  local Controller = self:GetController()
  if Controller then
    Controller:ShowFlags("VisualizeSkyVisibilityLightmap", false)
    Controller:ShowFlags("VisualizeBouncedSkyVisibilityLightmap", false)
  end
  if self.CharFSMComp then
    self.CharFSMComp.OnAfterTagChanged:Add(self, self.OnTagChange)
  end
  self:InitAutoCombatComponent()
end

function BP_PlayerCharacter_C:TempSuyiReset()
  for i, a in pairs(self.EMObjects) do
    print(_G.LogTag, "0----", i, a)
  end
  local FeatureClass = UE4.UNormalJumpFeature:StaticClass()
  local NormalJumpFeature = self.EMObjects:Find(FeatureClass)
  if not NormalJumpFeature then
    return
  end
  print(_G.LogTag, "TempSuyiReset")
  local T = {JustJumpState = false}
  NormalJumpFeature:SetActionInfo(T)
end

function BP_PlayerCharacter_C:OnTagChange(Eid, OldTag, NewTag)
  if "GrabHit" == NewTag and not self.GrabHitCheckTimer then
    self.GrabHitCheckTimer = self:AddTimer(1, function()
      if self:CharacterInTag("GrabHit") then
        self:OnGrabHitLanded()
      elseif self.GrabHitCheckTimer then
        self:RemoveTimer(self.GrabHitCheckTimer)
        self.GrabHitCheckTimer = nil
      end
    end, true, 0, "GrabHitCheckTimer")
  elseif self.GrabHitCheckTimer then
    self:RemoveTimer(self.GrabHitCheckTimer)
    self.GrabHitCheckTimer = nil
  end
end

function BP_PlayerCharacter_C:BindControllerChangedDelegate()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  GameInstance.OnPawnControllerChangedDelegates:Add(self, self.OnPlayerControllerChanged)
end

function BP_PlayerCharacter_C:OnPlayerControllerChanged(Pawn, Controller)
  if Pawn == self and Controller and Controller:IsPlayerController() then
    if self.DisableInputTags:Length() > 0 then
      self:DisableInput(self:GetController())
    else
      self:EnableInput(self:GetController())
    end
  end
end

function BP_PlayerCharacter_C:SetGamepadFromCache()
  if not self:IsMainPlayer() then
    return
  end
  if self.UIModePlatform == "Mobile" then
    return
  end
  local GamepadLayout = EMCache:Get("GamepadLayout")
  DebugPrint("@zyh 获取到的GamepadLayout", GamepadLayout)
  if not GamepadLayout then
    local DefaultLayout = tonumber(DataMgr.Option.GamepadPreset.DefaultValue)
    EMCache:Set("GamepadLayout", DefaultLayout)
    self:InitGamepadSet(DefaultLayout)
    self:InitReplaceGamepadSet(DefaultLayout)
  else
    self:InitGamepadSet(GamepadLayout)
    self:InitReplaceGamepadSet(GamepadLayout)
  end
end

function BP_PlayerCharacter_C:SwitchGamepadSet(KeySet)
  self:InitGamepadSet(KeySet)
  self:InitReplaceGamepadSet(KeySet)
  EventManager:FireEvent(EventID.OnSwitchGamepadSet)
end

function BP_PlayerCharacter_C:SetMobileRotationFromCache()
  if not self:IsMainPlayer() then
    return
  end
  local EnableMobileRotation = EMCache:Get("EnableMobileRotation")
  DebugPrint("@zyh 获取到的EnableMobileRotation", EnableMobileRotation)
  if nil == EnableMobileRotation then
    local DefaultValue = DataMgr.Option.EnableMobileRotation.DefaultValueM
    local ToBool = "True" == DefaultValue and true or false
    EMCache:Set("EnableMobileRotation", ToBool)
    self.EnableMobileRotation = ToBool
  else
    self.EnableMobileRotation = EnableMobileRotation
  end
end

function BP_PlayerCharacter_C:SwitchEnableMobileRotation(Value)
  self.EnableMobileRotation = Value
  EMCache:Set("EnableMobileRotation", Value)
end

function BP_PlayerCharacter_C:UpdateOpenHelperAim(IsOpen)
  self.IsOpenHelperAim = IsOpen
  self.CurShootingLocation = Const.ZeroVector
  EMCache:Set("IsOpenHelperAim", IsOpen)
end

function BP_PlayerCharacter_C:UpdateOpenLockAim(IsOpen)
  self.IsOpenLockAim = IsOpen
  self.CurShootingLocation = Const.ZeroVector
  EMCache:Set("IsOpenLockAim", IsOpen)
end

function BP_PlayerCharacter_C:InitGameSkillFaceTo()
  local OptionName = "SkillFaceTo"
  local GameSkillFaceTo = EMCache:Get(OptionName)
  local DefaultValue
  if nil == GameSkillFaceTo then
    local OptionInfo = DataMgr.Option[OptionName]
    if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionInfo.DefaultValueM then
      DefaultValue = OptionInfo.DefaultValueM
    else
      DefaultValue = OptionInfo.DefaultValue
    end
    if "True" == DefaultValue then
      GameSkillFaceTo = true
    else
      GameSkillFaceTo = false
    end
    EMCache:Set(OptionName, GameSkillFaceTo)
  end
  self:SetLockOrientpreference(GameSkillFaceTo)
end

function BP_PlayerCharacter_C:SetUpAllTimer()
  if self:IsMainPlayer() then
    self:AddTimer(1.0, self.UpdatePlayerBloodEffectInfo, true, 0, "UpdatePlayerBloodEffectInfo")
    local Avatar = GWorld:GetAvatar()
    if Avatar and Avatar:IsInBigWorld() then
      self:AddTimer(0.5, self.CalcCurrentPlayerRegionId, true)
    end
  end
end

function BP_PlayerCharacter_C:ShowCursor_Press()
  DebugPrint("ShowCursor_Press", UE4.UKismetSystemLibrary.GetFrameCount())
  local GameInputSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if not IsValid(GameInputSubsystem) then
    return
  end
  GameInputSubsystem:HandleShowCursorPressOrRelease(true)
end

function BP_PlayerCharacter_C:ShowCursor_Release()
  DebugPrint("ShowCursor_Release", UE4.UKismetSystemLibrary.GetFrameCount())
  local GameInputSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if not IsValid(GameInputSubsystem) then
    return
  end
  GameInputSubsystem:HandleShowCursorPressOrRelease(false)
end

function BP_PlayerCharacter_C:ShowCursorLock(bLock)
  self.bShowCursorLock = bLock
end

function BP_PlayerCharacter_C:ShowMonsterInfo()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  self.bShowMonsterInfo = not self.bShowMonsterInfo
  if self.bShowMonsterInfo then
    UIManager:LoadUI(UIConst.MONSTERINFOPANEL, "MonsterInfo", UIConst.ZORDER_FOR_DESKTOP_TEMP)
  else
    UIManager:UnLoadUI("MonsterInfo")
  end
  self:RemoveInputCache("ShowMonsterInfo")
end

function BP_PlayerCharacter_C:OpenMap()
  if TeamController:IsTeamPopupBarOpenInGamepad() then
    return
  end
  if not UIManager(self):TryOpenSystem("Map") then
    return
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if not UIManager then
    return
  end
  local battleMap
  local battleMain = UIManager:GetUI("BattleMain") or UIManager:GetUI("HomeBaseMain")
  if battleMain then
    battleMap = battleMain.Battle_Map or battleMain.Battle_Map_PC
  end
  if battleMap then
    battleMap:OnKeyboardClick()
  end
end

function BP_PlayerCharacter_C:StartOpenMap()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    local Avatar = GWorld:GetAvatar()
    if Avatar and Avatar:CheckUIUnlocked("Chat") then
      local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
      if BattleMainUI and BattleMainUI.Key_ChatEntry then
        self.Key_ChatEntry = BattleMainUI.Key_ChatEntry
        self.Key_ChatEntry:AddExecuteLogic(self, self.ChatUpdate)
        self.Key_ChatEntry:OnButtonPressed(nil, true, 0, 0.5)
        DebugPrint("[ChatEntry] View 按下：已启动 0.5s 长按开聊天，Key=", self.Key_ChatEntry:GetName())
        return
      end
      DebugPrint("[ChatEntry] View 按下：BattleMain 或 Key_ChatEntry 缺失，落回开地图")
    end
  end
  self:OpenMap()
end

function BP_PlayerCharacter_C:ClearChatEntryKey()
  self.Key_ChatEntry:RemoveExecuteLogic()
  self.Key_ChatEntry:OnButtonReleased()
  self.Key_ChatEntry = nil
end

function BP_PlayerCharacter_C:CancelChatEntryLongPress()
  if not IsValid(self.Key_ChatEntry) then
    self.Key_ChatEntry = nil
    return
  end
  self.Key_ChatEntry:RemoveExecuteLogic()
  self.Key_ChatEntry:OnButtonReleased()
  self.Key_ChatEntry = nil
end

function BP_PlayerCharacter_C:StopOpenMap()
  if self.Key_ChatEntry then
    self:ClearChatEntryKey()
    self:OpenMap()
  end
end

function BP_PlayerCharacter_C:ChatUpdate()
  self:ClearChatEntryKey()
  ChatController:OpenView(self, true)
end

function BP_PlayerCharacter_C:OpenBattleWheel()
  DebugPrint("gmy@OpenBattleWheel")
  local Avatar = GWorld:GetAvatar()
  if nil == Avatar then
    return
  end
  local UIUnlockRule = DataMgr.UIUnlockRule
  local UIUnlockRuleId = UIUnlockRule.BattleWheel.UIUnlockRuleId
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local Controller = UE4.UGameplayStatics.GetPlayerController(GameInstance, 0)
  if Controller.bEnableBattleWheel then
    local bUnlocked = Avatar:CheckUIUnlocked(UIUnlockRuleId)
    DebugPrint("gmy@BattleMenu Unlocked", bUnlocked)
    if bUnlocked then
      local UIManager = GameInstance:GetGameUIManager()
      local BattleWheel = UIManager:GetUIObj("InBattleWheelMenu")
      if BattleWheel then
        UIManager:UnLoadUI("InBattleWheelMenu")
        BattleWheel = nil
      end
      if nil == BattleWheel then
        BattleWheel = UIManager:LoadUINew("InBattleWheelMenu", Controller.QuestBattleWheelID or nil)
      end
      DebugPrint(LXYTag, "BattleWheel", BattleWheel)
      AudioManager(self):PlayUISound(BattleWheel, "event:/ui/common/combat_bag_show", "BattleMenuShow", nil)
      self:FlushInputKeyExceptMove()
      self:AddForbidTag("BattleWheelForbid")
      Controller:AddDisableRotationInputTag("SetRotation_Lerp")
    else
      UIManager(self):ShowUITip_BattleCommonTop(UIConst.Tip_CommonTop, UIUnlockRule.BattleWheel.UIUnlockDesc)
    end
  else
    DebugPrint("gmy@BP_PlayerCharacter_C:OpenBattleWheel DisableBattleWheel")
    local CurDungeonType = WorldTravelSubsystem():GetCurrentDungeonType()
    if CurDungeonType == CommonConst.DungeonType.Abyss then
      UIManager(self):ShowUITip_BattleCommonTop(UIConst.Tip_CommonTop, GText("UI_Disabled_Des_BattleWheel"))
    else
      UIManager(self):ShowUITip_BattleCommonTop(UIConst.Tip_CommonTop, GText("UI_BATTLEWHEEL_FORBIDDEN"))
    end
  end
end

function BP_PlayerCharacter_C:CheckBattleWheelResourceCanUse(ResourceId)
  local ResourceData = DataMgr.Resource[ResourceId]
  if not ResourceData then
    return false
  end
  local Resolved = BattleUtils.ResolveCharacterAttributeSwitchPhantomData(ResourceData)
  local CombatConditionIDs = Resolved.CombatConditionID or {}
  local CombatConditionParams = Resolved.CombatConditionParams or {}
  local ToastIds = Resolved.CombatConditionToast or {}
  for Index, CombatConditionID in ipairs(CombatConditionIDs) do
    if CombatConditionID then
      local ConditionConfig = DataMgr.CombatCondition[CombatConditionID]
      if ConditionConfig then
        local ExtraVars = CombatConditionParams[Index]
        if not Battle(self):CheckCondition_Lua(CombatConditionID, self, nil, ExtraVars) then
          return false, ToastIds[Index]
        end
      end
    end
  end
  return true
end

function BP_PlayerCharacter_C:TryUseBattleWheelItem(ResourceId, ResourceCount, UseWheelItemInBattleCallBack)
  local Controller = self:GetController()
  local Avatar = GWorld:GetAvatar()
  local Resource = Avatar and Avatar.Resources and Avatar.Resources[ResourceId]
  if not (Controller and Controller.bEnableBattleWheel) or not Resource then
    return false
  end
  if (ResourceCount or 0) <= 0 and Resource:Data().Type ~= "InfiniteBattleItem" then
    local ToastText = string.format(GText("BATTLE_MENU_ITEM_LACK"), GText(Resource.ResourceName))
    UIManager(self):ShowUITip("CommonToastMain", ToastText, BATTLE_WHEEL_TOAST_DURATION)
    return false
  end
  local bCanUse, ToastTextId = self:CheckBattleWheelResourceCanUse(ResourceId)
  if not bCanUse then
    if ToastTextId then
      UIManager(self):ShowUITip("CommonToastMain", GText(ToastTextId))
    else
      DebugPrint("gmy@BP_PlayerCharacter_C:TryUseBattleWheelItem", ResourceId, ToastTextId)
    end
    return false
  end
  Avatar:UseWheelItemInBattle(ResourceId, UseWheelItemInBattleCallBack)
  return true
end

function BP_PlayerCharacter_C:TryUseBattleWheelShortcut(ShortcutIndex)
  if self.UIModePlatform ~= "PC" then
    return
  end
  local Controller = self:GetController()
  if not Controller then
    return
  end
  if not Controller.bEnableBattleWheel then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local UIUnlockRule = DataMgr.UIUnlockRule
  local UIUnlockRuleId = UIUnlockRule.BattleWheel.UIUnlockRuleId
  if not Avatar:CheckUIUnlocked(UIUnlockRuleId) then
    return
  end
  local WheelIndex = self.SquadWheelIndex > 0 and self.SquadWheelIndex or Avatar.WheelIndex or 1
  local ResourceId, ResourceCount = Avatar:ResolveBattleWheelShortcutItem(WheelIndex, ShortcutIndex, Controller.QuestBattleWheelID)
  if not ResourceId then
    return
  end
  self:TryUseBattleWheelItem(ResourceId, ResourceCount)
end

function BP_PlayerCharacter_C:CloseBattleWheel(bForceClose)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  local BattleWheel = UIManager:GetUIObj("InBattleWheelMenu")
  local Controller = UE4.UGameplayStatics.GetPlayerController(GameInstance, 0)
  if nil ~= BattleWheel then
    local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    if GameInputModeSubsystem then
      local bIsGamepad = GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad
      if bIsGamepad then
        BattleWheel:CloseMenu()
      else
        BattleWheel:SelectAndCloseMenu()
      end
    end
  end
  self:MinusForbidTag("BattleWheelForbid")
  Controller:RemoveDisableRotationInputTag("SetRotation_Lerp")
end

function BP_PlayerCharacter_C:RefreshBattleWheelEnableState()
  local Controller = self:GetController()
  if not Controller.bEnableBattleWheel then
    self:CloseBattleWheel(true)
  end
  DebugPrint("gmy@BP_PlayerCharacter_C:RefreshBattleWheelEnableState", Controller.bEnableBattleWheel)
  EventManager:FireEvent(EventID.OnRefreshBattleWheelEnableState, Controller.bEnableBattleWheel, Controller.bShowBattleWheel)
end

function BP_PlayerCharacter_C:SetQuestBattleWheelID(QuestBattleWheelID)
  self.QuestBattleWheelID = QuestBattleWheelID
  local GameInstance = GWorld.GameInstance
  local Controller = UE4.UGameplayStatics.GetPlayerController(GameInstance, 0)
  if Controller then
    Controller.QuestBattleWheelID = self.QuestBattleWheelID
  end
end

function BP_PlayerCharacter_C:GetActiveSpecialQuestUniversalConfig()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return nil
  end
  local SpecialQuestId = Avatar.SpecialQuestId
  if (not SpecialQuestId or 0 == SpecialQuestId) and Avatar.SpecialQuestData then
    for Id, Data in pairs(Avatar.SpecialQuestData) do
      if Data and Data.IsDoing and Data:IsDoing() then
        SpecialQuestId = Id
        break
      end
    end
  end
  if not SpecialQuestId or 0 == SpecialQuestId then
    return nil
  end
  local bActive = Avatar.InSpecialQuest
  if not bActive and Avatar.IsInSpecialQuest then
    bActive = Avatar:IsInSpecialQuest()
  end
  if not bActive then
    local Data = Avatar.SpecialQuestData and Avatar.SpecialQuestData[SpecialQuestId]
    bActive = Data and Data.IsDoing and Data:IsDoing()
  end
  if not bActive then
    return nil
  end
  local SpecialQuestConfig = DataMgr.SpecialQuestConfig[SpecialQuestId]
  if not SpecialQuestConfig or not SpecialQuestConfig.UniversalConfigId then
    return nil
  end
  return DataMgr.UniversalConfig[SpecialQuestConfig.UniversalConfigId]
end

function BP_PlayerCharacter_C:EnableBattleWheel()
  local UniversalConfig = self:GetActiveSpecialQuestUniversalConfig()
  if UniversalConfig and UniversalConfig.DisableBattleWheel then
    return
  end
  local GameInstance = GWorld.GameInstance
  local Controller = UE4.UGameplayStatics.GetPlayerController(GameInstance, 0)
  if Controller then
    Controller.bEnableBattleWheel = true
    self:RefreshBattleWheelEnableState()
  end
end

function BP_PlayerCharacter_C:DisableBattleWheel()
  local GameInstance = GWorld.GameInstance
  local Controller = UE4.UGameplayStatics.GetPlayerController(GameInstance, 0)
  if Controller then
    Controller.bEnableBattleWheel = false
    self:RefreshBattleWheelEnableState()
  end
end

function BP_PlayerCharacter_C:ShowBattleWheel()
  local UniversalConfig = self:GetActiveSpecialQuestUniversalConfig()
  if UniversalConfig and UniversalConfig.HideBattleWheel then
    return
  end
  local Controller = self:GetController()
  if Controller then
    Controller.bShowBattleWheel = true
    self:RefreshBattleWheelEnableState()
  end
end

function BP_PlayerCharacter_C:HideBattleWheel()
  local Controller = self:GetController()
  if Controller then
    Controller.bShowBattleWheel = false
    self:RefreshBattleWheelEnableState()
  end
end

function BP_PlayerCharacter_C:CalcCurrentPlayerRegionId()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local CalcRegionId = self:GetRegionId()
  if -1 == CalcRegionId or not Avatar:CheckCurrentSubRegion(CalcRegionId) then
    return
  end
  if Avatar.SyncReason ~= CommonConst.SyncReason.Normal then
    return
  end
  if Avatar.CurrentRegionId ~= CalcRegionId then
    if Avatar:GetSubRegionId2RegionId() ~= Avatar:GetSubRegionId2RegionId(CalcRegionId) then
      return
    end
    Avatar:SkipRegion(CalcRegionId)
  end
end

function BP_PlayerCharacter_C:OnEnteredNewSubRegion()
  local Avatar = GWorld:GetAvatar()
  DebugPrint("OnEnteredNewSubRegion", Avatar.CurrentRegionId)
  if self.CanChangeToMaster == nil then
    self.CanChangeToMaster = self:CheckCanChangeToMaster(false)
  end
  local OldCanChangeToMaster = self.CanChangeToMaster
  local NewCanChangeToMaster = self:CheckCanChangeToMaster(false, true)
  if self.CurrentMasterBan and not NewCanChangeToMaster then
    self:SwitchMasterOrHeroUIPerform()
    self:ChangeBackToHero()
  end
  AudioManager(self):CheckLevelSoundAndRegionId(Avatar.CurrentRegionId)
end

function BP_PlayerCharacter_C:StartLookAt(LookType, LookInfo)
  if not self:CheckLookPriority(LookType) then
    return
  end
  self:StopLookAt()
  self.CurrentLookType = LookType
  self.CurrentLookInfo = LookInfo
  self.LookAtTag:SetTagState(LookType, true)
end

function BP_PlayerCharacter_C:CheckLookPriority(LookType)
  return true
end

function BP_PlayerCharacter_C:StopLookAt(LookType)
  if not LookType then
    self.LookAtTag:SetTagState(self.CurrentLookType, false)
    return
  end
  if LookType == self.CurrentLookType then
    self.LookAtTag:SetTagState(self.CurrentLookType, false)
  end
end

function BP_PlayerCharacter_C:CheckCanLookAt(FroceStop)
  if FroceStop then
    self:StopLookAt()
    return
  end
  local CurrentStateLimit = DataMgr.PlayerStateLimit[self.AutoSyncProp.CharacterTag]
  if CurrentStateLimit and CurrentStateLimit.NeackRotation then
    local LookInfo = {
      TurnHeadParam = {bLookUseCamera = true, bIsLookAt = true}
    }
    self:StartLookAt("Camera", LookInfo)
  else
    self:StopLookAt("Camera")
  end
end

function BP_PlayerCharacter_C.OnSetLookAtTag(Owner, IsShouldLookAt)
  if not Owner.PlayerAnimInstance then
    return
  end
  if not IsShouldLookAt then
    Owner.PlayerAnimInstance:StopLookAt()
    return
  end
  Owner:SetLookAtParam()
end

function BP_PlayerCharacter_C:SetLookAtParam()
  if not self.PlayerAnimInstance then
    return
  end
  if not self.CurrentLookInfo then
    return
  end
  local TurnHeadParam = self.CurrentLookInfo.TurnHeadParam
  if TurnHeadParam then
    for k, v in pairs(TurnHeadParam) do
      if self.PlayerAnimInstance[k] ~= nil then
        self.PlayerAnimInstance[k] = v
      end
    end
  end
  local Target = self.CurrentLookInfo.Target
  local Socket = self.CurrentLookInfo.SocketName
  local TargetLocation = self.CurrentLookInfo.TargetLocation
  if TargetLocation then
    self.PlayerAnimInstance:SetLookAtLocation(TargetLocation)
  elseif self.CurrentLookType == "Actor" then
    self.PlayerAnimInstance:SetLookAtActor(Target, Socket)
  elseif self.CurrentLookType == "Camera" then
  else
    self.PlayerAnimInstance:SetLookAtActor(Target, Socket)
  end
end

function BP_PlayerCharacter_C:OnSkillFeatureBegin()
  self:StopFire(false, true)
end

function BP_PlayerCharacter_C:CancelSkill(JumpStage, bStillHoldFire)
  if not self:IsSkillFinished() then
    self:StopSkill(UE.ESkillStopReason.ForceCancel)
    self:StopFire(bStillHoldFire, false)
    self.PlayerAnimInstance:StopSkillAnimation()
  end
end

function BP_PlayerCharacter_C:InitSceneStartUI()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if not IsValid(UIManager) then
    return
  end
  self.UIModePlatform = CommonUtils.GetDeviceTypeByPlatformName(self)
  self.PlatformName = UGameplayStatics.GetPlatformName()
  if UIConst.bUseHierarchicalLayer then
    UIManager:LoadUI(UIConst.SCENESTARTUINEW, "SceneStartUI", UIConst.ZORDER_FOR_DESKTOP)
  else
    local SceneStartUI = UIManager:LoadUI(UIConst.SCENESTARTUI, "SceneStartUI", UIConst.ZORDER_FOR_DESKTOP)
    if nil ~= SceneStartUI then
      SceneStartUI:InitMainPage()
      SceneStartUI:Hide()
    end
  end
  if not self:IsDead() then
    local UIBattleMain = UIManager:GetUI("BattleMain")
    if UIBattleMain then
      UIBattleMain:HidePlayerDeadUI()
    end
    local ExceptUIName = TSet(FName)
    UIManager:HideAllUI_EX(ExceptUIName, false, "RegionResurgence")
  end
  local bIsInAutoChessDungeon = GWorld.GameInstance:CheckInAutoChessDungeon()
  local BattleMain = UIManager:GetUI("BattleMain") or UIManager:GetUI("HomeBaseMain")
  if BattleMain then
    if bIsInAutoChessDungeon then
      BattleMain:Hide("AutoChess")
    else
      BattleMain:Show("AutoChess")
    end
  end
  if not bIsInAutoChessDungeon then
    UE4.UMainBar.SetIsForceShowBloodUI(false)
    local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    GameInputModeSubsystem:DisableInputMode(CommonConst.AutoChess.InputMode)
  end
  self:UpdatePlayerTaskInfo()
  if not GameInstance:GetLoadingUI() then
    self:RefreshCharUIByPlatform()
  end
end

function BP_PlayerCharacter_C:RefreshCharUIByPlatform(bOnlyRefreshResident)
  if not bOnlyRefreshResident then
    local UIManager = UIManager(self)
    self.SkillUINames = self.SkillUINames or {}
    for SkillUIName, _ in pairs(self.SkillUINames) do
      DebugPrint("gmy@BP_PlayerCharacter_C:RefreshCharUIByPlatform ", SkillUIName)
      UIManager:UnLoadUI(SkillUIName)
      self.SkillUINames[SkillUIName] = nil
      if self.SkillUIRequests then
        self.SkillUIRequests[SkillUIName] = nil
      end
    end
  end
  DebugPrint("gmy@BP_PlayerCharacter_C BP_PlayerCharacter_C:RefreshCharUIByPlatform1", self.CurrentRoleId)
  local BattleCharInfo = DataMgr.BattleChar[self.CurrentRoleId]
  if BattleCharInfo and BattleCharInfo.CharUIId then
    self:TryOpenSkillUI(BattleCharInfo.CharUIId, false)
  end
end

function BP_PlayerCharacter_C:CheckDraftCanProduce()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local CurrentRegionId = Avatar:GetCurrentRegionId()
  if Avatar:CheckSubRegionType(CurrentRegionId, CommonConst.SubRegionType.Home) and Avatar:IsInBigWorld() then
    local CanProductDraftIds = ForgeModel:GetCanProduceDraftIds()
    if #CanProductDraftIds > 0 then
      self:AddTimer(1, function()
        local ForgingGuideTalkTriggerId = 3001
        UE4.UTalkFunctionLibrary.PlayDirectTalkByTalkTriggerId(GWorld.GameInstance, ForgingGuideTalkTriggerId)
      end)
    end
  end
end

function BP_PlayerCharacter_C:UpdatePlayerBloodEffectInfo()
  if not self.InitSuccess then
    return
  end
  local CurrentBlood = self:GetCurrentBloodVolume()
  local MaxBlood = self:GetMaxBloodVolume()
  local BloodStrength = CurrentBlood / MaxBlood
  local NowEnergyShield = self:GetAttr("ES")
  local SystemUIConfig = DataMgr.SystemUI[UIConst.BattleNearDeathPCName]
  if SystemUIConfig then
    local FirstLevelFactor = SystemUIConfig.Params.FirstLevelFactor
    local SecondLevelFactor = SystemUIConfig.Params.SecondLevelFactor
    local ShowUIBloodStrength = SystemUIConfig.Params.ShowUIBloodStrength
    local SecondLevelBloodStrength = SystemUIConfig.Params.SecondLevelBloodStrength
    if nil == FirstLevelFactor or nil == SecondLevelFactor or nil == ShowUIBloodStrength or nil == SecondLevelBloodStrength then
      return
    end
    local PreNearDeath = self.IsNearDeath
    self.IsNearDeath = BloodStrength > 1.0E-4 and BloodStrength < ShowUIBloodStrength and NowEnergyShield <= 0
    local EffectUIWidget = UIManager(self):GetUIObj(UIConst.BattleNearDeathPCName)
    local InAnimName
    if not PreNearDeath and self.IsNearDeath then
      InAnimName = "In"
    end
    if PreNearDeath and self.IsNearDeath then
      InAnimName = "Loop"
    end
    if PreNearDeath and not self.IsNearDeath then
      InAnimName = "Out"
    end
    if self.IsNearDeath then
      if nil == EffectUIWidget then
        EffectUIWidget = UIManager(self):LoadUINew(UIConst.BattleNearDeathPCName)
      end
      if nil ~= EffectUIWidget then
        local BgMat
        local FlashFactor = BloodStrength > SecondLevelBloodStrength and FirstLevelFactor or SecondLevelFactor
        if CommonUtils.GetDeviceTypeByPlatformName() == "PC" then
          BgMat = EffectUIWidget.Bg_1:GetDynamicMaterial()
        else
          BgMat = EffectUIWidget.glassglow:GetDynamicMaterial()
        end
        if nil ~= BgMat then
          BgMat:SetScalarParameterValue("Flash", FlashFactor)
        end
      end
    elseif nil ~= EffectUIWidget and PreNearDeath then
      EffectUIWidget:BindToAnimationFinished(EffectUIWidget.Out, function()
        EffectUIWidget:UnbindAllFromAnimationFinished(EffectUIWidget.Out)
        UIManager(self):UnLoadUI(UIConst.BattleNearDeathPCName)
      end)
      EMUIAnimationSubsystem:EMPlayAnimation(EffectUIWidget, EffectUIWidget.Out)
    end
  end
end

function BP_PlayerCharacter_C:UpdateUIMode(UIMode)
  self.UIModePlatform = UIMode
  local CharMainUI = UIManager(self):GetUIObj("SceneStartUI")
  if nil ~= CharMainUI then
    if UIConst.bUseHierarchicalLayer then
      CharMainUI:ReInit()
    else
      CharMainUI:OnCloseOtherUI()
      CharMainUI:InitMainPage()
      CharMainUI:Hide()
    end
  end
end

function BP_PlayerCharacter_C:Landed()
  if not self:PlayerLanded() then
    return
  end
  if self:CharacterInTag("Shooting") and self:CheckCanEnterTag("LandHeavy") and self.PlayerAnimInstance.FallingSpeed < Const.LandHeavySpeed then
    self:StopFire(true, false)
    self:StopSkill(UE.ESkillStopReason.ActionCancel)
  end
end

function BP_PlayerCharacter_C:Impending()
  if not self:PlayerImpending() then
    return
  end
  self.Overridden.Impending(self)
end

function BP_PlayerCharacter_C:StartSlide()
  print(_G.LogTag, "StartSlideStartSlideStartSlide")
  self:DoSlide()
  if self.NeedSlideEvent then
    EventManager:FireEvent(EventID.OnSlidePressed)
  end
end

function BP_PlayerCharacter_C:PressDodge()
  self.bSprintPressed = true
  self:StartDodge()
end

function BP_PlayerCharacter_C:StartDodge()
  self:DoDodge()
  if self.NeedAvoidEvent then
    EventManager:FireEvent(EventID.OnAvoidPressed)
  end
end

function BP_PlayerCharacter_C:ApplyHitFlyDown()
  self:ResetCapSize()
  self:RealStopSlide(true)
  self.Super.ApplyHitFlyDown(self)
end

function BP_PlayerCharacter_C:ShowPlayerDeadUI()
  local RecoverUIName = self:GetCurRecoveryUIName()
  if not RecoverUIName then
    return
  end
  local UIManager = UIManager(self)
  local RecoverUI = UIManager:GetUI(RecoverUIName)
  if RecoverUI then
    self:InitPlayerDeadUI(RecoverUI)
    return
  end
  UIManager:LoadUIAsync(RecoverUIName, function(LoadedUI)
    if not IsValid(LoadedUI) then
      return
    end
    if not IsValid(self) or not self:IsDead() then
      if LoadedUI.KeyboardSetName and LoadedUI.IsBanningAction then
        UIManager:SetBannedActionCallback(LoadedUI.KeyboardSetName, false, LoadedUI:GetName())
        LoadedUI.IsBanningAction = nil
      end
      UIManager:UnLoadUI(RecoverUIName)
      return
    end
    self:InitPlayerDeadUI(LoadedUI)
  end)
end

function BP_PlayerCharacter_C:InitPlayerDeadUI(RecoverUI)
  RecoverUI:OnMainCharacterInitReady()
  RecoverUI:InitResurgenceUI(self.Eid)
end

function BP_PlayerCharacter_C:IsDeadDuringQuest()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  return Avatar:IsDeadTriggerQuestFail()
end

function BP_PlayerCharacter_C:HandleDeadDuringQuest()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local RespawnPointParams = Avatar:GetResurgencePointInfo()
  local RespawnDelayTime = 1.8
  if RespawnPointParams then
    self:AddTimer(RespawnDelayTime, function()
      self:RequestDeadAsyncTravel(RespawnPointParams)
    end)
  else
    DebugPrint("Tianyi@ 找不到复活点，走区域复活逻辑")
    self:TryEnterDying()
  end
end

function BP_PlayerCharacter_C:RealOnDead_Lua(KillMineRoleEid, KillMineSkillId, DeathReason)
  self:TryReleaseSlideMechOnDead(KillMineRoleEid, KillMineSkillId, DeathReason)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if nil ~= GameMode then
    GameMode:NotifyGameModePlayerDead(self)
    GameMode:NotifyServerPlayerDead(self.Eid)
  end
  DebugPrint("Tianyi@ Player Die!!!!!!!!!!")
  self:SetHoldCrouch(false)
  self:StopFire(false, false)
  self:ZeroComboCount(UE4.EClearComboReason.Dead)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameMode and (GameState.GameModeType == "Training" or GameState.GameModeType == "Trial") then
    local DelayTime = 0
    local RespawnPoint = GameState:GetTargetPoint("Training")
    if RespawnPoint then
      Battle(self):TeleportRecovery(self.Eid, RespawnPoint:K2_GetActorLocation(), RespawnPoint:K2_GetActorRotation(), DelayTime)
    else
      DebugPrint("Tianyi@ 找不到训练场复活点")
      Battle(self):TeleportRecovery(self.Eid, FVector(2148.795166, -4042.718262, 2133), FRotator(0, 0, 0), DelayTime)
    end
  elseif self:IsDeadDuringQuest() then
    DebugPrint("Tianyi@ 玩家在任务中死亡")
    self:HandleDeadDuringQuest()
  else
    self:TryEnterDying()
  end
  local Avatar = GWorld:GetAvatar()
  if self:IsMainPlayer() and Avatar and Avatar:IsInRougeLike() then
    local CurRecoveryCount = self:GetRecoveryCount()
    Avatar:SavePlayerSlice({
      Type = Const.RougeSliceInfoType.RecoverCount,
      Value = {
        RecoveryCount = CurRecoveryCount + 1
      }
    })
  end
end

function BP_PlayerCharacter_C:OnTriggerFallTrigger(GameMode, FallTrigger)
  if GameMode then
    local ControllerIndex = UE4.URuntimeCommonFunctionLibrary.GetPlayerControllerIndex(self, self:GetController())
    GameMode:TriggerOnFallTriggerEventToBP(FallTrigger, self, ControllerIndex)
  end
end

function BP_PlayerCharacter_C:HandleRemoveModPassives()
  self:ClearWeaponModPassive()
  local Controller = self:GetController()
  self:RemovePassiveEffectByRole(Controller:GetRoleId())
end

function BP_PlayerCharacter_C:TriggerFallingCallable(GameMode, DefaultTransform, MaxDis, DefaultEnable, FallTrigger, TriggerFallingScreenColor)
  DebugPrint("OtherActor is Falling Dead. TriggeredByPlayer. ActorName:", self:GetName(), ", UnitId:", self.UnitId, ", Eid:", self.Eid, ", CreatorId:", self.CreatorId, ", CreatorType:", self.CreatorType, ", BornPos:", self.BornPos, "MaxDis", MaxDis, "DefaultEnable", DefaultEnable, "DefaultTransform", DefaultTransform)
  if self.FromOtherWorld then
    DebugPrint("OtherActor is player, but from other world  ActorName:", self:GetName())
    return
  end
  if not IsDedicatedServer(self) and not self:IsMainPlayer() then
    DebugPrint("OtherActor is player, but not main player  ActorName:", self:GetName())
    return
  end
  if not self.InitSuccess then
    DebugPrint("OtherActor is player, but not InitSuccess  ActorName:", self:GetName())
    return
  end
  GameMode:TriggerDungeonComponentFun("OnPlayerTriggerFallTrigger")
  self:OnTriggerFallTrigger(GameMode, FallTrigger)
  local SafeLocation = GameMode:TryGetSafeLocation(self, MaxDis)
  local SafeRotation
  if self:CharacterInTag("Interactive") then
    self:LeaveInteractiveTag("Interactive")
  end
  if self.EnterRegion then
    self:StopAllCurrentMove()
  end
  if true ~= DefaultEnable then
    local GameModeType = GameMode.EMGameState.GameModeType
    if "Temple" == GameModeType then
      local ArchivePointLocation, ArchivePointRotation = GameMode.EMGameState:BackToTempleArchivePoint()
      if ArchivePointLocation then
        SafeLocation = ArchivePointLocation + FVector(0, 0, self.CapsuleComponent:GetScaledCapsuleHalfHeight())
        SafeRotation = ArchivePointRotation
      else
        DebugPrint("ERROR:BackToTempleArchivePoint ArchivePointLocation is nil")
      end
    elseif "Party" == GameModeType then
      local ArchivePointLocation, ArchivePointRotation = GameMode.EMGameState:BackToPartyArchivePoint(self)
      if ArchivePointLocation then
        SafeLocation = ArchivePointLocation + FVector(0, 0, self.CapsuleComponent:GetScaledCapsuleHalfHeight())
        SafeRotation = ArchivePointRotation
        GameMode:OnPartyPlayerTriggerFallTrigger(self.Eid)
      else
        DebugPrint("ERROR:BackToPartyArchivePoint ArchivePointLocation is nil")
      end
    end
  end
  if not DefaultEnable and SafeLocation ~= FVector(0, 0, 0) then
    self:K2_SetActorLocation(SafeLocation, false, nil, false)
    if nil ~= SafeRotation then
      self:K2_SetActorRotation(SafeRotation, false)
    end
  else
    self:K2_SetActorLocation(DefaultTransform.Translation, false, nil, false)
    self:K2_SetActorRotation(DefaultTransform.Rotation:ToRotator(), false)
  end
  if IsStandAlone(self) then
    self:ChangeGravityUseAnim(false, 0)
    self:ClearGravityModifier()
  end
  self:GetMovementComponent():ForceClientUpdate()
  self:EnableCheckOverlapPush({})
  if self.OnTriggerFallingCallable then
    self:OnTriggerFallingCallable()
  end
  if IsDedicatedServer(self) then
    self.RPCComponent:OnPlayerFallTriggerClient(SafeRotation and SafeRotation or DefaultTransform.Rotation:ToRotator())
  else
    self:ShowBlackScreenFade_StandAlone(TriggerFallingScreenColor)
  end
  if self.EnterRegion then
    self:ForceReSyncLocation()
  end
  self:GetController():SetControlRotation(self:K2_GetActorRotation())
  self:Landed()
  local Mount = self.CurMount
  if Mount and Mount.EMAnimInstance then
    local MountAnim = Mount.EMAnimInstance
    if MountAnim.OnMountStopRideFly then
      MountAnim:OnMountStopRideFly()
    end
  end
  if self.FlyMount then
    self:StartRideFly()
  end
end

function BP_PlayerCharacter_C:TriggerWaterFallingCallable(GameMode, DefaultTransform, MaxDis, DefaultEnable)
  self:TriggerFallingCallable(GameMode, DefaultTransform, MaxDis, DefaultEnable)
end

function BP_PlayerCharacter_C:ShowBlackScreenFade_StandAlone(TriggerFallingScreenColor, OutAnimationPlayTime)
  if "White" == TriggerFallingScreenColor then
    local Params = {}
    Params.BlackScreenHandle = "BlackScreenFade"
    Params.ScreenColor = "White"
    Params.OutAnimationPlayTime = 1
    Params.IsPlayOutWhenLoaded = true
    UIManager(self):ShowCommonBlackScreen(Params)
  else
    self:NewBlackScreenFade(OutAnimationPlayTime)
  end
end

function BP_PlayerCharacter_C:SkillEnd(Owner, SkillId)
  if not SkillId or 0 == SkillId then
    return
  end
  local Skill = self:GetSkill(SkillId)
  if not Skill then
    return
  end
  self.Super.SkillEnd(Owner, SkillId)
  self:SetRotationRate("OnGround")
end

function BP_PlayerCharacter_C:ResetWeaponHandDelay()
  if not self.KeepWeaponOnHand then
    return
  end
  self.KeepWeaponOnHand = false
  self:RemoveTimer("KeepWeaponDelay")
end

function BP_PlayerCharacter_C:InitPlayerUseSkillTimes_Internal()
  if not GWorld:GetAvatar() then
    return
  end
  local NeedCountPlayerSkillUsedTimesList = EMCache:Get("bNeedCountPlayerSkillUsedTimesList", true) or {}
  for SkillType, Count in pairs(NeedCountPlayerSkillUsedTimesList) do
    self.NeedCountPlayerSkillUsedTimesList:Add(SkillType, Count)
  end
  local CountPlayerSkillUsedTimesList = EMCache:Get("CountPlayerSkillUsedTimesList", true) or {}
  for SkillType, Count in pairs(CountPlayerSkillUsedTimesList) do
    self.CountPlayerSkillUsedTimesList:Add(SkillType, Count)
  end
end

function BP_PlayerCharacter_C:GetPlayerUseSkillTimesFromCache(SkillType)
  if not GWorld:GetAvatar() then
    return
  end
  local CountPlayerSkillUsedTimesList = EMCache:Get("CountPlayerSkillUsedTimesList", true) or {}
  return CountPlayerSkillUsedTimesList[SkillType] or 0
end

function BP_PlayerCharacter_C:SavePlayerSkillUsedTimes()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    EMCache:Set("bNeedCountPlayerSkillUsedTimesList", self.NeedCountPlayerSkillUsedTimesList:ToTable(), true)
    EMCache:Set("CountPlayerSkillUsedTimesList", self.CountPlayerSkillUsedTimesList:ToTable(), true)
  end
end

function BP_PlayerCharacter_C:PressFire()
  if not self:CharacterInTag("LandHeavy") and not self:CheckCanSkillTypeCancel(UE.ESkillType.Shooting) and self:CheckForbidInput() then
    return
  end
  if self:CheckSkillOccupiedByProp(ESkillName.HeavyShooting) then
    self.PropHoldShootTimer = self:AddTimer(0.2, function()
      if self.PropEffectComponent and self.PropEffectComponent.CurrentPropEffect then
        self.PropEffectComponent.CurrentPropEffect:OnHoldShoot()
      end
      self.PropHoldShootTimer = nil
    end, false, 0, "PropHoldShoot")
  end
  if self:CheckSkillOccupiedByProp(ESkillName.Fire) then
    self.PropEffectComponent.CurrentPropEffect:OnShootPressed()
    return
  end
  self.bPressedFire = true
  if self:CharacterHasAnyTag("OverHeat") or self:CharacterHasAnyTag("NoBullet") then
    self:TryFireOverLoad()
    self:RemoveInputCache("Fire")
    return
  end
  local SkillId = self:GetSkillByType(UE.ESkillType.HeavyShooting)
  if SkillId and 0 ~= SkillId and not self.PropHoldShootTimer then
    self:RemoveInputCache("Fire")
    self.HoldShootingTimer = self:AddTimer(0.2, self.HoldShooting)
    return
  end
  self:StartFire("Fire")
  if self.NeedFireEvent then
    EventManager:FireEvent(EventID.OnFirePressed)
  end
end

function BP_PlayerCharacter_C:StartFire(FireType)
  if self:CheckSkillOccupiedByProp(ESkillName.Fire) then
    return false
  end
  if self:CheckSkillIsBan(ESkillName.Fire) then
    local _ = not self.CurrentMasterBan and UIManager(self):ShowUITip_BattleCommonTop(UIConst.Tip_CommonTop, GText("UI_RANGED_FORBIDDEN"))
    return false
  end
  if self:CheckSkillInActive(ESkillName.Fire) then
    return false
  end
  if not self:CheckCanShoot(false) then
    return
  end
  if self.PlayerAnimInstance then
    self.PlayerAnimInstance.bPressedFire = true
  end
  local SkillId
  if "Fire" == FireType then
    SkillId = self:GetSkillByType(UE.ESkillType.Shooting)
  else
    SkillId = self:GetSkillByType(UE.ESkillType.HeavyShooting)
  end
  local FireSuccess = self:UseSkill(SkillId, 0)
  if not FireSuccess then
    return false
  end
  self.AllowEnterShoot = false
  local InputCache = "Fire" ~= FireType and "HeavyShooting" or "Fire"
  self:RemoveInputCache(InputCache)
  return true
end

function BP_PlayerCharacter_C:HoldShooting()
  self.bHoldingShooting = true
  if self:CharacterInTag("Slide") then
    return
  end
  self:SetInputCache("HeavyShooting")
  self:StartFire("HeavyShooting")
  self.HoldShootingTimer = nil
end

function BP_PlayerCharacter_C:RemoveHoldShootingTimer()
  self:RemoveTimer(self.HoldShootingTimer)
  self.HoldShootingTimer = nil
end

function BP_PlayerCharacter_C:ReleasePropEffectFire()
  if self:CheckSkillOccupiedByProp(ESkillName.HeavyShooting) and self.PropHoldShootTimer then
    self:RemoveTimer("PropHoldShoot")
    self.PropHoldShootTimer = nil
  end
  if self:CheckSkillOccupiedByProp(ESkillName.Fire) then
    self.PropEffectComponent.CurrentPropEffect:OnShootReleased()
    return
  end
end

function BP_PlayerCharacter_C:ReleaseFire()
  self:ReleasePropEffectFire()
  if not self.bHoldingShooting and self.HoldShootingTimer then
    self:SetInputCache("Fire")
    self:StartFire("Fire")
  end
  self:StopFire(false, true)
end

function BP_PlayerCharacter_C:StopFire(bStillHoldFire, OnlyReleaseFire)
  if self.NeedFireReleaseEvent then
    EventManager:FireEvent(EventID.OnFireRelease)
  end
  if bStillHoldFire and not self.bPressedFire then
    return
  end
  if not bStillHoldFire then
    self.bPressedFire = false
    self.bHoldingShooting = false
  end
  self:RemoveHoldShootingTimer()
  if self.PlayerAnimInstance then
    self.PlayerAnimInstance.bPressedFire = false
  end
  if OnlyReleaseFire then
    return
  end
  self.ResetedWhenShoot = false
  if self.PlayerAnimInstance then
    if bStillHoldFire then
      self.PlayerAnimInstance.StartShoot = false
      self:DisableReloadWithoutShoot()
      self:ShouldEnableHandIk()
    end
    self.PlayerAnimInstance.StopShoot = false
    if not self.IsInPreAim then
      self.PlayerAnimInstance.EnableAim = UE4.UKismetMathLibrary.Clamp(self.PlayerAnimInstance.EnableAim - 1, 0, 1)
    end
  end
end

function BP_PlayerCharacter_C:AnimIdleStart()
  if self:CheckShouldEnterNormalIdle() then
    self.PlayerAnimInstance:AnimNotify_IdleStartNew()
  end
  self:TryEnterTalk()
end

function BP_PlayerCharacter_C:EnterCrouchTag()
  self:TryEnterTalk()
end

function BP_PlayerCharacter_C:CheckShouldEnterNormalIdle()
  if not self.PlayerAnimInstance then
    return false
  end
  if not self.BuffManager then
    return true
  end
  local CurIdleTag = self.BuffManager.CurrentIdleTag
  if CurIdleTag and "0" ~= CurIdleTag then
    return false
  end
  return true
end

function BP_PlayerCharacter_C:LeaveSkillTag()
  self:EnsureCondemnMonsterRecoverIdle()
end

function BP_PlayerCharacter_C:EnsureCondemnMonsterRecoverIdle()
  if not IsAuthority(self) or not self.PreSkillId then
    return
  end
  local Skill = self:GetSkill(self.PreSkillId)
  if not Skill then
    return
  end
  local SkillType = Skill:GetSkillType()
  if SkillType and SkillType == ESkillType.Condemn and self.CondemnMonsterEid then
    local CondemnMonster = Battle(self):GetEntity(self.CondemnMonsterEid)
    if CondemnMonster and CondemnMonster:IsCantLeaveDefeated() then
      CondemnMonster:DefeatedRecoverToIdle(true)
    end
  end
end

function BP_PlayerCharacter_C:EnterBulletJumpTag()
  Battle(self):TriggerBattleEvent(BattleEventName.EnterBulletJump, self)
end

function BP_PlayerCharacter_C:LeaveBulletJumpTag(NewTag)
  Battle(self):TriggerBattleEvent(BattleEventName.QuitBulletJump, self)
  self:SetPushEnemyInfo("BulletJump", false)
end

function BP_PlayerCharacter_C:CheckKeepBoneHit()
  local MoveState = self.PlayerAnimInstance:GetCurrentStateNameByStateMachineName("Movement")
  if "Idle" ~= MoveState and "Run" ~= MoveState then
    self.PlayerAnimInstance.InBoneHit = false
    if self.LuaTimerHandles.BoneHit ~= nil then
      self:RemoveTimer(self.LuaTimerHandles.BoneHit)
      self.LuaTimerHandles.BoneHit = nil
    end
  end
end

function BP_PlayerCharacter_C:ForbidRenderMainCamera()
  self.CharCameraComponent:SetOrthoNearClipPlane(100000)
  self.CharCameraComponent:SetOrthoFarClipPlane(100001)
  self.CharCameraComponent:SetOrthoWidth(1)
  self.CharCameraComponent:SetProjectionMode(1)
end

function BP_PlayerCharacter_C:AllowRenderMainCamera()
  self.CharCameraComponent:SetProjectionMode(0)
end

function BP_PlayerCharacter_C:CheckNeedFootprint()
  if CommonUtils.GetRuntimePlatform(self) == "Mobile" then
    return false
  end
  if IsStandAlone(self) or MiscUtils.IsAutonomousProxy(self) then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      local IsInBigWorld = Avatar:CheckCurrentSubRegion()
      if true == IsInBigWorld then
        print("need foot print")
        return true
      end
    else
      print("need foot print")
      return true
    end
  end
  print("not need foot print")
  return false
end

function BP_PlayerCharacter_C:IsOpenNormalAim()
  if not IsValid(self.RangedWeapon) then
    return false
  end
  local AimLockStyle = self:GetWeaponAimLockStyle()
  if AimLockStyle and "FieldAim" == AimLockStyle then
    return true
  end
  return self.ChooseTargetFilter ~= nil and nil ~= self.LockTargetFilter
end

function BP_PlayerCharacter_C:HoldToRecovery()
  Battle(self):Recovery(self.Eid)
end

function BP_PlayerCharacter_C:CommonRecoveryImpl()
  self.Super.CommonRecoveryImpl(self)
  if IsClient(self) or IsStandAlone(self) then
    self:ResetForbidTag("Battle")
    self:RefreshClientSkillLogicComponents()
    self:OnRecoverDissolve()
  end
end

function BP_PlayerCharacter_C:Recovery(...)
  BP_PlayerCharacter_C.Super.Recovery(self, ...)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if nil ~= GameMode then
    GameMode:NotifyServerPlayerReborn(self.Eid)
  end
  if self:IsInRideMove() then
    self:ServerResourceDisableBattleMount(true)
  end
  if IsClient(self) or IsStandAlone(self) then
    self:UseSkill(Const.PlayerRecoverySkill, 0)
  end
end

function BP_PlayerCharacter_C:QuickRecovery(NotRecoverAttr)
  if self:IsInRideMove() then
    self:ServerResourceDisableBattleMount(true)
  end
  self.Super.QuickRecovery(self, NotRecoverAttr)
end

function BP_PlayerCharacter_C:OnRealEnterDying()
  self.Super.OnRealEnterDying(self)
  if not IsDedicatedServer(self) and self:IsMainPlayer() then
    self:ShowPlayerDeadUI()
    self:TryHideAllSkillUI()
    if self.TeammateUI then
      self.TeammateUI:OnDead()
    end
  end
end

function BP_PlayerCharacter_C:OnRealDie()
  DebugPrint("Tianyi@ Player real die, Eid = " .. self.Eid)
  if IsAuthority(self) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    GameMode:DungeonFinish_OnPlayerRealDead({
      self:GetController().AvatarEidStr
    })
  end
end

function BP_PlayerCharacter_C:OnLanded()
  if self:IsExistTimer("PlayDeadMontage") then
    self:RemoveTimer("PlayDeadMontage")
    self:PlayHitMontage("Die")
  end
  if not self:CharacterInTag("Shooting") and self.PlayerAnimInstance and self.PlayerAnimInstance.StartShoot then
    self.PlayerAnimInstance.StartShoot = false
    self.PlayerAnimInstance.FullBody = true
    self:ShouldEnableHandIk()
  end
  if self:CharacterInTag("GrabHit") then
    self:OnGrabHitLanded()
  end
end

function BP_PlayerCharacter_C:EnterDeadTag()
  self:AddForbidTag("Battle")
  self:TrackDeadInfo()
  local BattlePet = self:GetBattlePet()
  if not BattlePet then
    return
  end
  BattlePet:HideBattlePet("Dead", true)
end

function BP_PlayerCharacter_C:LeaveDeadTag()
  local BattlePet = self:GetBattlePet()
  if not BattlePet then
    return
  end
  BattlePet:HideBattlePet("Dead", false)
end

function BP_PlayerCharacter_C:EnterRecoveryTag()
  self:TrackRecoverInfo()
end

function BP_PlayerCharacter_C:GetLogMask()
  return _G.LogTag
end

function BP_PlayerCharacter_C:SetLogMask(MaskName)
  print("LogInfo", MaskName)
  _G.LogTag = MaskName
end

function BP_PlayerCharacter_C:SetLogMask(MaskName)
  print("LogInfo", MaskName)
  _G.LogTag = MaskName
end

function BP_PlayerCharacter_C:GetLogMask()
  return _G.LogTag
end

function BP_PlayerCharacter_C:ReceiveSound(SoundSourceLoc, Strength)
  self.Overridden.ReceiveSound(self, SoundSourceLoc, Strength)
end

function BP_PlayerCharacter_C:GetCharSpringArmWorldResultLoc()
  return self.CharSpringArmComponent.bWorldResultLoc
end

function BP_PlayerCharacter_C:GetNickName()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return "夜航主角名"
  end
  if GWorld:IsStandAlone() then
    return Avatar.Nickname
  end
  return self.PlayerState.PlayerName
end

function BP_PlayerCharacter_C:PickupFunctionDispatcher(UnitId, PickUpCount, Transform, CharacterEid, PickUpEid, bExtra)
  local Battle = Battle(self)
  local TargetCharacter = Battle:GetEntity(CharacterEid)
  local ItemInfo = DataMgr.Drop[UnitId]
  if ItemInfo then
    Battle:TriggerBattleEvent(BattleEventName.OnGetDrop, self, UnitId)
    if ItemInfo.UseEffectType then
      local FunctionName = "PickupTo" .. ItemInfo.UseEffectType
      if IsDedicatedServer(self) then
        if rawget(Const.SavePickupType, ItemInfo.UseEffectType) and not GWorld.bDebugServer then
          local GameMode = UE4.UGameplayStatics.GetGameMode(self)
          if GameMode:CheckServerDungeonEnable() then
            if not GameMode.EMGameState.PickupEid2ServerUniqueId:Find(PickUpEid) then
              DebugPrint("PickUpToSave Failure:", UnitId, PickUpCount, Transform, CharacterEid, PickUpEid, bExtra)
              return
            end
            GameMode.EMGameState.PickupEid2ServerUniqueId:Remove(PickUpEid)
          end
          local DSEntity = GWorld:GetDSEntity()
          if DSEntity then
            DSEntity:PickUpToSave(FunctionName, PickUpCount, ItemInfo, UnitId, Transform, CharacterEid, bExtra)
          end
        elseif ItemUtils:IsServerCreate(ItemInfo.DropId) and ItemInfo.IsPickShare then
          local GameMode = UE4.UGameplayStatics.GetGameMode(self)
          GameMode:PickUpForAllPlayers(FunctionName, PickUpCount, ItemInfo.UseParam, UnitId, Transform, PickUpEid, bExtra)
        else
          TargetCharacter[FunctionName](TargetCharacter, PickUpCount, ItemInfo.UseParam, UnitId, Transform, PickUpEid, bExtra)
        end
      else
        TargetCharacter[FunctionName](TargetCharacter, PickUpCount, ItemInfo.UseParam, UnitId, Transform, PickUpEid, bExtra)
      end
    end
  end
end

function BP_PlayerCharacter_C:SetDefaultWeapon()
  if not IsAuthority(self) then
    return
  end
  local Avatar = GWorld:GetAvatar()
  local UltraWeapon
  for id, _ in pairs(self.Weapons) do
    for _, tag in pairs(DataMgr.BattleWeapon[id].WeaponTag) do
      if "Ultra" == tag then
        UltraWeapon = id
      end
    end
  end
  self:ClearWeapon()
  local melee = self:AddWeapon(Avatar.Weapons[Avatar.MeleeWeapon].WeaponId)
  melee:UnBindWeaponFromHand()
  local ranged = self:AddWeapon(Avatar.Weapons[Avatar.RangedWeapon].WeaponId)
  ranged:ShouldHideWeapon(true, true)
  ranged:UnBindWeaponFromHand()
  if UltraWeapon then
    self:AddWeapon(UltraWeapon)
  end
  self:ChangeUsingWeaponByType("Melee")
end

function BP_PlayerCharacter_C:HideMonsterCapsule(IsEnable)
  local Entities = Battle(self):GetAllEntities()
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      ent.CapsuleComponent:SetHiddenInGame(IsEnable, false)
    end
  end
end

function BP_PlayerCharacter_C:ServerInteractiveMechanism(Id, PlayerId, NextStateId, InteractiveId, IsPlayer, OnlineInteractiveId)
  print(_G.LogTag, "lxz ServerInteractiveMechanism", Id, PlayerId)
  local Mechanism = Battle(self):GetEntity(Id)
  if IsPlayer then
    if Mechanism.CheckMontageInteractive then
      self:SetMechanismEid(Id, Mechanism:CheckMontageInteractive())
    else
      self:SetMechanismEid(Id, false)
    end
  end
  local InteractiveTag
  if Mechanism.CombatStateChangeComponent then
    if -1 ~= OnlineInteractiveId then
      Mechanism.RegionOnlineInteractiveMessage:Add(self.Eid, OnlineInteractiveId)
    end
    print(_G.LogTag, "lxz ServerInteractiveMechanism222", PlayerId, NextStateId)
    Mechanism:ChangeState("Interactive", PlayerId, NextStateId)
  else
    if Mechanism:CharacterInTag("Defeated") then
      Mechanism:Penalize(PlayerId)
    else
      Mechanism:OpenMechanism(PlayerId)
    end
    if Mechanism.InteractiveComponent then
      InteractiveTag = Mechanism.InteractiveComponent.InteractiveTag
    else
      InteractiveTag = Mechanism.InteractiveTag
    end
    self:SetCharacterTag(InteractiveTag)
  end
end

function BP_PlayerCharacter_C:ServerDeInteractiveMechanism(Id, PlayerId, IsSuccess, ReasonId, NextStateId, IsPlayer, OnlineInteractiveId)
  print(_G.LogTag, "lxz ServerDeInteractiveMechanism", PlayerId)
  local Mechanism = Battle(self):GetEntity(Id)
  if not Mechanism or not Mechanism.OpenMechanism then
    return
  end
  if IsPlayer then
    if Mechanism.CheckMontageInteractive then
      self:SetMechanismEid(0, Mechanism:CheckMontageInteractive())
    else
      self:SetMechanismEid(0, false)
    end
  end
  if nil == ReasonId or ReasonId ~= Const.ForceEndInteractive then
    print(_G.LogTag, "lxz ServerDeInteractiveMechanism2222", PlayerId)
    Mechanism:CloseMechanism(PlayerId, IsSuccess)
  else
    Mechanism:ForceCloseMechanism(PlayerId, IsSuccess)
  end
  if -1 ~= OnlineInteractiveId then
    Mechanism.RegionOnlineInteractiveMessage:Remove(self.Eid)
  end
end

function BP_PlayerCharacter_C:LeaveInteractiveTag(NewTag)
  if "Idle" ~= NewTag and 0 ~= self.MechanismEid then
    local Mechanism = Battle(self):GetEntity(self.MechanismEid)
    if Mechanism then
      local InteractiveComponent = Mechanism:GetComponentByClass(UChestInteractiveComponent:StaticClass())
      if InteractiveComponent then
        InteractiveComponent:ForceEndInteractive(self, true, Const.ForceEndInteractive)
      end
    end
  end
end

function BP_PlayerCharacter_C:LeaveSeatingTag(NewTag)
  self:LeaveInteractiveTag(NewTag)
  self.CapsuleComponent:SetCollisionResponseToChannel(ECollisionChannel.ECC_WorldStatic, ECollisionResponse.ECR_Block)
end

do
  local SLIDE_ACCEL_BUFF_ID = 64
  local SLIDE_BUFF_DECAY_TIMER = "SlideBuffLayerDecay"
  local SLIDE_ACCEL_FX_NAME = "Slide_Acceleration_Wind"
  local SLIDE_ACCEL_FX_PATH = "/Game/Asset/Effect/Niagara/GamePlay/Railway/NS_Railway_wind_002.NS_Railway_wind_002"
  
  function BP_PlayerCharacter_C:RefreshSlideAccelerationFX()
    if IsDedicatedServer(self) or not IsValid(self.FXComponent) then
      return
    end
    local IsPlaying = self.FXComponent:IsFXPlay_Level(SLIDE_ACCEL_FX_NAME)
    if self.SlideSpeedStateActive and not self.SlideSpeedPaused and self.SlideBuffLayer > 0 and self.SlideSpeedPhase == "Accelerating" and self.SlideCurrentSpeed < self.SlideTargetSpeed then
      if not IsPlaying and IsValid(self.Mesh) then
        self.FXComponent:SpawnFXAttached_Level(SLIDE_ACCEL_FX_PATH, SLIDE_ACCEL_FX_NAME, self.Mesh, "Root_Effect", FVector(0, 0, 0), FRotator(0, 0, 0), FVector(1, 1, 1), EAttachLocation.KeepRelativeOffset, true)
        self.SlideAccelerationFXDeadTime = nil
      end
      return
    end
    if IsPlaying and not self.SlideAccelerationFXDeadTime then
      self.FXComponent:SetFXBoolParam_Level(SLIDE_ACCEL_FX_NAME, "DeadTime", true)
      self.FXComponent:StopFX_Level(SLIDE_ACCEL_FX_NAME, false)
      self.SlideAccelerationFXDeadTime = true
    elseif not IsPlaying then
      self.SlideAccelerationFXDeadTime = nil
    end
  end
  
  function BP_PlayerCharacter_C:BindSlideAccelerationBuff()
    if self.SlideBuffBound or not self.BuffManager then
      return
    end
    self.SlideBuffAddedDelegate = {
      self,
      self.OnSlideAccelerationBuffChanged
    }
    self.SlideBuffRemovedDelegate = {
      self,
      self.OnSlideAccelerationBuffRemoved
    }
    self.SlideBuffRefreshedDelegate = {
      self,
      self.OnSlideAccelerationBuffChanged
    }
    self.BuffManager:BP_BindOnBuffAdded(SLIDE_ACCEL_BUFF_ID, self.SlideBuffAddedDelegate)
    self.BuffManager:BP_BindOnBuffRemoved(SLIDE_ACCEL_BUFF_ID, self.SlideBuffRemovedDelegate)
    self.BuffManager:BP_BindOnBuffRefreshed(SLIDE_ACCEL_BUFF_ID, self.SlideBuffRefreshedDelegate)
    self.SlideBuffBound = true
  end
  
  function BP_PlayerCharacter_C:UnbindSlideAccelerationBuff()
    if not self.SlideBuffBound or not self.BuffManager then
      return
    end
    self.BuffManager:BP_UnbindOnBuffAdded(SLIDE_ACCEL_BUFF_ID, self.SlideBuffAddedDelegate)
    self.BuffManager:BP_UnbindOnBuffRemoved(SLIDE_ACCEL_BUFF_ID, self.SlideBuffRemovedDelegate)
    self.BuffManager:BP_UnbindOnBuffRefreshed(SLIDE_ACCEL_BUFF_ID, self.SlideBuffRefreshedDelegate)
    self.SlideBuffAddedDelegate = nil
    self.SlideBuffRemovedDelegate = nil
    self.SlideBuffRefreshedDelegate = nil
    self.SlideBuffBound = false
  end
  
  function BP_PlayerCharacter_C:BeginSlideSpeedState(BaseSpeed, AccTime)
    self:UnbindSlideAccelerationBuff()
    self.SlideSpeedStateActive = true
    self.SlideBaseSpeed = BaseSpeed
    self.SlideTargetSpeed = BaseSpeed
    self.SlideBuffValue = 1.0
    self.SlideBuffLayer = 0
    self.SlideAcceleration = math.abs(DataMgr.MovementParams.Acceleration.ParamValue or 500)
    self.SlideDeceleration = math.abs(DataMgr.MovementParams.Deceleration.ParamValue or -500)
    self.SlideAccelerationUnitTime = DataMgr.MovementParams.AccelerationUnitTime.ParamValue or 1
    self.SlideEntryAccTime = AccTime or 0
    self.SlideUsingEntryAcceleration = self.SlideEntryAccTime > 0
    self.SlideCurrentSpeed = self.SlideUsingEntryAcceleration and 0 or BaseSpeed
    self.SlideSpeedPhase = self.SlideUsingEntryAcceleration and "Accelerating" or "Cruising"
    self.SlideMovingRate = BaseSpeed > 0 and self.SlideCurrentSpeed / BaseSpeed or 0
    self:BindSlideAccelerationBuff()
  end
  
  function BP_PlayerCharacter_C:StopSlideBuffDecay()
    self:RemoveTimer(SLIDE_BUFF_DECAY_TIMER)
  end
  
  function BP_PlayerCharacter_C:StartSlideBuffDecay()
    if not IsAuthority(self) or self.SlideSpeedPaused or self.SlideBuffDecayPaused or self.SlideBuffLayer <= 0 or self:IsExistTimer(SLIDE_BUFF_DECAY_TIMER) then
      return
    end
    self:AddTimer(math.max(self.SlideAccelerationUnitTime, 0.01), function()
      if not self.SlideSpeedStateActive or self.SlideSpeedPaused then
        self:StopSlideBuffDecay()
        return
      end
      local Buff = self.BuffManager and self.BuffManager:FindBuffById(SLIDE_ACCEL_BUFF_ID, 0, false)
      if Buff then
        self:ReduceBuffLayer(self, SLIDE_ACCEL_BUFF_ID, 1, false)
      else
        self:StopSlideBuffDecay()
      end
    end, true, 0, SLIDE_BUFF_DECAY_TIMER)
  end
  
  function BP_PlayerCharacter_C:PauseSlideBuffDecay()
    self.SlideBuffDecayPaused = true
    if self:IsExistTimer(SLIDE_BUFF_DECAY_TIMER) then
      self:PauseTimer(SLIDE_BUFF_DECAY_TIMER)
    end
  end
  
  function BP_PlayerCharacter_C:ResumeSlideBuffDecay()
    self.SlideBuffDecayPaused = false
    if self:IsExistTimer(SLIDE_BUFF_DECAY_TIMER) then
      self:UnPauseTimer(SLIDE_BUFF_DECAY_TIMER)
    else
      self:StartSlideBuffDecay()
    end
  end
  
  function BP_PlayerCharacter_C:RefreshSlideSpeedPhase()
    local Delta = self.SlideTargetSpeed - self.SlideCurrentSpeed
    if math.abs(Delta) <= 0.01 then
      self.SlideCurrentSpeed = self.SlideTargetSpeed
      self.SlideSpeedPhase = "Cruising"
    else
      self.SlideSpeedPhase = Delta > 0 and "Accelerating" or "Decelerating"
    end
  end
  
  function BP_PlayerCharacter_C:RefreshSlideBaseSpeed(BaseSpeed)
    if not self.SlideSpeedStateActive or self.SlideBaseSpeed == BaseSpeed then
      return
    end
    self.SlideBaseSpeed = BaseSpeed
    self.SlideTargetSpeed = BaseSpeed * (self.SlideBuffLayer > 0 and self.SlideBuffValue or 1.0)
    self:RefreshSlideSpeedPhase()
  end
  
  function BP_PlayerCharacter_C:OnSlideAccelerationBuffChanged(Buff)
    if not self.SlideSpeedStateActive or not Buff then
      return
    end
    self.SlideBuffLayer = Buff.Layer or 0
    self.SlideBuffValue = Buff.Value or 1.0
    self.SlideUsingEntryAcceleration = false
    self.SlideTargetSpeed = self.SlideBaseSpeed * self.SlideBuffValue
    self:RefreshSlideSpeedPhase()
    self:StartSlideBuffDecay()
  end
  
  function BP_PlayerCharacter_C:OnSlideAccelerationBuffRemoved(Buff, RemovedReason)
    if not self.SlideSpeedStateActive then
      return
    end
    self.SlideBuffLayer = 0
    self.SlideBuffValue = 1.0
    self.SlideUsingEntryAcceleration = false
    self.SlideTargetSpeed = self.SlideBaseSpeed
    self:StopSlideBuffDecay()
    self:RefreshSlideSpeedPhase()
  end
  
  function BP_PlayerCharacter_C:AddSlideAccelerationBuff(Rate, BuffLayer)
    if not self.SlideSpeedStateActive or not IsAuthority(self) then
      return false
    end
    local Layer = math.max(math.floor(tonumber(BuffLayer) or 0), 1)
    Battle(self):AddBuffToTarget(self, self, SLIDE_ACCEL_BUFF_ID, -1, 1 + (tonumber(Rate) or 0), nil, Layer)
    return true
  end
  
  function BP_PlayerCharacter_C:UpdateSlideSpeedState(DeltaSeconds, BaseSpeed)
    if not self.SlideSpeedStateActive or self.SlideSpeedPaused then
      return
    end
    self:RefreshSlideBaseSpeed(BaseSpeed)
    if self.SlideSpeedPhase == "Accelerating" then
      local Acceleration = self.SlideUsingEntryAcceleration and (self.SlideEntryAccTime > 0 and self.SlideBaseSpeed / self.SlideEntryAccTime or self.SlideTargetSpeed) or self.SlideAcceleration
      self.SlideCurrentSpeed = math.min(self.SlideCurrentSpeed + Acceleration * DeltaSeconds, self.SlideTargetSpeed)
    elseif self.SlideSpeedPhase == "Decelerating" then
      self.SlideCurrentSpeed = math.max(self.SlideCurrentSpeed - self.SlideDeceleration * DeltaSeconds, self.SlideTargetSpeed)
    end
    if math.abs(self.SlideTargetSpeed - self.SlideCurrentSpeed) <= 0.01 and self.SlideSpeedPhase ~= "Cruising" then
      self.SlideUsingEntryAcceleration = false
      self:RefreshSlideSpeedPhase()
    end
    self:RefreshSlideAccelerationFX()
    self.SlideMovingRate = self.SlideBaseSpeed > 0 and self.SlideCurrentSpeed / self.SlideBaseSpeed or 0
  end
  
  function BP_PlayerCharacter_C:PauseSlideSpeedForTurn()
    self.SlideSpeedPaused = true
    self:PauseSlideBuffDecay()
    self:RefreshSlideAccelerationFX()
  end
  
  function BP_PlayerCharacter_C:ResumeSlideSpeedAfterTurn(BaseSpeed)
    if not self.SlideSpeedStateActive then
      return
    end
    self.SlideSpeedPaused = false
    self.SlideUsingEntryAcceleration = false
    self.SlideBaseSpeed = BaseSpeed
    self.SlideCurrentSpeed = 0
    self.SlideTargetSpeed = BaseSpeed * (self.SlideBuffLayer > 0 and self.SlideBuffValue or 1.0)
    self:RefreshSlideSpeedPhase()
    self:ResumeSlideBuffDecay()
  end
  
  function BP_PlayerCharacter_C:RestoreSlideCameraState()
    local Controller = self:GetController()
    if Controller then
      Controller:RemoveDisableRotationInputTag("SlideSplineTurn")
      local CameraManager = Controller.PlayerCameraManager
      if CameraManager then
        local bYawClamped = CameraManager.ViewYawMax - CameraManager.ViewYawMin < SLIDE_CLAMPED_YAW_RANGE
        if self.SlideCameraOriginalViewYawMin ~= nil then
          CameraManager.ViewYawMin = self.SlideCameraOriginalViewYawMin
          CameraManager.ViewYawMax = self.SlideCameraOriginalViewYawMax
          CameraManager.ViewPitchMin = self.SlideCameraOriginalViewPitchMin
          CameraManager.ViewPitchMax = self.SlideCameraOriginalViewPitchMax
        elseif self.SlideCameraActive and bYawClamped then
          CameraManager.ViewYawMin = SLIDE_DEFAULT_VIEW_YAW_MIN
          CameraManager.ViewYawMax = SLIDE_DEFAULT_VIEW_YAW_MAX
        end
      end
    end
    if (self.SlideCameraLerping or self.SlideCameraActive) and self.CameraRotationComponent then
      self.CameraRotationComponent:StopControlRotationLerp()
    end
    self.SlideCameraActive = nil
    self.SlideCameraLerping = nil
    self.SlideCameraBaseRotation = nil
    self.SlideCameraOriginalViewYawMin = nil
    self.SlideCameraOriginalViewYawMax = nil
    self.SlideCameraOriginalViewPitchMin = nil
    self.SlideCameraOriginalViewPitchMax = nil
  end
  
  function BP_PlayerCharacter_C:ClearSlideSpeedState()
    if not self.SlideSpeedStateActive then
      return
    end
    self:StopSlideBuffDecay()
    if IsAuthority(self) and self.BuffManager then
      local Buff = self.BuffManager:FindBuffById(SLIDE_ACCEL_BUFF_ID, 0, false)
      if Buff then
        self:ReduceBuffLayer(self, SLIDE_ACCEL_BUFF_ID, Buff.Layer or 1, false)
      end
    end
    self:UnbindSlideAccelerationBuff()
    self.SlideSpeedStateActive = nil
    self.SlideSpeedPaused = nil
    self.SlideBuffDecayPaused = nil
    self.SlideBaseSpeed = nil
    self.SlideCurrentSpeed = nil
    self.SlideTargetSpeed = nil
    self.SlideSpeedPhase = nil
    self.SlideBuffLayer = nil
    self.SlideBuffValue = nil
    self.SlideMovingRate = nil
    self:RefreshSlideAccelerationFX()
  end
end

local function IsLocalSlidePlayer(Player)
  return Player:IsMainPlayer()
end

function BP_PlayerCharacter_C:PlaySlideHookStartSound()
  if not IsLocalSlidePlayer(self) then
    return
  end
  AudioManager(self):PlayFMODSound(self, nil, SLIDE_HOOK_START_SOUND_PATH, SLIDE_HOOK_START_SOUND_KEY, nil, nil, true, false, nil, true)
end

function BP_PlayerCharacter_C:PlaySlideHookEndSound()
  if not IsLocalSlidePlayer(self) then
    return
  end
  AudioManager(self):PlayNormalSound(self, nil, SLIDE_HOOK_END_SOUND_PATH, SLIDE_HOOK_END_SOUND_KEY, false)
end

function BP_PlayerCharacter_C:TryEnterSlideMech()
  if self.IsFlyingToSlideMech then
    return
  end
  if self.IsInSlideMech and self.CurSlideMechEid > 0 then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return
  end
  local SlideMechMap = GameState.SlideMechanismMap:ToTable()
  for Eid, SlideMech in pairs(SlideMechMap) do
    if IsValid(SlideMech) and SlideMech.bProximityPromptShowing then
      if SlideMech.CanInteractive == false then
        SlideMech:HideSlidePrompt()
        break
      end
      DebugPrint("TryEnterSlideMech proximity ", SlideMech.Eid, SlideMech:GetName())
      local Controller = self:GetController()
      if Controller then
        local ControlRotation = Controller:GetControlRotation()
        SlideMech.CachedPlayerForward = UE4.UKismetMathLibrary.GetForwardVector(ControlRotation)
      end
      SlideMech:HideSlidePrompt()
      SlideMech:PlayerFirstEnterSlideMech(self)
      return
    end
  end
end

function BP_PlayerCharacter_C:StartSlideMechFromPoint_Lua(TargetSlide, StartProgress, bForward, bUseAttachAnimation)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not (GameState and TargetSlide.Length) or TargetSlide.Length <= 0 or not TargetSlide.Eid then
    return false
  end
  local RegisteredSlide = GameState.SlideMechanismMap:FindRef(TargetSlide.Eid)
  if RegisteredSlide ~= TargetSlide then
    return false
  end
  local OldSlideEid = self.CurSlideMechEid > 0 and self.CurSlideMechEid or self.SlideMechEid
  local OldSlide = OldSlideEid and GameState.SlideMechanismMap:FindRef(OldSlideEid) or nil
  if self.IsFlyingToSlideMech then
    self:StopMontage()
    if self.IsFlyingToSlideMech then
      self:CleanUpSlideMechEnter()
    end
  end
  if IsValid(OldSlide) and OldSlide.CurPlayer == self then
    OldSlide:ForceReleaseForFlow()
  end
  if IsValid(TargetSlide.CurPlayer) then
    TargetSlide:ForceReleaseForFlow()
  end
  TargetSlide:StopProximityCheck()
  TargetSlide.CachedEntryProgress = StartProgress
  TargetSlide.CachedEntryDistance = StartProgress * TargetSlide.Length
  TargetSlide.CachedEntryMoveDirection = bForward and 1 or -1
  if bUseAttachAnimation then
    TargetSlide:PlayerFirstEnterSlideMech(self)
  else
    self.SlideMechEid = TargetSlide.Eid
    self:ChangeToMasterSlideMech()
    TargetSlide:OnSlideSplineCharacterReady()
    self:FirstInSlideMech()
  end
  return true
end

function BP_PlayerCharacter_C:ApplySlideMechFlyCollision()
  self:SetCollisionType("CapsuleComponent", "MonsterPawn", ECollisionResponse.ECR_Overlap, false)
  self:SetCollisionType("CapsuleComponent", "WorldStatic", ECollisionResponse.ECR_Overlap, false)
end

function BP_PlayerCharacter_C:RestoreSlideMechFlyCollision()
  self:SetCollisionType("CapsuleComponent", "MonsterPawn", ECollisionResponse.ECR_Block, false)
  self:SetCollisionType("CapsuleComponent", "WorldStatic", ECollisionResponse.ECR_Block, false)
end

function BP_PlayerCharacter_C:BeginEnterSlideMech(MechEid)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return
  end
  local SlideMech = GameState.SlideMechanismMap:FindRef(MechEid)
  if not IsValid(SlideMech) then
    DebugPrint("BeginEnterSlideMech: SlideMech not found, Eid:", MechEid)
    return
  end
  local SplineComp = SlideMech.Spline
  if not IsValid(SplineComp) then
    DebugPrint("BeginEnterSlideMech: SplineComponent not found on SlideMech")
    return
  end
  local SplineStartLocation
  if SlideMech.CachedEntryDistance then
    local EntryLoc = SplineComp:GetLocationAtDistanceAlongSpline(SlideMech.CachedEntryDistance, ESplineCoordinateSpace.World)
    SplineStartLocation = SlideMech:GetClosedTransformInSpline(EntryLoc)
  else
    local OriginLoc = SplineComp:GetLocationAtSplinePoint(0, ESplineCoordinateSpace.World)
    SplineStartLocation = SlideMech:GetClosedTransformInSpline(OriginLoc)
  end
  self.SlideMechEid = MechEid
  local PlayerLocation = self:K2_GetActorLocation()
  local Direction = SplineStartLocation - PlayerLocation
  if Direction:Size() > 1.0 then
    local LookAtRotation = UE4.UKismetMathLibrary.FindLookAtRotation(PlayerLocation, SplineStartLocation)
    local PlayerRotation = self:K2_GetActorRotation()
    local TargetRotation = FRotator(PlayerRotation.Pitch, LookAtRotation.Yaw, PlayerRotation.Roll)
    self:K2_SetActorRotation(TargetRotation, false)
    local Controller = self:GetController()
    if Controller then
      local ControlRotation = Controller:GetControlRotation()
      Controller:SetControlRotation(FRotator(ControlRotation.Pitch, LookAtRotation.Yaw, ControlRotation.Roll))
    end
  end
  local MoveSpeed = DataMgr.MovementParams.FlySpeed and DataMgr.MovementParams.FlySpeed.ParamValue or 500
  local FlySpeedAccTime = DataMgr.MovementParams.FlySpeedAccTime and DataMgr.MovementParams.FlySpeedAccTime.ParamValue or 0.0
  local MoveTickInterval = 0.01
  local AllCallback = {
    OnNotifyBegin = function()
      DebugPrint("zwkkk OnNotifyBegin")
      self:StartMoveToSplineOrigin(SplineStartLocation, MoveSpeed, MoveTickInterval, FlySpeedAccTime)
    end,
    OnInterrupted = function()
      self:CleanUpSlideMechEnter()
    end,
    OnCompleted = function()
      self.bSlideMechEnterMontagePlaying = false
    end,
    OnBlendOut = function()
      if self.IsInSlideMech then
        self.bSlideMechEnterMontagePlaying = false
      end
    end
  }
  self:ChangeToMasterSlideMech()
  self:SetVector("Hook_TargetLocation", SplineStartLocation)
  self:PlaySlideHookStartSound()
  SlideMech:OnSlideSplineCharacterReady()
  self.IsFlyingToSlideMech = true
  self.bSlideMechEnterMontagePlaying = true
  self:ForbidSkillsInHooking(true)
  self:DisableBattleWheel()
  self:AddForbidTag("SlideMech")
  self:ApplySlideMechFlyCollision()
  self:PlayActionMontage("Interactive/MechInteractive", "Interactive_SlideSpline_Hook_Montage", AllCallback)
  self:ChangeGravityUseAnim(true, 1.0E-4, false, true, false)
  self:AddTimer(0.001, function()
    self:CheckAnimGravityScale()
  end, true, 0, "SlideMechGravity")
end

function BP_PlayerCharacter_C:StartMoveToSplineOrigin(TargetLocation, MoveSpeed, TickInterval, AccTime)
  self:RemoveTimer("SlideMechMoveToSpline")
  local AnimInstance = self.Mesh:GetAnimInstance()
  if AnimInstance then
    AnimInstance:Montage_JumpToSection("Loop")
  end
  AccTime = AccTime or 0.0
  local FlyElapsed = 0.0
  self.SlideMechMoveTimer = self:AddTimer(TickInterval, function()
    local CurrentLocation = self:K2_GetActorLocation()
    local Delta = TargetLocation - CurrentLocation
    local Distance = Delta:Size()
    FlyElapsed = FlyElapsed + TickInterval
    local CurSpeed
    if AccTime <= 0.0 or FlyElapsed >= AccTime then
      CurSpeed = MoveSpeed
    else
      CurSpeed = MoveSpeed * (FlyElapsed / AccTime)
    end
    local StepDistance = CurSpeed * TickInterval
    DebugPrint("zwk CurSpeed ", CurSpeed)
    if Distance <= 40.0 then
      self:K2_SetActorLocation(TargetLocation, false, nil, false)
      self:RemoveTimer("SlideMechMoveToSpline")
      self.SlideMechMoveTimer = nil
      local AnimInstance = self.Mesh:GetAnimInstance()
      if AnimInstance then
        AnimInstance:Montage_JumpToSection("End")
        self:OnSlideMechEnterCompleted()
      end
    else
      local Direction = Delta
      Direction:Normalize()
      local NewLocation = CurrentLocation + Direction * StepDistance
      self:K2_SetActorLocation(NewLocation, false, nil, false)
    end
  end, true, 0, "SlideMechMoveToSpline")
end

function BP_PlayerCharacter_C:CleanUpSlideMechEnter()
  if self.SlideMechMoveTimer then
    self:RemoveTimer("SlideMechMoveToSpline")
    self.SlideMechMoveTimer = nil
  end
  self.IsFlyingToSlideMech = false
  self.bSlideMechEnterMontagePlaying = false
  self:ForbidSkillsInHooking(false)
  self:EnableBattleWheel()
  self:MinusForbidTag("SlideMech")
  self:RestoreSlideMechFlyCollision()
  self:ChangeGravityUseAnim(false, 0.0)
  self:RemoveTimer("SlideMechGravity")
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  local SlideMech = GameState and GameState.SlideMechanismMap:FindRef(self.SlideMechEid) or nil
  if IsValid(SlideMech) and SlideMech.CachedEntryMoveDirection then
    SlideMech.CachedEntryDistance = nil
    SlideMech.CachedEntryProgress = nil
    SlideMech.CachedEntryMoveDirection = nil
  end
end

function BP_PlayerCharacter_C:OnSlideMechEnterCompleted()
  DebugPrint("SlideMech Enter Completed, start sliding along spline")
  self:PlaySlideHookEndSound()
  if self.SlideMechMoveTimer then
    self:RemoveTimer("SlideMechMoveToSpline")
    self.SlideMechMoveTimer = nil
  end
  self.IsFlyingToSlideMech = false
  self:ForbidSkillsInHooking(false)
  self:EnableBattleWheel()
  self:MinusForbidTag("SlideMech")
  self:RestoreSlideMechFlyCollision()
  self:ChangeGravityUseAnim(false, 0.0)
  self:RemoveTimer("SlideMechGravity")
  self:FirstInSlideMech()
end

function BP_PlayerCharacter_C:ChangeToMasterSlideMech()
  local ChangeToRoleId = 11101
  local Avatar = GWorld:GetAvatar()
  local SavedQuestRoleID = self.AvatarQuestRoleID or 0
  self:RecoverBanSkills()
  if Avatar then
    local RegionId = Avatar:GetCurrentRegionId()
    local PlayerIdentity = RegionId and DataMgr.SubRegion[RegionId] and DataMgr.SubRegion[RegionId].SwitchPlayer or nil
    local bIsEX = type(PlayerIdentity) == "string" and string.find(PlayerIdentity, "EXPlayer", 1, true) ~= nil
    local MasterGender = bIsEX and Avatar.WeitaSex or Avatar.Sex
    if nil == MasterGender then
      MasterGender = 1
    end
    if bIsEX then
      ChangeToRoleId = 0 == MasterGender and 11401 or 11301
    else
      ChangeToRoleId = 0 == MasterGender and 11201 or 11101
    end
    DebugPrint("ChangeToMasterSlideMech WeitaSex:", Avatar.WeitaSex, "Sex:", Avatar.Sex, "RegionId:", RegionId, "PlayerIdentity:", PlayerIdentity, "bIsEX:", bIsEX, "MasterGender:", MasterGender, "ChangeToRoleId:", ChangeToRoleId, "PreRoleId=", self.CurrentRoleId, "PreQuestRoleID=", SavedQuestRoleID, "PreLevel=", self:GetAttr("Level"), "PreSkinId=", self.CurrentSkinId)
  else
    DebugPrint("ChangeToMasterSlideMech Avatar is nil")
  end
  local AvatarInfo
  local RoleInfo = DataMgr.QuestRoleInfo[ChangeToRoleId]
  if RoleInfo then
    AvatarInfo = AvatarUtils:GetBattleInfoByQuestRoleId(ChangeToRoleId, Avatar)
  end
  if AvatarInfo and AvatarInfo.RoleInfo then
    if AvatarInfo.RoleInfo then
      AvatarInfo.RoleInfo.AvatarQuestRoleID = SavedQuestRoleID
    end
    self:ChangeRole(nil, AvatarInfo)
  else
    self:ChangeRole(ChangeToRoleId)
  end
  self.AvatarQuestRoleID = SavedQuestRoleID
  self.AvatarSlideRoleID = ChangeToRoleId
  if self.RangedWeapon and 0 == self.RangedWeapon:GetAttr("MagazineBulletNum") then
    self.RangedWeapon:SetWeaponState("NoBullet", true)
  end
  EventManager:FireEvent(EventID.OnSwitchRole)
end

function BP_PlayerCharacter_C:NotifySlideMechHUDStateChanged(IsInSlideMech, Reason, SlideMechEid)
  EventManager:FireEvent(EventID.OnSlideMechStateChanged, true == IsInSlideMech, self, SlideMechEid or 0, Reason)
end

function BP_PlayerCharacter_C:ClearSlideMechGameplayFlags()
  self.InSlideMechTurning = false
  self.IsSwitchingSlideMech = false
  self.bSlideMechEnterMontagePlaying = false
  if self.InSlideMechJump and self.OnSlideMechJumpEnd then
    self:OnSlideMechJumpEnd()
  else
    self.InSlideMechJump = false
  end
  if self.InSlideMechSlide and self.OnSlideMechSlideEnd then
    self:OnSlideMechSlideEnd()
  else
    self.InSlideMechSlide = false
  end
  if self.PlayerAnimInstance then
    self.PlayerAnimInstance.InSlideMechTurn = false
    self.PlayerAnimInstance.IsSwitchingSlideMech = false
    self.PlayerAnimInstance.InSlideMechSlide = false
    self.PlayerAnimInstance.InSlideMechJump = false
    if self.PlayerAnimInstance.SlideMechReJump ~= nil then
      self.PlayerAnimInstance.SlideMechReJump = false
    end
    if nil ~= self.PlayerAnimInstance.SlideMechReSideJump then
      self.PlayerAnimInstance.SlideMechReSideJump = false
    end
  end
  if self.SetHoldCrouch then
    self:SetHoldCrouch(false)
  end
  local Controller = self:GetController()
  if Controller and Controller.ResetIgnoreMoveInput then
    Controller:ResetIgnoreMoveInput()
  end
end

function BP_PlayerCharacter_C:ChangeBackToHeroSlideMech(bForceDead)
  local LastSlideMechEid = self.CurSlideMechEid or self.SlideMechEid or 0
  self:ClearSlideSpeedState()
  self:RestoreSlideCameraState()
  self:ClearSlideMechGameplayFlags()
  self.SlideMechEid = 0
  self.CurSlideMechEid = 0
  self.IsInSlideMech = false
  self.bSlideMechEnterMontagePlaying = false
  self:NotifySlideMechHUDStateChanged(false, "ChangeBackToHeroSlideMech", LastSlideMechEid)
  local QuestRoleID = self.AvatarQuestRoleID
  if not QuestRoleID or 0 == QuestRoleID then
    QuestRoleID = 0
  end
  self.AvatarSlideRoleID = 0
  local Avatar = GWorld:GetAvatar()
  if nil == Avatar then
    self:ChangeRole(Const.DefaultRoleID)
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if IsValid(GameMode) then
    GameMode:SwitchToQuestRole(QuestRoleID, false, bForceDead)
  end
end

function BP_PlayerCharacter_C:FirstInSlideMech()
  self.CharacterMovement:SetMovementMode(UE4.EMovementMode.MOVE_Flying)
  if self.SlideMechEid then
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    if GameState then
      local SlideMech = GameState.SlideMechanismMap:FindRef(self.SlideMechEid)
      if IsValid(SlideMech) then
        self:BeginSlideSpeedState(SlideMech.Speed, SlideMech.AccTime)
        local EntryProgress = SlideMech.CachedEntryProgress
        local EntryMoveDirection = SlideMech.CachedEntryMoveDirection
        if EntryProgress then
          SlideMech.CachedEntryProgress = nil
          SlideMech.CachedEntryDistance = nil
        end
        SlideMech.CachedEntryMoveDirection = nil
        if EntryMoveDirection then
          SlideMech.MoveDirection = EntryMoveDirection
          SlideMech.CachedPlayerForward = nil
        elseif not SlideMech.AllowTurn then
          SlideMech.MoveDirection = SlideMech:GetConfiguredMoveDirection()
          SlideMech.CachedPlayerForward = nil
        elseif SlideMech.CachedPlayerForward then
          local EntryDist = (EntryProgress or 0) * SlideMech.Length
          local Tangent = SlideMech.Spline:GetDirectionAtDistanceAlongSpline(EntryDist, ESplineCoordinateSpace.World)
          local Dot = SlideMech.CachedPlayerForward:Dot(Tangent)
          SlideMech.MoveDirection = Dot >= 0 and 1 or -1
          SlideMech.CachedPlayerForward = nil
        else
          SlideMech.MoveDirection = SlideMech:GetConfiguredMoveDirection()
          SlideMech.CachedPlayerForward = nil
        end
        SlideMech:RealFirstInSlideMech(self)
        if EntryProgress then
          SlideMech.Progress = EntryProgress
          SlideMech:MoveWithSpline(0, self, true)
        end
        SlideMech:BeginSlideSplineMove(true)
        self:NotifySlideMechHUDStateChanged(true, "FirstInSlideMech", self.CurSlideMechEid or self.SlideMechEid or 0)
      end
    end
  end
end

function BP_PlayerCharacter_C:GetCurrentSlideMech()
  local Eid = self.CurSlideMechEid and self.CurSlideMechEid > 0 and self.CurSlideMechEid or self.SlideMechEid
  if not Eid or Eid <= 0 then
    return nil
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState or not GameState.SlideMechanismMap then
    return nil
  end
  local SlideMech = GameState.SlideMechanismMap:FindRef(Eid)
  if IsValid(SlideMech) then
    return SlideMech
  end
  return nil
end

function BP_PlayerCharacter_C:IsInSlideMechChangeOrTurnJump()
  if not self.IsInSlideMech then
    return false
  end
  if self.IsSwitchingSlideMech or self.InSlideMechTurning then
    return true
  end
  local Anim = self.PlayerAnimInstance
  if not Anim then
    return false
  end
  if Anim.IsSwitchingSlideMech or Anim.InSlideMechTurn then
    return true
  end
  if Anim.GetCurrentStateNameByStateMachineName then
    local StateName = Anim:GetCurrentStateNameByStateMachineName("Locomotion")
    if "SideJump" == StateName or "ReSideJump" == StateName or "Turn" == StateName then
      return true
    end
  end
  return false
end

function BP_PlayerCharacter_C:BlockUseSkillInSlideMechChangeOrTurnJump_Lua(SkillId)
  return self:IsInSlideMechChangeOrTurnJump() and not self:CheckCanSkillCancel(SkillId)
end

function BP_PlayerCharacter_C:TryLeaveSlideMech()
  if self.IsFlyingToSlideMech then
    return
  end
  if not self.IsInSlideMech then
    return
  end
  if self.CurSlideMechEid <= 0 then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return
  end
  local SlideMech = GameState.SlideMechanismMap:FindRef(self.CurSlideMechEid)
  if not IsValid(SlideMech) then
    return
  end
  if not SlideMech.CanExit then
    return
  end
  SlideMech:LeaveSlideMechanism(false)
end

function BP_PlayerCharacter_C:TryReleaseSlideMechOnDead(KillMineRoleEid, KillMineSkillId, DeathReason)
  local bOnSlide = self.IsInSlideMech or self.CurSlideMechEid and self.CurSlideMechEid > 0 or self.SlideMechEid and self.SlideMechEid > 0 or self.IsFlyingToSlideMech
  if not bOnSlide then
    return false
  end
  local SlideMech = self:GetCurrentSlideMech()
  if self.IsFlyingToSlideMech then
    self:CleanUpSlideMechEnter()
  end
  if IsValid(SlideMech) then
    SlideMech:ForceReleaseForFlow(true)
  end
  if self.IsInSlideMech or self.SlideMechEid and self.SlideMechEid > 0 or self.CurSlideMechEid and self.CurSlideMechEid > 0 then
    self:ChangeBackToHeroSlideMech(true)
  end
  self:SetAttr("Hp", 0)
  if self.CalcHpPercent then
    self:CalcHpPercent()
  end
  self:SetDead(true, DeathReason, KillMineRoleEid, KillMineSkillId)
  if self.SetCharacterTag then
    self:SetCharacterTag("Dead")
  end
  self:StopMontage()
  self.InSlideMechTurning = false
  self.IsSwitchingSlideMech = false
  if self.InSlideMechJump then
    self:OnSlideMechJumpEnd()
  end
  if self.InSlideMechSlide then
    self:OnSlideMechSlideEnd()
  end
  if self.PlayerAnimInstance then
    self.PlayerAnimInstance.InSlideMechTurn = false
    self.PlayerAnimInstance.IsSwitchingSlideMech = false
    self.PlayerAnimInstance.InSlideMechSlide = false
    self.PlayerAnimInstance.InSlideMechJump = false
  end
  self:ReplayDeadMontageAfterSlideRelease()
  return true
end

function BP_PlayerCharacter_C:ReplayDeadMontageAfterSlideRelease()
  local HitLogicComp = self.GetOrAddHitLogicComp and self:GetOrAddHitLogicComp()
  if HitLogicComp and HitLogicComp.SwitchDeadMontage then
    local Montage = HitLogicComp:SwitchDeadMontage()
    if Montage then
      local TargetSlotName = HitLogicComp.SwitchDeadMontageSlotName and HitLogicComp:SwitchDeadMontageSlotName()
      if self.PlayerAnimInstance and TargetSlotName and "" ~= TargetSlotName and self.PlayerAnimInstance.SetMontageSpecificSlotName then
        self.PlayerAnimInstance:SetMontageSpecificSlotName(Montage, TargetSlotName)
      end
      if self.PlayMontageByAsset then
        self:PlayMontageByAsset(Montage)
        return
      end
    end
  end
  if self.PlayHitMontage then
    self:PlayHitMontage("Die")
  end
end

function BP_PlayerCharacter_C:ReceiveEndPlay(Reason)
  self:ClearSlideSpeedState()
  self:RestoreSlideCameraState()
  self:DeinitAutoCombatComponent()
  if self.ArmoryHelper then
    self.ArmoryHelper:DestroySelf()
  end
  self:TryCloseAllSkillUI()
  self:RefreshTeamMemberInfo("ReceiveEndPlay")
  EventManager:RemoveEvent(EventID.ChangeRole, self)
  EventManager:RemoveEvent(EventID.OnStartSkillFeature, self)
  EventManager:RemoveEvent(EventID.SetDefaultWeapon, self)
  EventManager:RemoveEvent(EventID.OnMainCharacterInitReady, self)
  EventManager:RemoveEvent(EventID.OnCharacterInitSuitRecover, self)
  EventManager:RemoveEvent(EventID.CloseLoading, self)
  EventManager:RemoveEvent(EventID.OnLevelDeliverBlackCurtainEnd, self)
  EventManager:RemoveEvent(EventID.OnRepBulletNum, self)
  EventManager:RemoveEvent(EventID.OnChangeNickName, self)
  EventManager:RemoveEvent(EventID.OnChangeTitle, self)
  self:UnBindControllerChangedDelegate()
end

function BP_PlayerCharacter_C:UnBindControllerChangedDelegate()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  GameInstance.OnPawnControllerChangedDelegates:Remove(self, self.OnPlayerControllerChanged)
end

function BP_PlayerCharacter_C:GetLastSafeLocation()
  return self.LastSafeLocation
end

function BP_PlayerCharacter_C:SetBrushStaticMeshScalarParameter(Value)
  if self.IsGetBrushStaticMesh == nil then
    self.BrushStaticMesh = {}
    self.IsGetBrushStaticMesh = false
  end
  if self.IsGetBrushStaticMesh == false then
    local MeshName = Const.BrushStaticMesh
    local AllActors = TArray(AActor)
    UE4.UGameplayStatics.GetAllActorsOfClass(self, AStaticMeshActor, AllActors)
    local ActorTab = AllActors:ToTable()
    for i, v in pairs(ActorTab) do
      if nil ~= v.StaticMeshComponent and nil ~= v.StaticMeshComponent.StaticMesh then
        for idx = 1, #MeshName do
          if v.StaticMeshComponent.StaticMesh:GetName() == MeshName[idx] then
            table.insert(self.BrushStaticMesh, v.StaticMeshComponent)
          end
        end
      end
    end
    self.IsGetBrushStaticMesh = true
  end
  for key, value in pairs(self.BrushStaticMesh) do
    local Material0 = value:CreateDynamicMaterialInstance(0)
    if IsValid(Material0) then
      Material0:SetScalarParameterValue("InteractiveScan", Value)
    end
    local Material1 = value:CreateDynamicMaterialInstance(1)
    if IsValid(Material1) then
      Material1:SetScalarParameterValue("InteractiveScan", Value)
    end
  end
end

function BP_PlayerCharacter_C:AddDisableInputTag(Tag)
  self.DisableInputTags:AddUnique(Tag)
  if self.DisableInputTags:Length() > 0 and self:GetController() and self:GetController():IsPlayerController() then
    self:DisableInput(self:GetController())
  end
end

function BP_PlayerCharacter_C:RemoveDisableInputTag(Tag)
  if self.DisableInputTags:Find(Tag) then
    self.DisableInputTags:RemoveItem(Tag)
  end
  if self.DisableInputTags:Length() <= 0 and self:GetController() and self:GetController():IsPlayerController() then
    self:EnableInput(self:GetController())
  end
end

function BP_PlayerCharacter_C:RemoveAllDisableInputTag()
  self.DisableInputTags:Clear()
  self:EnableInput(self:GetController())
end

function BP_PlayerCharacter_C:EnableInput(Controller)
  if self.DisableInputTags:Length() > 0 then
    return
  end
  self.Overridden.EnableInput(self, Controller)
end

function BP_PlayerCharacter_C:SwitchBattleShortcutKeysHidden()
  local CurrentHidden = EMCache:Get("BattleShortcutHudKeysHidden", true)
  local NewHidden = not CurrentHidden
  EMCache:Set("BattleShortcutHudKeysHidden", NewHidden, true)
  UIManager(self):SetBattleShortCutHudKeysHidden(NewHidden)
end

function BP_PlayerCharacter_C:GetSafeRegionLocation(EnterLocation)
  local Info = {}
  local Avatar = GWorld:GetAvatar()
  local CheckLocation = EnterLocation or self:GetRecentSafeLocation()
  local IsLocationValid = self:CheckLocationValid(CheckLocation)
  local CalcSubRegionId = self:GetRegionId(CheckLocation)
  if CheckLocation ~= Const.ZeroVector and -1 ~= CalcSubRegionId and IsLocationValid then
    Info.RegionId = CalcSubRegionId
    Info.Location = CheckLocation
    Info.Rotation = self:K2_GetActorRotation()
  else
    Info.RegionId = Avatar:GetLastRegionId()
    Info.Location = Avatar.LastRegionData:GetLocation()
    Info.Rotation = Avatar.LastRegionData:GetRotation()
  end
  return Info
end

function BP_PlayerCharacter_C:ImmersionModel()
  self.Overridden.ImmersionModel(self)
  GMVariable.EnableShowBillboard = false
  local UIManager = UIManager(self)
  UIManager:HideAllComponentUI(self.IsImmersionModel, Const.ImmersionModelHideTag)
  local HeadUISubsystem = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UNpcHeadUISubsystem)
  if self.IsImmersionModel then
    require("EMLuaConst").IsHideJumpWord = true
    UIManager:AddUIToStateTagsCluster(1, "ImmersionModel", true)
    EventManager:AddEvent(EventID.OnAddWidgetComponent, self, self.OnAddWidgetComponent)
    if HeadUISubsystem then
      HeadUISubsystem:HideAllNpcHeadUI(true, "ImmersionModel")
    end
    MissionIndicatorManager:TriggerAllIndicatorVisible(false)
  else
    require("EMLuaConst").IsHideJumpWord = false
    UIManager:AddUIToStateTagsCluster(1, "ImmersionModel")
    EventManager:RemoveEvent(EventID.OnAddWidgetComponent, self)
    if HeadUISubsystem then
      HeadUISubsystem:HideAllNpcHeadUI(false, "ImmersionModel")
    end
    MissionIndicatorManager:TriggerAllIndicatorVisible(true)
  end
end

function BP_PlayerCharacter_C:OnAddWidgetComponent(WidgetInfo)
  local WidgetComponent = WidgetInfo.WidgetComponent
  if WidgetComponent then
    local Widget = WidgetComponent:GetWidget()
    if Widget then
      Widget:Hide(Const.ImmersionModelHideTag)
    end
  end
end

function BP_PlayerCharacter_C:UpdateBulletNumUI()
  self:AddDelayFrameFunc(function()
    if self.TakeAimIndicator then
      self.TakeAimIndicator:UpdateAmmoBarProgress(true)
    end
    local UIManager = UIManager(self)
    if UIManager then
      if self.UIModePlatform == "PC" then
        local BattleMainUI = UIManager:GetUIObj("BattleMain")
        if nil ~= BattleMainUI and nil ~= BattleMainUI.Char_Skill and BattleMainUI.Char_Skill.OnChargeWeaponBullet then
          BattleMainUI.Char_Skill:OnChargeWeaponBullet()
        end
      elseif self.UIModePlatform == "Mobile" then
        local BattleMainUI = UIManager:GetUIObj("BattleMain")
        if nil ~= BattleMainUI and nil ~= BattleMainUI.Char_Skill then
          if BattleMainUI.Char_Skill.Bullet.UpdatePlayerWeaponInfo then
            BattleMainUI.Char_Skill.Bullet:UpdatePlayerWeaponInfo()
          end
          if BattleMainUI.Char_Skill.AtkRanged.UpdateRangeWeaponButton then
            BattleMainUI.Char_Skill.AtkRanged:UpdateRangeWeaponButton()
          end
        end
      end
    end
  end, nil, "UpdateBulletNumUI")
end

function BP_PlayerCharacter_C:UpdateSkillUIInfo(ChangedSkills)
  if IsDedicatedServer(self) then
    return
  end
  if self.UIModePlatform == "PC" then
    local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
    if nil ~= BattleMainUI and nil ~= BattleMainUI.Char_Skill then
      for k, v in pairs(ChangedSkills) do
        local Skill = self:GetSkill(v)
        if Skill then
          local SkillBaseConfig = Skill.Data
          BattleMainUI.Char_Skill:RefreshRoleTargetSkill(SkillBaseConfig.SkillType, Skill)
          DebugPrint("@zyh123", v, SkillBaseConfig.SkillType)
        end
      end
    end
  elseif self.UIModePlatform == "Mobile" then
    local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
    if nil ~= BattleMainUI and nil ~= BattleMainUI.Char_Skill then
      for k, v in pairs(ChangedSkills) do
        local Skill = self:GetSkill(v)
        if Skill then
          local SkillBaseConfig = Skill.Data
          BattleMainUI.Char_Skill:RefreshRoleTargetSkill(SkillBaseConfig.SkillType, Skill)
        end
      end
    end
  end
end

function BP_PlayerCharacter_C:SetESCMenuForbiddenState(IsForbidden)
  self.IsESCForbidden = IsForbidden or false
end

function BP_PlayerCharacter_C:SetESCMenuForbiddenStateByTag(IsForbidden, Tag)
  if not self.ESCForbiddenTags then
    self.ESCForbiddenTags = {}
  end
  if IsForbidden then
    self.ESCForbiddenTags[Tag] = 1
  else
    self.ESCForbiddenTags[Tag] = nil
  end
end

function BP_PlayerCharacter_C:GetESCMenuForbiddenState()
  local IsESCForbidden = false
  if not self.ESCForbiddenTags or IsEmptyTable(self.ESCForbiddenTags) then
    IsESCForbidden = false
  else
    IsESCForbidden = true
  end
  return IsESCForbidden
end

function BP_PlayerCharacter_C:SetMaxMovingSpeed(Rate)
  Rate = math.max(0, Rate)
  self.PlayerSlideAtttirbute.NormalWalkSpeed = DataMgr.PlayerRotationRates.NormalWalkSpeed.ParamentValue[1] * Rate
  self.PlayerSlideAtttirbute.CrouchWalkSpeed = DataMgr.PlayerRotationRates.CrouchWalkSpeed.ParamentValue[1] * Rate
  self:SetWalkSpeed()
end

function BP_PlayerCharacter_C:SetMaxMovingSpeedByInfo(Info)
  self.PlayerSlideAtttirbute.NormalWalkSpeed = Info.NormalWalk
  self.PlayerSlideAtttirbute.CrouchWalkSpeed = Info.CrouchWalk
end

function BP_PlayerCharacter_C:TryOpenSkillUI(CharUIId, bIsOpenByBuff)
  DebugPrint("TryOpenSkillUI: ", CharUIId, bIsOpenByBuff)
  if not self:IsMainPlayer() then
    return
  end
  CharUIId = self:GetReplacedCharUIId(CharUIId)
  local GradeLevel = self:GetAttr("GradeLevel") or 0
  local CharUIInfo = DataMgr.BattleCharUI[CharUIId][GradeLevel]
  if bIsOpenByBuff or not CharUIInfo.TriggerBuffId then
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local SceneMgrComponent = GameInstance:GetSceneManager()
    if IsValid(SceneMgrComponent) then
      local function OpenUIFunctor()
        local UIManager = GameInstance:GetGameUIManager()
        
        local UIObj = UIManager:GetUIObj(CharUIInfo.UIName)
        if UIObj then
          UIManager:UnLoadUI(CharUIInfo.UIName)
        end
        self.SkillUINames = self.SkillUINames or {}
        self.SkillUINames[CharUIInfo.UIName] = true
        self.SkillUIRequests = self.SkillUIRequests or {}
        self.SkillUIRequestVersions = self.SkillUIRequestVersions or {}
        local UIName = CharUIInfo.UIName
        local RequestVersion = (self.SkillUIRequestVersions[UIName] or 0) + 1
        local SkillUIRequest = {CharUIId = CharUIId, Version = RequestVersion}
        self.SkillUIRequestVersions[UIName] = RequestVersion
        self.SkillUIRequests[UIName] = SkillUIRequest
        if not bIsOpenByBuff and not UIManager:GetUIObjIsAsyncLoading(UIName) then
          local LoadedUIObj = UIManager:LoadUINew(UIName, self, CharUIInfo.Params)
          if LoadedUIObj and LoadedUIObj.InitBattleCharUI then
            LoadedUIObj:InitBattleCharUI(CharUIId, GradeLevel)
          end
          return
        end
        
        local function OnSkillUILoaded(AsyncUIObj)
          local IsCurrentRequest = IsValid(self) and self.SkillUIRequests and self.SkillUIRequests[UIName] == SkillUIRequest
          local IsTriggerBuffValid = not bIsOpenByBuff or not CharUIInfo.TriggerBuffId or IsValid(self) and self.BuffManager and self.BuffManager:HasBuff(CharUIInfo.TriggerBuffId, false)
          if not IsCurrentRequest or not IsTriggerBuffValid then
            if IsCurrentRequest then
              self.SkillUIRequests[UIName] = nil
              self.SkillUINames[UIName] = nil
              UIManager:UnLoadUI(UIName)
            end
            return
          end
          if AsyncUIObj and AsyncUIObj.InitBattleCharUI then
            AsyncUIObj:InitBattleCharUI(CharUIId, GradeLevel)
          end
        end
        
        if UIManager:GetUIObjIsAsyncLoading(UIName) then
          UIManager:GetUIObjAsync(UIName, OnSkillUILoaded)
        else
          UIManager:LoadUIAsync(UIName, OnSkillUILoaded, self, CharUIInfo.Params)
        end
      end
      
      if bIsOpenByBuff and CharUIInfo.TriggerBuffDelay then
        self:AddTimer_Combat(CharUIInfo.TriggerBuffDelay, function()
          if self.BuffManager and self.BuffManager:HasBuff(CharUIInfo.TriggerBuffId, false) then
            OpenUIFunctor()
          end
        end, false, 0, nil, true)
      else
        OpenUIFunctor()
      end
    end
  end
end

function BP_PlayerCharacter_C:TryCloseSkillUI(CharUIId)
  DebugPrint("TryCloseSkillUI: ", CharUIId)
  if not self:IsMainPlayer() then
    return
  end
  CharUIId = self:GetReplacedCharUIId(CharUIId)
  local GradeLevel = self:GetAttr("GradeLevel") or 0
  local CharUIInfo = DataMgr.BattleCharUI[CharUIId][GradeLevel]
  if CharUIInfo then
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    local UIName = CharUIInfo.UIName
    local UIObj = UIManager:GetUIObj(UIName)
    local SkillUIRequest = self.SkillUIRequests and self.SkillUIRequests[UIName]
    if not SkillUIRequest or SkillUIRequest.CharUIId == CharUIId then
      if self.SkillUIRequests then
        self.SkillUIRequests[UIName] = nil
      end
      if self.SkillUIRequestVersions then
        self.SkillUIRequestVersions[UIName] = (self.SkillUIRequestVersions[UIName] or 0) + 1
      end
      if UIManager:GetUIObjIsAsyncLoading(UIName) then
        UIManager:UnLoadUI(UIName)
      elseif UIObj then
        UIObj:RemoveSelf()
      end
      if self.SkillUINames and self.SkillUINames[UIName] then
        self.SkillUINames[UIName] = nil
      end
    end
  end
end

function BP_PlayerCharacter_C:GetReplacedCharUIId(CharUIId)
  if self.CurrentSkinId then
    local SkinData = DataMgr.Skin[self.CurrentSkinId]
    if SkinData then
      local BattleCharUIMap = SkinData.BattleCharUIMap
      if BattleCharUIMap and BattleCharUIMap[CharUIId] then
        DebugPrint("gmy@BP_PlayerCharacter_C BP_PlayerCharacter_C:TryOpenSkillUI Skill Replaced", CharUIId, BattleCharUIMap[CharUIId])
        CharUIId = BattleCharUIMap[CharUIId]
      end
    end
  end
  return CharUIId
end

function BP_PlayerCharacter_C:TryHideAllSkillUI()
  if not self:IsMainPlayer() then
    return
  end
  local GradeLevel = self:GetAttr("GradeLevel") or 0
  local BattleCharInfo = DataMgr.BattleChar[self.CurrentRoleId]
  if BattleCharInfo.CharUIId then
    local ReplacedCharUIId = self:GetReplacedCharUIId(BattleCharInfo.CharUIId)
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    local CharUIInfo = DataMgr.BattleCharUI[ReplacedCharUIId][GradeLevel]
    if CharUIInfo then
      local UIObj = UIManager:GetUIObj(CharUIInfo.UIName)
      if UIObj then
        UIObj:Hide()
      end
    end
  end
end

function BP_PlayerCharacter_C:TryCloseAllSkillUI()
  if self.SkillUINames then
    for UIName, bValid in pairs(self.SkillUINames) do
      if bValid then
        UIManager(self):UnLoadUINew(UIName)
      end
    end
  end
  self.SkillUINames = {}
  self.SkillUIRequests = {}
end

function BP_PlayerCharacter_C:TryShowAllSkillUI()
  if not self:IsMainPlayer() then
    return
  end
  local GradeLevel = self:GetAttr("GradeLevel")
  local BattleCharInfo = DataMgr.BattleChar[self.CurrentRoleId]
  if BattleCharInfo.CharUIId then
    local ReplacedCharUIId = self:GetReplacedCharUIId(BattleCharInfo.CharUIId)
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    local CharUIInfo = DataMgr.BattleCharUI[ReplacedCharUIId][GradeLevel]
    local UIObj = UIManager:GetUIObj(CharUIInfo.UIName)
    if UIObj then
      UIObj:Show()
    end
  end
end

function BP_PlayerCharacter_C:LeaveRecoveryTag(NewTag)
  self:TryShowAllSkillUI()
end

function BP_PlayerCharacter_C:TryEnterTalk()
  if self.EnterTalkDelegates then
    for _, EnterTalkDelegate in pairs(self.EnterTalkDelegates) do
      EnterTalkDelegate()
    end
    self.EnterTalkDelegates = nil
  end
end

function BP_PlayerCharacter_C:SetEndPointInfo(EndPointSeqEnable, EndPointLocation, EndPointRotation)
  self.EndPointSeqEnable = EndPointSeqEnable
  self.EndPointLocation = EndPointLocation
  self.EndPointRotation = EndPointRotation
end

function BP_PlayerCharacter_C:GetEndPointInfo()
  return self.EndPointSeqEnable, self.EndPointLocation, self.EndPointRotation
end

function BP_PlayerCharacter_C:OnPreDungeonSettlement()
  self:OnRecoverDissolve()
  local BattleResurgenceUI = UIManager(self):GetUI(self:GetCurRecoveryUIName())
  if BattleResurgenceUI then
    BattleResurgenceUI:ShowBattleMainUI()
  end
end

function BP_PlayerCharacter_C:GetDungeonSettlementWinMont(ScenePlayerIndex, WeaponMeleeOrRanged, SettlementData)
  local WinMont = "Armory_Show_Montage"
  local Prefix = "Armory"
  local SkinData = DataMgr.Skin[self.CurrentSkinId]
  local ModelWinMont
  if nil ~= SkinData and SkinData.SettlementMontage then
    ModelWinMont = SkinData.SettlementMontage .. "_Montage"
  end
  local DefaultSkinPrefix = "Interactive/Gesture"
  local PathExist = false
  DebugPrint("BP_PlayerCharacter_C:GetDungeonSettlementWinMont SkinId: ", self.CurrentSkinId, "ModelWinMont", ModelWinMont)
  if ModelWinMont then
    WinMont = ModelWinMont
    Prefix = DefaultSkinPrefix
    PathExist = true
  elseif not SettlementData or not SettlementData.UseDefaultMontage then
    local WeaponType = GWorld.GameInstance.ScenePlayers[ScenePlayerIndex].CurrentWeaponType
    if WeaponType then
      local WeaponWinMont = "LevelFinish_" .. WeaponType .. "_Montage"
      local WeaponPreifx = "Interactive/LevelFinish"
      if self:CheckLevelFinishMontagePath(WeaponPreifx, WeaponWinMont) then
        Prefix = WeaponPreifx
        WinMont = WeaponWinMont
        PathExist = true
      end
      DebugPrint("BP_PlayerCharacter_C:GetDungeonSettlementWinMont WeaponType: ", WeaponType, "WeaponMeleeOrRanged: ", WeaponMeleeOrRanged, "WeaponWinMont", WeaponWinMont)
    end
  end
  DebugPrint("BP_PlayerCharacter_C:GetDungeonSettlementWinMont Prefix: ", Prefix, "WinMont: ", WinMont)
  return Prefix, WinMont, PathExist
end

function BP_PlayerCharacter_C:OnDungeonSettlement(IsWin, Index, SettlementData)
  local PathExist = false
  if IsWin then
    local WeaponMeleeOrRanged = GWorld.GameInstance.ScenePlayers[Index].CurrentWeaponMeleeOrRanged
    local Prefix, WinMont, PathExistResult = self:GetDungeonSettlementWinMont(Index, SettlementData)
    PathExist = PathExistResult
    local UseNewCamera = GWorld.GameInstance.UseNewSettlementCamera or Const.UseNewSettlementCamera
    if UseNewCamera then
      local CameraMode = "Common"
      if SettlementData and SettlementData.CameraMode then
        CameraMode = SettlementData.CameraMode
      end
      local CamData = self:GetLevelFinishCamData(CameraMode)
      if CamData then
        local ApertureInt = math.floor(CamData.Aperture)
        local FocalLengthInt = math.floor(CamData.FocalLength)
        local FileName = "LevelFinish_" .. CameraMode .. "_" .. ApertureInt .. "_" .. FocalLengthInt .. "_Cam"
        local CameraPath = Const.SettlementCameraPathPrefix .. FileName .. "." .. FileName
        local CameraParam = FVector(CamData.Location.X, CamData.Location.Y, CamData.Location.Z)
        local CameraRotationParam = FRotator(CamData.Rotation.Pitch, CamData.Rotation.Yaw, CamData.Rotation.Roll)
        DebugPrint("BP_PlayerCharacter_C:OnDungeonSettlement UseNewCamera", "CameraPath", CameraPath, "CameraParam", CameraParam, "CameraRotationParam", CameraRotationParam)
        self:PlayDungeonSettlementSimpleSkillFeatureByPath(false, false, false, false, true, true, CameraPath, CameraParam, CameraRotationParam)
      else
        DebugPrint("BP_PlayerCharacter_C:OnDungeonSettlement UseNewCamera", "CameraData not found")
      end
    else
      local BattleCharTag = self:GetBattleCharBodyType()
      local CameraParam = FVector(0, 0, 0)
      local CameraRotationParam = FRotator(0, 0, 0)
      if SettlementData then
        if SettlementData.CameraParam and SettlementData.CameraParam[BattleCharTag] then
          CameraParam.X = SettlementData.CameraParam[BattleCharTag][1]
          CameraParam.Y = SettlementData.CameraParam[BattleCharTag][2]
          CameraParam.Z = SettlementData.CameraParam[BattleCharTag][3]
        end
        if SettlementData.CameraRotationParam and SettlementData.CameraRotationParam[BattleCharTag] then
          CameraRotationParam.Pitch = -SettlementData.CameraRotationParam[BattleCharTag][2]
          CameraRotationParam.Yaw = SettlementData.CameraRotationParam[BattleCharTag][3]
          CameraRotationParam.Roll = -SettlementData.CameraRotationParam[BattleCharTag][1]
        end
      end
      DebugPrint("BP_PlayerCharacter_C:OnDungeonSettlement BattleCharTag", BattleCharTag, "CameraParam", CameraParam, "CameraRotationParam", CameraRotationParam)
      self:PlayDungeonSettlementSimpleSkillFeature(false, false, false, false, true, true, CameraParam, CameraRotationParam)
    end
    self:PlayActionMontage(Prefix, WinMont, {})
    self:SetEndPointOffset(Index, SettlementData)
    DebugPrint("BP_PlayerCharacter_C:OnDungeonSettlement PlayActionMontage: ", Prefix, WinMont)
    if WeaponMeleeOrRanged then
      self:ChangeUsingWeaponByType(WeaponMeleeOrRanged)
    end
  else
    local WinMont = "LevelFinish_Fail_Montage"
    local PlayerController = self:GetController()
    local ControlRotation = PlayerController:GetControlRotation()
    local CharacterRotation = self:K2_EMGetActorRotation()
    PlayerController:SetControlRotation(FRotator(ControlRotation.Pitch, CharacterRotation.Yaw + 180, ControlRotation.Roll))
    self:PlayActionMontage("Interactive/LevelFinish", WinMont, {})
    self:ResetOnSetEndPoint()
  end
  self:SetCharacterTag("LevelFinish")
  if IsWin and GWorld.GameInstance.ScenePlayers[Index].CurrentWeaponType and PathExist then
    self.KeepWeaponOnHand = true
    if 2 ~= self.WeaponPos then
      self:BindWeaponToHand()
    end
  end
end

function BP_PlayerCharacter_C:GetLevelFinishCamData(CameraMode)
  local BodyType = self:GetBattleCharBodyType()
  local RoleId = self.CurrentRoleId
  local SkinId = self.CurrentSkinId
  DebugPrint("OnDungeonSettlement GetLevelFinishCamData", "Mode", CameraMode, "BodyType", BodyType, "RoleId", RoleId, "SkinId", SkinId)
  if RoleId and SkinId then
    local Key = CameraMode .. "_" .. BodyType .. "_" .. RoleId .. "_" .. SkinId .. "_Cam"
    local CamData = SettlementCameraData[Key]
    if CamData then
      DebugPrint("OnDungeonSettlement GetLevelFinishCamData", "Final Key", Key)
      return CamData
    end
  end
  if RoleId then
    local Key = CameraMode .. "_" .. BodyType .. "_" .. RoleId .. "_Cam"
    local CamData = SettlementCameraData[Key]
    if CamData then
      DebugPrint("OnDungeonSettlement GetLevelFinishCamData", "Final Key", Key)
      return CamData
    end
  end
  local Key = CameraMode .. "_" .. BodyType .. "_Cam"
  local CamData = SettlementCameraData[Key]
  if CamData then
    DebugPrint("OnDungeonSettlement GetLevelFinishCamData", "Final Key", Key)
    return CamData
  end
  return nil
end

function BP_PlayerCharacter_C:PlayDungeonSettlementMVPMontage(FileName)
  DebugPrint("PlayDungeonSettlementMVPMontage FileName", FileName)
  self:PlayActionMontage("Interactive/MVPShow", FileName, {})
  self:SetCharacterTag("LevelFinish")
end

function BP_PlayerCharacter_C:PlayDungeonSettlementMVPSequence(FolderPath, Offset)
  local SequencePath = "/Game/Asset/Char/Player/Common/MVPShow/" .. FolderPath .. "/Sequence/" .. "SQ_" .. FolderPath .. "_MVPShow_Cam." .. "SQ_" .. FolderPath .. "_MVPShow_Cam"
  DebugPrint("PlayMVPSequence RealMVPSequencePath:", SequencePath)
  self:PlayMVPSequence(SequencePath, Offset)
end

function BP_PlayerCharacter_C:OnMVPSequenceFinish()
  local MVPUI = UIManager(self):GetUIObj("SettlementMVP")
  if MVPUI then
    MVPUI:OnSequenceFinish()
  end
  EventManager:FireEvent(EventID.OnMVPSequenceFinish)
end

function BP_PlayerCharacter_C:ProcessMVPSequenceActor()
  local UPostProcessFunctionLibrary = LoadClass(Const.PostProcessFunctionLibraryPath)
  if UPostProcessFunctionLibrary then
    UPostProcessFunctionLibrary.MobileCloseLightTrack(self.MVPSequenceActor)
  end
end

function BP_PlayerCharacter_C:CheckLevelFinishMontagePath(PathPrefix, MontageSuffix)
  local RootPath = UBlueprintPathsLibrary.ProjectContentDir()
  local ModelId = self:GetCharModelComponent():GetCurrentModelId()
  local ModelData = DataMgr.Model[ModelId]
  local PlayerAnimPath = ModelData.MontageFolder or ""
  local Prefix = ModelData.MontagePrefix or ""
  if not Prefix then
    return false
  end
  PlayerAnimPath = string.gsub(PlayerAnimPath, "/Game/", RootPath)
  local MontPath = PlayerAnimPath .. PathPrefix .. "/" .. Prefix .. MontageSuffix .. ".uasset"
  DebugPrint("CheckLevelFinishMontagePath MontPath:", MontPath)
  if UBlueprintPathsLibrary.FileExists(MontPath) then
    return true
  end
  DebugPrint("CheckLevelFinishMontagePath: File not Exists")
  return false
end

function BP_PlayerCharacter_C:OnDungeonSettlementByIndex(Index, CurrentWeaponType, CurrentWeaponMeleeOrRanged, SettlementData)
  local WeaponMeleeOrRanged = CurrentWeaponMeleeOrRanged
  local Prefix, WinMont, PathExist = self:GetDungeonSettlementWinMont(Index, WeaponMeleeOrRanged, SettlementData)
  self:PlayActionMontage(Prefix, WinMont, {})
  self:SetEndPointOffset(Index, SettlementData)
  DebugPrint("BP_PlayerCharacter_C:OnDungeonSettlementByIndex PlayActionMontage: ", Prefix, WinMont)
  if WeaponMeleeOrRanged then
    self:ChangeUsingWeaponByType(WeaponMeleeOrRanged)
  end
  self:SetCharacterTag("LevelFinish")
  if CurrentWeaponType and PathExist then
    self.KeepWeaponOnHand = true
    if 2 ~= self.WeaponPos then
      self:BindWeaponToHand()
    end
  end
end

function BP_PlayerCharacter_C:SetMainPlayerDungeonSettlementTransform(IsMoveToTempScene, MainPlayerOriginLoc, MainPlayerOriginRot)
  if IsMoveToTempScene then
    self:ResetIdle()
    local StartPoint = MainPlayerOriginLoc + FVector(0, 0, self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
    local EndPoint = MainPlayerOriginLoc + FVector(0, 0, -500)
    local HitResultLine = FHitResult()
    UE4.UKismetSystemLibrary.LineTraceSingle(self, StartPoint, EndPoint, ETraceTypeQuery.TraceScene, false, nil, EDrawDebugTrace.None, HitResultLine, true)
    local ImpactZ = HitResultLine.ImpactPoint.Z
    local NewTranslation = FVector(MainPlayerOriginLoc.X, MainPlayerOriginLoc.Y, ImpactZ + self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
    self:K2_SetActorLocationAndRotation(NewTranslation, MainPlayerOriginRot, false, nil, true)
  else
    local EMGameState = UE4.UGameplayStatics.GetGameState(self)
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      return
    end
    self:ResetIdle()
    local StartPoint = MainPlayerOriginLoc + FVector(0, 0, self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
    local EndPoint = MainPlayerOriginLoc + FVector(0, 0, -500)
    local HitResultLine = FHitResult()
    UE4.UKismetSystemLibrary.LineTraceSingle(self, StartPoint, EndPoint, ETraceTypeQuery.TraceScene, false, nil, EDrawDebugTrace.None, HitResultLine, true)
    local ImpactZ = HitResultLine.ImpactPoint.Z
    local NewTranslation = FVector(MainPlayerOriginLoc.X, MainPlayerOriginLoc.Y, ImpactZ + self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
    self:K2_SetActorLocation(NewTranslation, false, nil, true)
    self:K2_SetActorRotation(MainPlayerOriginRot, false)
  end
end

function BP_PlayerCharacter_C:SetOtherPlayerDungeonSettlementTransform()
  self:ResetIdle()
  local CurrentLoc = self:K2_GetActorLocation()
  local StartPoint = CurrentLoc + FVector(0, 0, self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
  local EndPoint = CurrentLoc + FVector(0, 0, -500)
  local HitResultLine = FHitResult()
  UE4.UKismetSystemLibrary.LineTraceSingle(self, StartPoint, EndPoint, ETraceTypeQuery.TraceScene, false, nil, EDrawDebugTrace.None, HitResultLine, true)
  local ImpactZ = HitResultLine.ImpactPoint.Z
  local NewTranslation = FVector(CurrentLoc.X, CurrentLoc.Y, ImpactZ + self.CapsuleComponent:GetUnscaledCapsuleHalfHeight())
  self:K2_SetActorLocation(NewTranslation, false, nil, true)
end

function BP_PlayerCharacter_C:SetEndPointOffset(Index, SettlementData)
  local Offset = FVector(0, 0, 0)
  if SettlementData and SettlementData.SettlementOffset then
    Offset.X = SettlementData.SettlementOffset[Index][1]
    Offset.Y = SettlementData.SettlementOffset[Index][2]
    Offset.Z = SettlementData.SettlementOffset[Index][3]
  end
  local NewTranslation = UE4.UKismetMathLibrary.TransformLocation(self:GetTransform(), Offset)
  self:K2_SetActorLocation(NewTranslation, false, nil, true)
end

function BP_PlayerCharacter_C:ResetOnSetEndPoint()
  self.CharacterMovement.Velocity = FVector(0, 0, 0)
  self:AddGravityModifier(UE4.EGravityModifierTag.AnimNotify, 0)
  self:SetActorEnableCollision(false)
end

function BP_PlayerCharacter_C:CheckCanRecovery()
  if IsClient(self) then
    local RecoveryCount = self:GetRecoveryCount()
    local RecoveryMaxCount = self:GetRecoveryMaxCount()
    return RecoveryMaxCount < 0 or RecoveryCount < RecoveryMaxCount
  else
    return self.Super.CheckCanRecovery(self)
  end
end

function BP_PlayerCharacter_C:SetIsJumpPadLaunched(value)
  self.PlayerAnimInstance.IsJumpPadLaunched = value
end

function BP_PlayerCharacter_C:SetIsJumpPadLaunching(value)
  self.PlayerAnimInstance.IsJumpPadLaunching = value
end

function BP_PlayerCharacter_C:GetBattleExtraInfo()
  local AvatarInfo = {}
  local PlayerHp = self:GetAttr("Hp")
  local PlayerSp = self:GetAttr("Sp")
  local DeathInfo = {
    RecoveryCount = self:GetRecoveryCount(),
    IsRealDead = false
  }
  if self:IsDead() then
    PlayerHp = self:GetAttr("MaxHp")
    PlayerSp = self:GetAttr("MaxSp")
    DeathInfo.RecoveryCount = math.min(DeathInfo.RecoveryCount + 1, self:GetRecoveryMaxCount())
  end
  AvatarInfo.RoleInfo = {
    Level = self:GetAttr("Level"),
    Exp = self:GetAttr("Exp"),
    PlayerHp = PlayerHp,
    PlayerSp = PlayerSp,
    DeathInfo = DeathInfo
  }
  if self.MeleeWeapon then
    AvatarInfo.MeleeWeapon = {
      Level = self.MeleeWeapon:GetAttr("Level"),
      Exp = self.MeleeWeapon:GetAttr("Exp")
    }
  end
  if self.RangedWeapon then
    AvatarInfo.RangedWeapon = {
      Level = self.RangedWeapon:GetAttr("Level"),
      Exp = self.RangedWeapon:GetAttr("Exp"),
      BulletNum = self.RangedWeapon:GetAttr("BulletNum") or 0,
      MagazineBulletNum = self.RangedWeapon:GetAttr("MagazineBulletNum") or 0
    }
  end
  if self.UltraWeapons then
    AvatarInfo.UltraWeapons = {}
    for _, weapon in pairs(self.UltraWeapons) do
      table.insert(AvatarInfo.UltraWeapons, {
        WeaponId = weapon.WeaponId,
        Level = weapon:GetAttr("Level"),
        Exp = weapon:GetAttr("Exp")
      })
    end
  end
  local PhantomTeammate = self:GetPhantomTeammates(false, true)
  for Index, Target in pairs(PhantomTeammate) do
    local PlayerHp = Target:GetAttr("Hp")
    local PlayerSp = Target:GetAttr("Sp")
    local DeathInfo = {
      RecoveryCount = Target:GetRecoveryCount(),
      IsRealDead = false
    }
    if Target:IsDead() then
      if Target:IsRealDead() then
        DeathInfo.IsRealDead = true
      else
        DeathInfo.RecoveryCount = math.min(DeathInfo.RecoveryCount + 1, Target:GetRecoveryMaxCount())
      end
    end
    AvatarInfo["PhantomInfo" .. Index] = {}
    AvatarInfo["PhantomInfo" .. Index].RoleInfo = {
      Level = self:GetAttr("Level"),
      PlayerHp = PlayerHp,
      PlayerSp = PlayerSp,
      DeathInfo = DeathInfo
    }
    local PhantomWeapon = Target:GetPhantomWeapon()
    if PhantomWeapon:HasTag(CommonConst.WeaponType.RangedWeapon) then
      AvatarInfo["PhantomInfo" .. Index].RangedWeapon = {
        BulletNum = PhantomWeapon:GetAttr("BulletNum") or 0,
        MagazineBulletNum = PhantomWeapon:GetAttr("MagazineBulletNum") or 0
      }
    end
  end
  return AvatarInfo
end

function BP_PlayerCharacter_C:GetCurPhantomInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local CurPhantomInfo = {}
  local PhantomTeammate = self:GetPhantomTeammates()
  local PhantomTable = {}
  local WeaponToPhantom = {}
  for _, Teammate in pairs(PhantomTeammate) do
    if Teammate:IsPhantom() and (Teammate.IsSpawnByResource or Teammate.IsSpawnBySquad) then
      local MeleeWeapon = Teammate.MeleeWeapon
      local RangedWeapon = Teammate.RangedWeapon
      local WeaponId
      if MeleeWeapon then
        WeaponId = MeleeWeapon.WeaponId
      elseif RangedWeapon then
        WeaponId = RangedWeapon.WeaponId
      end
      if WeaponId then
        WeaponToPhantom[WeaponId] = Teammate.CurrentRoleId
      end
      PhantomTable[Teammate.CurrentRoleId] = Teammate
    end
  end
  for _, Char in pairs(Avatar.Chars) do
    if PhantomTable[Char.CharId] then
      local Mods = {}
      local ModSuit = Char:GetModSuit()
      for _, v in pairs(ModSuit) do
        if v.ModEid and Avatar.Mods[v.ModEid] then
          local Mod = Avatar.Mods[v.ModEid]
          local ModInfo = {
            ModId = Mod.ModId,
            Level = Mod.Level
          }
          table.insert(Mods, ModInfo)
        end
      end
      CurPhantomInfo[Char.CharId] = {}
      CurPhantomInfo[Char.CharId].Character = {
        CharId = Char.CharId,
        Level = Char.Level,
        ModSuit = Mods
      }
    end
  end
  for _, Weapon in pairs(Avatar.Weapons) do
    local PhantomCharId = WeaponToPhantom[Weapon.WeaponId]
    if PhantomCharId and CurPhantomInfo[PhantomCharId] then
      local Mods = {}
      local ModSuit = Weapon:GetModSuit()
      for _, v in pairs(ModSuit) do
        if v.ModEid and Avatar.Mods[v.ModEid] then
          local Mod = Avatar.Mods[v.ModEid]
          local ModInfo = {
            ModId = Mod.ModId,
            Level = Mod.Level
          }
          table.insert(Mods, ModInfo)
        end
      end
      CurPhantomInfo[PhantomCharId].Weapon = {
        WeaponId = Weapon.WeaponId,
        Level = Weapon.Level,
        ModSuit = Mods
      }
    end
  end
  return CurPhantomInfo
end

function BP_PlayerCharacter_C:RefreshTeamMemberInfo(OpType)
  if IsDedicatedServer(self) then
    return
  end
  local PlayerAvatar = GWorld:GetAvatar()
  if not PlayerAvatar or GWorld:IsStandAlone() or GameState(self).PlayerArray:Num() <= 1 then
    return
  end
  if not self.PlayerState then
    return
  end
  local MainPlayer = GWorld:GetMainPlayer()
  if MainPlayer and MainPlayer.Eid == self.PlayerState.Eid then
    return
  end
  local TeamData = TeamController:GetModel()
  local IsTeammate = TeamData:IsTeammateByAvatarEid(self.PlayerState.AvatarEidStr)
  if IsTeammate then
    local State = AllPlayerBloodState.OverReach
    self.PlayerState.OnReceiveActorStateChangeDelegate:Broadcast(self.PlayerState.Eid, State, true, "ReceiveBeginPlay" == OpType)
  end
end

function BP_PlayerCharacter_C:PreEnterStory(Context)
  if self.bInStory then
    return
  end
  self.bInStory = true
  if Context and Context.bReleaseFireOnEnter then
    self:CleanInputWhenEnterTalk(true)
    self:ReleaseFire()
  end
  self:SetStealth(true, "Story")
end

function BP_PlayerCharacter_C:PreExitStory(Context)
  if not self.bInStory then
    return
  end
  self.bInStory = false
  self:SetStealth(false, "Story")
  local TS = TalkSubsystem()
  if IsValid(TS) then
    TS:TalkHidePlayerCharacter(self, false, Const.TalkHideTag)
  end
end

function BP_PlayerCharacter_C:_CheckCanChangeToMaster(ShowLog, CheckRegion)
  if not IsStandAlone(self) then
    if ShowLog then
      GWorld.logger.error("联机情况下，不能切换女主")
    end
    return false
  end
  if self:CheckSkillIsBan(ESkillName.SwitchMasterOrHero) then
    if ShowLog then
      GWorld.logger.error("禁用切换女主和切回去英雄技能")
    end
    return false
  end
  if self:CheckSkillInActive(ESkillName.SwitchMasterOrHero) then
    if ShowLog then
      GWorld.logger.error("切换女主和切回去英雄技能未激活")
    end
    return false
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  if DungeonId and DungeonId > 0 then
    if ShowLog then
      GWorld.logger.error("副本内，不能切换女主")
    end
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    if ShowLog then
      GWorld.logger.error("没有连接服务器，不能切换女主")
    end
    return false
  end
  local RegionId = Avatar:GetCurrentRegionId()
  if not RegionId or 0 == RegionId then
    if ShowLog then
      GWorld.logger.error("不在区域中或者区域编号出错，不能切换女主")
    end
    return false
  end
  local RegionInfo = DataMgr.SubRegion[RegionId]
  if not RegionInfo then
    if ShowLog then
      GWorld.logger.error("不在区域中或者区域编号出错，不能切换女主")
    end
    return false
  end
  return true
end

function BP_PlayerCharacter_C:CheckCanChangeToMaster(ShowLog, IsEnterRegion)
  self.CanChangeToMaster = self:_CheckCanChangeToMaster(ShowLog, true)
  if not IsEnterRegion and (not self:CanEnterInteractive() or not self:CharacterInTag("Idle")) then
    if ShowLog then
      GWorld.logger.error("当前状态不允许切换女主")
    end
    self.CanChangeToMaster = false
    return self.CanChangeToMaster
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not IsValid(GameMode) then
    self.CanChangeToMaster = false
    if ShowLog then
      GWorld.logger.error("当前游戏模式无效, 不能切换女主")
    end
  elseif GameMode:IsInDungeon() then
    if self:IsDungeonInBattle() then
      self.CanChangeToMaster = false
    end
  elseif self:IsRegionInBattle() then
    self.CanChangeToMaster = false
  end
  return self.CanChangeToMaster
end

function BP_PlayerCharacter_C:CheckCanChangeBackToHero(ShowLog)
  return self:_CheckCanChangeToMaster(ShowLog, false)
end

function BP_PlayerCharacter_C:SwitchMasterOrHeroUIPerform()
  if not IsValid(self.BattleMainUI) then
    self.BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  end
  if self.BattleMainUI == nil or nil == self.BattleMainUI.Char_Skill then
    return
  end
  self.BattleMainUI.Char_Skill:OnSwitchMasterOrHero()
end

function BP_PlayerCharacter_C:ChangeToMasterUIPerform()
  EventManager:FireEvent(EventID.ShowOrHideMainPlayerBloodUI, false, "ChangeRoleToMaster")
  if not IsValid(self.BattleMainUI) then
    self.BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  end
  if self.BattleMainUI == nil or nil == self.BattleMainUI.Char_Skill then
    return
  end
  self.BattleMainUI.Char_Skill:OnChangeToMaster()
end

function BP_PlayerCharacter_C:ChangeBackToHeroUIPerform()
  EventManager:FireEvent(EventID.ShowOrHideMainPlayerBloodUI, true, "ChangeRoleToMaster")
  if not IsValid(self.BattleMainUI) then
    self.BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  end
  if self.BattleMainUI == nil or nil == self.BattleMainUI.Char_Skill then
    return
  end
  self.BattleMainUI.Char_Skill:OnChangeBackToHero()
end

function BP_PlayerCharacter_C:SwitchMasterOrHero()
  self:SwitchMasterOrHeroUIPerform()
  if self.IsSwitchFuncInCD then
    return
  end
  if self.CurrentMasterBan then
    self:ChangeBackToHero()
  else
    self:ChangeToMaster(true)
  end
  self.IsSwitchFuncInCD = true
  self:AddTimer_Combat(1, function()
    self.IsSwitchFuncInCD = false
  end, false, 0, "SwitchFuncCDTimer")
end

function BP_PlayerCharacter_C:ChangeToMaster(ShowLog, IsEnterRegion)
  if not self:CheckCanChangeToMaster(ShowLog, IsEnterRegion) then
    return
  end
  if self.CurrentMasterBan then
    GWorld.logger.error("当前已经是主角状态，不能执行切主角操作")
    return
  end
  local MasterRoleId = 111
  local Avatar = GWorld:GetAvatar()
  local RegionId = Avatar:GetCurrentRegionId()
  print(_G.LogTag, "CheckCanChangeToMaster", RegionId)
  if not RegionId or DataMgr.SubRegion[RegionId] == nil then
    GWorld.logger.error("当前不在区域中，不能切换主角")
    return
  end
  local PlayerIdentity = DataMgr.SubRegion[RegionId].SwitchPlayer
  if not PlayerIdentity then
    GWorld.logger.error("当前区域没有可切换角色，不能切换主角")
    return
  end
  local MasterGender = 1
  if not Avatar then
    GWorld.logger.error("没有正常登录，不能切换主角")
    return
  end
  self.HeroTempInfo = {
    RoleInfo = {
      PlayerHp = self:GetAttr("Hp"),
      PlayerSp = self:GetAttr("Sp"),
      PlayerES = self:GetAttr("ES")
    },
    RangedWeapon = {
      BulletNum = self.RangedWeapon and self.RangedWeapon:GetAttr("BulletNum") or 0,
      MagazineBulletNum = self.RangedWeapon and self.RangedWeapon:GetAttr("MagazineBulletNum") or 0
    }
  }
  Avatar.HeroTempInfo = self.HeroTempInfo
  if "Player" == PlayerIdentity then
    MasterGender = Avatar.Sex
  else
    MasterGender = Avatar.WeitaSex
  end
  print(_G.LogTag, "ChangeToMaster", MasterRoleId, MasterGender, PlayerIdentity)
  local MasterInfo = DataMgr.Player2RoleId[PlayerIdentity]
  if not MasterInfo then
    GWorld.logger.error("没有找到对应的主角信息，请检查导表")
    return
  end
  local GenderInfo = MasterInfo[MasterGender]
  if not GenderInfo then
    GWorld.logger.error("对应性别没有角色，请检查导表")
    return
  end
  MasterRoleId = GenderInfo
  self:ChangeRole(MasterRoleId, nil)
  self:RealChangeUsingWeapon(nil)
  self:ClearAllSuitItem()
  self:BanSkills()
  self.CurrentMasterBan = true
  if Avatar then
    Avatar.CurrentMasterBan = true
  end
  self:CombindTwoKeyToOneCommand("Skill3", "SwitchMaster")
  self:ChangeToMasterUIPerform()
  self:DisableBattleWheel()
  local BattlePet = self:GetBattlePet()
  if BattlePet then
    BattlePet:HideBattlePet("Master", true)
  end
end

function BP_PlayerCharacter_C:ChangeBackToHero()
  if not self:CheckCanChangeBackToHero(true) then
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not IsValid(GameMode) then
    return
  end
  if not self.CurrentMasterBan then
    GWorld.logger.error("当前不是女主状态，不能从女主切回军械库角色")
    return
  end
  self:RecoverBanSkills()
  self.NotChangeRoleTips = true
  self:RecoverHeroInfo()
  self:ChangeRole()
  self.NotChangeRoleTips = false
  self:WithChangeBackToHero()
end

function BP_PlayerCharacter_C:WithChangeBackToHero()
  self:SeparateTwoKeyToOneCommand("Skill3", "SwitchMaster")
  self:ChangeBackToHeroUIPerform()
  self:EnableBattleWheel()
  local BattlePet = self:GetBattlePet()
  if BattlePet then
    BattlePet:HideBattlePet("Master", false)
  end
end

function BP_PlayerCharacter_C:RecoverHeroInfo()
  local Avatar = GWorld:GetAvatar()
  local HeroTempInfo = self.HeroTempInfo or Avatar.HeroTempInfo
  if nil ~= HeroTempInfo then
    local QuestRoleID = HeroTempInfo.QuestRoleID
    local AvatarInfo
    if QuestRoleID and 0 ~= QuestRoleID then
      AvatarInfo = AvatarUtils:GetBattleInfoByQuestRoleId(QuestRoleID, Avatar)
      if AvatarInfo.RoleInfo then
        AvatarInfo.RoleInfo.AvatarQuestRoleID = QuestRoleID
      end
    else
      AvatarInfo = AvatarUtils:GetDefaultBattleInfo(Avatar)
    end
    local PlayerController = self:GetController()
    AvatarInfo = AvatarUtils:UpdateBattleInfo(AvatarInfo, HeroTempInfo)
    PlayerController:SetAvatarInfo(CommonUtils.ObjId2Str(Avatar.Eid), AvatarInfo)
    self.HeroTempInfo = nil
    Avatar.HeroTempInfo = nil
  end
end

function BP_PlayerCharacter_C:RecoverBanSkills()
  print(_G.LogTag, "RecoverBanSkills", self.CurrentRoleId)
  if self.CurrentMasterBan then
    self:UnBanSkills()
    self.CurrentMasterBan = false
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar.CurrentMasterBan = false
    end
  end
end

function BP_PlayerCharacter_C:OnBattleStateChanged(RegionInBattle)
  if not RegionInBattle then
    return
  end
  if not self.CurrentMasterBan then
    return
  end
  print(_G.LogTag, "OnBattleStateChanged", RegionInBattle)
  self:ChangeBackToHero()
end

function BP_PlayerCharacter_C:BanSkills()
  local SkillNamesArray = TArray(0)
  for _, Skill in pairs(Const.AllSKillNames) do
    if not self:CheckSkillInActive(Skill) then
      SkillNamesArray:Add(Skill)
    end
  end
  local Controller = self:GetController()
  if Controller then
    Controller:BanSkills(SkillNamesArray, "MasterBan")
  end
end

function BP_PlayerCharacter_C:UnBanSkills()
  local Controller = self:GetController()
  if Controller then
    Controller:UnBanSkills("MasterUnBan")
  end
end

function BP_PlayerCharacter_C:RegionBanSkills()
  local SkillNamesArray = TArray(0)
  for _, Skill in pairs(Const.AllSKillNames) do
    if not self:CheckSkillInActive(Skill) then
      SkillNamesArray:Add(Skill)
    end
  end
  local Controller = self:GetController()
  if Controller then
    Controller:BanSkills(SkillNamesArray, "RegionBan")
  end
end

function BP_PlayerCharacter_C:RegionUnBanSkills()
  local Controller = self:GetController()
  if Controller then
    Controller:UnBanSkills("RegionUnBan")
  end
end

function BP_PlayerCharacter_C:MoveAlongSplineBanSkills()
  local SkillNamesArray = TArray(0)
  for _, Skill in pairs(Const.AllSKillNames) do
    if not self:CheckSkillInActive(Skill) then
      SkillNamesArray:Add(Skill)
    end
  end
  SkillNamesArray:Add(ESkillName.SwitchMasterOrHero)
  local Controller = self:GetController()
  if Controller then
    Controller:BanSkills(SkillNamesArray, "MoveAlongSpline")
  end
end

function BP_PlayerCharacter_C:MoveAlongSplineUnBanSkills()
  local Controller = self:GetController()
  if Controller then
    Controller:UnBanSkills("MoveAlongSpline")
  end
end

function BP_PlayerCharacter_C:ForbidActionWhileMoveAlongSpline(bForbid)
  local Controller = self:GetController()
  local SkillNamesArray = TArray(0)
  if Controller then
    if bForbid then
      local Skills = {
        ESkillName.Jump,
        ESkillName.Slide,
        ESkillName.BulletJump,
        ESkillName.Avoid,
        ESkillName.Crouch
      }
      self.SplineMoveForbidAction = {}
      for _, SkillName in ipairs(Skills) do
        if not Controller:CheckSkillInActive(SkillName) then
          table.insert(self.SplineMoveForbidAction, SkillName)
          SkillNamesArray:Add(SkillName)
        end
      end
      Controller:InActiveSkills(SkillNamesArray, "MoveAlongSpline")
    else
      self.SplineMoveForbidAction = self.SplineMoveForbidAction or {}
      for _, SkillName in ipairs(self.SplineMoveForbidAction) do
        SkillNamesArray:Add(SkillName)
      end
      self.SplineMoveForbidAction = nil
      Controller:ActiveSkills(SkillNamesArray, "MoveAlongSpline")
    end
  end
end

function BP_PlayerCharacter_C:ForbidSkillsInHooking(bForbid)
  local Skills = {
    ESkillName.Fire,
    ESkillName.ChargeBullet,
    ESkillName.Attack,
    ESkillName.Jump,
    ESkillName.Avoid,
    ESkillName.Skill1,
    ESkillName.Skill2,
    ESkillName.Skill3,
    ESkillName.Slide
  }
  local SkillNamesArray = TArray(0)
  for _, Skill in pairs(Skills) do
    SkillNamesArray:Add(Skill)
  end
  local Controller = self:GetController()
  if Controller then
    if bForbid then
      Controller:InActiveSkillsInHooking(SkillNamesArray)
    else
      Controller:ActiveSkillsEndHooking(SkillNamesArray)
    end
  end
end

function BP_PlayerCharacter_C:ForbidActiveSkills(bForbid)
  local Skills = {
    ESkillName.Skill1,
    ESkillName.Skill2,
    ESkillName.Skill3
  }
  self:ForbidSkills(bForbid, Skills)
end

function BP_PlayerCharacter_C:ForbidAllSkillsByBuff(bForbid)
  DebugPrint("lgc@ ForbidAllSkillsByBuff", bForbid)
  local DisableSkillsBuffId = Const.DungeonDisableAllSkillsBuffId
  if bForbid then
    DebugPrint("lgc@ AddBuffToTarget", DisableSkillsBuffId, self:GetName())
    Battle(self):AddBuffToTarget(self, self, DisableSkillsBuffId, -1, nil, nil)
  else
    DebugPrint("lgc@ RemoveBuffFromTarget", DisableSkillsBuffId, self:GetName())
    Battle(self):RemoveBuffFromTarget(self, self, DisableSkillsBuffId, false, -1)
  end
end

function BP_PlayerCharacter_C:ForbidAllSkills(bForbid)
  local Skills = {
    ESkillName.Skill1,
    ESkillName.Skill2,
    ESkillName.Skill3,
    ESkillName.Passive
  }
  self:ForbidSkills(bForbid, Skills)
end

function BP_PlayerCharacter_C:ForbidMeleeSkills(bForbid)
  local Skills = {
    ESkillName.Attack,
    ESkillName.FallAttack,
    ESkillName.HeavyAttack,
    ESkillName.SlideAttack
  }
  self:ForbidSkills(bForbid, Skills)
end

function BP_PlayerCharacter_C:ForbidRangedSkills(bForbid)
  local Skills = {
    ESkillName.Fire,
    ESkillName.ChargeBullet,
    ESkillName.HeavyShooting
  }
  self:ForbidSkills(bForbid, Skills)
end

function BP_PlayerCharacter_C:ForbidSkills(bForbid, Skills)
  local SkillNamesArray = TArray(0)
  for _, Skill in pairs(Skills) do
    SkillNamesArray:Add(Skill)
  end
  local Controller = self:GetController()
  if Controller then
    if bForbid then
      Controller:InActiveSkills(SkillNamesArray, "Ban")
    else
      Controller:ActiveSkills(SkillNamesArray, "UnBan")
    end
  end
end

function BP_PlayerCharacter_C:AfterLoading(Eid)
  if self.AfterLoadingDone then
    return
  end
  local bIsImmersionMode = EMCache:Get("ImmersionModel")
  if bIsImmersionMode then
    self:ImmersionModel()
  end
  self:RefreshCharUIByPlatform(true)
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar:CheckSubRegionType(nil, CommonConst.SubRegionType.Home) then
    self:CheckDraftCanProduce()
  end
  self.IsInDeliver = false
  self:SetActorHideTag("DeliveryMontage", false)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if GameInstance and Eid and Eid == self.Eid and GameInstance.ShouldPlayDeliveryEndMontage then
    local function NotifyBegin()
      DebugPrint("zwk OnDeliveryAfterLoadingMontageNotifyBegin")
      
      self:RemoveDisableInputTag("DeliverMontage")
    end
    
    local function Interrupted()
      DebugPrint("zwk OnDeliveryAfterLoadingInterrupted", GameInstance.ShouldPlayDeliveryEndMontage)
      self:RemoveDisableInputTag("DeliverMontage")
      GameInstance.ShouldPlayDeliveryEndMontage = false
    end
    
    local function Completed()
      DebugPrint("zwk OnDeliveryAfterLoadingMontageCompleted", GameInstance.ShouldPlayDeliveryEndMontage)
      GameInstance.ShouldPlayDeliveryEndMontage = false
    end
    
    local AllCallback = {
      OnNotifyBegin = NotifyBegin,
      OnInterrupted = Interrupted,
      OnCompleted = Completed
    }
    DebugPrint("zwk OnDeliveryAfterLoadingMontageBegin")
    if Avatar and Avatar.IsInRegionOnline and Avatar.CurrentOnlineType then
      self:ForceReSyncLocation()
      Avatar:SwitchOnlineState(Avatar.CurrentOnlineType, CommonConst.OnlineState.Normal)
    end
    self:ResetIdle()
    self:AddDisableInputTag("DeliverMontage")
    self:PlayTeleportAction(AllCallback, false, true, false)
    self.Mesh:GetAnimInstance():Montage_JumpToSection("End")
    self:SetCharacterTag("Interactive")
    
    local function RemoveDeliverTag()
      if self.DisableInputTags:Find("DeliverMontage") then
        DebugPrint("zwk RemoveDeliverTag")
      end
      self:RemoveDisableInputTag("DeliverMontage")
      self:SetActorHideTag("DeliveryMontage", false)
    end
    
    self:AddTimer(2, RemoveDeliverTag, false, 0)
  end
  self.AfterLoadingDone = true
  self:AddTimer(1, function()
    self.AfterLoadingDone = false
  end)
  self:UpdateTeammateGesture()
end

function BP_PlayerCharacter_C:GetIsInDelivery()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local LoadingUI = GameInstance:GetLoadingUI()
  local bIsInLoading = LoadingUI and LoadingUI.bIsInLoading
  local bIsInBlackScreen = UIManager(self):GetUIObj("BlackScreenXiaobai")
  return bIsInLoading or bIsInBlackScreen or GameInstance.ShouldPlayDeliveryEndMontage or self.IsInDeliver
end

function BP_PlayerCharacter_C:MulticastPlayDeliveryTakeoff_Lua(TeleportTag)
  DebugPrint("MulticastPlayDeliveryTakeoff_Lua", self.Eid, TeleportTag)
  if IsDedicatedServer(self) or self:IsMainPlayer() then
    return
  end
  self.DeliveryTakeoffPlayedTag = TeleportTag
  
  local function HidePlayer()
    if IsValid(self) then
      self:SetActorHideTag("DeliveryMontage", true)
    end
  end
  
  local AllCallback = {OnNotifyBegin = HidePlayer}
  self:InitCharacterInfo(self.InfoForInit)
  self:ResetIdle()
  self:PlayTeleportAction(AllCallback, false, true, false)
  self:AddTimer(3, HidePlayer, false, 0, "DeliveryHideProxy_" .. self.Eid)
end

function BP_PlayerCharacter_C:MulticastPlayDeliveryLanding_Lua(TeleportTag)
  DebugPrint("MulticastPlayDeliveryLanding_Lua", self.Eid, TeleportTag, self.DeliveryTakeoffPlayedTag)
  if IsDedicatedServer(self) or self:IsMainPlayer() then
    return
  end
  self.DeliveryTakeoffPlayedTag = nil
  local HideTimerHandle = "DeliveryHideProxy_" .. self.Eid
  if self:IsExistTimer(HideTimerHandle) then
    self:RemoveTimer(HideTimerHandle)
  end
  self:SetActorHideTag("DeliveryMontage", false)
  local AllCallback = {}
  self:PlayTeleportAction(AllCallback, false, true, false)
  self.Mesh:GetAnimInstance():Montage_JumpToSection("End")
end

function BP_PlayerCharacter_C:LoadHitDirection(HitDirectionsObject, Attacker)
  HitDirectionsObject.CurHitDirectionNum = HitDirectionsObject.CurHitDirectionNum + 1
  CoroutineUtils.RunAsyncTask(self, "CreateHitDirectionHandler" .. HitDirectionsObject.CurHitDirectionNum, function(CoroutineObj)
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    local HitDirection = UIManager:LoadUIAsync("BattleHitDirection", CoroutineObj, Attacker, self)
    HitDirectionsObject:AddToQueue(HitDirection)
  end)
end

function BP_PlayerCharacter_C:DungeonOtherPlayerLeave()
  if not self:IsMainPlayer() and IsClient(self) then
    EventManager:FireEvent(EventID.OnDungeonOtherPlayerLeave, self)
    local UIObj = UIManager(self):GetUIObj("TeamToast")
    if UIObj then
      UIManager(self):UnLoadUINew("TeamToast")
    end
    UIManager(self):LoadUINew("TeamToast", self.PlayerState, false)
  end
end

function BP_PlayerCharacter_C:SetCollisionProfileOverlapAll(bSet)
  DebugPrint("BP_PlayerCharacter_C:SetCollisionProfileOverlapAll", bSet, self.CachedPlayerCollisionProfile)
  local bCurrentSet = self.CachedPlayerCollisionProfile ~= nil
  if bCurrentSet == bSet then
  end
  if bSet then
    self.CachedPlayerCollisionProfile = self.CapsuleComponent:GetCollisionProfileName()
    self.CapsuleComponent:SetCollisionResponseToAllChannels(UE4.ECollisionResponse.ECR_Overlap)
    if self.SkillBlockCapsule then
      self.SkillBlockCapsuleCachedCollision = self.SkillBlockCapsule:GetCollisionEnabled()
      self.SkillBlockCapsule:SetCollisionEnabled(ECollisionEnabled.NoCollision)
    end
  else
    self.CapsuleComponent:SetCollisionProfileName("Pawn", false)
    self.CachedPlayerCollisionProfile = nil
    if self.SkillBlockCapsule then
      self.SkillBlockCapsule:SetCollisionEnabled(self.SkillBlockCapsuleCachedCollision)
    end
  end
end

function BP_PlayerCharacter_C:NeedArmoryHelper()
  return GWorld:GetAvatar() ~= nil
end

function BP_PlayerCharacter_C:RequestDeadAsyncTravel(RespawnPointParams)
  self:DisablePlayerInputInDeliver(true)
  local GameInstance = GWorld.GameInstance
  local TalkContext = GameInstance:GetTalkContext()
  local UIManager = UIManager(GameInstance)
  local EMGameState = UE4.UGameplayStatics.GetGameState(self)
  local PlayerController = self:GetController()
  local bForceAsyncLoading = false
  local bResetCamera = false
  local Transform = RespawnPointParams.Transform
  
  local function FadeOutCallback()
    UIManager:HideCommonBlackScreen("DeadAsyncTravel")
    local TaskIndicator = UIManager:GetUIObj("MainTaskIndicator")
    if IsValid(TaskIndicator) then
      TaskIndicator:SetVisibility(UE4.ESlateVisibility.Visible)
    end
    local SceneMgrComponent = GameInstance:GetSceneManager()
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    local LevelLoader = GameMode:GetLevelLoader()
    SceneMgrComponent:ShowOrHideAllSceneGuideIcon(true)
    self:EnableInput(PlayerController)
    if IsValid(LevelLoader) then
      local TargetLevelId = GameMode:GetLevelLoader():GetLevelIdByLocation(Transform.Translation)
      LevelLoader:RemoveArtLevelLoadedCompleteCallback(TargetLevelId)
    end
    self:DisablePlayerInputInDeliver(false)
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:FailTrackingQuest()
    end
  end
  
  local function FadeInCallback()
    local GameInstance = GWorld.GameInstance
    local UIManager = GameInstance:GetGameUIManager()
    local SceneMgrComponent = GameInstance:GetSceneManager()
    SceneMgrComponent:ShowOrHideAllSceneGuideIcon(false)
    local TaskIndicator = UIManager:GetUIObj("MainTaskIndicator")
    if IsValid(TaskIndicator) then
      TaskIndicator:SetVisibility(UE4.ESlateVisibility.Collapsed)
    end
    self:DisableInput()
    self:QuickRecovery()
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    
    local function SetActorTransform()
      GameMode:SetActorLocationAndRotationByTransform(0, Transform, true)
      self:SetSafeLocation()
      if bResetCamera then
        self:GetController():SetControlRotation(self:K2_GetActorRotation())
      end
    end
    
    local LevelLoader = GameMode:GetLevelLoader()
    self.DurationEnd = false
    self.TravelFinish = false
    
    local function TryFadeOut()
      if self.DurationEnd and self.TravelFinish then
        self.DurationEnd = nil
        self.TravelFinish = nil
        FadeOutCallback()
      end
    end
    
    local function TravelFinishCallback()
      self.TravelFinish = true
      TryFadeOut()
    end
    
    local function DurationEndCallback()
      self.DurationEnd = true
      TryFadeOut()
    end
    
    GameMode:AddTimer(RespawnPointParams.ContinueTime, DurationEndCallback, false, 0, "CommonBlackScreenContinueTimer", true)
    if IsValid(LevelLoader) then
      local TargetLevelId = GameMode:GetLevelLoader():GetLevelIdByLocation(Transform.Translation)
      local CurrentLevelId = GameMode:GetLevelLoader():GetLevelIdByLocation(self:K2_GetActorLocation())
      local WorldCompositionSubsystem = GameMode:GetWCSubSystem()
      if WorldCompositionSubsystem then
        if bForceAsyncLoading then
          WorldCompositionSubsystem:RequestAsyncTravel(TalkContext.Player, Transform, {TalkContext, TravelFinishCallback}, bResetCamera)
        elseif WorldCompositionSubsystem:IsBigObjectLevelLoadedByLocation(Transform.Translation) then
          SetActorTransform()
          TravelFinishCallback()
        else
          WorldCompositionSubsystem:RequestAsyncTravel(TalkContext.Player, Transform, {TalkContext, TravelFinishCallback}, bResetCamera)
        end
        return
      else
      end
      if LevelLoader:GetLevelLoaded(TargetLevelId) then
        SetActorTransform()
        TravelFinishCallback()
        return
      end
      if TargetLevelId ~= CurrentLevelId then
        LevelLoader:BindArtLevelLoadedCompleteCallback(TargetLevelId, function()
          SetActorTransform()
          TravelFinishCallback()
        end)
        LevelLoader:LoadArtLevel(TargetLevelId)
      else
        SetActorTransform()
        TravelFinishCallback()
      end
    else
      SetActorTransform()
      TravelFinishCallback()
    end
  end
  
  UIManager:ShowCommonBlackScreen({
    BlackScreenHandle = "DeadAsyncTravel",
    BlackScreenText = GText(RespawnPointParams.FailBlackScreenText),
    InAnimationObj = self,
    InAnimationPlayTime = RespawnPointParams.FadeInTime or nil,
    InAnimationCallback = FadeInCallback,
    OutAnimationObj = self,
    OutAnimationCallback = nil,
    OutAnimationPlayTime = RespawnPointParams.FadeOutTime or nil
  })
end

function BP_PlayerCharacter_C:TeleportToCloestTeleportPoint(OnTeleportSucceedDel, TargetLoc)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not GameMode then
    return false
  end
  if not GameMode:IsInRegion() then
    return
  end
  local WCSubsystem = GameMode:GetWCSubSystem()
  if not WCSubsystem then
    return
  end
  local RegionDataMgrSubSystem = GameMode:GetRegionDataMgrSubSystem()
  if not RegionDataMgrSubSystem then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  local ActorLocation = self:K2_GetActorLocation()
  if TargetLoc then
    ActorLocation = TargetLoc
  end
  local MinDistance = 2100000000
  local FinalStaticCreator
  for _, StaticCreator in pairs(GameState.StaticCreatorMap) do
    if StaticCreator.UnitId == CommonConst.DeliveryAnchorMechanismUnitId and StaticCreator.UnitType == "Mechanism" then
      local LuaTableIndex = RegionDataMgrSubSystem:GetLuaDataIndex(StaticCreator.CreatedWorldRegionEid)
      if LuaTableIndex < 0 then
      else
        local bIsOpen = RegionDataMgrSubSystem.DataPool.RegionData[LuaTableIndex] and RegionDataMgrSubSystem.DataPool.RegionData[LuaTableIndex].State and RegionDataMgrSubSystem.DataPool.RegionData[LuaTableIndex].State.OpenState
        if not bIsOpen then
        else
          local Distance = ActorLocation:DistSquared(StaticCreator:K2_GetActorLocation())
          if MinDistance > Distance then
            MinDistance = Distance
            FinalStaticCreator = StaticCreator
          end
        end
      end
    end
  end
  if not FinalStaticCreator then
    for WorldRegionEid, CreatorId in pairs(RegionDataMgrSubSystem.CurRegionDeliverNew:ToTable()) do
      if RegionDataMgrSubSystem:CheckDeliverMechanismIsDefault(CreatorId) then
        FinalStaticCreator = GameState.StaticCreatorMap:FindRef(CreatorId)
        break
      end
    end
  end
  local PointIndex = 1
  if FinalStaticCreator then
    for _, Data in pairs(DataMgr.TeleportPoint) do
      if Data.StaticId == FinalStaticCreator.StaticCreatorId then
        PointIndex = Data.TeleportPointPos
      end
    end
  end
  local LevelName = GameMode:GetWCSubSystem():GetParentLevelIdByLocation(FinalStaticCreator and FinalStaticCreator:K2_GetActorLocation() or self.CurrentLocation)
  local WorldLoader = GameMode:GetLevelLoader()
  local TargtePoint = WorldLoader:GetStartPointByManager(LevelName, PointIndex)
  local Transform = TargtePoint:GetTransform()
  WCSubsystem:RequestAsyncTravel(self, Transform, {
    self,
    function()
      if OnTeleportSucceedDel then
        OnTeleportSucceedDel()
      end
    end
  })
  return true
end

function BP_PlayerCharacter_C:InpActEvt_GlobalSlow_K2Node_InputActionEvent_1(Key)
  if TeamController and TeamController:GetTeamPopupBarOpen() then
    return
  end
  DebugPrint(LXYTag, "BP_PlayerCharacter_C:InpActEvt_GlobalSlow_K2Node_InputActionEvent_1")
  self.Overridden.InpActEvt_GlobalSlow_K2Node_InputActionEvent_1(self, Key)
end

function BP_PlayerCharacter_C:CallClientPrint_Lua(Text)
  print(LogTag, "服务器的输出为:" .. tostring(Text))
end

function BP_PlayerCharacter_C:SetEnableFallAtkDir()
  local bEnableFallAtkDir = EMCache:Get("EnableFallAtkDir")
  if nil == bEnableFallAtkDir then
    local OptionInfo = DataMgr.Option.FallAttackDirection
    local DefaultValue = OptionInfo.DefaultValue
    if (CommonUtils.GetRuntimePlatform(self) == "Mobile" or GWorld.GameInstance and GWorld.GameInstance:GetUseMapPhoneInPC()) and OptionInfo.DefaultValueM then
      DefaultValue = OptionInfo.DefaultValueM
    end
    bEnableFallAtkDir = true
    if "False" == DefaultValue then
      bEnableFallAtkDir = false
    end
  end
  self:UpdateEnableFallAtkDir(bEnableFallAtkDir)
end

function BP_PlayerCharacter_C:UpdateEnableFallAtkDir(Enable)
  self.Overridden.UpdateEnableFallAtkDir(self, Enable)
  EMCache:Set("EnableFallAtkDir", Enable)
end

function BP_PlayerCharacter_C:SetEnableStrafeCircleFromCache()
  local bEnableStrafeCircle = EMCache:Get("bEnableStrafeCircle")
  if nil == bEnableStrafeCircle then
    local OptionInfo = DataMgr.Option and DataMgr.Option.bEnableStrafeCircle
    local DefaultValue = OptionInfo and OptionInfo.DefaultValue
    if (CommonUtils.GetRuntimePlatform(self) == "Mobile" or GWorld.GameInstance and GWorld.GameInstance:GetUseMapPhoneInPC()) and OptionInfo and OptionInfo.DefaultValueM then
      DefaultValue = OptionInfo.DefaultValueM
    end
    bEnableStrafeCircle = true
    if "False" == DefaultValue then
      bEnableStrafeCircle = false
    end
  end
  self:UpdateEnableStrafeCircle(bEnableStrafeCircle)
end

function BP_PlayerCharacter_C:UpdateEnableStrafeCircle(Enable)
  self.bEnableStrafeCircle = Enable
  EMCache:Set("bEnableStrafeCircle", Enable)
end

function BP_PlayerCharacter_C:GetCurrentCharUI()
  local BattleCharInfo = DataMgr.BattleChar[self.CurrentRoleId]
  if BattleCharInfo.CharUIId then
    return self:GetCharUIObj(BattleCharInfo.CharUIId)
  end
end

function BP_PlayerCharacter_C:GetCharUIObj(CharUIId)
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if not IsValid(UIManager) then
    return nil
  end
  local GradeLevel = self:GetAttr("GradeLevel") or 0
  local CharUIInfo = DataMgr.BattleCharUI[CharUIId][GradeLevel]
  return UIManager:GetUIObj(CharUIInfo.UIName)
end

function BP_PlayerCharacter_C:K2_OnEndViewTarget(PC)
  EventManager:FireEvent(EventID.OnEndViewTarget)
end

function BP_PlayerCharacter_C:K2_OnBecomeViewTarget(PC)
  rawset(self, "Controller", PC)
  rawset(PC, "PlayerCameraManager", PC.PlayerCameraManager)
  EventManager:FireEvent(EventID.OnBecomeViewTarget)
end

function BP_PlayerCharacter_C:SetRegionOnlineState()
  local bAutoJoin = EMCache:Get("AutoJoin")
  if nil == bAutoJoin then
    local OptionInfo = DataMgr.Option.AutoJoin
    local DefaultValue = OptionInfo.DefaultValue
    if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionInfo.DefaultValueM then
      DefaultValue = OptionInfo.DefaultValueM
    end
    bAutoJoin = true
    if "False" == DefaultValue then
      bAutoJoin = false
    end
  end
  self:UpdateRegionOnlineState(bAutoJoin)
end

function BP_PlayerCharacter_C:UpdateRegionOnlineState(bOpen)
  self.bOpenRegionOnline = bOpen
  EMCache:Set("AutoJoin", bOpen)
end

function BP_PlayerCharacter_C:GetPlayerGender(bOpen)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    return Avatar.Sex
  else
    return 0
  end
end

function BP_PlayerCharacter_C:GetTeamMemberEidArray()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if not (TeamController and TeamController:GetModel()) or not GameInstance then
    return {}
  end
  local ScenceManager = GameInstance:GetSceneManager()
  if not ScenceManager or not ScenceManager.RegionOnlineCharacterInfo then
    return {}
  end
  local Team = TeamController:GetModel():GetTeam() or {}
  local Eids = {}
  for _, TeamMember in pairs(Team.Members or {}) do
    if TeamMember then
      table.insert(Eids, ScenceManager.RegionOnlineCharacterInfo[TeamMember.Uid])
    end
  end
  return Eids
end

function BP_PlayerCharacter_C:EnterRegionOnlineRegisterTeamEvent(bEnterRegionOnline)
  if not TeamController or not TeamController:GetModel() then
    return
  end
  local RegionSyncSubsys = UE4.URegionSyncSubsystem.GetInstance(self)
  if bEnterRegionOnline then
    TeamController:RegisterEvent(self, function(self, EventId, ...)
      DebugPrint("EnterRegionOnlineRegisterTeamEvent  " .. EventId)
      if EventId == TeamCommon.EventId.TeamOnAddPlayer then
        local TeamMember = (...)
        if RegionSyncSubsys and TeamMember and TeamMember.Eid then
          RegionSyncSubsys:SetOnlinePlayerTeamMember(CommonUtils.ObjId2Str(TeamMember.Eid), true)
        end
      elseif EventId == TeamCommon.EventId.TeamOnDelPlayer then
        local TeamMember = (...)
        if RegionSyncSubsys and TeamMember and TeamMember.Eid then
          RegionSyncSubsys:SetOnlinePlayerTeamMember(CommonUtils.ObjId2Str(TeamMember.Eid), true)
        end
      elseif EventId == TeamCommon.EventId.TeamOnInit or EventId == TeamCommon.EventId.TeamLeave then
        local bIsTeamMember = EventId == TeamCommon.EventId.TeamOnInit
        local Team = (...)
        local TeamData = Team or TeamController:GetModel():GetTeam()
        if not TeamData or not TeamData.Members then
          return
        end
        for _, Member in pairs(TeamData.Members) do
          if RegionSyncSubsys then
            RegionSyncSubsys:SetOnlinePlayerTeamMember(CommonUtils.ObjId2Str(Member.Eid), bIsTeamMember)
          end
        end
      end
    end)
  else
    TeamController:UnRegisterEvent(self)
  end
end

function BP_PlayerCharacter_C:OnChangeNickName(NewNickName)
  local Comp = self:GetOrCreateHeadWidgetComponent()
  if not IsValid(Comp) then
    return
  end
  Comp:DisableNameWidget()
  Comp:EnableNameWidget(NewNickName)
end

function BP_PlayerCharacter_C:OnChangeTitle(PrefixId, SuffixId, TitleFrameId)
  self:RefreshTitle(PrefixId, SuffixId, TitleFrameId)
end

function BP_PlayerCharacter_C:RefreshGuildSign()
  local Avatar = GWorld:GetAvatar()
  local Comp = self:GetHeadWidgetComponent()
  local UniformWidget = IsValid(Comp) and Comp:GetWidget() or nil
  local NameWidget = IsValid(UniformWidget) and UniformWidget.Npc_Name_PC or nil
  if Avatar and IsValid(NameWidget) then
    NameWidget:RefreshGuildSign(Avatar)
  end
end

function BP_PlayerCharacter_C:EnableNameWidget()
  EventManager:AddEvent(EventID.OnChangeNickName, self, self.OnChangeNickName)
  EventManager:AddEvent(EventID.OnChangeTitle, self, self.OnChangeTitle)
  EventManager:AddEvent(EventID.OnLocalGuildBadgeChange, self, self.RefreshGuildSign)
  local bFirtInit = self:GetHeadWidgetComponent() == nil
  local Comp = self:GetOrCreateHeadWidgetComponent()
  if bFirtInit and IsValid(Comp) then
    Comp:DisableNameWidget()
    Comp:DisableTitleWidget()
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    self:OnChangeNickName(Avatar.Nickname)
    self:RefreshGuildSign()
    self:OnChangeTitle(Avatar.TitleBefore, Avatar.TitleAfter, Avatar.TitleFrame)
  end
end

function BP_PlayerCharacter_C:DisableNameWidget()
  local Comp = self:GetHeadWidgetComponent()
  if not IsValid(Comp) then
    return
  end
  EventManager:RemoveEvent(EventID.OnChangeNickName, self)
  EventManager:RemoveEvent(EventID.OnChangeTitle, self)
  EventManager:RemoveEvent(EventID.OnLocalGuildBadgeChange, self)
  Comp:DisableNameWidget()
  Comp:DisableTitleWidget()
end

function BP_PlayerCharacter_C:SetVirtualJoystickEnableMoveLockFromCache()
  local CachedVirtualJoystickEnableMoveLock = EMCache:Get("VirtualJoystickMoveLock")
  if nil == CachedVirtualJoystickEnableMoveLock then
    local DefaultValue = true
    local DefaultValueString
    local OptionInfo = DataMgr.Option.MoveLock
    if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionInfo and OptionInfo.DefaultValueM then
      DefaultValueString = OptionInfo.DefaultValueM
    else
      DefaultValueString = OptionInfo.DefaultValue
    end
    if "False" == DefaultValueString then
      DefaultValue = false
    elseif "True" == DefaultValueString then
      DefaultValue = true
    end
    EMCache:Set("VirtualJoystickMoveLock", DefaultValue)
    CachedVirtualJoystickEnableMoveLock = DefaultValue
  end
  UIManager(self):SetVirtualJoystickEnableMoveLock(CachedVirtualJoystickEnableMoveLock)
end

function BP_PlayerCharacter_C:UpdateVirtualJoystickEnableMoveLock(bEnable)
  EMCache:Set("VirtualJoystickMoveLock", bEnable)
  UIManager(self):SetVirtualJoystickEnableMoveLock(bEnable)
end

function BP_PlayerCharacter_C:CheckUnreleasedCharCheat()
  if 0 ~= self.AvatarQuestRoleID then
    return
  end
  local CharId = self.CurrentRoleId
  if not CharId or 0 == CharId then
    return
  end
  local CharData = DataMgr.Char[CharId]
  if not CharData then
    return
  end
  if CommonUtils.IsOpenVersion(CharData.OpenVersion) then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  DebugPrint("gmy@BP_PlayerCharacter_C BP_PlayerCharacter_C:CheckUnreleasedCharCheat", CharId)
  local JsonMsg = Json.encode({
    CheatMsg = string.format("UnreleasedChar CharId=%d OpenVersion=%s", CharId, tostring(CharData.OpenVersion))
  })
  Avatar:CallServerMethod("SendCheatMsgToServer", CommonConst.MonitorCheatType.UnreleasedChar, JsonMsg)
end

function BP_PlayerCharacter_C:CallResetFormationOffsetNowIndexs()
  local PreRoleId = self.PreRoleId
  local CurrentRoleId = self.CurrentRoleId
  if not PreRoleId or not CurrentRoleId then
    return
  end
  if PreRoleId <= 0 or CurrentRoleId <= 0 then
    return
  end
  if PreRoleId == CurrentRoleId then
    return
  end
  if self.ResetFormationOffsetNowIndexs then
    self:ResetFormationOffsetNowIndexs()
  end
end

function BP_PlayerCharacter_C:OnChangeRole()
  self:CallResetFormationOffsetNowIndexs()
  self:CheckUnreleasedCharCheat()
end

AssembleComponents(BP_PlayerCharacter_C, {
  "GetDamageInstigatorCurrentAngle"
})
return BP_PlayerCharacter_C

require("UnLua")
local UIUtils = require("Utils.UIUtils")
local TimeUtils = require("Utils.TimeUtils")
local ChatCommon = require("BluePrints.UI.WBP.Chat.ChatCommon")
local SignBoardBubbleTalkModel = require("BluePrints.UI.WBP.SignBoardBubble.SignBoardBubbleTalkModel")
local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
local BattleHUDCommonConst = require("BluePrints.UI.UI_Phone.Battle.BattleHUDCommonConst")
local TaskUtils = require("BluePrints.UI.TaskPanel.TaskUtils")
local AllPlayerBloodState = require("BluePrints.UI.BloodBar.BloodBarUtils").AllBloodState
local CoopUtils = require("BluePrints.UI.WBP.Activity.PC.Coop.CoopUtils")
local EMCache = require("EMCache.EMCache")
local HyperWeaponUtils = require("Utils.HyperWeaponUtils")
local GuildPermissionUtils = require("BluePrints.UI.WBP.Guild.Common.GuildPermissionUtils")
local TeamHallCommon = require("BluePrints.UI.WBP.TeamHall.TeamHallCommon")
local TeamHallController = require("BluePrints.UI.WBP.TeamHall.TeamHallController")
local WBP_Battle_C = Class("BluePrints.UI.BP_UIState_C")
local TrackKeyTipBPPath = "WidgetBlueprint'/Game/UI/WBP/Battle/PC/WBP_Battle_TrackKeyTip_P.WBP_Battle_TrackKeyTip_P'"
WBP_Battle_C._components = {
  "BluePrints.UI.WBP.Chat.View.WBP_Battle_C_ChatComp",
  "BluePrints.UI.WBP.Team.View.WBP_Battle_C_TeamComp",
  "BluePrints.UI.WBP.Common.WBP_Battle_C_WaterMarkComp",
  "BluePrints.UI.HotUpdate.WBP_Battle_C_HotUpdateComp"
}

function WBP_Battle_C:Construct()
  EventManager:AddEvent(EventID.GameViewportInputKeyPressed, self, self.OnInputKeyPressed)
  EventManager:AddEvent(EventID.GameViewportInputKeyReleased, self, self.OnInputKeyReleased)
  WBP_Battle_C.Super.Construct(self)
  if self.Platform == nil then
    self.Platform = CommonUtils.GetDeviceTypeByPlatformName(self)
  end
  self.OnVisibilityChanged:Add(self, function(self, Visibility)
    if self:IsVisible() then
      if self.LastSkillFeatureHideTag then
        self.LastSkillFeatureHideTag = nil
        return
      end
      self:HandleFadeInResume()
    end
  end)
  self.ColorAndOpacityDelegate:Bind(self, function(self)
    if 1 == self.ColorAndOpacity.SpecifiedColor.A then
      self:HandleFadeInResume()
    end
  end)
  self.PlayInOutSystems = {}
end

function WBP_Battle_C:OnLoaded(...)
  self.Super.OnLoaded(self, ...)
  self:TryRecoverUI()
  self:InitUID()
  self:InitChat()
  self:InitTeam()
  self:ListenForInputAction("OpenArmory", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenArmory
  })
  self:ListenForInputAction("OpenBag", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenBag
  })
  self:ListenForInputAction("OpenDNASeasonBag", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenDNASeasonBag
  })
  self:ListenForInputAction("OpenPlay", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenPlay
  })
  self:ListenForInputAction("OpenTask", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenTaskPanel
  })
  self:ListenForInputAction("OpenMenu", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenCommonSetupByEsc
  })
  self:ListenForInputAction("OpenGuideBook", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenGuideBook
  })
  self:ListenForInputAction("OpenEvent", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenEvent
  })
  self:ListenForInputAction("OpenForge", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenForge
  })
  self:ListenForInputAction("OpenGacha", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenGacha
  })
  self:ListenForInputAction("OpenBattlePass", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenBattlePass
  })
  self:ListenForInputAction("OpenCamera", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenCamera
  })
  self:ListenForInputAction("GamepadOpenSystem", EInputEvent.IE_Pressed, false, {
    self,
    self.ShowSystemEntrance
  })
  self:ListenForInputAction("GamepadOpenSystem", EInputEvent.IE_Released, false, {
    self,
    self.CloseSystemEntrance
  })
  self:ListenForInputAction("OpenAppearanceGestureGruop", EInputEvent.IE_Released, false, {
    self,
    self.OpenAppearanceGestureGruop
  })
  self:ListenForInputAction("OpenTeamHall", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenTeamHall
  })
  self:AddDispatcher(EventID.ShowTeammateBloodUI, self, self.AddTeammateUI)
  self:AddDispatcher(EventID.CloseTeammateBloodUI, self, self.RemoveTeammateUI)
  self:AddDispatcher(EventID.OnMainUIReddotUpdate, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.OnCompleteProduce, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.OnBlueComplete, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.OnReceiveNewQuest, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.OnAchvRedPoint, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.CharDie, self, self.OnTeammateDie)
  self:AddDispatcher(EventID.CharRecover, self, self.OnTeammateRecovery)
  self:AddDispatcher(EventID.OnGotTopicReward, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.OnReceiveNewQuest, self, self.UpdateRedDotStates)
  self:AddDispatcher(EventID.UnLoadUI, self, self.OnSystemUIUnLoad)
  self:AddDispatcher(EventID.OnChangeKeyBoardSet, self, self.InitBtnList)
  self:AddDispatcher(EventID.OnSwitchRole, self, self.OnSwitchRole)
  self:AddDispatcher(EventID.OnSlideMechStateChanged, self, self.OnSlideMechStateChanged)
  self:AddDispatcher(EventID.OnHomeBaseBtnPlayAnim, self, self.OnHomeBaseBtnPlayAnim)
  self:AddDispatcher(EventID.ShowOrHideMainPlayerBloodUI, self, self.ShowOrHideMainPlayerBloodUI)
  self:AddDispatcher(EventID.OnTempleRightUI, self, self.OnTempleRightUI)
  self:AddDispatcher(EventID.InitShootTargetUI, self, self.InitShootTargetUI)
  self:AddDispatcher(EventID.OnSoloTreasureScoreAndBagUI, self, self.OnSoloTreasureScoreAndBagUI)
  self:AddDispatcher(EventID.OnPartyProgressStart, self, self.OnPartyProgressStart)
  self:AddDispatcher(EventID.OnModBookQuestFinished, self, self.OnModBookQuestFinished)
  self:AddDispatcher(EventID.OnNotifyShowLargeCountDown, self, self.OnNotifyShowLargeCountDown)
  self:AddDispatcher(EventID.OnNotifyCommonCountDown, self, self.OnNotifyCommonCountDown)
  self:AddDispatcher(EventID.OnNewDetectiveQuestion, self, self.OnNewDetectiveQuestion)
  self:AddDispatcher(EventID.OnHomeBaseeBtnShowNewClue, self, self.OnHomeBaseeBtnShowNewClue)
  self:AddDispatcher(EventID.OnEnableGuideBookKey, self, self.EnableGuideBookKey)
  self:AddDispatcher(EventID.OnTheaterJoinPerformGame, self, self.TheaterJoinPerformGame)
  self:AddDispatcher(EventID.OnTheaterJoinPerformGameFail, self, self.TheaterJoinPerformGameFail)
  self:AddDispatcher(EventID.OnTheaterPerformGameStart, self, self.TheaterPerformGameStart)
  self:AddDispatcher(EventID.OnTheaterPerformGameNotice, self, self.OnTheaterPerformGameNotice)
  self:AddDispatcher(EventID.OnSettingSystemLanguageChanged, self, self.OnGameLanguageChanged)
  self:AddDispatcher(EventID.OnMobileHudPlanChanged, self, self.UpdateMobileLayoutInfoByServerData)
  self:AddDispatcher(EventID.OnTeleportReady, self, self.TeleportReady)
  self:AddDispatcher(EventID.OnSwitchWeapon, self, self.RefreshSpiritualized)
  self:AddDispatcher(EventID.OnSelectWeapon, self, self.RefreshSpiritualized)
  TeamHallController:RegisterEvent(self, self.OnTeamHallUpdate)
  self:AddDispatcher(EventID.UpdateMainPlayerWeaponSp, self, function(self, NowWeaponSp, bImmediate, OwnerActor)
    if not IsValid(OwnerActor) or not OwnerActor:IsMainPlayer() then
      return
    end
    self:RefreshSpiritualized({
      CurrentWeaponSp = NowWeaponSp,
      bImmediate = true == bImmediate
    })
  end)
  self:AddDispatcher(EventID.UpdateMainPlayerMaxWeaponSp, self, function(self, NowMaxWeaponSp, OwnerActor)
    if not IsValid(OwnerActor) or not OwnerActor:IsMainPlayer() then
      return
    end
    self:RefreshSpiritualized({MaxWeaponSp = NowMaxWeaponSp})
  end)
  self:AddDispatcher(EventID.UpdateMainPlayerSecondaryResource, self, function(self, NowSecondaryResource, OwnerActor)
    if not IsValid(OwnerActor) or not OwnerActor:IsMainPlayer() then
      return
    end
    AIDeBugLog.Log("AIDeBug_Attribute_SecondaryResource", "UI_RECV", {
      Now = NowSecondaryResource,
      Owner = tostring(OwnerActor)
    })
    self:RefreshSpiritualized({CurrentSecondaryCount = NowSecondaryResource})
  end)
  self:AddDispatcher(EventID.OnRepClientDungeonMessage, self, self.RepClientDungeonMessage)
  self:AddDispatcher(EventID.OnAsyncCombatSingleModeProgressUpdate, self, self.AsyncCombatSingleModeProgressUpdate)
  local NodeName = DataMgr.ReddotNode.Quest.Name
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    ReddotManager.AddListenerEx(NodeName, self, function(self, Count, RdType, RdName)
      if Count > 0 then
        self.Btn_Task.Common_Item_Subsize_New_PC:SetVisibility(UE4.ESlateVisibility.HitTestInvisible)
      else
        self.Btn_Task.Common_Item_Subsize_New_PC:SetVisibility(UE4.ESlateVisibility.Collapsed)
      end
    end)
  end
  if not self:InitWithMainCharacter() then
    self:AddDispatcher(EventID.CloseLoading, self, self.InitWithMainCharacter)
  end
  self.SystemHideTags = {}
  self.IsPlayOutAnim = false
  if Avatar and Avatar.Suits and Avatar.Suits.PlayerCharacterSuit and Avatar.Suits.PlayerCharacterSuit.HideUIInScreen and Avatar.Suits.PlayerCharacterSuit.HideUIInScreen.GuideBook then
    self.HideGuideBookBtn = true
  else
    self.HideGuideBookBtn = false
  end
  self.HideSystemEntrance = false
  self:InitConditionMapSystem()
  self.VB_Teammate_Phantom:ClearChildren()
  self.VB_Teammate_Phantom:SetVisibility(UE4.ESlateVisibility.Collapsed)
  if self.Battle_Char_PC_0 then
    self.Battle_Char_PC_0:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    self.Char_Skill:InitSkillAfterCharInitReady()
  else
    self.Char_Skill:InitSkillAfterCharInitReady()
  end
  self.PlayerBloodBar = self.HUD_MainBar
  self.Battle_Map.Battle = self
  self.Map_Img:SetVisibility(ESlateVisibility.Collapsed)
  self:PlayAnimation(self.CollapsedMap)
  self.Battle_Map:SetVisibility(0)
  if self.Btn_Close then
    self.Btn_Close.OnClicked:Clear()
    self.Btn_Close.OnClicked:Add(self, self.OnBattleMapClose)
  end
  self.SizeBox_Map:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.Task:ClearChildren()
  self.Pos_Weekly:ClearChildren()
  self.Pos_Abyss_CountDown:ClearChildren()
  self.Pos_Abyss_CountDown_1:ClearChildren()
  self.Pos_ModAchive:ClearChildren()
  self.Pos_TempleProgress:ClearChildren()
  self.Pos_Weekly_Buff:ClearChildren()
  self.Pos_GuildWarScore:ClearChildren()
  self.Pos_LowHealth:ClearChildren()
  self.Pos_Rouge_CountDown:ClearChildren()
  self.Pos_TempleRight:ClearChildren()
  self.Pos_SoloTreasure_Score:ClearChildren()
  if self.Pos_Spiritualized then
    self.Pos_Spiritualized:ClearChildren()
  end
  self.TeammateEidSet = {}
  self.Pos_Coop:ClearChildren()
  self:HidePlayerDeadUI()
  self:InitKeyTip()
  self:HideDynamicEventUI()
  self:CreatTakeAimIndicator()
  self.Btn_Task.IsBtnTask = true
  self:InitGameJumpWord()
  self:CheckTheaterEventState()
  self:InitAsyncCombatHUD()
  self:InitGuildConstructHUD()
  self:UpdateMobileLayoutInfoByServerData("Update")
end

function WBP_Battle_C:CloseOpenBagListening()
  self:StopListeningForInputAction("OpenBag", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenDNASeasonBag", EInputEvent.IE_Pressed)
end

function WBP_Battle_C:CloseOpenGuideMainListening()
  self:StopListeningForInputAction("OpenGuideBook", EInputEvent.IE_Pressed)
end

function WBP_Battle_C:OnGameLanguageChanged()
  self:InitMainUIInBigWorld()
  self:RefreshTeamWhenEnterGame(not GWorld:IsStandAlone())
  local Avatar = GWorld:GetAvatar()
  local QuestChainId = Avatar.TrackingQuestChainId
  if QuestChainId then
    local QuestId
    if Avatar.QuestChains[QuestChainId] and Avatar.QuestChains[QuestChainId].DoingQuestId then
      QuestId = Avatar.QuestChains[QuestChainId].DoingQuestId
    end
    if QuestId then
      local TaskDetailInfo = TaskUtils:GetQuestDetail(QuestChainId, QuestId)
      local STLTaskInfo = TaskUtils:TaskDetailInfo2STLTaskInfo(TaskDetailInfo)
      local TaskBar = TaskUtils.GetTaskBarWidget()
      TaskBar:UpdateTaskInfo(STLTaskInfo, "Add")
    end
  end
  local CurDungeonType = WorldTravelSubsystem():GetCurrentDungeonType()
  if CurDungeonType == CommonConst.DungeonType.SoloTreasure then
    UIManager(self):LoadUINew("SoloTreasureCountDownTip", true)
  end
end

function WBP_Battle_C:OnTeamHallUpdate(EventId)
  if EventId == TeamHallCommon.EventId.TeamRequestNew then
    self.Btn_Recruit.New:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  elseif EventId == TeamHallCommon.EventId.TeamRequestPanelClosed then
    self.Btn_Recruit.New:SetVisibility(ESlateVisibility.Collapsed)
  end
  local TeamRequestList = TeamHallController:GetTeamRequestList()
  if TeamRequestList[1] then
  else
    self.Btn_Recruit.New:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:GetOrAddWidget(WidgetName, NodeToAdd)
  local Widget = NodeToAdd:GetChildAt(0)
  if Widget then
    return Widget
  end
  local Widget = self:CreateWidgetNew(WidgetName)
  if Widget then
    NodeToAdd:AddChild(Widget)
    NodeToAdd:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  else
    DebugPrint("CreateWidget failed! Widget name: ", WidgetName)
  end
  return Widget
end

function WBP_Battle_C:GetWidget(WidgetName, NodeToAdd)
  local Widget = NodeToAdd:GetChildAt(0)
  return Widget
end

function WBP_Battle_C:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  self.CurInputDeviceType = UIUtils.UtilsGetCurrentInputType()
  self.CurGamepadName = UIUtils.UtilsGetCurrentGamepadName()
  self:InitKeyTip()
end

function WBP_Battle_C:InitWithMainCharacter()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not Player then
    return false
  end
  self.HUD_MainBar:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.HUD_MainBar:InitConfig(Player)
  self:AddTimer(0.5, function()
    if not Player:CheckCanChangeToMaster() then
      self:ShowOrHideMainPlayerBloodUI(true, "ChangeRoleToMaster")
    end
  end, false)
  self:InitDataPhone()
  self:RefreshSpiritualized()
  self:SyncSlideMechHUDStateFromPlayer(Player, "InitWithMainCharacter")
  return true
end

function WBP_Battle_C:SyncSlideMechHUDStateFromPlayer(Player, Reason)
  Player = IsValid(Player) and Player or UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not IsValid(Player) then
    return
  end
  self:OnSlideMechStateChanged(Player.IsInSlideMech == true, Player, Player.CurSlideMechEid or Player.SlideMechEid or 0, Reason or "Sync")
end

function WBP_Battle_C:OnSlideMechStateChanged(IsInSlideMech, Player, SlideMechEid, Reason)
  local MainPlayer = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsValid(Player) and IsValid(MainPlayer) and Player ~= MainPlayer then
    return
  end
  self:SetTrackHUDVisible(true == IsInSlideMech, Player or MainPlayer, SlideMechEid, Reason)
  if IsValid(self.Joystick) then
    if true == IsInSlideMech then
      self.Joystick:SetTouchVisibility(UE4.ESlateVisibility.Collapsed)
    else
      self.Joystick:SetTouchVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    end
  end
  if IsValid(self.Char_Skill) and type(self.Char_Skill.OnSlideMechStateChanged) == "function" then
    self.Char_Skill:OnSlideMechStateChanged(true == IsInSlideMech, Player or MainPlayer, SlideMechEid, Reason)
  end
end

function WBP_Battle_C:IsTrackHUDSupported()
  return IsValid(self.Pos_Track)
end

function WBP_Battle_C:SetTrackHUDVisible(bVisible, Player, SlideMechEid, Reason)
  if not self:IsTrackHUDSupported() then
    return
  end
  self.bShouldShowTrackHUD = true == bVisible
  self.TrackHUDPlayer = Player
  self.TrackHUDSlideMechEid = SlideMechEid
  self.TrackHUDReason = Reason
  if not self.bShouldShowTrackHUD then
    self:SetBattleCharSkillForTrack(true)
    if IsValid(self.TrackHUD) then
      if type(self.TrackHUD.OnLeaveSlideMech) == "function" then
        self.TrackHUD:OnLeaveSlideMech(Player, SlideMechEid, Reason)
      end
      self.TrackHUD:SetVisibility(UE4.ESlateVisibility.Collapsed)
    end
    self.Pos_Track:SetVisibility(UE4.ESlateVisibility.Collapsed)
    return
  end
  self:SetBattleCharSkillForTrack(false)
  self.Pos_Track:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  if IsValid(self.TrackHUD) then
    self:ShowTrackHUD(Player, SlideMechEid, Reason)
    return
  end
  self:LoadTrackHUDAsync()
end

function WBP_Battle_C:LoadTrackHUDAsync()
  if self.bLoadingTrackHUD then
    return
  end
  self.bLoadingTrackHUD = true
  self:CreateWidgetAsync("BattleTrackSkill", function(TrackHUD)
    self.bLoadingTrackHUD = false
    if not (IsValid(self) and IsValid(TrackHUD)) or not self:IsTrackHUDSupported() then
      return
    end
    self.TrackHUD = TrackHUD
    self.Pos_Track:AddChild(TrackHUD)
    local OverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(TrackHUD)
    OverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    OverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    if type(TrackHUD.InitWithBattleMain) == "function" then
      TrackHUD:InitWithBattleMain(self)
    end
    if self.bShouldShowTrackHUD then
      self:ShowTrackHUD(self.TrackHUDPlayer, self.TrackHUDSlideMechEid, self.TrackHUDReason)
    else
      TrackHUD:SetVisibility(UE4.ESlateVisibility.Collapsed)
    end
  end)
end

function WBP_Battle_C:ShowTrackHUD(Player, SlideMechEid, Reason)
  if not IsValid(self.TrackHUD) then
    return
  end
  self.TrackHUD:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  if type(self.TrackHUD.OnEnterSlideMech) == "function" then
    self.TrackHUD:OnEnterSlideMech(Player, SlideMechEid, Reason)
  end
end

function WBP_Battle_C:SetTrackDodgePromptVisible(bVisible, bShowLeft, bShowRight, bIsPlayAudio)
  if not bVisible then
    if IsValid(self.TrackKeyTip) then
      self.TrackKeyTip:SetPromptVisible(false, false, false, bIsPlayAudio)
    end
    if IsValid(self.TrackHUD) and type(self.TrackHUD.SetDodgeGuideVisible) == "function" then
      self.TrackHUD:SetDodgeGuideVisible(false, false)
    end
    return
  end
  if self.Platform == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    if IsValid(self.TrackHUD) and type(self.TrackHUD.SetDodgeGuideVisible) == "function" then
      self.TrackHUD:SetDodgeGuideVisible(bShowLeft, bShowRight)
    end
    return
  end
  if not IsValid(self.TrackKeyTip) then
    self.TrackKeyTip = UIManager(self):CreateWidget(TrackKeyTipBPPath, false)
    self.Pos_Track:AddChild(self.TrackKeyTip)
    local OverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(self.TrackKeyTip)
    OverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    OverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  end
  self.Pos_Track:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.TrackKeyTip:SetPromptVisible(true, bShowLeft, bShowRight)
end

function WBP_Battle_C:SetBattleCharSkillForTrack(bVisible)
  if not IsValid(self.Char_Skill) then
    return
  end
  if bVisible then
    if not self.bTrackHiddenCharSkill then
      return
    end
    self.bTrackHiddenCharSkill = false
    local bNeedRestoreSkillInput = self.TrackPrevCharSkillVisibility ~= UE4.ESlateVisibility.Collapsed
    self.Char_Skill:SetVisibility(self.TrackPrevCharSkillVisibility or UE4.ESlateVisibility.SelfHitTestInvisible)
    self.TrackPrevCharSkillVisibility = nil
    if not bNeedRestoreSkillInput then
      return
    end
    if IsValid(self.Char_Skill.Battle_Skill_1) and type(self.Char_Skill.Battle_Skill_1.AddSkillListeningInput) == "function" then
      self.Char_Skill.Battle_Skill_1:AddSkillListeningInput()
    end
    if IsValid(self.Char_Skill.Battle_Skill_2) and "function" == type(self.Char_Skill.Battle_Skill_2.AddSkillListeningInput) then
      self.Char_Skill.Battle_Skill_2:AddSkillListeningInput()
    end
  else
    if self.bTrackHiddenCharSkill then
      return
    end
    self.bTrackHiddenCharSkill = true
    self.TrackPrevCharSkillVisibility = self.Char_Skill:GetVisibility()
    if IsValid(self.Char_Skill.Battle_Skill_1) and "function" == type(self.Char_Skill.Battle_Skill_1.RemoveAllListenInput) then
      self.Char_Skill.Battle_Skill_1:RemoveAllListenInput()
    end
    if IsValid(self.Char_Skill.Battle_Skill_2) and "function" == type(self.Char_Skill.Battle_Skill_2.RemoveAllListenInput) then
      self.Char_Skill.Battle_Skill_2:RemoveAllListenInput()
    end
    self.Char_Skill:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:GetOrAddDynamicEventWidget()
  self.Pos_DynamicEvent:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  return self:GetOrAddWidget("DynamicEvent", self.Pos_DynamicEvent)
end

function WBP_Battle_C:GetDynamicEventWidget()
  return self:GetWidget("DynamicEvent", self.Pos_DynamicEvent)
end

function WBP_Battle_C:AddTempleRightKeyTextDesc()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  local TempleData = DataMgr.Temple[GameState.DungeonId]
  local FbdRule = TempleData.FbdRule
  self.ForbidInfo = self:TempleForbidSkills(FbdRule)
  if not self.ForbidInfo then
    return
  end
  for i = 1, #self.ForbidInfo do
    local RightKeyTextDescData = NewObject(UE4.LoadClass(UIConst.DUNGEONCOMRIGHTKEYTEXTDESCDATA))
    RightKeyTextDescData.Owner = self
    RightKeyTextDescData.Index = i
    self.List_TrainingSetting:AddItem(RightKeyTextDescData)
  end
end

function WBP_Battle_C:InitTrainingKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if Player.UIModePlatform == "PC" then
    local KeyDescWidget = self:GetOrAddWidget("TrainingSetting_P", self.Task)
    KeyDescWidget:InitView()
    self:AddTrainingRightKeyListeners()
  else
    local TrainingSetting = self:GetOrAddWidget("TrainingSetting_M", self.Task)
    TrainingSetting.Parent = self
    TrainingSetting:InitView()
  end
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar:SetUIVisibilityTag("Training", true)
  end
end

function WBP_Battle_C:InitTrailKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if Player.UIModePlatform == "PC" then
    local CurInputDeviceType = UIUtils.UtilsGetCurrentInputType()
    if CurInputDeviceType == UE4.ECommonInputType.Gamepad then
      local KeyDescWidget = self:GetOrAddWidget("BattleKeyDescList", self.Pos_KeyTip)
      local CommonKeyDatas = {
        {
          Type = "Img",
          DescText = GText("UI_Keyboard_Map_OpenArmory"),
          ImgShortPath = UIUtils.GetIconListByActionName("OpenArmory")
        },
        {
          Type = "Img",
          DescText = GText("UI_DUNGEON_DES_TRAINING_2"),
          ImgShortPath = UIUtils.GetIconListByActionName("TrainingCharacterSkills")
        }
      }
      KeyDescWidget:InitKey(CommonKeyDatas)
      self:AddTrialRightKeyListeners()
    else
      local KeyDescWidget = self:GetOrAddWidget("BattleKeyDescList", self.Pos_KeyTip)
      if KeyDescWidget then
        KeyDescWidget:SetVisibility(UE4.ESlateVisibility.Visible)
        local CommonKeyDatas = {}
        self:AddTrialRightKeyListeners()
        local Data = DataMgr.KeyboardMap.TrainingCharacterSkills
        local KeyText = "F2"
        if Data then
          local KeyText = Data.Key
        end
        table.insert(CommonKeyDatas, {
          Type = "Text",
          Text = KeyText,
          DescText = GText("UI_DUNGEON_DES_TRAINING_2"),
          CallbackObj = self,
          CallbackFunc = self.TrialCharacterSkills
        })
        KeyDescWidget:InitKey(CommonKeyDatas)
      end
    end
  else
  end
end

function WBP_Battle_C:UnInitTrainingKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  self.Pos_KeyTip:ClearChildren()
  if Player.UIModePlatform == "Mobile" then
    self.Pos_Training:ClearChildren()
  end
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar:SetUIVisibilityTag("Training", false)
  end
end

function WBP_Battle_C:UnInitTrialKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  self.Pos_KeyTip:ClearChildren()
  if Player.UIModePlatform == "Mobile" then
    self.Pos_Training:ClearChildren()
  end
end

function WBP_Battle_C:UnInitTemple()
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar:SetUIVisibilityTag("Temple", false)
    TaskBar:SetUIVisibilityTag("Party", false)
  end
end

function WBP_Battle_C:InitKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if nil ~= GameMode and nil ~= GameState and GameState.GameModeType == "Training" then
    self:InitTrainingKeyTip()
  elseif nil ~= GameMode and nil ~= GameState and GameState.GameModeType == "Temple" then
    self:AddDispatcher(EventID.OnTempleEnter, self, self.OnTempleEnter)
    self:AddDispatcher(EventID.OnTempleDelayStart, self, self.OnTempleDelayStart)
    self:AddDispatcher(EventID.OnTempleDelayEnd, self, self.OnTempleDelayEnd)
  elseif nil ~= GameState and GameState.GameModeType == "Party" then
    self:OnPartyEnter()
  elseif nil ~= GameMode and nil ~= GameState and GameState.GameModeType == "Rouge" then
    self:AddRougeKeyListeners()
  elseif GameState.GameModeType == "Trial" then
    self:InitTrailKeyTip()
    self.bInTrial = true
  elseif GameState.GameModeType == "AsyncCombat" then
    self:InitAsyncCombatKeyTip()
  else
    self:UnInitTrainingKeyTip()
    self:UnInitTrialKeyTip()
    self:UnInitTemple()
  end
  self:InitChatKeyTip()
end

function WBP_Battle_C:InitCommonKey(CommonKey, Index)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if nil ~= GameMode and nil ~= GameState and GameState.GameModeType == "Training" then
    local DescTest = ""
    if 1 == Index then
      DescTest = "F4"
    elseif 2 == Index then
      DescTest = "F1"
    elseif 3 == Index then
      DescTest = "F5"
    end
    CommonKey:CreateCommonKey({
      KeyInfoList = {
        {Type = "Text", Text = DescTest}
      },
      bLongPress = false,
      Desc = GText("UI_DUNGEON_DES_TRAINING_" .. Index)
    })
    CommonKey:AddExecuteLogic(self, function()
      self:OnTrainingRightKeyClicked(Index)
    end)
  end
  if nil ~= GameMode and nil ~= GameState and GameState.GameModeType == "Temple" then
    CommonKey:CreateCommonKey({
      KeyInfoList = {
        {
          Type = self.ForbidInfo[Index][2],
          Text = self.ForbidInfo[Index][3],
          ImgShortPath = self.ForbidInfo[Index][3]
        }
      },
      bLongPress = false,
      Desc = GText(self.ForbidInfo[Index][1])
    })
    CommonKey:ShowBanImg()
    CommonKey:DisableKey()
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
    if Player.UIModePlatform == "Mobile" then
      CommonKey:MobileBanTextImg()
    end
  end
end

function WBP_Battle_C:SetOverrideInfo(MapWidth, PaddingTop)
  if self.SizeBox_Map then
    self.SizeBox_Map:SetWidthOverride(MapWidth)
  end
  if not self.Task then
    return
  end
  self.Task:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self.Task)
  if Slot then
    local Padding = Slot.Padding
    Padding.Top = PaddingTop
    Slot:SetPadding(Padding)
  end
end

function WBP_Battle_C:TempleForbidSkills(FbdRule)
  if not FbdRule then
    return
  end
  local KeyboardMap = DataMgr.KeyboardMap
  local ForbidInfo = {}
  if FbdRule.NoSkill and 0 ~= FbdRule.NoSkill then
    table.insert(ForbidInfo, {
      KeyboardMap.Skill1.ActionNameText,
      "Text",
      KeyboardMap.Skill1.Key
    })
    table.insert(ForbidInfo, {
      KeyboardMap.Skill2.ActionNameText,
      "Text",
      KeyboardMap.Skill2.Key
    })
    table.insert(ForbidInfo, {
      KeyboardMap.Skill3.ActionNameText,
      "Text",
      KeyboardMap.Skill3.Key
    })
  end
  if FbdRule.NoMelee and 0 ~= FbdRule.NoMelee then
    table.insert(ForbidInfo, {
      KeyboardMap.Attack.ActionNameText,
      "Img",
      KeyboardMap.Attack.Key
    })
  end
  if FbdRule.NoRanged and 0 ~= FbdRule.NoRanged then
    table.insert(ForbidInfo, {
      KeyboardMap.Fire.ActionNameText,
      "Img",
      KeyboardMap.Fire.Key
    })
  end
  if FbdRule.NoBattleWheel and 0 ~= FbdRule.NoBattleWheel then
    table.insert(ForbidInfo, {
      KeyboardMap.OpenBattleWheel.ActionNameText,
      "Text",
      KeyboardMap.OpenBattleWheel.Key
    })
  end
  return ForbidInfo
end

function WBP_Battle_C:AddTrainingRightKeyListeners()
  if self.IsInTraining then
    return
  end
  self:ListenForInputAction("TrainingOpenSetup", EInputEvent.IE_Pressed, true, {
    self,
    self.TrainingOpenSetup
  })
  self:ListenForInputAction("TrainingCharacterSkills", EInputEvent.IE_Pressed, true, {
    self,
    self.TrainingCharacterSkills
  })
  self:ListenForInputAction("TrainingKillMonsters", EInputEvent.IE_Pressed, true, {
    self,
    self.TrainingKillMonsters
  })
  self:ListenForInputAction("TrainingInvincible", EInputEvent.IE_Pressed, true, {
    self,
    self.TrainingSetPlayerInvincible
  })
  self:ListenForInputAction("TrainingMonstersActive", EInputEvent.IE_Pressed, true, {
    self,
    self.TrainingDisableMonsterAI
  })
  self:StopListeningForInputAction("OpenEvent", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenCamera", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenBattlePass", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenGacha", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenBag", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenDNASeasonBag", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenPlay", EInputEvent.IE_Pressed)
  self.IsInTraining = true
end

function WBP_Battle_C:RemoveTrainingRightKeyListeners()
  self:StopListeningForInputAction("TrainingOpenSetup", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("TrainingCharacterSkills", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("TrainingKillMonsters", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("TrainingInvincible", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("TrainingMonstersActive", EInputEvent.IE_Pressed)
  self:ListenForInputAction("OpenCamera", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenCamera
  })
  self:ListenForInputAction("OpenBattlePass", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenBattlePass
  })
  self:ListenForInputAction("OpenGacha", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenGacha
  })
  self:ListenForInputAction("OpenEvent", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenEvent
  })
  self:ListenForInputAction("OpenBag", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenBag
  })
  self:ListenForInputAction("OpenDNASeasonBag", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenDNASeasonBag
  })
  self:ListenForInputAction("OpenPlay", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenPlay
  })
end

function WBP_Battle_C:AddRougeKeyListeners()
  self:RemoveRougeKeyListeners()
  self:ListenForInputAction("RougeOpenBag", EInputEvent.IE_Pressed, false, {
    self,
    self.OpenRogueShop
  })
end

function WBP_Battle_C:RemoveRougeKeyListeners()
  self:StopListeningForInputAction("RougeOpenBag", EInputEvent.IE_Pressed)
end

function WBP_Battle_C:OnTrainingRightKeyClicked(Index)
  if 1 == Index then
    self:TrainingOpenSetup()
  elseif 2 == Index then
    self:TrainingCharacterSkills()
  elseif 3 == Index then
    self:TrainingKillMonsters()
  end
end

function WBP_Battle_C:AddTrialRightKeyListeners()
  self:RemoveTrialRightKeyListeners()
  self:ListenForInputAction("TrainingCharacterSkills", EInputEvent.IE_Pressed, false, {
    self,
    self.TrialCharacterSkills
  })
  self:ListenForInputAction("OpenTask", EInputEvent.IE_Pressed, false, {
    self,
    self.TrialCharacterSkills
  })
end

function WBP_Battle_C:RemoveTrialRightKeyListeners()
  self:StopListeningForInputAction("TrainingCharacterSkills", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("OpenTask", EInputEvent.IE_Pressed)
end

function WBP_Battle_C:OnTrialRightKeyClicked(Index)
  if 2 == Index then
    self:TrialCharacterSkills()
  end
end

function WBP_Battle_C:TrialCharacterSkills()
  UIUtils.LoadPreviewSkillDetails(self, {
    OnClosedCallback = function()
      self:PlayInAnim()
    end
  })
end

function WBP_Battle_C:OnTempleEnter()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  local GuideCountDownFloat = UIManager:GetUIObj("GuideCountDown")
  if GuideCountDownFloat then
    GuideCountDownFloat:OnCountDownEnd()
    GuideCountDownFloat:Close()
  end
  GuideCountDownFloat = UIManager:LoadUINew("GuideCountDown")
  GuideCountDownFloat:SetVisibility(ESlateVisibility.Collapsed)
  self:AddTimer(1, self.ShowCountDown, false, 0, "ShowCountDown", nil, GuideCountDownFloat, 4)
  self.Pos_TaskBar:SetVisibility(ESlateVisibility.Collapsed)
  self.Pos_DynamicEvent:SetVisibility(ESlateVisibility.Collapsed)
end

function WBP_Battle_C:ShowCommonCountDown(Widget, Count, bShowZeroText, CountDownSound, LastCountDownSound)
  Widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  Widget:InitCommonCountDown(Count, bShowZeroText, CountDownSound, LastCountDownSound)
end

function WBP_Battle_C:ShowCountDown(Widget, Count, bShowZeroText)
  Widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  Widget:InitTempleCountDown(Count, bShowZeroText)
end

function WBP_Battle_C:OnTempleDelayStart(Duration, Title, RedCountdownTime, TitleParam1, TitleParam2)
  DebugPrint("zwk OnTempleDelayStart", Duration, Title, RedCountdownTime, TitleParam1, TitleParam2)
  self.Pos_TempleTime:ClearChildren()
  self.CurDelayUI = self:CreateWidgetNew("DungeonTempleTime")
  self.Pos_TempleTime:AddChild(self.CurDelayUI)
  self.Pos_TempleTime:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.CurDelayUI:InitTempleDelayTimeUI(Title, Duration, RedCountdownTime, TitleParam1, TitleParam2)
end

function WBP_Battle_C:OnTempleDelayEnd()
  DebugPrint("zwk OnTempleDelayEnd")
  if self.CurDelayUI then
    self.CurDelayUI:CloseDungeonUI()
  end
end

function WBP_Battle_C:GetTrainingComp()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if GameMode then
    return GameMode:GetDungeonComponent()
  end
  return nil
end

function WBP_Battle_C:TrainingOpenSetup()
  self:GetTrainingComp():TrainingOpenSetup()
end

function WBP_Battle_C:TrainingCharacterSkills()
  self:GetTrainingComp():TrainingCharacterSkills()
end

function WBP_Battle_C:TrainingKillMonsters()
  AudioManager(self):PlayUISound(self, "event:/ui/common/btn_killer_all", nil, nil)
  self:GetTrainingComp():TrainingKillMonsters()
end

function WBP_Battle_C:TrainingSetPlayerInvincible()
  self:GetTrainingComp():TrainingSetPlayerInvincible()
end

function WBP_Battle_C:TrainingDisableMonsterAI()
  self:GetTrainingComp():TrainingDisableMonsterAI()
end

function WBP_Battle_C:InitUID()
  self.Text_BottomTips:SetText(GText("UI_Loading_Testing"))
  local Avatar = GWorld:GetAvatar()
  if Avatar and 0 ~= Avatar.Uid then
    self.UID:SetUid()
    self.UID:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  else
    self.UID:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:InitEsc()
  self.Btn_Esc.bForceInvisible = nil
  self.Btn_Esc.Btn_top.OnClicked:Add(self, self.OpenCommonSetup)
  self.Btn_Esc:LoadImage(11)
  self:_RefreshEscReddot()
end

function WBP_Battle_C:Destruct()
  EventManager:RemoveEvent(EventID.GameViewportInputKeyPressed, self)
  EventManager:RemoveEvent(EventID.GameViewportInputKeyReleased, self)
  TeamHallController:UnRegisterEvent(self)
  for Eid, TeammateUI in pairs(self.TeammateEidSet or {}) do
    self:RemoveTeammateUI(Eid, TeammateUI)
  end
  self.TeammateEidSet = {}
  self:EndAim()
  self:EndChat()
  self:EndTeam()
  self:RemoveTrainingRightKeyListeners()
  self:RemoveTrialRightKeyListeners()
  self:RemoveRougeKeyListeners()
  if self:IsExistTimer(self.SpiritualizedThrottleTimer) then
    self:RemoveTimer(self.SpiritualizedThrottleTimer)
    self.SpiritualizedThrottleTimer = nil
  end
  if self:IsExistTimer(self.FadeInResumeThrottleTimer) then
    self:RemoveTimer(self.FadeInResumeThrottleTimer)
    self.FadeInResumeThrottleTimer = nil
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local CachedContext = self.SpiritualizedStaticContext
  self:UnbindSecondaryBuffDelegates(CachedContext and CachedContext.Player or Player)
  self.SpiritualizedStaticContext = nil
  self.LastSpiritualizedImmediateFrame = nil
  if self.bPlayingGuildBGM then
    self:StopGuildBGM()
  end
  local NodeName = DataMgr.ReddotNode.Quest.NodeName
  ReddotManager.RemoveListener(NodeName, self)
  WBP_Battle_C.Super.Destruct(self)
end

function WBP_Battle_C:InitDataPhone()
  if self.Battery then
    self.Battery.HB_Battery:SetVisibility(not UUCloudGameInstanceSubsystem.IsCloudGame() and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Player.UIModePlatform ~= "Mobile" then
    return
  end
  self.WifiImage = {
    self.Battery.Wifi_1,
    self.Battery.Wifi_2,
    self.Battery.Wifi_3
  }
  self.DataImage = {
    self.Battery.Image_Net_1,
    self.Battery.Image_Net_2,
    self.Battery.Image_Net_3,
    self.Battery.Image_Net_4
  }
  if not GWorld.IsDev then
    self.Btn_GM:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Btn_GM:SetVisibility(UIConst.VisibilityOp.Visible)
  end
  self:SetBattery(UE4.UUIFunctionLibrary.GetBatteryLevel())
  self:UpdateSignalStrength()
  self:AddTimer(5, self.UpdateDataPhone, true)
end

function WBP_Battle_C:UpdateDataPhone()
  self:SetBattery(UE4.UUIFunctionLibrary.GetBatteryLevel(), self.BatteryLevel)
  self:UpdateSignalStrength(self.SignalStrength)
end

function WBP_Battle_C:SetBattery(BatteryLevel, LastBatteryLevel)
  if BatteryLevel and not LastBatteryLevel then
    if BatteryLevel <= 20 then
      self.Battery:PlayAnimation(self.Battery.Low_Battery)
    else
      self.Battery:PlayAnimationReverse(self.Battery.Low_Battery)
    end
  elseif BatteryLevel <= 20 and LastBatteryLevel > 20 then
    self.Battery:PlayAnimation(self.Battery.Low_Battery)
  elseif BatteryLevel > 20 and LastBatteryLevel <= 20 then
    self.Battery:PlayAnimationReverse(self.Battery.Low_Battery)
  end
  if not self.BatteryLevel or BatteryLevel ~= self.BatteryLevel then
    self.Battery.Num_Battery:SetText(BatteryLevel .. "%")
    self.Battery.ProgressBar_Battery:SetPercent(BatteryLevel / 100)
    self.BatteryLevel = BatteryLevel
  end
end

function WBP_Battle_C:UpdateSignalStrength(LastSignalStrength)
  local NetworkMonitorSubsystem = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UNetworkMonitorSubsystem)
  local IsConnectWifi = NetworkMonitorSubsystem and NetworkMonitorSubsystem:GetCachedWiFiConnectionState() or false
  self.Battery.Switcher_Net:SetActiveWidgetIndex(IsConnectWifi and 1 or 0)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not Player then
    DebugPrint(ErrorTag, "拿不到Player")
    return
  end
  if not Player:GetController() then
    DebugPrint(ErrorTag, "拿不到PlayerController")
    return
  end
  local PlayerState = Player:GetController().PlayerState
  if not PlayerState then
    DebugPrint(ErrorTag, "xuxiangnan::PlayerState获取失败，拿不到正确ping值")
    return
  end
  local Ping = PlayerState:GetPlayerPing()
  self.Battery.Num_Net:SetText(Ping)
  local Strength = 5
  for i = 1, #Const.SignalStrength do
    if Ping <= Const.SignalStrength[i] then
      Strength = Strength - i
      break
    end
  end
  for i = 2, #self.WifiImage do
    self.WifiImage[i]:SetVisibility(IsConnectWifi and i <= Strength and UE4.ESlateVisibility.SelfHitTestInvisible or UE4.ESlateVisibility.Collapsed)
  end
  for i = 2, #self.DataImage do
    self.DataImage[i]:SetVisibility(not IsConnectWifi and i <= Strength and UE4.ESlateVisibility.SelfHitTestInvisible or UE4.ESlateVisibility.Collapsed)
  end
  if not LastSignalStrength then
    if Strength <= 2 then
      self.Battery:PlayAnimation(self.Battery.Low_Net)
    else
      self.Battery:PlayAnimationReverse(self.Battery.Low_Net)
    end
  elseif Strength <= 2 and self.SignalStrength > 2 then
    self.Battery:PlayAnimation(self.Battery.Low_Net)
  elseif Strength > 2 and self.SignalStrength <= 2 then
    self.Battery:PlayAnimationReverse(self.Battery.Low_Net)
  end
  self.SignalStrength = Strength
end

function WBP_Battle_C:ExitHardBossBattle()
  local CommonDialog = UIManager(self):GetUIObj("CommonDialog")
  if CommonDialog then
    CommonDialog:Close()
  end
  self:SetInputUIOnly(false)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsStandAlone(Player) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(Player)
    GameMode:SetGamePaused(UIConst.CommonSetUP, false)
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:ExitBattle(false, true)
  end
end

function WBP_Battle_C:ExitHardBattle()
  local CommonDialog = UIManager(self):GetUIObj("CommonDialog")
  if CommonDialog then
    CommonDialog:Close()
  end
  self:SetInputUIOnly(false)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsStandAlone(Player) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(Player)
    GameMode:SetGamePaused(UIConst.CommonSetUP, false)
  end
  DebugPrint("gyy@SpecialQuestFail,ExitSpecialQuest")
  EventManager:FireEvent(EventID.OnSpecialQuestFail, "Exit")
end

function WBP_Battle_C:ContinueBattle()
  self:SetInputUIOnly(false)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsStandAlone(Player) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(Player)
    GameMode:SetGamePaused(UIConst.CommonSetUP, false)
  end
end

function WBP_Battle_C:OpenCommonSetupByEsc()
  if self.AppearanceGestureGruopH and self.AppearanceGestureGruopH:IsVisible() then
    return
  end
  self:OpenCommonSetup()
end

function WBP_Battle_C:OpenCommonSetup()
  if TeamController:IsTeamPopupBarOpenInGamepad() then
    return
  end
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad and self:GetOnlineActionBtn() then
    self:OnPressGamePadRightSpecial()
    return
  end
  self:OpenSystemByAction("OpenCommonSetup")
end

function WBP_Battle_C:OnPressGamePadRightSpecial()
  DebugPrint("正在打开多人动作界面")
  local OnlineActionBtn = self:GetOnlineActionBtn()
  if OnlineActionBtn then
    UIUtils:LongPressKey(OnlineActionBtn.Key_OnlineAction_GamePad, function()
      local OnlineActionController = require("BluePrints.UI.WBP.BattleOnlineAction.OnlineActionController")
      OnlineActionController:OpenView()
    end, 1)
    return
  end
end

function WBP_Battle_C:OnReleaseGmaePadRightSpecial()
  local OnlineActionController = require("BluePrints.UI.WBP.BattleOnlineAction.OnlineActionController")
  if OnlineActionController.MainPage and OnlineActionController.MainPage:IsVisible() then
  else
    local OnlineActionBtn = self:GetOnlineActionBtn()
    if OnlineActionBtn then
      UIUtils:StopLongPressKey(OnlineActionBtn.Key_OnlineAction_GamePad)
    end
    self:OpenSystemByAction("OpenCommonSetup")
  end
end

function WBP_Battle_C:GetOnlineActionBtn()
  local OnlineActionController = require("BluePrints.UI.WBP.BattleOnlineAction.OnlineActionController")
  local OnlineActionBtn = OnlineActionController.OnlineActionBtn or self.OnlineActionBtn
  if IsValid(OnlineActionBtn) and OnlineActionBtn:IsVisible() then
    return OnlineActionBtn
  end
  return false
end

function WBP_Battle_C:OpenSystemEntrance()
  self:OpenSystemByAction("OpenSystemEntrance")
end

function WBP_Battle_C:CloseSystemEntrance()
  self:OpenSystemByAction("CloseSystemEntrance")
end

function WBP_Battle_C:ShowSystemEntrance()
  self.IsShowSystemEntrance = true
  for i = 0, self.ListView:GetNumItems() - 1 do
    local Item = self.ListView:GetItemAt(i)
    if Item then
      Item.SelfWidget:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
    end
  end
  self.Btn_Task:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
  self.Btn_Recruit:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
end

function WBP_Battle_C:CloseSystemEntrance()
  self.IsShowSystemEntrance = false
  for i = 0, self.ListView:GetNumItems() - 1 do
    local Item = self.ListView:GetItemAt(i)
    if Item then
      Item.SelfWidget:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
    end
  end
  self.Btn_Task:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
  self.Btn_Recruit:ShowSystemEntranceOnGamePadInput(self.IsShowSystemEntrance)
end

function WBP_Battle_C:OpenArmory()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameState and GameState.GameModeType == "Trial" then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    if GameMode then
      GameMode:TriggerDungeonComponentFun("ShowArmory")
    end
  else
    self:OpenSystemByAction("OpenArmory")
  end
end

function WBP_Battle_C:OpenBag()
  if self.bInGuildScene and UIUtils.IsGamepadInput() then
    self:OnGuildQuitBtnClicked()
  else
    self:OpenSystemByAction("OpenBag")
  end
end

function WBP_Battle_C:OpenDNASeasonBag()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not (IsValid(GameState) and GameState.IsDNASeasonDungeon) or not GameState:IsDNASeasonDungeon() then
    return
  end
  self:OpenSystemByAction("OpenDNASeasonBag")
end

function WBP_Battle_C:OpenPlay()
  self:OpenSystemByAction("OpenPlay")
end

function WBP_Battle_C:OpenTaskPanel()
  self:OpenSystemByAction("OpenTask")
end

function WBP_Battle_C:OpenGuideBook()
  self:OpenSystemByAction("OpenGuideBook")
end

function WBP_Battle_C:OpenTeamHall()
  self:OpenSystemByAction("OpenTeamHall")
end

function WBP_Battle_C:OpenBattlePass()
  self:OpenSystemByAction("OpenBattlePass")
end

function WBP_Battle_C:OpenCamera()
  self:OpenSystemByAction("OpenCamera")
end

function WBP_Battle_C:OpenEvent()
  if self.bInGuildScene and UIUtils.IsGamepadInput() then
    self:OnGuildVisitBtnClicked()
  else
    self:OpenSystemByAction("OpenEvent")
  end
end

function WBP_Battle_C:OpenForge()
  self:OpenSystemByAction("OpenForge")
end

function WBP_Battle_C:OpenGacha()
  self:OpenSystemByAction("OpenGacha")
end

function WBP_Battle_C:OpenRogueShop()
  local UIManager = self:GetGameInstance():GetGameUIManager()
  UIManager:LoadUINew("RougeBag")
end

function WBP_Battle_C:OnInputKeyPressed(Key, EventType)
  if UIUtils.IsGamepadInput() then
    if Key.KeyName == UIConst.GamePadKey.DPadLeft then
      self.AppearanceGestureGruopH_DPadLeft_Press = true
    elseif Key.KeyName == UIConst.GamePadKey.SpecialLeft then
      self.OpenAppearanceGestureGruopH_SpecialLeft_Press = true
    end
    if self.AppearanceGestureGruopH_DPadLeft_Press and self.OpenAppearanceGestureGruopH_SpecialLeft_Press then
      self:OpenAppearanceGestureGruop()
      EventType.bHandled = true
    end
  end
end

function WBP_Battle_C:OnInputKeyReleased(Key, EventType)
  if UIUtils.IsGamepadInput() then
    if Key.KeyName == UIConst.GamePadKey.DPadLeft then
      self.AppearanceGestureGruopH_DPadLeft_Press = false
    elseif Key.KeyName == UIConst.GamePadKey.SpecialLeft then
      self.OpenAppearanceGestureGruopH_SpecialLeft_Press = false
    end
  end
end

function WBP_Battle_C:OpenAppearanceGestureGruop()
  local Avatar = GWorld:GetAvatar()
  if not (Avatar and Avatar:CheckUIUnlocked("AppearanceScore")) or not Avatar:CheckSystemUICanOpen("AppearanceScore") then
    return
  end
  if self.AppearanceGestureGruopH then
    return
  end
  self.AppearanceGestureGruopH = self:CreateWidgetNew("AppearanceGestureGruopH")
  self.Pos_GestureGruop:AddChild(self.AppearanceGestureGruopH)
  self.Pos_GestureGruop:SetVisibility(UIConst.VisibilityOp.Visible)
  self.AppearanceGestureGruopH:SetFocus()
  self.Char_Skill:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Team:SetVisibility(UIConst.VisibilityOp.Collapsed)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  Player:TryHideAllSkillUI()
end

function WBP_Battle_C:CloseAppearanceGestureGruop(AppearanceGestureGruop)
  self.Pos_GestureGruop:RemoveChild(AppearanceGestureGruop)
  self.Pos_GestureGruop:SetVisibility(ESlateVisibility.Collapsed)
  self.AppearanceGestureGruopH = nil
  self.Char_Skill:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Team:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  Player:TryShowAllSkillUI()
end

function WBP_Battle_C:OpenSystemByAction(ActionName, bEscMenu, ...)
  if not UIManager(self):TryOpenSystem("BattleHUD") then
    return
  end
  local FrameCount = UKismetSystemLibrary.GetFrameCount()
  if self.FrameCount == FrameCount then
    return
  end
  self.FrameCount = FrameCount
  if "OpenCommonSetup" == ActionName then
    UIUtils.OpenEsc()
    return
  elseif "OpenSystemEntrance" == ActionName then
    self:ShowSystemEntrance()
    return
  elseif "CloseSystemEntrance" == ActionName then
    self:CloseSystemEntrance()
    return
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar:IsInHardBoss() and "OpenChat" ~= ActionName then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameState and GameState.GameModeType == "SoloTreasure" and "OpenChat" == ActionName then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Player:CheckForbidTags(ActionName) then
    return
  end
  if (self:IsPlayingAnimation(self.Out) or self:IsPlayingAnimation(self.In)) and not Player.IsImmersionModel then
    return
  end
  if "OpenDNASeasonBag" == ActionName then
    local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
    local View, Reason = SeasonBagController:OpenBag({}, self)
    if not View then
      DebugPrint("[SeasonBag] 打开失败:", Reason)
    end
    return
  end
  local SystemId
  for EnterId, SystemData in pairs(DataMgr.MainUI) do
    local SystemAction = SystemData.ActionName
    if SystemAction and SystemAction == ActionName then
      SystemId = EnterId
    end
  end
  if nil ~= SystemId then
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_system_entrance", nil, nil)
    UIUtils.OpenSystem(SystemId, bEscMenu, ...)
  end
end

function WBP_Battle_C:AddTeammateUI(Eid, bIsPlayer, Entity)
  if GameState(self).GameModeType == "Party" then
    DebugPrint("TeamSyncDebug  Party模式不创建队友血条UI", Eid)
    return
  end
  DebugPrint(DebugTag, LXYTag, "TeamSyncDebug 有角色产生，魅影或玩家", bIsPlayer, Eid)
  if GameState(self):GetPhantomState(Eid) then
    DebugPrint("TeamSyncDebug  PhantomArray存在该魅影，看一下OwnerEid,", GameState(self):GetPhantomState(Eid).OwnerEid)
  end
  Entity = Entity or Battle(self):GetEntity(Eid)
  if self.TeammateEidSet[Eid] then
    if Entity and Entity.TeammateUI then
      Entity.TeammateUI:ReInit()
      self.TeammateEidSet[Eid] = Entity.TeammateUI
    end
    return
  end
  if self:AddBattleTeamBloodBar(Eid, bIsPlayer, Entity) then
    if bIsPlayer then
      return
    end
    if not bIsPlayer then
      local MainPlayer = GWorld:GetMainPlayer()
      local PhantomState = Entity and Entity.PhantomState or GameState(self):GetPhantomState(Eid)
      if not PhantomState then
        Utils.Traceback(WarningTag, LXYTag .. "TeamSyncDebug  AddTeammateUI  拿不到PhantomState直接返回")
        return
      end
      local OwnerEid = PhantomState.OwnerEid
      if not OwnerEid then
        Utils.Traceback(WarningTag, LXYTag .. "TeamSyncDebug非常怀疑魅影的初始化流程有时序问题..")
        return
      end
      if OwnerEid ~= MainPlayer.Eid then
        return
      end
    end
  end
  if not IsValid(Entity) or Entity.IsSimplePlayer or Entity.IsHostage or Entity.FromOtherWorld then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Entity.Eid == Player.Eid then
    DebugPrint(DebugTag, LXYTag, "TeamSyncDebug 自身不应该产生血条", Player.Eid)
    return
  end
  local TeammateUI = self:CreateWidgetNew("TeammateBloodBar")
  TeammateUI:InitConfig(Entity)
  Entity.TeammateUI = TeammateUI
  Entity:SetTeammateUI(TeammateUI)
  self.VB_Teammate_Phantom:AddChildToVerticalBox(TeammateUI)
  local VBSlot = UE4.UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(TeammateUI)
  if VBSlot then
    local Margin = FMargin(0, 0, 0, 0)
    local Platform = CommonUtils:GetDeviceTypeByPlatformName(self)
    if "PC" == Platform then
      Margin.Top = 10
    end
    VBSlot:SetPadding(Margin)
  end
  if not next(self.TeammateEidSet) then
    self:Show1PTagBar(true)
    self.VB_Teammate_Phantom:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self.TeammateEidSet[Eid] = TeammateUI
end

function WBP_Battle_C:RemoveTeammateUI(Eid, TeammateBloodBarUI)
  if self:RemoveBattleTeamBloodBar(Eid) then
    return
  end
  if not IsValid(TeammateBloodBarUI) then
    return
  end
  TeammateBloodBarUI:BindToAnimationFinished(TeammateBloodBarUI.Out, {
    TeammateBloodBarUI,
    function()
      TeammateBloodBarUI:UnbindAllFromAnimationFinished(TeammateBloodBarUI.Out)
      self.VB_Teammate_Phantom:RemoveChild(TeammateBloodBarUI)
    end
  })
  TeammateBloodBarUI:PlayAnimation(TeammateBloodBarUI.Out)
  self.TeammateEidSet[TeammateBloodBarUI.Eid] = nil
  if not next(self.TeammateEidSet) then
    self:Show1PTagBar(false)
    self.VB_Teammate_Phantom:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function WBP_Battle_C:UpdateRedDotStates()
  DebugPrint("Tianyi@ UpdateRedDotStates")
  local EntryList = self.ListView:GetDisplayedEntryWidgets():ToTable()
  for _, v in ipairs(EntryList) do
    v:UpdateRedDot()
  end
  self.Btn_Task:RefreshNewClueUI()
end

function WBP_Battle_C:InitConditionMapSystem()
  self.BattleEntry = self:CreateWidgetNew("BattleEntry")
  self.Pos_Entry:ClearChildren()
  self.Pos_Entry:AddChild(self.BattleEntry)
  self.ListView = self.BattleEntry.List_Entry
  self.ListView:DisableScroll(true)
  self.ConditionMapping = {}
  for SystemId, Data in pairs(DataMgr.MainUI) do
    local ConditionId = Data.ShowCondition
    if ConditionId then
      self.ConditionMapping[ConditionId] = true
    end
  end
  self:AddDispatcher(EventID.ConditionComplete, self, self.OnConditionComplete)
  self:AddDispatcher(EventID.OnAvatarStatusUpdate, self, self.OnAvatarStatusUpdate)
end

function WBP_Battle_C:OnConditionComplete(ConditionId)
  if 0 == #self.ConditionMapping then
    return
  end
  if self.ConditionMapping[ConditionId] then
    self:InitMainUIInBigWorld()
  end
end

function WBP_Battle_C:OnAvatarStatusUpdate(OldStatus, NewStatus)
  self:InitMainUIInBigWorld()
  local Avatar = GWorld:GetAvatar()
  if Avatar:InStatus(nil, CommonConst.AvatarStatus.InTeamHall) then
    self.Btn_Recruit.VX_Loop:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.Btn_Recruit.ImageBtnBG:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.Btn_Recruit:PlayAnimation(self.Btn_Recruit.Loop, 0, 0)
  else
    self.Btn_Recruit.VX_Loop:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self.Btn_Recruit.ImageBtnBG:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self.Btn_Recruit:StopAnimation(self.Btn_Recruit.Loop)
  end
end

function WBP_Battle_C:InitMainUIInBigWorld()
  self.IsInHomebase = false
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar:CheckSubRegionType(Avatar:GetCurrentRegionId(), CommonConst.SubRegionType.Home) and Avatar:IsInBigWorld() then
    self.IsInHomebase = true
    self:InitHomeBaseMain()
  else
    self:InitBtnList()
  end
end

function WBP_Battle_C:InitHomeBaseMain()
  self:InitBtnList()
  if not SignBoardBubbleTalkModel.bSignBoardNpcLoadComplete then
    self:TriggerSignBoardNpc()
    self:AddDispatcher(EventID.OnCharAppearanceChanged, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharAccessorySetted, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharAccessoryRemoved, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharShowPartMesh, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharCornerVisibilityChanged, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharSkinChanged, self, self.OnCharSkinChange)
    self:AddDispatcher(EventID.OnCharSkinColorPlanChanged, self, self.OnCharSkinChange)
    self:AddDispatcher(EventID.OnCharColorsChanged, self, self.OnCharColorsChanged)
    self:AddDispatcher(EventID.OnCharHairChanged, self, self.OnCharAccessoryChange)
    self:AddDispatcher(EventID.OnCharHairColorPlanChanged, self, self.OnCharHairChanged)
    self:AddDispatcher(EventID.OnCharHairColorsChanged, self, self.RefreshAllSignBoardNpcSkin)
    self:AddDispatcher(EventID.OnWindowResized, self, function(self)
      self.bRebuildChatSimple = true
    end)
  end
end

function WBP_Battle_C:InitBtnList()
  local SystemData = DataMgr.MainUI
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  self.SystemUnlockList = {}
  self.SystemSortList = {}
  self.SystemUnlockNums = 0
  for index, Data in pairs(SystemData) do
    table.insert(self.SystemSortList, {
      Id = index,
      Sequence = Data.Sequence or 0
    })
    if Data.ShowCondition ~= nil then
      local ConditionSucc = ConditionUtils.CheckCondition(Avatar, Data.ShowCondition)
      if ConditionSucc then
        self.SystemUnlockList[index] = false
        local RuleName = Data.UIUnlockRuleName
        if nil == RuleName then
          self.SystemUnlockList[index] = true
        else
          self.SystemUnlockList[index] = self:CheckUIUnlock(RuleName)
        end
      end
    end
    local Node = ReddotManager.GetTreeNode(Data.ReddotNode)
    if Node and Node.OnCheckEscShowCondition then
      Node:OnCheckEscShowCondition(Data.EnterId)
    end
  end
  if not UIUtils.AmIInGuildScene() then
    self:InitSystemEntrance()
  end
  if self.Btn_GuideBook then
    self:InitGuideBookBtn()
  end
  if self.Btn_Task then
    self:InitTaskPanelBtn()
  end
  if self.Btn_Recruit then
    self:InitRecruitBtn()
  end
  self:InitEsc()
  local TeamRequestList = TeamHallController:GetTeamRequestList()
  if TeamRequestList[1] then
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(TeamHallCommon.ReddotName.TeamRequest)
    if not next(CacheDetail) then
      return
    end
    self.Btn_Recruit.New:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

function WBP_Battle_C:InitRecruitBtn()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  local IsHide = false
  local IsInRouge = Avatar:IsInRougeLike()
  local IsInDG = false
  if GameState then
    IsInDG = GameState:IsInDungeon()
  end
  local IsInHB = Avatar:IsInHardBoss()
  IsHide = IsInRouge or IsInDG or IsInHB
  self.Btn_Recruit.Name:SetText(GText("UI_teamLobby"))
  local KeyText = CommonUtils:GetActionMappingKeyName("OpenTeamHall")
  self.Btn_Recruit.Common_Key_Hud_PC:CreateCommonKey({
    KeyInfoList = {
      {Type = "Text", Text = KeyText}
    }
  })
  local SystemData = DataMgr.MainUI[37]
  if not IsHide and self:CheckUIUnlock(SystemData.UIUnlockRuleName) then
    if self.HB_Recruit then
      self.HB_Recruit:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    self.Btn_Recruit:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    if self.HB_Recruit then
      self.HB_Recruit:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.Btn_Recruit:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:InitGuideBookBtn()
  local SystemData = DataMgr.MainUI[13]
  if self:CheckUIUnlock(SystemData.UIUnlockRuleName) then
    self.Btn_GuideBook:LoadImage(13)
    self.Btn_GuideBook.Btn_top.OnClicked:Add(self, self.OpenGuideBook)
    if not self.HideGuideBookBtn then
      self.Btn_GuideBook:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  else
    self.Btn_GuideBook:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:InitTaskPanelBtn()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  local IsHide = false
  local IsInRouge = Avatar:IsInRougeLike()
  local IsInDG = false
  if GameState then
    IsInDG = GameState:IsInDungeon()
  end
  local IsInHB = Avatar:IsInHardBoss()
  IsHide = IsInRouge or IsInDG or IsInHB
  local SystemData = DataMgr.MainUI[9]
  if not IsHide then
    if SystemData.ShowCondition then
      local ConditionSucc = ConditionUtils.CheckCondition(Avatar, SystemData.ShowCondition)
      if not ConditionSucc then
        self.Btn_Task:SetVisibility(ESlateVisibility.Collapsed)
        return
      end
    end
    if self:CheckUIUnlock(SystemData.UIUnlockRuleName) then
      self.Btn_Task:LoadImage(9)
      self.Btn_Task.Btn_top.OnClicked:Add(self, self.OpenTaskPanel)
      self.Btn_Task:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.Btn_Task:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    self.Btn_Task:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:CheckUIUnlock(RuleName)
  local UIUnlockRule = DataMgr.UIUnlockRule
  local UIUnlockRuleId = UIUnlockRule[RuleName].UIUnlockRuleId
  local Avatar = GWorld:GetAvatar()
  if Avatar and UIUnlockRuleId then
    return Avatar:CheckUIUnlocked(UIUnlockRuleId)
  else
    return true
  end
end

function WBP_Battle_C:InitSystemEntrance()
  local ClassPath = UE4.LoadClass("/Game/UI/WBP/Battle/Widget/WBP_Main_Btnlist_Content.WBP_Main_Btnlist_Content_C")
  self.ListView:ClearListItems()
  table.sort(self.SystemSortList, function(Data1, Data2)
    return Data1.Sequence > Data2.Sequence
  end)
  local Avatar = GWorld:GetAvatar()
  for Key, Value in pairs(self.SystemSortList) do
    local MainUIConfig = DataMgr.MainUI[Value.Id]
    if MainUIConfig and UIUtils.CheckCdnHide(MainUIConfig.SystemUIName) then
    elseif self.SystemUnlockList[Value.Id] then
      self.SystemUnlockNums = self.SystemUnlockNums + 1
      local Content = NewObject(ClassPath)
      Content.BtnId = Value.Id
      local GameState = UE4.UGameplayStatics.GetGameState(self)
      if self.bInTrial then
        Content.bForbidReddot = true
        DebugPrint("yeke::trial模式不显示红点")
      end
      self.ListView:AddItem(Content)
    end
  end
  if not self.HideSystemEntrance then
    if 0 == self.SystemUnlockNums then
      self.Pos_Entry:SetVisibility(UE4.ESlateVisibility.Collapsed)
    else
      self.Pos_Entry:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

function WBP_Battle_C:TriggerSignBoardNpc()
  local Avatar = GWorld:GetAvatar()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  local CreatorMap = GameState.StaticCreatorMap:ToTable()
  local DisplayName = {
    "ShowNpc_SCENE1",
    "ShowNpc_SCENE2",
    "ShowNpc_SCENE3"
  }
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  self.NpcStaticCreator = {}
  for i = 1, #DisplayName do
    for _, StaticCreator in pairs(CreatorMap) do
      if StaticCreator.UnitType == "Npc" and string.lower(StaticCreator.DisplayName) == string.lower(DisplayName[i]) then
        self.NpcStaticCreator[i] = StaticCreator
        if Avatar.SignBoardNpc[i] ~= CommonConst.SignBoardUnset then
          StaticCreator.UnitId = Avatar.SignBoardNpc[i]
          local StaticIds = TArray(0)
          StaticIds:Add(StaticCreator.StaticCreatorId)
          GameMode:TriggerActiveStaticCreator(StaticIds)
        end
        break
      end
    end
  end
  self:SetSignBoardNpcIdle()
end

function WBP_Battle_C:SetSignBoardNpcIdle()
  local Avatar = GWorld:GetAvatar()
  if nil == Avatar then
    return
  end
  self.PendingSignBoardNpc = {}
  for key, value in pairs(Avatar.SignBoardNpc) do
    if value ~= CommonConst.SignBoardUnset then
      local NpcInfo = DataMgr.Npc[value]
      if NpcInfo and NpcInfo.ShowAnimationId then
        local Npc = self:GetSignBoardNpc(value)
        if IsValid(Npc) then
          DebugPrint("看板娘Npc已就绪", value, key)
          self:ApplySignBoardNpcIdle(Npc, NpcInfo, key)
        else
          DebugPrint("看板娘Npc未创建，等 NpcLoaded", value, key)
          self.PendingSignBoardNpc[value] = {Key = key, NpcInfo = NpcInfo}
        end
      end
    end
  end
  if nil ~= next(self.PendingSignBoardNpc) then
    self:AddDispatcher(EventID.NpcLoaded, self, self.OnSignBoardNpcLoaded)
  else
    self.PendingSignBoardNpc = nil
  end
  local SignBoardController = require("BluePrints.UI.WBP.SignBoardBubble.SignBoardBubbleTalkController")
  SignBoardBubbleTalkModel.bSignBoardNpcLoadComplete = true
  if SignBoardController then
    SignBoardController:StartHomeBase()
  end
end

function WBP_Battle_C:GetSignBoardNpc(NpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return nil
  end
  return GameState:GetNpcInfo(NpcId)
end

function WBP_Battle_C:ApplySignBoardNpcIdle(Npc, NpcInfo, key)
  Npc:InitNpcAccessories(NpcInfo.CharId)
  local ShowAnimationId = NpcInfo.ShowAnimationId[key]
  if "Sit" == ShowAnimationId and key ~= CommonConst.SignBoardThird then
    Npc:SetSitPoseInteractive()
  else
    Npc:SetIdlePose(false)
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if IsValid(GameInstance) then
    local Tag = GameInstance:GetGlobalGameUITag()
    if not Tag or "" == Tag then
      Tag = "None"
    end
    GameInstance:TriggerAllNpcPauseAndHide(Tag)
  end
end

function WBP_Battle_C:OnSignBoardNpcLoaded(NpcId)
  local Pending = self.PendingSignBoardNpc
  if not Pending then
    return
  end
  local Info = Pending[NpcId]
  if not Info then
    return
  end
  local Npc = self:GetSignBoardNpc(NpcId)
  if not IsValid(Npc) then
    return
  end
  Pending[NpcId] = nil
  DebugPrint("看板娘Npc已就绪", NpcId, Info.Key)
  self:ApplySignBoardNpcIdle(Npc, Info.NpcInfo, Info.Key)
  if nil == next(Pending) then
    self.PendingSignBoardNpc = nil
    self:RemoveDispatcher(EventID.NpcLoaded)
  end
end

function WBP_Battle_C:OnCharAccessoryChange(Ret, CharUuid)
  if Ret == ErrorCode.RET_SUCCESS then
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      return
    end
    local Char = Avatar.Chars[CharUuid]
    if not Char then
      return
    end
    local CharId = Char.CharId
    for key, NpcId in pairs(Avatar.SignBoardNpc) do
      if NpcId ~= CommonConst.SignBoardUnset then
        local NpcInfo = DataMgr.Npc[NpcId]
        if NpcInfo and NpcInfo.CharId and NpcInfo.CharId == CharId then
          local GameInstance = GWorld.GameInstance
          local GameState = UE4.UGameplayStatics.GetGameState(GameInstance)
          local ShowAnimation = NpcInfo.ShowAnimationId
          local ShowAnimationId = ShowAnimation and ShowAnimation[key]
          GameState:GetNpcInfoAsync(NpcId, function(Npc)
            if not IsValid(Npc) then
              return
            end
            Npc:SetIdlePose(false)
            Npc:RefreshNpcAccessories(Char)
            if "Sit" == ShowAnimationId and key ~= CommonConst.SignBoardThird then
              Npc:SetSitPoseInteractive()
            end
          end)
          break
        end
      end
    end
  end
end

function WBP_Battle_C:OnCharColorsChanged(Ret, SkinId)
  if Ret == ErrorCode.RET_SUCCESS then
    local SkinInfo = DataMgr.Skin[SkinId]
    if not SkinInfo then
      return
    end
    local CharId = SkinInfo.CharId
    self:UpdateSignBoardNpcSkin(CharId)
  end
end

function WBP_Battle_C:RefreshAllSignBoardNpcSkin()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  for key, NpcId in pairs(Avatar.SignBoardNpc) do
    if NpcId ~= CommonConst.SignBoardUnset then
      local NpcInfo = DataMgr.Npc[NpcId]
      if NpcInfo and NpcInfo.CharId then
        self:UpdateSignBoardNpcSkin(NpcInfo.CharId)
      end
    end
  end
end

function WBP_Battle_C:OnCharHairChanged(Ret, HairId)
  if not Ret == ErrorCode.RET_SUCCESS then
    return
  end
  local HairInfo = DataMgr.Hair[HairId]
  if not HairInfo then
    return
  end
  local CharId = HairInfo.CharId
  self:UpdateSignBoardNpcSkin(CharId)
end

function WBP_Battle_C:OnCharSkinChange(Ret, CharUuid)
  if Ret == ErrorCode.RET_SUCCESS then
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      return
    end
    local Char = Avatar.Chars[CharUuid]
    if not Char then
      return
    end
    local CharId = Char.CharId
    self:UpdateSignBoardNpcSkin(CharId)
  end
end

function WBP_Battle_C:UpdateSignBoardNpcSkin(CharId)
  local Avatar = GWorld:GetAvatar()
  local CharAvatar
  for key, Char in pairs(Avatar.Chars) do
    if Char.CharId == CharId then
      CharAvatar = Char
      break
    end
  end
  for key, NpcId in pairs(Avatar.SignBoardNpc) do
    if NpcId ~= CommonConst.SignBoardUnset then
      local NpcInfo = DataMgr.Npc[NpcId]
      if NpcInfo and NpcInfo.CharId and NpcInfo.CharId == CharId then
        local GameInstance = GWorld.GameInstance
        local GameState = UE4.UGameplayStatics.GetGameState(GameInstance)
        if NpcInfo.ShowAnimationId then
          local ShowAnimation = NpcInfo.ShowAnimationId
          local ShowAnimationId = ShowAnimation[key]
          GameState:GetNpcInfoAsync(NpcId, function(Npc)
            if not IsValid(Npc) then
              return
            end
            Npc:SetIdlePose(false)
            Npc:RefreshNpcAccessories(CharAvatar)
            if "Sit" == ShowAnimationId and key ~= CommonConst.SignBoardThird then
              Npc:SetSitPoseInteractive()
            end
          end)
        end
        break
      end
    end
  end
end

function WBP_Battle_C:OnHomeBaseBtnPlayAnim(UIName, AnimationName)
  self:AddTimer(0.01, function()
    local EntryList = self.ListView:GetDisplayedEntryWidgets():ToTable()
    for _, v in ipairs(EntryList) do
      v:OnHomeBaseBtnPlayAnim(UIName, AnimationName)
    end
  end, nil, nil, nil, false)
end

function WBP_Battle_C:OnSwitchRole(CharUuid)
  for i = 0, self.ListView:GetNumItems() - 1 do
    local Item = self.ListView:GetItemAt(i)
    if Item and Item.BtnId == CommonConst.ArmoryEnterId and Item.SelfWidget then
      Item.SelfWidget:UpdateArmoryIcon()
    end
  end
  self:RefreshSpiritualized()
end

function WBP_Battle_C:DealWithServerDataForManualAdditionNode(PlayerAvatar, bIsInPCPlatform, bShow)
  local AllManualAddWidget = {}
  for key, value in pairs(BattleHUDCommonConst.DesignBaseConfigInHUD) do
    if value.bIsNeedManualAdd then
      table.insert(AllManualAddWidget, key)
    end
  end
  if bIsInPCPlatform then
    local PlanIndex, IsDataNeedSendToServer = 2, false
    local WidgetPlanData = PlayerAvatar:GetMobileHudPlan(PlanIndex) or {}
    for _, ParentName in ipairs(AllManualAddWidget) do
      if nil ~= WidgetPlanData[ParentName] then
        if not WidgetPlanData[ParentName].bHasAddInHUDSetting then
          WidgetPlanData[ParentName].bHasAddInHUDSetting = bShow
          IsDataNeedSendToServer = true
        end
      else
        local DesignBaseConfigData = BattleHUDCommonConst.DesignBaseConfigInHUD[ParentName]
        local DesignManualNodeConfigData = BattleHUDCommonConst.ManualAdditionConfigInHUD[DesignBaseConfigData.WidgetName]
        if DesignManualNodeConfigData then
          WidgetPlanData[ParentName] = {
            PosX = DesignManualNodeConfigData.DefaultDesignPosition.X,
            PosY = DesignManualNodeConfigData.DefaultDesignPosition.Y,
            ScaleX = DesignManualNodeConfigData.DefaultDesignScale,
            ScaleY = DesignManualNodeConfigData.DefaultDesignScale,
            bHasAddInHUDSetting = bShow
          }
          IsDataNeedSendToServer = true
        end
      end
    end
    if IsDataNeedSendToServer then
      DebugPrint("HUDWidgetDesignComponent: DealWithServerDataForManualAdditionNode Call Rpc UpdateMobileHudPlan!, PlanIndex is ", PlanIndex)
      PlayerAvatar:UpdateMobileHudPlan(PlanIndex, WidgetPlanData)
    end
  elseif bShow then
    self.Char_Skill:ForceShowManualAdditionNode(AllManualAddWidget)
  else
    self.Char_Skill:ForceHideManualAdditionNode(AllManualAddWidget)
  end
end

function WBP_Battle_C:OnSystemUIUnLoad(UIName)
  self:RemovePlayInOutSystems(UIName)
  local SystemUIConfig = DataMgr.SystemUI[UIName]
  if SystemUIConfig and SystemUIConfig.IsHideBattleUnit and SystemUIConfig.IsHideBattleUnit ~= UIConst.EnumHideBattleUnitStyle.NormalShowAndHideAll and SystemUIConfig.IsHideBattleUnit ~= UIConst.EnumHideBattleUnitStyle.NormalShowAndHideAllExceptSelf then
    return
  end
  if 0 ~= UIManager(self).States:Num() then
    return
  end
  local bIsPlayInAnim = self:UnLoadSystem(UIName)
  if "IronExpPopup" == UIName and not bIsPlayInAnim and not self:CheckPlayInOutSystems() then
    self:TryRecoverUI()
  end
end

function WBP_Battle_C:UnLoadSystem(UIName)
  local SystemInfo, IsPlayInAnim = DataMgr.MainUI, false
  self:RemovePlayInOutSystems(UIName)
  if UIName == UIConst.MenuLevel then
    IsPlayInAnim = self:TryRecoverUI()
  else
    for SystemId, Info in pairs(SystemInfo) do
      if self:CheckNeedPlayInOutAnim(SystemId) then
        local SystemName = Info.SystemUIName
        if SystemName and SystemName == UIName or UIName == UIConst.MenuWorld then
          local MenuWorld = UIManager(self):GetUIObj(UIConst.MenuWorld)
          if MenuWorld then
            return false
          end
          IsPlayInAnim = self:TryRecoverUI()
          break
        end
      end
    end
  end
  self:CheckNeedPlayDownloadSignEffect()
  self:InitChatSimple()
  return IsPlayInAnim
end

function WBP_Battle_C:CheckNeedPlayInOutAnim(SystemId)
  if SystemId == CommonConst.ArmoryEnterId then
    return false
  elseif SystemId == ChatCommon.MainUIId then
    return false
  end
  return true
end

function WBP_Battle_C:CheckNeedPlayDownloadSignEffect()
  DebugPrint("WBP_Battle_C:CheckNeedPlayDownloadSignEffect OptionalPatches:== Check")
  local HotUpdateSubsystem = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UHotUpdateSubsystem)
  if HotUpdateSubsystem and HotUpdateSubsystem:HasDownloadTask() then
    self:AddDownloadSignEffect()
  else
    self:RemoveDownloadSignEffect()
  end
end

function WBP_Battle_C:TryRecoverUI()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsValid(Player) and Player.IsImmersionModel then
    self:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return false
  end
  return self:PlayInAnim()
end

function WBP_Battle_C:PlayInAnim()
  if self:CheckPlayInOutSystems() then
    return false
  end
  DebugPrint("-----Jzn---主界面 in-------")
  self:SetUIVisibilityTag("PlayBattleAni", false)
  if self:IsHide() then
    return false
  end
  self:UnbindAllFromAnimationFinished(self.In)
  
  local function ShowSelf()
    self:UnbindAllFromAnimationFinished(self.In)
  end
  
  self:BindToAnimationFinished(self.In, {self, ShowSelf})
  self:StopAnimation(self.Out)
  self:SetUIVisibilityTag("PlayOutAnimFinished", false)
  self:PlayAnimation(self.In)
  self.IsPlayOutAnim = false
  local Widget = self.Pos_Instruction_Mod:GetChildAt(0)
  if Widget and Widget:GetVisibility() ~= UE4.ESlateVisibility.Collapsed then
    Widget:TryGetReward()
  end
  return true
end

local FADE_IN_RESUME_THROTTLE_MS = 1000

function WBP_Battle_C:HandleFadeInResume()
  if not self._FadeInResumeLastExecMs then
    self._FadeInResumeLastExecMs = 0
  end
  local NowMs = TimeUtils.NowTimeMs()
  local Elapsed = NowMs - self._FadeInResumeLastExecMs
  if Elapsed >= FADE_IN_RESUME_THROTTLE_MS then
    self._FadeInResumeLastExecMs = NowMs
    self._FadeInResumePending = nil
    if self:IsExistTimer(self.FadeInResumeThrottleTimer) then
      self:RemoveTimer(self.FadeInResumeThrottleTimer)
      self.FadeInResumeThrottleTimer = nil
    end
    self:_DoFadeInResume()
    return
  end
  self._FadeInResumePending = true
  if not self:IsExistTimer(self.FadeInResumeThrottleTimer) then
    local WaitSec = math.max(0.05, (FADE_IN_RESUME_THROTTLE_MS - Elapsed) / 1000)
    self.FadeInResumeThrottleTimer = self:AddTimer(WaitSec, function()
      self.FadeInResumeThrottleTimer = nil
      if not IsValid(self) then
        return
      end
      if self._FadeInResumePending then
        self._FadeInResumePending = nil
        self._FadeInResumeLastExecMs = TimeUtils.NowTimeMs()
        self:_DoFadeInResume()
      end
    end, false)
  end
end

function WBP_Battle_C:_DoFadeInResume()
  UIManager():TryResumeAfterLoadingMgr({
    "TriggerGuide",
    "MainLineQuest",
    "DynamicQuest"
  })
  self:_RefreshEscReddot()
end

function WBP_Battle_C:_RefreshEscReddot()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar:IsInBigWorld() then
    return
  end
  local Node = ReddotManager.GetTreeNode("BattleMainMenu")
  if Node then
    Node:TryFireOnCountChange(Node.Count, true)
  end
  local ActiNode = ReddotManager.GetTreeNode("ActivityHub")
  if ActiNode then
    local ActivityUtils = require("Blueprints.UI.WBP.Activity.ActivityUtils")
    ActivityUtils.RefreshActivityReddotNode()
  end
end

function WBP_Battle_C:AddPlayInOutSystems(UIName)
  if nil == UIName then
    return
  end
  if nil == self.PlayInOutSystems then
    self.PlayInOutSystems = {}
  end
  self.PlayInOutSystems[UIName] = true
end

function WBP_Battle_C:RemovePlayInOutSystems(UIName)
  if nil == UIName then
    return
  end
  if self.PlayInOutSystems[UIName] then
    self.PlayInOutSystems[UIName] = false
  end
  return true
end

function WBP_Battle_C:CheckPlayInOutSystems()
  for SystemUI, bDontPlayIn in pairs(self.PlayInOutSystems) do
    if bDontPlayIn then
      DebugPrint("--jzn---系统" .. SystemUI .. "还未关闭,无需播放主界面的In")
      return true
    end
  end
  self.PlayInOutSystems = {}
  return false
end

function WBP_Battle_C:PlayOutAnim(Obj, Func, SystemUIName)
  DebugPrint("-----Jzn---主界面 out-------")
  self:SetUIVisibilityTag("PlayBattleAni", true)
  self:StopAnimation(self.In)
  self:PlayAnimation(self.Out)
  self.IsPlayOutAnim = true
  self:UnbindAllFromAnimationFinished(self.Out)
  self:AddPlayInOutSystems(SystemUIName)
  if Obj and Func then
    Func(Obj)
  end
  
  local function HideSelf()
    self.IsPlayOutAnim = false
    self:SetUIVisibilityTag("PlayOutAnimFinished", true)
  end
  
  self:BindToAnimationFinished(self.Out, {self, HideSelf})
end

function WBP_Battle_C:PlayDeathMaskIn()
  local Mask_Death = self:GetOrAddWidget("DeathMask", self.Pos_Death)
  if Mask_Death then
    Mask_Death:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    Mask_Death:PlayAnimation(Mask_Death.Mask_Death_In)
  end
end

function WBP_Battle_C:PlayDeathMaskOut()
  local Mask_Death = self:GetOrAddWidget("DeathMask", self.Pos_Death)
  if Mask_Death then
    local Visibility = Mask_Death.Panel_Death:GetVisibility()
    if Visibility == UE4.ESlateVisibility.Visible then
      Mask_Death.Panel_Death:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
      Mask_Death:PlayAnimation(Mask_Death.Mask_Death_Out)
    else
      Mask_Death:SetVisibility(UE4.ESlateVisibility.Collapsed)
    end
  end
end

function WBP_Battle_C:ShowPlayerDeadUI()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local ResurgenceUIName = Player:GetCurRecoveryUIName()
  local BattleResurgenceUI = UIManager(self):GetUI(ResurgenceUIName)
  if BattleResurgenceUI then
    self:ShowOrHideMainPlayerBloodUI(false, "Dead")
    self:HideSubSystem("Char_Skill", "Dead", true)
    self:HideSubSystem("Pos_Aim", "Dead", true)
    self:ShowOrHideTeamDataTag(false)
  end
  if self.HBox then
    self.HBox:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
  if self.IsShowingTeleportUI == true then
    self:StopTeleportInDungeon(true)
  end
end

function WBP_Battle_C:HidePlayerDeadUI()
  self:ShowOrHideMainPlayerBloodUI(true, "Dead")
  self:HideSubSystem("Char_Skill", "Dead", false)
  local OwnerPlayer = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  self.Char_Skill:OnUpdateCharSp(nil, OwnerPlayer)
  if self.HBox then
    self.HBox:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  end
  self:HideSubSystem("Pos_Aim", "Dead", false)
  if self.TakeAimIndicator then
    self.TakeAimIndicator:RefreshUIShowPage()
  end
  local PlayerAvatar, IsNeedShowTeamTag = GWorld:GetAvatar(), false
  if nil ~= PlayerAvatar then
    if not GWorld:IsStandAlone() then
      IsNeedShowTeamTag = GameState(self).PlayerArray:Num() > 1
    else
      local TeamModelData = TeamController:GetModel()
      local TeamAvatarData = TeamModelData:GetTeam()
      local TeamNumber = nil == TeamAvatarData and 0 or #TeamAvatarData.Members
      IsNeedShowTeamTag = TeamNumber > 1
    end
  end
  self:ShowOrHideTeamDataTag(IsNeedShowTeamTag)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local ResurgenceUIName = Player:GetCurRecoveryUIName()
  local BattleResurgenceUI = UIManager(self):GetUI(ResurgenceUIName)
  if BattleResurgenceUI then
    BattleResurgenceUI:Close()
  end
  if self.IsShowingTeleportUI == true then
    self:TeleportReady()
  end
end

function WBP_Battle_C:ShowBattleFortUI()
  local BattleFortUI = UIManager(self):GetUI("BattleFort") or UIManager(self):GetUI("BattleFort02")
  if BattleFortUI then
    if BattleFortUI.HideUITable then
      for Name, _ in pairs(BattleFortUI.HideUITable) do
        self:HideSubSystem(Name, "BattleFort", true)
        if "Pos_Entry" == Name then
          self.HideSystemEntrance = true
        elseif "Btn_GuideBook" == Name then
          self.HideGuideBookBtn = true
        end
      end
    end
    self:ShowOrHideMainPlayerBloodUI(false, "BattleFort")
    if IsValid(self.Joystick) then
      self.Joystick:SetTouchVisibility(UE4.ESlateVisibility.Collapsed)
    end
  end
end

function WBP_Battle_C:HideBattleFortUI()
  local BattleFortUI = UIManager(self):GetUI("BattleFort") or UIManager(self):GetUI("BattleFort02")
  if BattleFortUI then
    if BattleFortUI.HideUITable then
      for Name, VisibleState in pairs(BattleFortUI.HideUITable) do
        self:HideSubSystem(Name, "BattleFort", false)
        if "Pos_Entry" == Name then
          self.HideSystemEntrance = false
        elseif "Btn_GuideBook" == Name then
          self.HideGuideBookBtn = false
        end
      end
    end
    self:ShowOrHideMainPlayerBloodUI(true, "BattleFort")
    if self.TakeAimIndicator then
      self.TakeAimIndicator:RefreshUIShowPage()
    end
    if IsValid(self.Joystick) then
      self.Joystick:SetTouchVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    end
    self:InitBtnList()
  end
end

function WBP_Battle_C:ShowFeinaEventHUD()
  local FeinaEventHUD = UIManager(self):LoadUINew("FeinaEventHUD")
  if FeinaEventHUD then
    if FeinaEventHUD.HideUITable then
      for Name, _ in pairs(FeinaEventHUD.HideUITable) do
        self:HideSubSystem(Name, "FeinaEvent", true)
        if "Pos_Entry" == Name then
          self.HideSystemEntrance = true
        elseif "Btn_GuideBook" == Name then
          self.HideGuideBookBtn = true
        end
      end
    end
    self:ShowOrHideMainPlayerBloodUI(false, "FeinaEvent")
    local TaskBar = TaskUtils:GetTaskBarWidget()
    if TaskBar then
      TaskBar:SetUIVisibilityTag("FeinaEvent", true)
    end
  end
end

function WBP_Battle_C:HideFeinaEventHUD()
  local FeinaEventHUD = UIManager(self):GetUI("FeinaEventHUD")
  if FeinaEventHUD then
    if FeinaEventHUD.HideUITable then
      for Name, _ in pairs(FeinaEventHUD.HideUITable) do
        self:HideSubSystem(Name, "FeinaEvent", false)
        if "Pos_Entry" == Name then
          self.HideSystemEntrance = false
        elseif "Btn_GuideBook" == Name then
          self.HideGuideBookBtn = false
        end
      end
    end
    self:ShowOrHideMainPlayerBloodUI(false, "FeinaEvent")
    local TaskBar = TaskUtils:GetTaskBarWidget()
    if TaskBar then
      TaskBar:SetUIVisibilityTag("FeinaEvent", false)
    end
    self:InitBtnList()
  end
end

function WBP_Battle_C:ShowOrHideMainPlayerBloodUI(bIsShow, Tag)
  DebugPrint("WBP_Battle_C:ShowOrHideMainPlayerBloodUI", bIsShow, Tag)
  if self.HUD_MainBar then
    self.HUD_MainBar:SetUIVisibilityTag(Tag, not bIsShow)
  end
end

function WBP_Battle_C:ShowOrHideTeamDataTag(bIsShowTag)
  local TargetWidgetNode
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    TargetWidgetNode = nil
  else
    TargetWidgetNode = self.VB_Tag
  end
  if not TargetWidgetNode then
    return
  end
  if bIsShowTag then
    if not TargetWidgetNode:IsVisible() then
      TargetWidgetNode:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    end
  elseif TargetWidgetNode:IsVisible() then
    TargetWidgetNode:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:SetUIVisibilityTag(HideTag, Invisible)
  if not IsValid(self) then
    return
  end
  if self.HideTags == nil then
    self.HideTags = {}
  end
  self.LastSkillFeatureHideTag = self.HideTags[Const.SkillFeatureHideTag]
  if Invisible then
    self.HideTags[HideTag] = 1
  else
    self.HideTags[HideTag] = nil
  end
  local IsHide = not IsEmptyTable(self.HideTags)
  local IsShippingPackage = UE4.UKismetSystemLibrary.IsPackagedForDistribution()
  if IsHide then
    if IsShippingPackage and CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
      self:SetVisibility(UE4.ESlateVisibility.Collapsed)
      self.Panel_Content:SetVisibility(UE4.ESlateVisibility.Collapsed)
      SystemGuideManager:HideUIEvent(self.WidgetName)
    else
      SystemGuideManager:HideUIEvent(self.WidgetName)
      if self:GetVisibility() ~= ESlateVisibility.Collapsed then
        self:SetVisibility(UE4.ESlateVisibility.Collapsed)
      end
    end
  elseif IsShippingPackage and CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    self:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.Panel_Content:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    SystemGuideManager:ShowUIEvent(self.WidgetName)
  else
    if self:GetVisibility() == UE4.ESlateVisibility.Visibie or self:GetVisibility() == UE4.ESlateVisibility.SelfHitTestInvisible then
      SystemGuideManager:ShowUIEvent(self.WidgetName)
    end
    if self:GetVisibility() ~= UE4.ESlateVisibility.SelfHitTestInvisible then
      self:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
      SystemGuideManager:ShowUIEvent(self.WidgetName)
    end
  end
end

function WBP_Battle_C:OnBattleMapClose()
  self.Battle_Map:OnClickClose()
end

function WBP_Battle_C:SetVisibility(InVisibility)
  self.Overridden.SetVisibility(self, InVisibility)
  if IsValid(self.Joystick) then
    self.Joystick:SetTouchVisibilityFromBattle(InVisibility)
  elseif CommonUtils:GetDeviceTypeByPlatformName(self) == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    UIManager(self):ShowUIError(UIConst.ErrorCategory.HUD, "Hy@== 主界面虚拟摇杆无效了Joystick 不存在, 摇杆表现可能受影响")
  end
end

function WBP_Battle_C:ShowInstructionInfo(ActionName, IsHide, Tag)
  self.InstructionShowTags = self.InstructionShowTags or {}
  self.InstructionShowTags[ActionName] = self.InstructionShowTags[ActionName] or {}
  local ShowTags = self.InstructionShowTags[ActionName]
  if IsHide then
    ShowTags[Tag] = nil
  else
    ShowTags[Tag] = 1
  end
  local Platform = CommonUtils:GetDeviceTypeByPlatformName(self)
  self.Pos_Instruction:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  local Instruction = self.Pos_Instruction:GetChildAt(0)
  if "PC" == Platform then
    if nil == Instruction then
      Instruction = self:GetOrAddWidget("InstructionPC", self.Pos_Instruction)
      if Instruction then
        Instruction:HideAllText()
      end
    end
  elseif nil == Instruction then
    Instruction = self:GetOrAddWidget("InstructionMobile", self.Pos_Instruction)
    if Instruction then
      Instruction:HideAllText()
    end
  end
  if Instruction then
    DebugPrint(ActionName, "===ShowInstructionInfo=============================")
    if next(ShowTags) then
      Instruction:ShowActionText(ActionName)
    else
      Instruction:HideActionText(ActionName)
    end
  end
end

function WBP_Battle_C:HideDynamicEventUI()
  local DynWidget = self:GetOrAddDynamicEventWidget()
  if DynWidget then
    DynWidget:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function WBP_Battle_C:OnTeammateDie(TargetEid)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local Teammate = Battle(self):GetEntity(TargetEid)
  if Player.Eid ~= TargetEid then
    UIManager(self):ShowUITip(UIConst.Tip_CommonTop, string.format(GText("BATTLE_RECOVERY_TEAMMATEDEAD"), UIUtils.GetCharName(Teammate)))
  end
end

function WBP_Battle_C:OnTeammateRecovery(TargetEid)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local Teammate = Battle(self):GetEntity(TargetEid)
  if Player.Eid ~= TargetEid then
    if Teammate:IsPhantom() then
      UIManager(self):ShowUITip(UIConst.Tip_CommonTop, string.format(GText("BATTLE_RECOVERY_TEAMMATERECOVERY"), UIUtils.GetCharName(Teammate)))
    elseif Teammate:IsPlayer() then
      local GameState = UE4.UGameplayStatics.GetGameState(self)
      for key, value in pairs(GameState.PlayerArray) do
        if value == Teammate.PlayerState then
          UIManager(self):ShowUITip(UIConst.Tip_CommonTop, string.format(GText("BATTLE_RECOVERY_TEAMMATERECOVERY"), UIUtils.GetCharName(Teammate)))
        end
      end
    end
  end
end

function WBP_Battle_C:CreatTakeAimIndicator()
  self.TakeAimIndicator = self:CreateWidgetNew("TakeAimIndicator")
  if self.TakeAimIndicator then
    local Slot = self.Pos_Aim:AddChildToOverlay(self.TakeAimIndicator)
    Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
    self.TakeAimIndicator:Init(Player)
    self:SetSubSystemVisibility("Pos_Aim", UIConst.VisibilityOp.HitTestInvisible)
  end
end

function WBP_Battle_C:EndAim()
  self.Pos_Aim:ClearChildren()
end

function WBP_Battle_C:GetTakeAimIndicator()
  return self.TakeAimIndicator
end

function WBP_Battle_C:OnKeyDown(MyGeometry, InKeyEvent)
  return UIUtils.Unhandled
end

function WBP_Battle_C:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.DPadDown or InKeyName == UIConst.GamePadKey.DPadUp or InKeyName == UIConst.GamePadKey.DPadRight or InKeyName == UIConst.GamePadKey.DPadLeft then
    return UIUtils.Handled
  end
  return UIUtils.Unhandled
end

function WBP_Battle_C:GetUIObjBytUIPath(UIPath)
  local UIObj
  local UIPathes = UIManager(self):GetUIPathFromString(UIPath)
  if UIPathes then
    local len = #UIPathes
    if len > 1 then
      if "BattleMain" ~= UIPathes[1] then
        DebugPrint("WBP_Battle_C:UI路径没有以BattleMain开头", UIPath)
        return
      end
      local root_ui = self
      for i = 2, len do
        root_ui = root_ui and root_ui[UIPathes[i]]
      end
      if root_ui then
        UIObj = root_ui
      end
    end
  end
  if not UIObj then
    DebugPrint("WBP_Battle_C:输入的UI路径错误,没有找到该UI", UIPath)
  end
  return UIObj
end

function WBP_Battle_C:SetWeaponShootHintCovered(SourceTag, bCovered)
  local SkillPanel = self.Char_Skill
  if IsValid(SkillPanel) and SkillPanel.SetWeaponShootHintCovered then
    SkillPanel:SetWeaponShootHintCovered(SourceTag, bCovered)
  end
end

function WBP_Battle_C:HideSubSystem(Name, HideTag, IsHide)
  if not HideTag or not Name then
    return
  end
  local UIObj = self[Name]
  UIObj = UIObj or self:GetUIObjBytUIPath(Name)
  if UIObj then
    if not self.SystemHideTags[Name] then
      self.SystemHideTags[Name] = {}
    end
    local Tags = self.SystemHideTags[Name]
    if IsHide then
      Tags[HideTag] = 1
    else
      Tags[HideTag] = nil
    end
    if IsEmptyTable(Tags) then
      UIObj:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      UIObj:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
end

function WBP_Battle_C:SetSubSystemVisibility(Name, Visibility)
  local UIObj = self[Name]
  UIObj = UIObj or self:GetUIObjBytUIPath(Name)
  if UIObj and not self:IsSubSystemHide(Name) then
    UIObj:SetVisibility(Visibility)
  end
end

function WBP_Battle_C:IsSubSystemHide(Name)
  if not Name then
    DebugPrint("IsSubSystemHide:Name Is Empty")
    return
  end
  local Tags = self.SystemHideTags[Name]
  if not Tags or IsEmptyTable(Tags) then
    return false
  else
    return true
  end
end

function WBP_Battle_C:OnTempleRightUI()
  self.Group_Temple:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.Pos_TempleRight:ClearChildren()
  self.TempleRightUI = self:CreateWidgetNew("DungeonTempleRight")
  self.TempleRightUI:ConstructInfo()
  self.Pos_TempleRight:AddChild(self.TempleRightUI)
  self.Pos_TempleRight:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar:SetUIVisibilityTag("Temple", true)
  end
end

function WBP_Battle_C:InitShootTargetUI(FirstIn)
  if FirstIn then
    self.Group_Temple:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.Pos_TempleRight:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.Pos_TempleRight:ClearChildren()
    self.TempleRightUI = self:CreateWidgetNew("DungeonTempleRight")
    self.TempleRightUI:ConstructInfo("ShootTarget")
    self.Pos_TempleRight:AddChild(self.TempleRightUI)
    self.Pos_TempleRight:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  else
    self.Pos_TempleRight:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self.Group_Temple:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self.Pos_TempleRight:ClearChildren()
  end
  self:SetShootTargetHUDMode(FirstIn)
end

function WBP_Battle_C:SetShootTargetHUDMode(IsActive)
  local ShootTargetHideUI = {
    "Pos_Entry",
    "Pos_Drops",
    "Pos_SpecialDrops",
    "Pos_NewMonster",
    "Battle_Map",
    "Btn_GuideBook",
    "Group_ChatEntry",
    "Chat_Entry",
    "Buff",
    "Team",
    "HBox",
    "SizeBox_Map",
    "Btn_Task",
    "Pos_TaskBar"
  }
  for _, Name in ipairs(ShootTargetHideUI) do
    self:HideSubSystem(Name, "ShootTarget", IsActive)
  end
  self:ShowOrHideMainPlayerBloodUI(not IsActive, "ShootTarget")
  if self.Char_Skill and self.Char_Skill.SetShootTargetHUDMode then
    self.Char_Skill:SetShootTargetHUDMode(IsActive)
  end
  if self.Btn_Esc then
    self.Btn_Esc:LoadImage(11)
    if not IsActive then
      self:_RefreshEscReddot()
    end
  end
  local Combo = UIManager(self):GetUIObj("BattleCombo")
  if nil ~= Combo then
    Combo:SetRenderOpacity(IsActive and 0 or 1)
  end
end

function WBP_Battle_C:OnSoloTreasureScoreAndBagUI()
  self.Pos_SoloTreasure_Score:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.Pos_SoloTreasure_Score:ClearChildren()
  self.SoloTreasureScoreAndBagUI = self:CreateWidgetNew("SoloTreasureScoreAndBag")
  self.Pos_SoloTreasure_Score:AddChild(self.SoloTreasureScoreAndBagUI)
  self.SoloTreasureScoreAndBagUI:InitWidgetUI()
end

function WBP_Battle_C:OnPartyEnter()
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar:SetUIVisibilityTag("Party", true)
  end
end

function WBP_Battle_C:OnPartyProgressStart()
  self.PartyProgress = self:CreateWidgetNew("PartyProgress")
  self.PartyProgress:ConstructInfo()
  self.Pos_TempleProgress:AddChild(self.PartyProgress)
end

function WBP_Battle_C:OnModBookQuestFinished(QuestId)
  DebugPrint("zwk OnModBookQuestFinished", QuestId)
  if not self.ModArchives then
    self.ModArchives = TArray(0)
  end
  self.ModArchives:Add(QuestId)
  if self.ModArchives:Length() > 0 and self.ModArchives:GetRef(1) == QuestId then
    self:ShowModBookTips(QuestId)
  end
end

function WBP_Battle_C:ShowModBookTips(QuestId)
  UIManager(self):LoadUINew("ModArchiveTaskTips", self, QuestId)
end

function WBP_Battle_C:OnPreModArchiveFinished(QuestId)
  if self.ModArchives then
    self.ModArchives:RemoveItem(QuestId)
  end
  if self.ModArchives:Length() > 0 then
    local QuestId = self.ModArchives:GetRef(1)
    self:ShowModBookTips(QuestId)
  end
end

function WBP_Battle_C:OnNotifyCommonCountDown(Count, bShowZeroText, CountDownSound, LastCountDownSound)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  local GuideCountDownFloat = UIManager:GetUIObj("GuideCountDown")
  if GuideCountDownFloat then
    GuideCountDownFloat:OnCountDownEnd()
    GuideCountDownFloat:Close()
  end
  GuideCountDownFloat = UIManager:LoadUINew("GuideCountDown")
  GuideCountDownFloat:SetVisibility(ESlateVisibility.Collapsed)
  self:ShowCommonCountDown(GuideCountDownFloat, Count + 1, bShowZeroText, CountDownSound, LastCountDownSound)
end

function WBP_Battle_C:OnNotifyShowLargeCountDown(Count, bShowZeroText)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  local GuideCountDownFloat = UIManager:GetUIObj("GuideCountDown")
  if GuideCountDownFloat then
    GuideCountDownFloat:OnCountDownEnd()
    GuideCountDownFloat:Close()
  end
  GuideCountDownFloat = UIManager:LoadUINew("GuideCountDown")
  GuideCountDownFloat:SetVisibility(ESlateVisibility.Collapsed)
  self:ShowCountDown(GuideCountDownFloat, Count + 1, bShowZeroText)
end

function WBP_Battle_C:EMAfterInitialize()
  WBP_Battle_C.Super.EMAfterInitialize(self)
  self.Platform = CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance)
  if self.Platform == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    if UIConst.OptimizeSwitch[CommonConst.CLIENT_DEVICE_TYPE.MOBILE].UI_WRAPPING_WITH_INVALIDBOX then
      self:ArrangeSingleWidgetWithInvalidBox(self.Battery, "CustomInvalidationBox_Battery")
      self:ArrangeSingleWidgetWithInvalidBox(self.HB_UID, "CustomInvalidationBox_UID")
    end
    if UIConst.OptimizeSwitch[CommonConst.CLIENT_DEVICE_TYPE.MOBILE].UI_WRAPPING_WITH_RETAINERBOX then
      self:ArrangeSingleWidgetWithRetainerBox(self.Pos_Drops, "CustomRetainerBox_CommonDrops", 2, 10)
      self:ArrangeSingleWidgetWithRetainerBox(self.Char_Skill, "CustomRetainerBox_Skill", 1, 3)
      self:ArrangeSingleWidgetWithRetainerBox(self.Pos_Entry, "CustomRetainerBox_Entry", 3, 15)
      self:ArrangeSingleWidgetWithRetainerBox(self.LeftAutoBtn, "CustomRetainerBox_LeftAutoBtn", 8, 20)
    end
  elseif self.Platform == CommonConst.CLIENT_DEVICE_TYPE.PC then
    if UIConst.OptimizeSwitch[CommonConst.CLIENT_DEVICE_TYPE.PC].UI_WRAPPING_WITH_INVALIDBOX then
      self:ArrangeSingleWidgetWithInvalidBox(self.Dialogue_Boss, "CustomInvalidationBox_DialogueBoss")
      self:ArrangeSingleWidgetWithInvalidBox(self.Buff, "CustomInvalidationBox_Buff")
      self:ArrangeSingleWidgetWithInvalidBox(self.HB_UID, "CustomInvalidationBox_UID")
    end
    if UIConst.OptimizeSwitch[CommonConst.CLIENT_DEVICE_TYPE.PC].UI_WRAPPING_WITH_RETAINERBOX then
      self:ArrangeSingleWidgetWithRetainerBox(self.Pos_Drops, "CustomRetainerBox_CommonDrops", 1, 10)
      self:ArrangeSingleWidgetWithRetainerBox(self.Pos_SpecialDrops, "CustomRetainerBox_SpecialDrops", 5, 10)
      self:ArrangeSingleWidgetWithRetainerBox(self.Char_Skill, "CustomRetainerBox_Skill", 2, 10)
    end
  end
end

function WBP_Battle_C:CheckOptimizeSwitch_ForTaskBar()
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  if "Android" == PlatformName or "OpenHarmony" == PlatformName then
    return false
  end
  local IsShippingPackage = UE4.UKismetSystemLibrary.IsPackagedForDistribution()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameState and GameState.GameModeType == "Synthesis" then
    return false
  elseif IsShippingPackage then
    return true
  end
  return false
end

function WBP_Battle_C:OnHomeBaseeBtnShowNewClue(UIName)
  self:AddTimer(5, function()
    self.Btn_Task:OnHomeBaseeBtnShowNewClue(UIName)
  end, nil, nil, nil, false)
end

function WBP_Battle_C:OnNewDetectiveQuestion(Question, IsFinished)
  local QuestionData = DataMgr.DetectiveQuestion[Question]
  if not QuestionData then
    return
  end
  if QuestionData.ParentQuestionID then
    return
  end
  local ReasoningToast
  self:AddTimer(1, function()
    ReasoningToast = UIManager(self):CreateWidget("WidgetBlueprint'/Game/UI/WBP/Reasoning/Widget/WBP_Reasoning_Toast.WBP_Reasoning_Toast'", true)
    ReasoningToast.Text_Title:SetText(GText(QuestionData.Tips))
    ReasoningToast.Text_Status:SetText(GText("Minigame_Textmap_100301"))
    if IsFinished then
      ReasoningToast.Text_Status:SetText(GText("Minigame_Textmap_100302"))
    end
    ReasoningToast:PlayAnimation(ReasoningToast.In)
    AudioManager(self):PlayUISound(self, "event:/ui/common/tuili_clue_toast", nil, nil)
  end, nil, nil, nil, false)
  self:AddTimer(3, function()
    ReasoningToast:PlayAnimation(ReasoningToast.Out)
  end, nil, nil, nil, false)
end

function WBP_Battle_C:CreateFortBack()
  self.Pos_FortBack:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Pos_FortBack:ClearChildren()
  local FortBackEntry = self:GetOrAddWidget("BattleEntryItem", self.Pos_FortBack)
  return FortBackEntry
end

function WBP_Battle_C:DestoryFortBack()
  self.Pos_FortBack:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Pos_FortBack:ClearChildren()
end

function WBP_Battle_C:EnableGuideBookKey(bEnable)
  if bEnable then
    self:ListenForInputAction("OpenGuideBook", EInputEvent.IE_Pressed, false, {
      self,
      self.OpenGuideBook
    })
  else
    self:StopListeningForInputAction("OpenGuideBook", EInputEvent.IE_Pressed)
  end
end

function WBP_Battle_C:InitGameJumpWord()
  local JumpWordManager = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UJumpWordManager)
  if JumpWordManager then
    local OptionName1 = "DamageTextAmount"
    local GameDamageTextAmount = EMCache:Get(OptionName1)
    if nil == GameDamageTextAmount then
      local OptionInfo = DataMgr.Option[OptionName1]
      local DefaultSize = OptionInfo.DefaultValue
      if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" and OptionInfo.DefaultValueM then
        DefaultSize = OptionInfo.DefaultValueM
      end
      GameDamageTextAmount = DefaultSize / OptionInfo.ScrollMappingScale
      EMCache:Set(OptionName1, GameDamageTextAmount)
    end
    JumpWordManager:SetMaxJumpWordCountRatio(GameDamageTextAmount)
    local OptionName2 = "DamageTextScale"
    local GameDamageTextScale = EMCache:Get(OptionName2)
    if nil == GameDamageTextScale then
      local OptionInfo = DataMgr.Option[OptionName2]
      local DefaultSize = OptionInfo.DefaultValue
      if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" and OptionInfo.DefaultValueM then
        DefaultSize = OptionInfo.DefaultValueM
      end
      GameDamageTextScale = DefaultSize / OptionInfo.ScrollMappingScale
      EMCache:Set(OptionName2, GameDamageTextScale)
    end
    JumpWordManager:SetJumpWordSize(tonumber(GameDamageTextScale))
    local OptionName3 = "DamageTextMini"
    local GameDamageTextMini = EMCache:Get(OptionName3)
    if nil == GameDamageTextMini then
      local OptionInfo = DataMgr.Option[OptionName3]
      if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" and OptionInfo.DefaultValueM then
        GameDamageTextMini = OptionInfo.DefaultValueM == "True"
      else
        GameDamageTextMini = OptionInfo.DefaultValue == "True"
      end
      EMCache:Set(OptionName3, GameDamageTextMini)
    end
    JumpWordManager:SetbOpenJumpWordNumberFormat(GameDamageTextMini)
  end
end

function WBP_Battle_C:CheckTheaterEventState()
  local Avatar = GWorld:GetAvatar()
  local TargetRegionId = DataMgr.GlobalConstant.TheaterRegionId and DataMgr.GlobalConstant.TheaterRegionId.ConstantValue or 0
  if not Avatar or Avatar.CurrentRegionId ~= TargetRegionId then
    return
  end
  
  local function Cb(ErrCode, Ret)
    if Ret and Ret.IsJoin == true and 0 == ErrCode then
      if 0 == Ret.State or 1 == Ret.State then
        self:TheaterJoinPerformGame()
      elseif 2 == Ret.State then
        self:TheaterPerformGameStart(CommonConst.TheaterEventId, Ret.PerformList, true)
      end
    end
  end
  
  Avatar:TheaterPerformStateGet(Cb)
end

function WBP_Battle_C:TheaterJoinPerformGame()
  if self.TheaterCheckTimer then
    self:RemoveTimer(self.TheaterCheckTimer)
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  
  local function Cb(ErrCode, Ret)
    if 1 == Ret.State then
      self:TheaterPerformGameStart(CommonConst.TheaterEventId, Ret.PerformList)
      return
    end
  end
  
  Avatar:TheaterPerformStateGet(Cb)
  self.TheaterTaskTime = UIManager(self):LoadUINew("TheaterTaskTime")
  self.Task:AddChild(self.TheaterTaskTime)
  self.Task:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.TheaterTaskTime.IsInit = true
  self.TheaterTaskTime:InitUI()
  self.JoinTheaterGame = true
end

function WBP_Battle_C:TheaterJoinPerformGameFail()
  if self.TheaterTaskTime then
    return
  end
  DebugPrint("ayff test 加入剧院表演失败，显示失败UI time")
  self.TheaterTaskTime = UIManager(self):LoadUINew("TheaterTaskTime")
  self.Task:AddChild(self.TheaterTaskTime)
  self.Task:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.TheaterTaskTime.IsInit = true
  self.TheaterTaskTime:InitFailUI()
end

function WBP_Battle_C:OnTheaterPerformGameNotice(EventId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if not Avatar:IsInHardBoss() and GameState:IsInRegion() and Avatar.CurrentRegionId ~= 101901 then
    for i = 0, self.ListView:GetNumItems() - 1 do
      local Item = self.ListView:GetItemAt(i)
      if Item and 19 == Item.BtnId and Item.SelfWidget then
        Item.SelfWidget:RefreshNewTheaterUI()
      end
    end
  end
end

function WBP_Battle_C:TheaterPerformGameStart(EventId, PerformList, ReStart)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if self.TheaterTaskTime then
    self.Task:RemoveChild(self.TheaterTaskTime)
    self.TheaterTaskTime:Close()
  end
  self.TheaterToast = nil
  self.Pos_Rouge_CountDown:ClearChildren()
  
  local function Cb(ErrCode, Ret)
    if 0 == ErrCode and Ret.IsJoin == true then
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
      local RegionId = Avatar.CurrentRegionId
      local TargetRegionId = DataMgr.GlobalConstant.TheaterRegionId and DataMgr.GlobalConstant.TheaterRegionId.ConstantValue or 0
      if not GameState:IsInRegion() or RegionId ~= TargetRegionId or Avatar:IsInHardBoss() then
        DebugPrint("ayff test 当前不在剧院区域 RegionId:", RegionId)
        return
      end
      self.TheaterToast = UIManager(self):LoadUINew("TheaterToast")
      self.TheaterToast.ParentWidget = self
      self.Pos_Rouge_CountDown:AddChild(self.TheaterToast)
      self.Pos_Rouge_CountDown:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
      self.TheaterToast.IsInit = true
      self.TheaterToast:UpdatePerformList(PerformList)
      if ReStart then
        self.TheaterToast.ReStartPerform = true
      end
    end
  end
  
  Avatar:TheaterPerformStateGet(Cb)
end

function WBP_Battle_C:TeleportReady(IsEnd)
  local GameStateObj = GameState(self)
  if GameStateObj and GameStateObj.GameModeType == "Rift" then
    return
  end
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    if IsEnd and true == IsEnd then
      self:StopTeleportInDungeon(true)
      return
    end
    TaskBar:SetTeleportBubble(true)
    self.IsShowingTeleportUI = true
    if TaskBar.Platform == "Mobile" then
      TaskBar.WBP_Btn_Tips3:SetVisibility(UE4.ESlateVisibility.Visible)
      TaskBar.WBP_Btn_Tips3.Text_Button:SetText(GText("DUNGEON_TELEPORT"))
      TaskBar.WBP_Btn_Tips3.Button_Area.OnClicked:Clear()
      
      local function OnTaskBarClicked()
        local CommonDialogParams = {
          RightCallbackFunction = function()
            TaskBar:PlayAnimation(TaskBar.Transmit_Out)
            local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
            if Player then
              Player.RPCComponent:NotifyServerStartDelivery()
            end
          end,
          LeftCallbackFunction = nil,
          CloseBtnCallbackFunction = nil,
          AutoFocus = true
        }
        TaskBar:RefreshTeleportBubble(true)
        UIManager(self):ShowCommonPopupUI(100267, CommonDialogParams, self)
      end
      
      TaskBar.WBP_Btn_Tips3.Button_Area.OnClicked:Add(self, OnTaskBarClicked)
    elseif TaskBar.Platform == "PC" then
      TaskBar.Text_Tips04:SetText(GText("DUNGEON_TELEPORT_LONGPRESS"))
      self:ListenForInputAction("Recovery", EInputEvent.IE_Pressed, false, {
        self,
        self.StartTeleportInDungeon
      })
      self:ListenForInputAction("Recovery", EInputEvent.IE_Released, false, {
        self,
        self.TeleportRelease
      })
    end
  end
end

function WBP_Battle_C:StartTeleportInDungeon()
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar.Key_Tips03:AddExecuteLogic(self, self.StopTeleportInDungeon)
    local PressTime = DataMgr.GlobalConstant.TeleportPressTime.ConstantValue or 1
    TaskBar.Key_Tips03:OnButtonPressed(nil, true, 0, PressTime)
    TaskBar.Key_Controller_Tips03:OnButtonPressed(nil, true, 0, PressTime)
    TaskBar:RefreshTeleportBubble(true)
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    GameState.ShouldStopHookInDungeonDelivery = true
  end
  DebugPrint("ayff test press teleport button")
end

function WBP_Battle_C:StopTeleportInDungeon(ForceHide)
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    self.IsShowingTeleportUI = false
    if true == ForceHide then
      TaskBar:PlayAnimation(TaskBar.Transmit_Out)
      self:StopListeningForInputAction("Recovery", EInputEvent.IE_Pressed)
      self:StopListeningForInputAction("Recovery", EInputEvent.IE_Released)
      return
    end
    TaskBar:PlayAnimation(TaskBar.Transmit_Out)
    self:StopListeningForInputAction("Recovery", EInputEvent.IE_Pressed)
    self:StopListeningForInputAction("Recovery", EInputEvent.IE_Released)
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
    local Tag = Player:GetCharacterTag()
    if "Hook" == Tag or "HitFly" == Tag then
      DebugPrint("ayff test 传送中断，角色处于钩锁或被击飞状态，无法传送")
    else
      Player.RPCComponent:NotifyServerStartDelivery()
    end
  end
  self:AddTimer(1, function()
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    if GameState then
      GameState.ShouldStopHookInDungeonDelivery = false
      DebugPrint("ayff test 传送中断，恢复钩锁状态")
    else
      DebugPrint("ayff test 传送中断，恢复钩锁状态失败，GameState无效")
    end
  end)
  DebugPrint("ayff test release teleport button")
end

function WBP_Battle_C:TeleportRelease()
  local TaskBar = TaskUtils:GetTaskBarWidget()
  if TaskBar then
    TaskBar.Key_Tips03:OnButtonReleased()
    TaskBar.Key_Controller_Tips03:OnButtonReleased()
  end
end

function WBP_Battle_C:AddDownloadSignEffect()
  if not self.DownloadSign_EffectWidget then
    self.DownloadSign_EffectWidget = UIManager(self):CreateWidget("WidgetBlueprint'/Game/UI/WBP/Battle/Widget/WBP_Battle_EntryDownloadSign.WBP_Battle_EntryDownloadSign'", false)
    self.Pos_DownloadSign:AddChild(self.DownloadSign_EffectWidget)
  end
  if not self.Pos_DownloadSign:IsVisible() then
    self.Pos_DownloadSign:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  end
  DebugPrint("WBP_Battle_C:AddDownloadSignEffect OptionalPatches:== Add")
end

function WBP_Battle_C:RemoveDownloadSignEffect(bIsNeedRealRemove)
  if bIsNeedRealRemove and self.DownloadSign_EffectWidget then
    self.Pos_DownloadSign:RemoveChild(self.DownloadSign_EffectWidget)
    self.DownloadSign_EffectWidget = nil
  end
  self.Pos_DownloadSign:SetVisibility(UE4.ESlateVisibility.Collapsed)
  DebugPrint("WBP_Battle_C:RemoveDownloadSignEffect OptionalPatches:== Remove")
end

function WBP_Battle_C:UpdateMobileLayoutInfoByServerData(OpType, LayoutPlan)
  local Platform = CommonUtils:GetDeviceTypeByPlatformName(self)
  if Platform == CommonConst.CLIENT_DEVICE_TYPE.PC then
    return
  end
  local PlayerAvatar = GWorld:GetAvatar()
  if not PlayerAvatar then
    return
  end
  if nil == LayoutPlan then
    LayoutPlan = PlayerAvatar:GetCurrentMobileHudPlanIndex() or 2
  end
  if "Update" == OpType then
    for NodeName, WidgetConfig in pairs(BattleHUDCommonConst.ExtraNodeConfigInHUD) do
      local WidgetPlanData = PlayerAvatar:GetMobileHudPlan(LayoutPlan) or {}
      local TargetNodeWidget, TargetNodeSlot = self[NodeName]
      local SaveDataInHUD = WidgetPlanData[WidgetConfig.SettingNodeName]
      SaveDataInHUD = SaveDataInHUD or self:GetDefaultLayoutInfoFromDesign(LayoutPlan, WidgetConfig.DefaultLayoutIndex)
      if TargetNodeWidget then
        if WidgetConfig.bUseParentSlot then
          TargetNodeSlot = TargetNodeWidget:GetParent().Slot
        else
          TargetNodeSlot = TargetNodeWidget.Slot
        end
        if TargetNodeSlot then
          TargetNodeSlot:SetPosition(FVector2D(SaveDataInHUD.PosX, SaveDataInHUD.PosY))
        end
        if WidgetConfig.bUseParentSlot then
          TargetNodeWidget:GetParent():SetRenderScale(FVector2D(SaveDataInHUD.ScaleX, SaveDataInHUD.ScaleY))
        else
          TargetNodeWidget:SetRenderScale(FVector2D(SaveDataInHUD.ScaleX, SaveDataInHUD.ScaleY))
        end
      end
    end
  end
end

function WBP_Battle_C:GetDefaultLayoutInfoFromDesign(LayoutPlan, LayoutIndex)
  local ResultDesignData = {}
  LayoutPlan = self:_GetMappedPlanIndex(LayoutPlan)
  local DefaultPositionPlan = self["DefaultPosition0" .. tostring(LayoutPlan)]
  local DefaultScalePlan = self["DefaultPosScale0" .. tostring(LayoutPlan)]
  local ChildIndex = math.max(0, LayoutIndex)
  if DefaultPositionPlan and DefaultPositionPlan:Get(ChildIndex) then
    ResultDesignData.PosX = DefaultPositionPlan:Get(ChildIndex).X
    ResultDesignData.PosY = DefaultPositionPlan:Get(ChildIndex).Y
  else
    DebugPrint("WBP_Battle_C: GetDefaultLayoutInfoFromDesign Error Cannot find DefaultPositionPlan for this ChildIndex!", LayoutIndex)
  end
  if DefaultScalePlan and DefaultScalePlan:Get(ChildIndex) then
    ResultDesignData.ScaleX = DefaultScalePlan:Get(ChildIndex).X
    ResultDesignData.ScaleY = DefaultScalePlan:Get(ChildIndex).Y
  else
    DebugPrint("WBP_Battle_C: GetDefaultLayoutInfoFromDesign Error Cannot find ResultDesignData for this ChildIndex!", LayoutIndex)
  end
  return ResultDesignData
end

function WBP_Battle_C:GetLayoutInfoFromServer(LayoutWidgetName, EditPlanIndex)
  local PlayerAvatar = GWorld:GetAvatar()
  if not PlayerAvatar then
    return
  end
  if nil == EditPlanIndex then
    EditPlanIndex = PlayerAvatar:GetCurrentMobileHudPlanIndex()
  end
  local WidgetPlanData = PlayerAvatar:GetMobileHudPlan(EditPlanIndex) or {}
  return WidgetPlanData[LayoutWidgetName]
end

function WBP_Battle_C:_GetMappedPlanIndex(EditPlanIndex)
  if nil == EditPlanIndex then
    return 1
  end
  if EditPlanIndex >= 7 and EditPlanIndex <= 9 then
    return 3
  else
    return (EditPlanIndex - 1) % 2 + 1
  end
end

function WBP_Battle_C:InitAsyncCombatHUD()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameMode or not GameState then
    DebugPrint("clx: WBP_Battle_C:InitAsyncCombatHUD 获取GameMode或GameState失败")
    return
  end
  if GameState.GameModeType ~= "AsyncCombat" then
    DebugPrint("clx: WBP_Battle_C:InitAsyncCombatHUD 当前模式不是AsyncCombat")
    self:CleanAsyncCombatHUD()
    return
  end
  if not self.AsyncCombatComponent then
    self.AsyncCombatComponent = GameMode:GetDungeonComponent()
  end
  self.SizeBox_Map:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Pos_TaskBar:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.RepClientDungeonMessageInterval = 5
  self:InitAsyncCombatHUDCommon()
  local Platform = CommonUtils:GetDeviceTypeByPlatformName(self)
  if "PC" == Platform then
    self:InitAsyncCombatHUDPC()
  else
    self:InitAsyncCombatHUDMobile()
  end
end

function WBP_Battle_C:GetHudRankingAll()
  local RankingWidget = self.Pos_Coop:GetChildAt(0)
  return RankingWidget
end

function WBP_Battle_C:CreateHudRankingAllPC()
  local RankingWidget = self:GetHudRankingAll()
  if not RankingWidget then
    local HudRankingAllBPPath_PC = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/Coop/WBP_Activity_Coop_HudRankingAll_P.WBP_Activity_Coop_HudRankingAll_P'"
    RankingWidget = UIManager(self):CreateWidget(HudRankingAllBPPath_PC)
    if not RankingWidget then
      DebugPrint("clx: WBP_Battle_C:CreateHudRankingAllPC 创建WBP_Activity_Coop_HudRankingAll_P失败")
      return RankingWidget
    end
    RankingWidget:AddToBattleMain("Pos_Coop", "Overlay")
  end
  return RankingWidget
end

function WBP_Battle_C:CreateHudRankingAllMobile()
  local RankingWidget = self:GetHudRankingAll()
  if not RankingWidget then
    local HudRankingAllBPPath_Mobile = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/Coop/WBP_Activity_Coop_HudRankingAll_M.WBP_Activity_Coop_HudRankingAll_M'"
    RankingWidget = UIManager(self):CreateWidget(HudRankingAllBPPath_Mobile)
    if not RankingWidget then
      DebugPrint("clx: WBP_Battle_C:CreateHudRankingAllMobile 创建WBP_Activity_Coop_HudRankingAll_M_C失败")
      return RankingWidget
    end
    RankingWidget:AddToBattleMain("Pos_Coop", "Overlay")
  end
  return RankingWidget
end

function WBP_Battle_C:GetHudScore()
  local HudScore = self.Pos_GuildWarScore:GetChildAt(0)
  return HudScore
end

function WBP_Battle_C:CreateHudScore()
  local HudScore = self:GetHudScore()
  if not HudScore then
    local HudScoreBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Coop/WBP_Activity_Coop_HudScore.WBP_Activity_Coop_HudScore'"
    if self.bSingleMode then
      HudScoreBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Coop/WBP_Activity_Coop_HudScore_Personal.WBP_Activity_Coop_HudScore_Personal'"
    end
    HudScore = UIManager(self):CreateWidget(HudScoreBPPath)
    if not HudScore then
      DebugPrint("clx: WBP_Battle_C:InitAsyncCombatHUD 创建WBP_Activity_Coop_HudScore失败")
      return HudScore
    end
    HudScore:AddToBattleMain("Pos_GuildWarScore", "SizeBox")
  end
  return HudScore
end

function WBP_Battle_C:InitAsyncCombatHUDMobile()
  local RankingWidget = self:GetHudRankingAll()
  RankingWidget = RankingWidget or self:CreateHudRankingAllMobile()
  if not RankingWidget then
    return
  end
  if self.bSingleMode then
    return
  end
  RankingWidget.Button.OnClicked:Clear()
  RankingWidget.Button.OnClicked:Add(self, self.ExpandAndCollapseRanking)
  RankingWidget.Image_68:SetRenderTransformAngle(90)
end

function WBP_Battle_C:InitAsyncCombatHUDCommon()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local CustomPreInitInfo = GameMode and GameMode.PreInitInfo
  self.bSingleMode = CustomPreInitInfo and CustomPreInitInfo.bSingleMode
  local RankingWidget = self:GetHudRankingAll()
  if not RankingWidget then
    local Platform = CommonUtils:GetDeviceTypeByPlatformName(self)
    if "PC" == Platform then
      RankingWidget = self:CreateHudRankingAllPC()
    else
      RankingWidget = self:CreateHudRankingAllMobile()
    end
  end
  if not RankingWidget then
    return
  end
  if not self.bSingleMode then
    RankingWidget.TextRound:SetText(GText("UI_AsyncCombat_StageNumber") .. " " .. 1)
  else
    RankingWidget.TextRound:SetText(GText("UI_AsyncCombat_CombatRoom"))
    RankingWidget.TextRanking:SetVisibility(UIConst.VisibilityOp.Collapsed)
    RankingWidget.ListRanking:SetVisibility(UIConst.VisibilityOp.Collapsed)
    if RankingWidget.Ws_Key then
      RankingWidget.Ws_Key:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if RankingWidget.Com_KeyImg then
      RankingWidget.Com_KeyImg:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if RankingWidget.Com_KeyText then
      RankingWidget.Com_KeyText:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if RankingWidget.TextKey then
      RankingWidget.TextKey:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if RankingWidget.BtnExpand then
      RankingWidget.BtnExpand:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  local GTextDebuffTitle = CoopUtils.GetGTextDebuffTitle(self.AsyncCombatComponent)
  if GTextDebuffTitle then
    RankingWidget.TextTitle:SetText(GTextDebuffTitle)
  end
  local HudScore = self:GetHudScore()
  HudScore = HudScore or self:CreateHudScore()
  if not HudScore then
    return
  end
  HudScore.WBP_Com_Time.Text_TimeDesc:SetText(GText("UI_AsyncCombat_EndInTime"))
  local CreateTime = TimeUtils.NowTime()
  if CustomPreInitInfo then
    CreateTime = CustomPreInitInfo.CreateTime
  end
  local RoomDuration = 86400
  if not self.bSingleMode then
    RoomDuration = DataMgr.AsyncCombatEventConstant.AsyncCombat_RoomDuration.ConstantValue * 60 or RoomDuration
  else
    if CustomPreInitInfo.CloseTime then
      CreateTime = CustomPreInitInfo.CloseTime
    end
    RoomDuration = DataMgr.AsyncCombatEventConstant.AsyncCombat_StoppageTimeRoomDuration.ConstantValue * 60 or RoomDuration
  end
  local EndTime = CreateTime + RoomDuration
  HudScore:SetupCountDown(EndTime)
  HudScore.Text_Score_Now:SetText(CommonUtils.FormatNumInFrench(tostring(0)))
  if not self.bSingleMode then
    HudScore.Text_ScoreTitle01:SetText(GText("UI_AsyncCombat_ChallengeProgress2"))
  else
    HudScore.Text_ScoreTitle01:SetText(GText("UI_AsyncCombat_IndividualContribution"))
    if self.AsyncCombatComponent and self.AsyncCombatComponent.GetSingleModeProgressSnapshot then
      local SnapShot = self.AsyncCombatComponent:GetSingleModeProgressSnapshot()
      if SnapShot and SnapShot.Progress then
        local Progress = math.floor(SnapShot.Progress * 10) / 10
        HudScore.Text_Score_Now:SetText(CommonUtils.FormatNumInFrench(tostring(Progress)))
      end
    end
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if not self.bSingleMode then
    local function RequestRoomInfo()
      Avatar:SyncToServerDungeonMessage(CommonConst.DungeonSyncMsg.AsyncCombatQueryState, {Type = "Room"})
    end
    
    RequestRoomInfo()
    self:AddTimer(self.RepClientDungeonMessageInterval, RequestRoomInfo, true, 0, "RequestRoomInfo")
  else
    local function UpdateDebuffText()
      GTextDebuffTitle = CoopUtils.GetGTextDebuffTitle(self.AsyncCombatComponent)
      
      if GTextDebuffTitle then
        RankingWidget.TextTitle:SetText(GTextDebuffTitle)
      end
    end
    
    self:AddTimer(1, UpdateDebuffText, true, 0)
  end
end

function WBP_Battle_C:InitAsyncCombatHUDPC()
  local RankingWidget = self:GetHudRankingAll()
  RankingWidget = RankingWidget or self:CreateHudRankingAllPC()
  if not RankingWidget then
    return
  end
  if self.bSingleMode then
    return
  end
  self:InitAsyncCombatKeyTip()
  self:StopListeningForInputAction("GamepadOpenSystem", EInputEvent.IE_Pressed)
  self:StopListeningForInputAction("GamepadOpenSystem", EInputEvent.IE_Released)
  self:ListenForInputAction("GamepadOpenSystem", EInputEvent.IE_Pressed, false, {
    self,
    self.ExpandAndCollapseRanking
  })
  
  local function ResetHandlingExpandAndCollapse()
    if self.HandlingExpandAndCollapse then
      self.HandlingExpandAndCollapse = false
    end
  end
  
  self:ListenForInputAction("GamepadOpenSystem", EInputEvent.IE_Released, false, {self, ResetHandlingExpandAndCollapse})
  self:ListenForInputAction("SwitchMovement", EInputEvent.IE_Pressed, false, {
    self,
    self.ExpandAndCollapseRanking
  })
  self:ListenForInputAction("SwitchMovement", EInputEvent.IE_Released, false, {self, ResetHandlingExpandAndCollapse})
  RankingWidget.Com_KeyImg:AddExecuteLogic(self, self.ExpandAndCollapseRanking)
  RankingWidget.Com_KeyText:AddExecuteLogic(self, self.ExpandAndCollapseRanking)
  RankingWidget.TextKey:SetText(GText("UI_AsyncCombat_Expand"))
end

function WBP_Battle_C:InitAsyncCombatKeyTip()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Player.UIModePlatform ~= "PC" then
    return
  end
  local RankingWidget = self:GetHudRankingAll()
  if not RankingWidget then
    return
  end
  local CurInputDeviceType = UIUtils.UtilsGetCurrentInputType()
  if CurInputDeviceType == UE4.ECommonInputType.Gamepad then
    RankingWidget.Ws_Key:SetActiveWidgetIndex(0)
    local KeyIcons = UIUtils.GetIconListByActionName("GamepadOpenSystem")
    RankingWidget.Com_KeyImg:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = KeyIcons[1]
        }
      }
    })
  else
    RankingWidget.Ws_Key:SetActiveWidgetIndex(1)
    RankingWidget.Com_KeyText:CreateCommonKey({
      KeyInfoList = {
        {Type = "Text", Text = "K"}
      }
    })
  end
end

function WBP_Battle_C:RepClientDungeonMessage(MessageName, tbl)
  if self.bSingleMode then
    return
  end
  if MessageName == CommonConst.DungeonSyncMsg.AsyncCombatRoomStateUpdate then
    local RankingWidget = self:GetHudRankingAll()
    if not RankingWidget then
      return
    end
    
    local function Comp(Left, Right)
      return Left.Damage > Right.Damage
    end
    
    table.sort(tbl.MemberDamageList, Comp)
    RankingWidget.TextRound:SetText(GText("UI_AsyncCombat_StageNumber") .. " " .. tbl.CurStep)
    if self.AsyncCombatComponent then
      local GTextDebuffTitle = CoopUtils.GetGTextDebuffTitle(self.AsyncCombatComponent)
      if GTextDebuffTitle then
        RankingWidget.TextTitle:SetText(GTextDebuffTitle)
      end
    end
    RankingWidget.TextRanking:SetText(GText("UI_AsyncCombat_ContributionRank"))
    RankingWidget:SetMemberDamageList(tbl.MemberDamageList)
    RankingWidget:UpdateListRanking()
    local HUDScore = self:GetHudScore()
    if not HUDScore then
      return
    end
    local OldProgress = tonumber(HUDScore.Text_Score_Now:GetText())
    if OldProgress and OldProgress < tbl.Progress then
      HUDScore:PlayAnimation(HUDScore.Up)
    end
    HUDScore.Text_Score_Now:SetText(CommonUtils.FormatNumInFrench(tostring(tbl.Progress)))
  elseif "BossCreated" == MessageName then
    local CurRound = self.AsyncCombatComponent and self.AsyncCombatComponent.BossCurStep or GWorld.GameInstance[CommonConst.DungeonSyncMsg.AsyncCombatRoomStateUpdate].CurStep or 1
    UIManager(self):LoadUINew("CoopHudTips01", {CurRound = CurRound})
  end
  GWorld.GameInstance[MessageName] = tbl
end

function WBP_Battle_C:AsyncCombatSingleModeProgressUpdate(SnapShot)
  if not self.bSingleMode then
    return
  end
  if not SnapShot then
    return
  end
  local HUDScore = self:GetHudScore()
  if not HUDScore then
    return
  end
  if SnapShot.Progress then
    local OldProgress = tonumber(HUDScore.Text_Score_Now:GetText())
    local NewProgress = math.floor(SnapShot.Progress * 10) / 10
    if OldProgress and OldProgress < NewProgress then
      HUDScore:PlayAnimation(HUDScore.Up)
    end
    HUDScore.Text_Score_Now:SetText(CommonUtils.FormatNumInFrench(tostring(NewProgress)))
  end
end

function WBP_Battle_C:ExpandAndCollapseRanking()
  if UIUtils.IsGamepadInput() and UIUtils.UtilsGetCurrentGamepadName() == "PS" and self.HandlingExpandAndCollapse then
    return
  end
  self.HandlingExpandAndCollapse = true
  local RankingWidget = self:GetHudRankingAll()
  if not RankingWidget then
    return
  end
  if RankingWidget.bNotShowExpansionTip then
    return
  end
  if RankingWidget.Expanded then
    RankingWidget.Expanded = false
  else
    RankingWidget.Expanded = true
  end
  RankingWidget:UpdateListRanking()
  RankingWidget:PlayAnimation(RankingWidget.Change)
  if RankingWidget.UpdateTextKey then
    RankingWidget:UpdateTextKey()
  else
    local RenderTransformAngle = RankingWidget.Image_68:GetRenderTransformAngle()
    RankingWidget.Image_68:SetRenderTransformAngle(-RenderTransformAngle)
  end
end

function WBP_Battle_C:CleanAsyncCombatHUD()
  GWorld.GameInstance[CommonConst.DungeonSyncMsg.AsyncCombatRoomStateUpdate] = nil
  GWorld.GameInstance.BossBg = nil
end

function WBP_Battle_C:OnSecondaryBuffChanged()
  self:RefreshSpiritualized({})
end

function WBP_Battle_C:GetSpiritualizedWidget()
  if self.Platform == "Mobile" then
    return self:GetOrAddWidget("BattleSpiritualized", self.Pos_Spiritualized)
  end
  if self.Char_Skill then
    return self.Char_Skill.Spiritualized
  end
  return nil
end

function WBP_Battle_C:SetSpiritualizedVisible(bVisible)
  if self.Platform == "Mobile" then
    if not bVisible then
      self.Pos_Spiritualized:ClearChildren()
    end
    return
  end
  if not self.Char_Skill or not self.Char_Skill.Overlay_Spiritualized then
    return
  end
  local Visibility = bVisible and UE4.ESlateVisibility.SelfHitTestInvisible or UE4.ESlateVisibility.Collapsed
  if self.Char_Skill.Overlay_Spiritualized:GetVisibility() ~= Visibility then
    self.Char_Skill.Overlay_Spiritualized:SetVisibility(Visibility)
  end
end

function WBP_Battle_C:CalcSecondaryResourceConfig(WeaponId)
  if not WeaponId then
    return false, nil, false
  end
  local HyperWeapon = HyperWeaponUtils.GetCurHyperWeapon(WeaponId)
  local ActivatedTalentIds = {}
  local bCanCache = false
  if not HyperWeapon or not HyperWeapon.HyperTalent then
    local PC = UE4 and UE4.UGameplayStatics.GetPlayerController(GWorld.GameInstance, 0)
    local PS = PC and PC.PlayerState
    if not PS or not PS.HyperWeaponSkillIds then
      AIDeBugLog.Abort("AIDeBug_Attribute_SecondaryResource", "CONFIG", PS and "NoHyperWeaponSkillIds" or "NoPlayerState", {WeaponId = WeaponId})
      return false, nil, false
    end
    local SkillEntries = PS.HyperWeaponSkillIds:ToTable()
    for _, Entry in ipairs(SkillEntries or {}) do
      table.insert(ActivatedTalentIds, Entry.SkillId)
    end
    bCanCache = #ActivatedTalentIds > 0
  else
    for _, TalentArray in pairs(HyperWeapon.HyperTalent) do
      for TalentId1, TalentId2 in pairs(TalentArray) do
        table.insert(ActivatedTalentIds, TalentId1)
        table.insert(ActivatedTalentIds, TalentId2)
      end
    end
    bCanCache = true
  end
  table.sort(ActivatedTalentIds, function(a, b)
    return b < a
  end)
  for _, TalentId in ipairs(ActivatedTalentIds) do
    local TalentInfo = DataMgr.HyperWeaponSkillTree[TalentId]
    if TalentInfo and TalentInfo.bShowSecondaryResource then
      local BuffUIId = TalentInfo.SecondaryResourceBuffID
      AIDeBugLog.Log("AIDeBug_Attribute_SecondaryResource", "CONFIG", {
        Result = "Has",
        MatchedTalentId = TalentId,
        BuffUIId = BuffUIId,
        TalentCount = #ActivatedTalentIds,
        Talents = ActivatedTalentIds,
        WeaponId = WeaponId
      })
      return true, BuffUIId, bCanCache
    end
  end
  AIDeBugLog.Log("AIDeBug_Attribute_SecondaryResource", "CONFIG", {
    Result = "None",
    TalentCount = #ActivatedTalentIds,
    Talents = ActivatedTalentIds,
    WeaponId = WeaponId
  })
  return false, nil, bCanCache
end

function WBP_Battle_C:BuildSecondaryResourceBuffCache(BuffUIId)
  if not BuffUIId then
    return nil, nil
  end
  local BuffUIInfo = DataMgr.BattleCharBuffUI[BuffUIId]
  if not BuffUIInfo then
    return nil, nil
  end
  local BuffIdSet = {}
  for _, BuffId in pairs(BuffUIInfo.BuffId or {}) do
    BuffIdSet[BuffId] = true
  end
  return BuffUIInfo, BuffIdSet
end

function WBP_Battle_C:GetBuffBasedSecondaryCount(Player, BuffUIId, BuffUIInfo, BuffIdSet)
  if not Player or not BuffUIId then
    return 0
  end
  BuffUIInfo = BuffUIInfo or DataMgr.BattleCharBuffUI[BuffUIId]
  if not BuffUIInfo then
    return 0
  end
  if not BuffIdSet then
    BuffIdSet = {}
    for _, BuffId in pairs(BuffUIInfo.BuffId or {}) do
      BuffIdSet[BuffId] = true
    end
  end
  local BuffManager = Player.BuffManager
  if not BuffManager or not BuffManager.Buffs then
    return 0
  end
  for _, Buff in pairs(BuffManager.Buffs) do
    if IsValid(Buff) and BuffIdSet[Buff.BuffId] then
      if BuffUIInfo.Type == "Layer" then
        return math.max(0, Buff.Layer or 0)
      elseif BuffUIInfo.Type == "LastTime" then
        return math.max(0, math.floor(Buff:GetLeftTime() or 0))
      end
    end
  end
  return 0
end

function WBP_Battle_C:UnbindSecondaryBuffDelegates(Player)
  if self:IsExistTimer(self.SecondaryBuffCountdownTimer) then
    self:RemoveTimer(self.SecondaryBuffCountdownTimer)
    self.SecondaryBuffCountdownTimer = nil
  end
  if not (Player and Player.BuffManager) or not self.SecondaryResourceBuffIds then
    return
  end
  for _, BuffId in ipairs(self.SecondaryResourceBuffIds) do
    Player.BuffManager:BP_UnbindOnBuffAdded(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
    Player.BuffManager:BP_UnbindOnBuffRemoved(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
    Player.BuffManager:BP_UnbindOnBuffRefreshed(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
  end
  self.SecondaryResourceBuffIds = nil
  self.SecondaryResourceBuffUIId = nil
end

function WBP_Battle_C:BindSecondaryBuffDelegates(Player, BuffUIId)
  if not (Player and Player.BuffManager) or not BuffUIId then
    return
  end
  local BuffUIInfo = DataMgr.BattleCharBuffUI[BuffUIId]
  if not BuffUIInfo then
    return
  end
  self.SecondaryResourceBuffUIId = BuffUIId
  self.SecondaryResourceBuffIds = {}
  for _, BuffId in pairs(BuffUIInfo.BuffId or {}) do
    table.insert(self.SecondaryResourceBuffIds, BuffId)
    Player.BuffManager:BP_BindOnBuffAdded(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
    Player.BuffManager:BP_BindOnBuffRemoved(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
    Player.BuffManager:BP_BindOnBuffRefreshed(BuffId, {
      self,
      self.OnSecondaryBuffChanged
    })
  end
  if BuffUIInfo.Type == "LastTime" then
    self.SecondaryBuffCountdownTimer = self:AddTimer(0.5, function()
      self:OnSecondaryBuffChanged()
    end, true)
  end
end

function WBP_Battle_C:RefreshSpiritualized(content)
  content = content or {}
  if content.bImmediate then
    local CurrentFrame = UE4.UKismetSystemLibrary.GetFrameCount() or 0
    if self.LastSpiritualizedImmediateFrame == CurrentFrame then
      return
    end
    self.LastSpiritualizedImmediateFrame = CurrentFrame
    if self:IsExistTimer(self.SpiritualizedThrottleTimer) then
      self:RemoveTimer(self.SpiritualizedThrottleTimer)
      self.SpiritualizedThrottleTimer = nil
    end
    self.PendingSpiritualizedContent = nil
    self:_DoRefreshSpiritualized(content)
    return
  end
  self.PendingSpiritualizedContent = content
  if self:IsExistTimer(self.SpiritualizedThrottleTimer) then
    return
  end
  self.SpiritualizedThrottleTimer = self:AddTimer(0.1, function()
    self.SpiritualizedThrottleTimer = nil
    self:_DoRefreshSpiritualized(self.PendingSpiritualizedContent)
    self.PendingSpiritualizedContent = nil
  end, false)
end

function WBP_Battle_C:_DoRefreshSpiritualized(content)
  content = content or {}
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not IsValid(Player) then
    AIDeBugLog.Abort("AIDeBug_Attribute_SecondaryResource", "UI_REFRESH", "PlayerInvalid")
    local CachedContext = self.SpiritualizedStaticContext
    if CachedContext and IsValid(CachedContext.Player) then
      self:UnbindSecondaryBuffDelegates(CachedContext.Player)
    end
    self.SpiritualizedStaticContext = nil
    if self.SecondaryResourceBuffUIId then
      self.SecondaryResourceBuffIds = nil
      self.SecondaryResourceBuffUIId = nil
    end
    if self:IsExistTimer(self.SecondaryBuffCountdownTimer) then
      self:RemoveTimer(self.SecondaryBuffCountdownTimer)
      self.SecondaryBuffCountdownTimer = nil
    end
    self:SetSpiritualizedVisible(false)
    return
  end
  local CurrentWeapon
  local WeaponId = content.WeaponId
  local CachedContext = self.SpiritualizedStaticContext
  if CachedContext and CachedContext.Player == Player and IsValid(CachedContext.CurrentWeapon) and (not WeaponId or CachedContext.WeaponId == WeaponId) and (Player.MeleeWeapon == CachedContext.CurrentWeapon or Player.RangedWeapon == CachedContext.CurrentWeapon) then
    CurrentWeapon = CachedContext.CurrentWeapon
  else
    local MeleeWeapon = Player.MeleeWeapon
    if MeleeWeapon and (not WeaponId or MeleeWeapon.WeaponId == WeaponId) and HyperWeaponUtils.IsHyperWeapon(MeleeWeapon.WeaponId) then
      CurrentWeapon = MeleeWeapon
    else
      local RangedWeapon = Player.RangedWeapon
      if RangedWeapon and (not WeaponId or RangedWeapon.WeaponId == WeaponId) and HyperWeaponUtils.IsHyperWeapon(RangedWeapon.WeaponId) then
        CurrentWeapon = RangedWeapon
      end
    end
  end
  if not CurrentWeapon then
    AIDeBugLog.Abort("AIDeBug_Attribute_SecondaryResource", "UI_REFRESH", "NoHyperWeapon")
    self:UnbindSecondaryBuffDelegates(CachedContext and CachedContext.Player or Player)
    self.SpiritualizedStaticContext = nil
    self:SetSpiritualizedVisible(false)
    return
  end
  local Spiritualized = self:GetSpiritualizedWidget()
  if not Spiritualized then
    return
  end
  if not Spiritualized.OwnerPanel then
    Spiritualized:Init(self)
  end
  self:SetSpiritualizedVisible(true)
  local CurrentWeaponSp = content.CurrentWeaponSp
  if nil == CurrentWeaponSp then
    CurrentWeaponSp = Player:GetAttr("WeaponSp") or 0
  end
  local MaxWeaponSp = content.MaxWeaponSp
  if nil == MaxWeaponSp then
    MaxWeaponSp = Player:GetAttr("MaxWeaponSp") or 0
  end
  local HasSecondaryResource = content.HasSecondaryResource
  local BuffUIId, BuffUIInfo, BuffIdSet
  if nil == HasSecondaryResource then
    local bContextMatches = CachedContext and CachedContext.Player == Player and CachedContext.CurrentWeapon == CurrentWeapon
    if bContextMatches then
      HasSecondaryResource = CachedContext.HasSecondaryResource
      BuffUIId = CachedContext.BuffUIId
      BuffUIInfo = CachedContext.BuffUIInfo
      BuffIdSet = CachedContext.BuffIdSet
    else
      if CachedContext and CachedContext.Player ~= Player and IsValid(CachedContext.Player) then
        self:UnbindSecondaryBuffDelegates(CachedContext.Player)
      end
      local bCanCache = false
      HasSecondaryResource, BuffUIId, bCanCache = self:CalcSecondaryResourceConfig(CurrentWeapon.WeaponId)
      BuffUIInfo, BuffIdSet = self:BuildSecondaryResourceBuffCache(BuffUIId)
      if bCanCache then
        self.SpiritualizedStaticContext = {
          Player = Player,
          CurrentWeapon = CurrentWeapon,
          WeaponId = CurrentWeapon.WeaponId,
          HasSecondaryResource = HasSecondaryResource,
          BuffUIId = BuffUIId,
          BuffUIInfo = BuffUIInfo,
          BuffIdSet = BuffIdSet
        }
      else
        self.SpiritualizedStaticContext = nil
      end
    end
  end
  if BuffUIId and self.SecondaryResourceBuffUIId ~= BuffUIId then
    self:UnbindSecondaryBuffDelegates(Player)
    self:BindSecondaryBuffDelegates(Player, BuffUIId)
  elseif not BuffUIId and self.SecondaryResourceBuffUIId then
    self:UnbindSecondaryBuffDelegates(Player)
  end
  local CurrentSecondaryCount = content.CurrentSecondaryCount
  if BuffUIId then
    CurrentSecondaryCount = self:GetBuffBasedSecondaryCount(Player, BuffUIId, BuffUIInfo, BuffIdSet)
  elseif nil == CurrentSecondaryCount then
    CurrentSecondaryCount = Player:GetAttr("SecondaryResource") or 0
  end
  AIDeBugLog.Log("AIDeBug_Attribute_SecondaryResource", "UI_REFRESH", {
    HasSecondaryResource = HasSecondaryResource,
    BuffUIId = BuffUIId,
    CurrentSecondaryCount = CurrentSecondaryCount,
    ContentCount = content.CurrentSecondaryCount,
    WeaponId = CurrentWeapon.WeaponId
  })
  Spiritualized:Refresh(CurrentWeaponSp, MaxWeaponSp, CurrentSecondaryCount, HasSecondaryResource, CurrentWeapon)
end

function WBP_Battle_C:GetGuildInfoWidget()
  local Child = self.Pos_GuildInfo:GetChildAt(0)
  return Child
end

function WBP_Battle_C:RefreshGuildLeftTopCorner()
  self.Btn_Esc:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.SizeBox_Map:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Btn_GuideBook:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function WBP_Battle_C:InitGuildInfo(Info)
  if not Info then
    return
  end
  self.Pos_GuildInfo:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function WBP_Battle_C:InitGuildEntrance()
  self.Pos_Entry:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.ListView:ClearListItems()
  local ClassPath = UE4.LoadClass("/Game/UI/WBP/Battle/Widget/WBP_Main_Btnlist_Content.WBP_Main_Btnlist_Content_C")
  local GameMode = UE.UGameplayStatics.GetGameMode(self)
  if GameMode then
    GameMode:InitGuildConstruct()
  end
  local Contents = {
    {
      TexturePath = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Entrance/T_Entrance_Guild_Construct.T_Entrance_Guild_Construct'",
      Name = "UI_DevelopmentProgress_2",
      Obj = self,
      GuildCallback = self.OnGuildConstructionBtnClicked,
      ImgShortPath = "X"
    },
    {
      TexturePath = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Entrance/T_Entrance_Guild_Visit.T_Entrance_Guild_Visit'",
      Name = "UI_VisitGuild_2",
      Obj = self,
      GuildCallback = self.OnGuildVisitBtnClicked,
      ImgShortPath = "Y"
    },
    {
      TexturePath = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Entrance/T_Entrance_Quit.T_Entrance_Quit'",
      Name = "UI_QuitGuild_2",
      Obj = self,
      GuildCallback = self.OnGuildQuitBtnClicked,
      ImgShortPath = "B"
    }
  }
  for _, Cont in pairs(Contents) do
    local Content = NewObject(ClassPath)
    Content.bForbidReddot = true
    Content.bGuild = true
    Content.TexturePath = Cont.TexturePath
    Content.Name = Cont.Name
    Content.GuildCallback = Cont.GuildCallback
    Content.ImgShortPath = Cont.ImgShortPath
    Content.Obj = Cont.Obj
    self.ListView:AddItem(Content)
  end
end

function WBP_Battle_C:InitGuildConstructHUD()
  local Avatar = GWorld:GetAvatar()
  GuildController:UnRegisterEvent(self)
  if not (Avatar and Avatar.CurrentGuildId) or not UIUtils.AmIInGuildScene() then
    self.Pos_GuildInfo:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.bInGuildScene = false
    if GWorld.GameInstance and GWorld.GameInstance.GuildSceneGuildInfo then
      GWorld.GameInstance.GuildSceneGuildInfo = nil
    end
    self.bPlayedGuildInfoIn = false
    return
  end
  self:RefreshGuildLeftTopCorner()
  self:InitGuildEntrance()
  local bGuildInfoInitialized = false
  
  local function OnReceiveGuildInfo(Obj, EventID, Info)
    if not bGuildInfoInitialized and Info then
      self:InitGuildInfo(Info)
      self:PlayGuildInfoIn()
      self.bPlayedGuildInfoIn = false
      local GuildName = Info.Name
      local ChangeToGuildText = string.format(GText("UI_SwitchedToGuildChannel"), GuildName)
      local FakeMessage = ChatController:CreateFakeMsg(ChangeToGuildText, CommonConst.MESSAGE_TYPE_SYSTEM, CommonConst.ChatChannel.RegionOnline)
      ChatController:_AddMessage(FakeMessage, false)
      bGuildInfoInitialized = true
      if GWorld.GameInstance then
        GWorld.GameInstance.GuildSceneGuildInfo = Info
      end
    end
  end
  
  GuildController:RegisterEvent(self, OnReceiveGuildInfo, GuildCommon.EventID.OnGetGuildInfo)
  GuildController:SendGetGuildInfo(Avatar.CurrentGuildId)
  self.bInGuildScene = true
  self:PlayGuildBGM()
end

function WBP_Battle_C:OnGuildConstructionBtnClicked()
  local function SuccessCallback(...)
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked 进入建造模式")
    
    local ErrCode, RelatedData, BuildLock = ...
    if not ErrCode then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no ErrCode")
      return
    end
    if not RelatedData then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no data")
      return
    end
    if not BuildLock then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no BuildLock")
      return
    end
    local bCanEnterBuild = RelatedData.PermissionSummary.CanEnterBuild
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked ErrorCode:" .. ErrCode)
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked bCanEnterBuild:" .. tostring(bCanEnterBuild))
    DebugPrint(string.format("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked IsLocked: %s, IsSelf: %s", tostring(BuildLock.IsLocked), tostring(BuildLock.IsSelf)))
    if not ErrorCode:Check(ErrCode) then
      return
    end
    if not bCanEnterBuild then
      UIManager(self):ShowUITip(UIConst.Tip_CommonToast, "UI_NoEditPermission_2")
      return
    end
    if BuildLock.IsLocked and not BuildLock.IsSelf then
      UIManager(self):ShowUITip(UIConst.Tip_CommonToast, string.format(GText("UI_GuildConstructing"), BuildLock.HolderName))
      return
    end
    local GameMode = UE.UGameplayStatics.GetGameMode(self)
    GameMode:EnterGuildConstructModifyMode()
  end
  
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.Uid then
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no Avatar")
    return
  end
  Avatar:GuildHomeEnterBuild(SuccessCallback)
end

function WBP_Battle_C:OnGuildVisitBtnClicked()
  local GuildVisitPage = UIManager(self):LoadUINew("GuildVisitPage")
  DebugPrint(string.format("lxc: WBP_Battle_C:OnGuildVisitBtnClicked: GuildVisitPage: %s", tostring(GuildVisitPage)))
end

function WBP_Battle_C:OnGuildQuitBtnClicked()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.CurrentGuildId then
    DebugPrint(string.format("lxc: WBP_Battle_C:OnGuildQuitBtnClicked RequestLeaveGuildOnline failed, Avatar: %s, CurrentGuildId: %s", tostring(Avatar), tostring(Avatar and Avatar.CurrentGuildId)))
    return
  end
  DebugPrint(string.format("lxc: WBP_Battle_C:OnGuildQuitBtnClicked RequestLeaveGuildOnline CurrentGuildId: %s", tostring(Avatar.CurrentGuildId)))
  Avatar:RequestLeaveGuildOnline(Avatar.CurrentGuildId)
  self:StopGuildBGM()
end

function WBP_Battle_C:PlayGuildBGM()
  if AudioManager(self).PlayGuildBGM and not self.bPlayingGuildBGM then
    AudioManager(self):PlayGuildBGM("event:/bgm/cbt02/0046_level_xunlianchang")
    self.bPlayingGuildBGM = true
  end
end

function WBP_Battle_C:StopGuildBGM()
  if AudioManager(self).StopGuildBGM and self.bPlayingGuildBGM then
    AudioManager(self):StopGuildBGM()
    self.bPlayingGuildBGM = false
  end
end

function WBP_Battle_C:PlayGuildInfoIn()
  local GuildInfoWidget = self:GetGuildInfoWidget()
  if not GuildInfoWidget or self.bPlayedGuildInfoIn then
    return
  end
  GuildInfoWidget:PlayAnimation(GuildInfoWidget.In)
  AudioManager(self):PlayUISound(self, "event:/ui/common/association_map_flag_in", nil, nil)
  self.bPlayedGuildInfoIn = true
end

function WBP_Battle_C:PetRaceHideOrShowBattleUI(IsHide, HideUITable)
  if IsHide then
    self.bNotReShowTaskBar = self.Pos_TaskBar:GetVisibility() == ESlateVisibility.Collapsed
  end
  if HideUITable then
    for Name, _ in pairs(HideUITable) do
      self:HideSubSystem(Name, "PetRace", IsHide)
    end
  end
  if false == IsHide then
    if self.bNotReShowTaskBar then
      self.Pos_TaskBar:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    self.bNotReShowTaskBar = nil
  end
end

local ENABLE_COUNTDOWN_AUTO_LAYOUT = true
local COUNTDOWN_EMPTY_GAP = 4
local BOSS_BAR_BLOCK_HEIGHT = 21
local STATE_ROW_HEIGHT = 28
local COUNTDOWN_RELAYOUT_DELAY = 0.03

function WBP_Battle_C:IsCountdownAutoLayoutEnabled()
  if self.bEnableCountdownAutoLayout == nil then
    self.bEnableCountdownAutoLayout = ENABLE_COUNTDOWN_AUTO_LAYOUT
  end
  return self.bEnableCountdownAutoLayout
end

function WBP_Battle_C:GetCountdownDesignY(CanvasSlot)
  if self.CountdownDesignY == nil then
    self.CountdownDesignY = CanvasSlot:GetPosition().Y
  end
  return self.CountdownDesignY
end

function WBP_Battle_C:GetBossLifebarBaseY()
  local DefaultY = 80
  local CanvasSlot = self.Pos_Boss_Lifebar and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Pos_Boss_Lifebar)
  if not CanvasSlot then
    return DefaultY
  end
  local Y = CanvasSlot:GetPosition().Y
  if not Y or Y <= 0 then
    return DefaultY
  end
  return Y
end

function WBP_Battle_C:RefreshAbyssCountDownPos()
  if not self:IsCountdownAutoLayoutEnabled() then
    return
  end
  local CanvasSlot = self.Pos_Abyss_CountDown and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Pos_Abyss_CountDown)
  if not CanvasSlot then
    return
  end
  local DesignY = self:GetCountdownDesignY(CanvasSlot)
  local TargetY = DesignY
  local Rows
  local UIMgr = UIManager(self)
  local BossBloodUI = UIMgr and UIMgr:GetUIObj("BossBlood")
  if BossBloodUI and BossBloodUI.GetHudStateRowCount then
    Rows = BossBloodUI:GetHudStateRowCount()
    if Rows < 0 then
      return
    end
    TargetY = self:GetBossLifebarBaseY() + BOSS_BAR_BLOCK_HEIGHT + COUNTDOWN_EMPTY_GAP + Rows * STATE_ROW_HEIGHT
  end
  local Pos = CanvasSlot:GetPosition()
  if math.abs(Pos.Y - TargetY) < 0.5 then
    return
  end
  DebugPrint("WBP_Battle_C:RefreshAbyssCountDownPos", Pos.Y, "->", TargetY, "Rows:", Rows)
  CanvasSlot:SetPosition(FVector2D(Pos.X, TargetY))
end

function WBP_Battle_C:RequestAbyssCountDownRelayout()
  if not self:IsCountdownAutoLayoutEnabled() then
    return
  end
  if self:IsExistTimer("AbyssCountDownRelayout") then
    self:RemoveTimer("AbyssCountDownRelayout")
  end
  self:AddTimer(COUNTDOWN_RELAYOUT_DELAY, function()
    self:RefreshAbyssCountDownPos()
  end, false, 0, "AbyssCountDownRelayout")
end

function WBP_Battle_C:ResetAbyssCountDownPos()
  local CanvasSlot = self.Pos_Abyss_CountDown and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Pos_Abyss_CountDown)
  if not CanvasSlot then
    return
  end
  local Pos = CanvasSlot:GetPosition()
  local DesignY = self:GetCountdownDesignY(CanvasSlot)
  if math.abs(Pos.Y - DesignY) < 0.5 then
    return
  end
  CanvasSlot:SetPosition(FVector2D(Pos.X, DesignY))
end

AssembleComponents(WBP_Battle_C)
return WBP_Battle_C

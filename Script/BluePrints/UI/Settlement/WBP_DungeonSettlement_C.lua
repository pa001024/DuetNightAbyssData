local EMCache = require("EMCache.EMCache")
local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
local TimeUtils = require("Utils.TimeUtils")
local MiscUtils = require("Utils.MiscUtils")
local ActivityController = require("BluePrints.UI.WBP.Activity.ActivityController")
local SeasonLevelData = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelData")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local SeasonEquipPreview = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipPreview")
local M = Class("BluePrints.UI.BP_UIState_C")
M._components = {
  "BluePrints.UI.Settlement.DungeonSettlementComponent",
  "BluePrints.UI.Settlement.WBP_DungeonSettlement_SeasonComp_C"
}

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.SeasonSettlementRes = nil
end

function M:Construct()
  self.GamePadPressingKeys = {}
  self.CurrentFocusType = ""
end

function M:InitUIInfo(Name, IsInUIMode, EventList, ...)
  self.Super.InitUIInfo(self, Name, IsInUIMode, EventList, ...)
  self:AddDispatcher(EventID.OnChangeActionPoint, self, self.InitActionPointInfo)
  self:AddDispatcher(EventID.TeamMatchTimingStart, self, self.OnTeamMatchTimingStart)
  self:AddDispatcher(EventID.TeamMatchTimingEnd, self, self.OnTeamMatchTimingEnd)
  local UIBattleMain = UIManager(self):GetUI("BattleMain")
  if UIBattleMain then
    UIBattleMain:HidePlayerDeadUI()
  end
  local LogicServerInfo, _DungeonId, _CombatData = ...
  self.IsWin, self.BattleInfo, self.Rewards, self.SpRewards, self.PlayerTime, self.GameTime = table.unpack(LogicServerInfo, 1, LogicServerInfo.n)
  self.DungeonId = _DungeonId
  self.SeasonSettlementRes = LogicServerInfo[7]
  self.CombatData = _CombatData
  if AIDeBugLog.IsEnabled() or self.CombatData and self.CombatData.AIDeBugFightAttrEnabled then
    local Frame = UE4.UKismetSystemLibrary.GetFrameCount()
    print(string.format("[AIDeBug_FightAttr][Frame=%s][DISPLAY] %s", tostring(Frame), "Trigger=InitUIInfo | DungeonId=" .. tostring(self.DungeonId) .. " | TotalDamage=" .. tostring(self.CombatData and self.CombatData.TotalDamage) .. " | MeleeDamage=" .. tostring(self.CombatData and self.CombatData.MeleeDamage) .. " | RangedDamage=" .. tostring(self.CombatData and self.CombatData.RangedDamage) .. " | SkillDamageDisplayed=" .. tostring(self.CombatData and self.CombatData.SkillDamage) .. " | SupportDamage=" .. tostring(self.CombatData and self.CombatData.SupportDamage) .. " | PhantomNum=" .. tostring(self.CombatData and self.CombatData.PhantomNum) .. " | TeammateNum=" .. tostring(self.CombatData and self.CombatData.TeammateNum)))
  end
  self.IsWeeklyDungeon = self.DungeonId and DataMgr.Dungeon[self.DungeonId] and DataMgr.Dungeon[self.DungeonId].IsWeeklyDungeon
  self.IntervalTime = 0.06666666666666667
  self.FirstDelayTime = 0.3333333333333333 - self.IntervalTime
  self:CheckIsHardBossMode()
  self:CheckIsNestBossMode()
  self:CheckIsTempleMode()
  self:CheckIsPartyMode()
  self:CheckIsWalnutMode()
  self:CheckIsNoExpMode()
  self:CheckIsIronDungeonMode()
  self:CheckIsAutoNextRoundMode()
  self:CheckIsAutoBanMode()
  self.HideUITag = "DungeonSettlement"
  self.IsAllowPropInAnimation = true
  DebugPrint("DungeonSettlement: OnLoaded, IsWin", self.IsWin, "PlayerTime", self.PlayerTime, "GameTime", self.GameTime, "DungeonId", self.DungeonId)
  self.RoleItemInfos = {
    Char = {
      Widget = self.Settlement_Role
    },
    MeleeWeapon = {
      Widget = self.Settlement_Role_1
    },
    RangedWeapon = {
      Widget = self.Settlement_Role_2
    },
    Player = {
      Widget = self.Settlement_Account
    }
  }
  self.PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  self.PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  self.PlayerState = self.PlayerController.PlayerState
  self.IsFirstFocus = true
  self:BlockAllUIInput(false)
  self:InitContent()
  self:SetAllUIVisibility(true)
  if self.IsTemple then
    self:CalcTempleInfo()
  elseif self.IsParty then
    self:CalcPartyInfo()
  else
    self:CalcRoleAndRewardsInfo()
  end
  self:ShowSettlementInfo()
  AudioManager(self):PauseAllBGM()
  self:SetCharDirLight(true)
  if self.WBP_Chat_CommonEnter then
    self.WBP_Chat_CommonEnter.bInDungeonSettlement = GWorld:GetAvatar().SettlementUidArray
  end
end

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  self:InitDeviceInfo()
  self:InitListenEvent()
end

function M:Destruct()
  self.SeasonSettlementRes = nil
  AudioManager(self):ResumeAllBGM()
  M.Super.Destruct(self)
end

function M:InitContent()
  self:InitHeadline()
  self:InitStageInfo()
  self:InitMainButtons()
  self:InitActionPointInfo()
  self:InitHardBossOrWeekyDungeonInfo()
  self:InitSwitchPanelContent()
  self:InitRewardPanel()
  self:InitPlayersHighLightData()
  self:InitDoubleModInfo()
  self:InitAutoNextRoundContent()
end

function M:InitRewardPanel()
  if self.IsTemple then
    return
  end
  DebugPrint("DungeonSettlement: Reward列表入场")
  PrintTable(self.SpRewards, 3)
  PrintTable(self.Rewards, 3)
  self.SpRewardsArray = {}
  self.RewardsArray = {}
  self:RewardsAddToArray(self.SpRewardsArray, self.SpRewards, true)
  self:RewardsAddToArray(self.RewardsArray, self.Rewards, false)
  self:SortRewardsArray(self.SpRewardsArray)
  self:SortRewardsArray(self.RewardsArray)
  self.SpSeasonRewardsArray = {}
  self.RewardsSeasonArray = {}
  SeasonEquipPreview.Clear()
  SeasonEquipPreview.AppendFromRewardBox(self.SpSeasonRewardsArray, self.SpRewards, {bExtra = true})
  SeasonEquipPreview.AppendFromRewardBox(self.RewardsSeasonArray, self.Rewards, {bExtra = false})
  DebugPrint("DungeonSettlement: 赛季装备条目", #self.SpSeasonRewardsArray, #self.RewardsSeasonArray)
  if self.IsHardBoss or self.IsNestBoss then
    if #self.RewardsArray > 0 or #self.RewardsSeasonArray > 0 then
      self.Panel_Reward:SetVisibility(ESlateVisibility.Collapsed)
      self.Text_PropTitle:SetVisibility(ESlateVisibility.Collapsed)
    elseif #self.SpRewardsArray > 0 or #self.SpSeasonRewardsArray > 0 then
      self.Panel_Prop:SetVisibility(ESlateVisibility.Collapsed)
      self.Panel_Reward:SetVisibility(ESlateVisibility.Visible)
      self.Text_RewardTitle:SetVisibility(ESlateVisibility.Collapsed)
    else
      self.Switcher:SetActiveWidgetIndex(1)
    end
  elseif self:HasAnyReward() then
    self.Panel_Reward:SetVisibility(ESlateVisibility.Visible)
    self.Text_RewardTitle:SetText(GText("UI_DUNGEON_ObtainType"))
    self.Panel_PropTitle:SetVisibility(ESlateVisibility.Visible)
    self.Text_PropTitle:SetText(GText("UI_DUNGEON_Drops"))
  else
    self.Switcher:SetActiveWidgetIndex(1)
  end
  local _DeputeType = self:GetDeputeType()
  if _DeputeType or self.IsWeeklyDungeon then
    self:InitBanReward()
  end
end

function M:InitPlayersHighLightData()
  if self.IsParty then
    for i = 1, 4 do
      self["Data0" .. i]:SetVisibility(ESlateVisibility.Collapsed)
    end
    local ScenePlayers = GWorld.GameInstance.ScenePlayers
    if not ScenePlayers or #ScenePlayers <= 1 then
      return
    end
    for CurPlayerIndex, Player in ipairs(ScenePlayers) do
      local widget = self["TempleData0" .. CurPlayerIndex]
      if widget then
        widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        widget.Text_Index:SetText(CurPlayerIndex)
        if Player.IsMainPlayer then
          widget:PlayAnimation(widget.Player)
        else
          widget:PlayAnimation(widget.Other)
        end
        local completeTime = self.CombatData.PartyPlayerCompleteTime[CurPlayerIndex]
        if completeTime then
          widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
          widget.Text_Time:SetText(self:GetTimeStr(completeTime))
        else
          widget.SizeBox_77:SetVisibility(ESlateVisibility.Collapsed)
          widget.Text_Time:SetText(GText("UI_PARTY_PARKOUR_UNFINISH"))
        end
        local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(widget.Text_Index)
        local Pos = Slot:GetPosition()
        local Font = widget.Text_Index.Font
        if 1 == CurPlayerIndex then
          Slot:SetPosition(FVector2D(Pos.X, widget.TextPosY_No1))
          Font.Size = widget.TextSize_No1
        else
          Slot:SetPosition(FVector2D(Pos.X, widget.TextPosY_Other))
          Font.Size = widget.TextSize_Other
        end
        widget.Text_Index:SetFont(Font)
      end
    end
    return
  end
  if not self.IsWin or self.IsTemple then
    for i = 1, 4 do
      self["Data0" .. i]:SetVisibility(ESlateVisibility.Collapsed)
    end
    return
  end
  for i = 1, 4 do
    self["Data0" .. i]:SetRenderOpacity(0)
  end
  self.Players = GWorld.GameInstance:CalcPlayersMVPData()
  self.IsCanAddFriend = false
  for Index, value in pairs(self.Players) do
    if 0 ~= CommonUtils.Size(value) and value[1].Uid and self:CheckAddFriend(value[1].Uid) then
      self.IsCanAddFriend = true
      self.FriendIndex = Index
    end
  end
  for Index, value in pairs(self.Players) do
    if 0 ~= CommonUtils.Size(value) then
      self["Data0" .. Index]:Init(value[1])
    else
      self["Data0" .. Index]:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

function M:SwitchFocusablePerHighLightWidget(bEnableFocus)
  if not self.Players then
    return
  end
  for Index, value in pairs(self.Players) do
    if 0 ~= CommonUtils.Size(value) then
      self["Data0" .. Index]:SwitchFocusable(bEnableFocus)
    end
  end
end

function M:CheckAddFriend(Uid)
  local FriendController = require("BluePrints.UI.WBP.Friend.FriendController")
  DebugPrint("DungeonSettlement: CheckAddFriend", Uid, FriendController:GetModel():GetBlackListDict()[Uid], FriendController:GetModel():GetFriendDict()[Uid])
  return FriendController:GetModel():GetBlackListDict()[Uid] == nil and FriendController:GetModel():GetFriendDict()[Uid] == nil
end

function M:InitHeadline()
  if self.IsWin then
    local HeadLineText_Win = GText("UI_MISSION_COMPLETE")
    if self.IsTemple or self.IsParty then
      HeadLineText_Win = GText("UI_TEMPLE_COMPLETE")
    end
    if self.IsHardBoss or self.IsNestBoss then
      HeadLineText_Win = GText("UI_HARDBOSS_COMPLETE")
    end
    self.Text_HeadLine_Victory:SetText(HeadLineText_Win)
    self.VX_Text_HeadLine:SetText(HeadLineText_Win)
  else
    local HeadLineText_Fail = GText("UI_MISSION_FAIL")
    self.Text_HeadLine_Defeat:SetText(HeadLineText_Fail)
  end
end

function M:InitDungeonClearanceTime()
  local Time = self.PlayerTime > 0 and self.PlayerTime or 0
  local Minute = math.floor(Time / 60)
  local Second = math.floor(Time % 60)
  self.TimeDict = {}
  table.insert(self.TimeDict, 1, {TimeType = "Min", TimeValue = Minute})
  table.insert(self.TimeDict, 2, {TimeType = "Sec", TimeValue = Second})
end

function M:InitDungeonLevelIndex()
  local DungeonInfo = self:GetDungeonInfo(self.BattleInfo)
  if DungeonInfo.DungeonType and DungeonInfo.DungeonType == "Temple" then
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return
  end
  local ChapterId
  if self.IsWeeklyDungeon then
    ChapterId = DataMgr.WeeklyDungeonId2ChapterId[GameState.DungeonId]
  else
    ChapterId = DataMgr.Dungeon2Select[GameState.DungeonId]
  end
  if not ChapterId then
    return
  end
  local DungeonList
  if self.IsWeeklyDungeon then
    DungeonList = DataMgr.WeeklySelectDungeon[ChapterId].DungeonList
  else
    DungeonList = DataMgr.SelectDungeon[ChapterId].DungeonList
  end
  if not DungeonList then
    return
  end
  local Index = 1
  for key, value in pairs(DungeonList) do
    if value == GameState.DungeonId then
      Index = key
      goto lbl_64
    end
  end
  ::lbl_64::
  local RomanNum = Const.RomanNum
  self.DungeonLevelIndex = GText(RomanNum[Index])
end

function M:InitDungeonName()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
  end
  self.Describe = ""
  if self.IsNestBoss then
    self.Describe = self:GetNestBossName()
  elseif self.IsHardBoss then
    if GameState(self):IsInRegion() then
      self.Describe = GText(DataMgr.HardBossMain[self.BattleInfo.HardBossId].HardBossName)
      self.Describe = self.Describe .. " " .. GText("UI_LEVEL_NAME")
      local DifficultyId = Avatar.HardBossInfo.DifficultyId
      local DifficultyLevel = ""
      if DifficultyId and DataMgr.HardBossDifficulty[DifficultyId] then
        DifficultyLevel = DataMgr.HardBossDifficulty[DifficultyId].DifficultyLevel
      end
      self.Describe = self.Describe .. DifficultyLevel
    elseif self.IsHardBossEvent then
      local HardBossEventCfg = self:GetHardBossEventCfg(self.DungeonId)
      self.Describe = HardBossEventCfg and HardBossEventCfg.HardBossName and GText(HardBossEventCfg.HardBossName) or ""
    else
      local HardBossDgInfo = DataMgr.HardBossDg[self.DungeonId]
      if HardBossDgInfo then
        self.Describe = GText(DataMgr.HardBossMain[HardBossDgInfo.HardBossId].HardBossName)
        self.Describe = self.Describe .. " " .. GText("UI_LEVEL_NAME")
        local DifficultyId = HardBossDgInfo.DifficultyId
        local DifficultyLevel = ""
        if DifficultyId and DataMgr.HardBossDifficulty[DifficultyId] then
          DifficultyLevel = DataMgr.HardBossDifficulty[DifficultyId].DifficultyLevel
        end
        self.Describe = self.Describe .. DifficultyLevel
      else
        self.Describe = ""
      end
    end
  elseif Avatar:IsInDungeon() then
    self.DungeonInfo = self:GetDungeonInfo(self.BattleInfo)
    self.Describe = self:GetDungeonName(self.DungeonInfo)
    self:InitDungeonLevelIndex()
  end
  if self.DungeonLevelIndex then
    self.Describe = self.Describe .. self.DungeonLevelIndex
    self.DungeonLevelIndex = nil
  end
end

function M:InitStageWidgets()
  self.Time:SetVisibility(ESlateVisibility.Visible)
end

function M:InitStageInfo()
  self:InitStageWidgets()
  self:InitDungeonClearanceTime()
  self:InitDungeonName()
  self.Time:SetTimeText(self.Describe, self.TimeDict)
  if self.IsTemple or self.IsParty then
    self.Time.Image_ClockIcon:SetVisibility(ESlateVisibility.Collapsed)
    self.Time.Text_TimeDesc:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function M:InitMainButtons()
  self.Btn_Continue:SetText(GText("UI_MISSION_AGAIN"))
  self.Btn_Continue:BindEventOnClicked(self, self.Continue)
  self.Btn_Continue:BindForbidStateExecuteEvent(self, self.ForbidContinue)
  self.Btn_Continue:SetDefaultGamePadImg("Y")
  if not self:CheckWalnutAgainAvailable() then
    self.Btn_Continue:ForbidBtn(true)
    self.WalnutAgainNotAvailable = true
  end
  self:AddDispatcher(EventID.OnDungeonsUpdate, self, self.OnWalnutDungeonUpdate)
  if not self:CheckIronDungeonAgainAvailable() then
    self.Btn_Continue:ForbidBtn(true)
  end
  self.Btn_Close:SetVisibility(ESlateVisibility.Visible)
  self.Btn_Close:ForbidBtn(false)
  if not self.IsTemple then
    self.Btn_Close:SetText(GText("UI_Esc_ExitDungeon"))
  else
    self.Btn_Close:SetText(GText("UI_Esc_ExitTemple"))
  end
  self.Btn_Close:BindEventOnClicked(self, self.Exit)
  self.Btn_Close:SetDefaultGamePadImg("B")
  
  function self.Btn_Close.SoundFunc()
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
  end
  
  function self.Btn_Continue.SoundFunc()
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
  end
  
  if self.IsWin then
    self:BindToAnimationFinished(self.Victory_In, {
      self,
      self.OnInAnimationFinished
    })
  else
    self:BindToAnimationFinished(self.Defeat_In, {
      self,
      self.OnInAnimationFinished
    })
  end
  if self.Bar_Click then
    self.Bar_Click:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:RefreshSeasonTempBagHint()
end

function M:OnWalnutDungeonUpdate()
  if not self.IsWalnut then
    return
  end
  self.Btn_Continue:ForbidBtn(true)
  self.WalnutAgainNotAvailable = true
end

function M:InitActionPointInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
  end
  if self.IsTemple then
    return
  end
  self.CurActionPoint = Avatar.ActionPoint
  local DungeonData = DataMgr.Dungeon[self.DungeonId]
  local RawDungeonCost = 0
  self.DungeonCost = 0
  if DungeonData and DungeonData.DungeonCost then
    RawDungeonCost = DungeonData.DungeonCost[1] or 0
  end
  if Avatar.bDungeonDoubleCost then
    self.DungeonCost = RawDungeonCost * 2
  else
    self.DungeonCost = RawDungeonCost
  end
  if self.IsHardBoss or self.IsNestBoss or self.IsWeeklyDungeon then
    self.Cost:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  local Params = {
    ResourceId = 103,
    bShowDenominator = true,
    CostText = nil,
    Denominator = self.DungeonCost,
    Numerator = self.CurActionPoint,
    KeyIconName = nil,
    Owner = self
  }
  self.Cost:InitContent(Params)
  self.Cost.Common_Item_Icon.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Remove(self, self.ItemMenuAnchorChanged)
  self.Cost.Common_Item_Icon.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Add(self, self.ItemMenuAnchorChanged)
  self.Cost:SetVisibility(ESlateVisibility.Visible)
end

function M:InitHardBossOrWeekyDungeonInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
    return
  end
  local RemainTimes, TotalTimes
  if self.IsNestBoss then
    self:ShowHardBossTimes(false)
    return
  end
  if self.IsHardBoss then
    if self.IsHardBossEvent then
      local DungeonCfg = DataMgr.HardBossEventDungeon[self.DungeonId]
      if not DungeonCfg or DungeonCfg.HardBossType ~= "Reward" then
        self:ShowHardBossTimes(false)
        return
      end
      RemainTimes = Avatar.HardBossEvent and Avatar.HardBossEvent.RewardTimesLeft or 0
      local EventId = DataMgr.HardBossEventDungeonId2EventId and DataMgr.HardBossEventDungeonId2EventId[self.DungeonId]
      local EventMain = EventId and DataMgr.HardBossEventMain[EventId]
      TotalTimes = EventMain and EventMain.PeriodRewardTime or 0
    else
      RemainTimes = Avatar.HardBoss.HardBossRewardTimesLeft
      TotalTimes = DataMgr.GlobalConstant.BossRewardRefresh.ConstantValue
    end
    self.Text_Times01:SetText(GText("UI_HardBoss_ChancesRemain"))
  elseif self.IsWeeklyDungeon then
    RemainTimes = Avatar.WeeklyDungeonRewardLeft
    TotalTimes = DataMgr.GlobalConstant.DungeonRewardRefresh.ConstantValue
    self.Text_Times01:SetText(GText("UI_WeeklyDungeon_ChancesRemain"))
  end
  if RemainTimes and TotalTimes then
    self.Text_Times02:SetText(RemainTimes)
    self.Text_Times04:SetText(math.floor(TotalTimes))
    if RemainTimes <= 0 then
      self.Text_Times02:SetColorAndOpacity(UE4.UUIFunctionLibrary.StringToSlateColor("DD1C45"))
    end
    self:ShowHardBossTimes(true)
    return
  end
  self:ShowHardBossTimes(false)
end

function M:ShowHardBossTimes(bIsShow)
  local NewVisibility = ESlateVisibility.Collapsed
  if bIsShow then
    NewVisibility = ESlateVisibility.Visible
  end
  self.TimesRemain:SetVisibility(NewVisibility)
end

function M:InitDoubleModInfo()
  local Avatar = GWorld:GetAvatar()
  local CurDoubleModDropEventId = ActivityController:GetDoubleModDropEventID()
  if not Avatar then
    return false
  end
  if Avatar.ActivityTimeOpen and Avatar.ActivityTimeOpen[CurDoubleModDropEventId] and Avatar.DoubleModDrop[CurDoubleModDropEventId] then
    local TotalTimes, RemainTimes
    local IsDoubleMod, IsEliteRush = self:IsDoubleModDungeon(CurDoubleModDropEventId)
    if not IsDoubleMod and not IsEliteRush then
      return false
    end
    if IsDoubleMod then
      TotalTimes = DataMgr.ModDropConstant.DailyModDungeonAmount.ConstantValue
      RemainTimes = TotalTimes - Avatar.DoubleModDrop[CurDoubleModDropEventId].DropTimes
      self.Text_Times01:SetText(GText("UI_Event_ModDrop_DropRemain"))
    elseif IsEliteRush then
      TotalTimes = DataMgr.ModDropConstant.DailyFreeTicketAmount.ConstantValue
      local DoubleModDropInfo = Avatar.DoubleModDrop[CurDoubleModDropEventId]
      local EliteRushTimes = DoubleModDropInfo and DoubleModDropInfo.EliteRushTimes
      if not EliteRushTimes then
        return false
      end
      RemainTimes = TotalTimes - EliteRushTimes
      self.Text_Times01:SetText(GText("UI_Event_ModDrop_ChallengeRemain"))
    end
    self.TimesRemain:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if IsEliteRush and 0 == RemainTimes then
      self.Text_Times02:SetColorAndOpacity(UE4.UUIFunctionLibrary.StringToSlateColor("DD1C45"))
      self.Btn_Continue:ForbidBtn(true)
      self.Btn_Continue:BindForbidStateExecuteEvent(self, function()
        UIManager(self):ShowUITip("CommonToastMain", GText("UI_Event_ModDrop_Exhausted"))
      end)
    end
    self.Text_Times02:SetText(RemainTimes)
    self.Text_Times04:SetText(TotalTimes)
  else
    local IsDoubleMod, IsEliteRush = self:IsDoubleModDungeon(CurDoubleModDropEventId)
    if IsEliteRush then
      self.Btn_Continue:ForbidBtn(true)
      self.Btn_Continue:BindForbidStateExecuteEvent(self, function()
        UIManager(self):ShowUITip("CommonToastMain", GText("UI_Event_ModDrop_Exhausted"))
      end)
    end
  end
end

function M:IsDoubleModDungeon(EventId)
  local DoubleMod, EliteRush = false, false
  if not DataMgr.DoubleModDrop[EventId] then
    return DoubleMod, EliteRush
  end
  for key, value in pairs(DataMgr.DoubleModDrop[EventId].ModDungeonId) do
    if value == self.DungeonId then
      DoubleMod = true
      return DoubleMod, EliteRush
    end
  end
  for key, value in pairs(DataMgr.DoubleModDrop[EventId].EliteRushDungeonId) do
    if value == self.DungeonId then
      EliteRush = true
      return DoubleMod, EliteRush
    end
  end
  return DoubleMod, EliteRush
end

function M:InitSwitchPanelContent()
  if not self.IsTemple then
    self.Btn_Data:SetVisibility(ESlateVisibility.Visible)
    self.Btn_Data:BindEventOnClicked(self, self.OnBtnChangePanelClicked)
    self.Btn_Data:SetCurrentTextBlock("UI_BATTLE_DATA")
    self.Text_None:SetText(GText("UI_NONE"))
    self:ActivateDropPanelScrolling(false, self.TileView_Reward)
    self:ActivateDropPanelScrolling(false, self.TileView_Prop)
    self.EMScrollBox_255:SetScrollBarVisibility(ESlateVisibility.Collapsed)
    self.EMScrollBox_255:SetControlScrollbarInside(true)
  end
end

function M:OnBtnChangePanelClicked()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManger = GameInstance:GetGameUIManager()
  if UIManger then
    local Params = {
      OnCloseCallbackObj = self,
      OnCloseCallbackFunction = self.OnCombatDataClosed
    }
    self.Popup_CombatData = UIManger:ShowCommonPopupUI(Const.Popup_CombatData, Params, self)
    self.Popup_CombatData:SetVisibility(ESlateVisibility.Collapsed)
    self.Popup_CombatData:ShowGamepadScrollBtn(true)
    self:CreateCombatData()
  end
end

function M:OnCombatDataClosed()
  if self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad and self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    self.CurInputDeviceType = self.GameInputModeSubsystem:GetCurrentInputType()
    self:UpdateMainUIWithGamePad()
  end
end

function M:CreateCombatData()
  for i = 0, self.Popup_CombatData.VB_Node:GetChildrenCount() - 1 do
    local Child = self.Popup_CombatData.VB_Node:GetChildAt(i)
    if Child.EMScrollBox_31 ~= nil then
      self.Panel_CombatData = Child
      break
    end
  end
  self:SetDetailsContent()
  self.Popup_CombatData:SetVisibility(ESlateVisibility.Visible)
  self.Panel_CombatData.EMScrollBox_31:SetScrollBarVisibility(ESlateVisibility.Collapsed)
  self.Panel_CombatData.EMScrollBox_31:SetControlScrollbarInside(true)
  self.Panel_CombatData:SetFocus()
end

function M:SetAllUIVisibility(IsHide)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManger = GameInstance:GetGameUIManager()
  if UIManger then
    UIManger:HideAllUI_EX({
      self:GetName(),
      "DungeonMatchTimingBar",
      "CommonDialog"
    }, IsHide, self.HideUITag, false)
  end
  local BattleWarningUI = UIManger:GetUIObj(UIConst.DestroyAlarmName)
  if BattleWarningUI then
    AudioManager(self):StopSound(BattleWarningUI, "BattleWarning")
  end
end

function M:OnProgressBarAnimFinished()
  self.Btn_Continue:SetVisibility(ESlateVisibility.Visible)
  self.Btn_Close:SetVisibility(ESlateVisibility.Visible)
end

function M:OnInAnimationFinished()
  if self.IsTemple or self.IsParty then
    self.IsFirstFocus = false
    return
  else
    for _, Widget in pairs(self.RoleItemInfos) do
      Widget.Widget:PlayExpAnim()
    end
    if self.CurInputDeviceType == ECommonInputType.Gamepad then
      self:AddTimer(1.5, function()
        self:SetFocusInGamePad()
      end)
    end
    self.IsFirstFocus = false
  end
end

function M:OnProgressBarAnimationFinished()
  self.Btn_Close:SetVisibility(ESlateVisibility.Visible)
  self.Btn_Close:ForbidBtn(false)
end

function M:ForbidContinue()
  DebugPrint("DungeonSettlement: ClickContinueButton Forbid")
  if self.IsWalnut and self.WalnutAgainNotAvailable then
    GameState(self):ShowDungeonToast_Lua("UI_WALNUTDUNGEON_REFRESH_TOAST", 2, EToastType.Common)
    return
  end
  if self.IsIronDungeon then
    GameState(self):ShowDungeonToast_Lua("UI_IronSurvival_NotLeaderDisableDesc", 2, EToastType.Common)
    return
  end
end

function M:Continue()
  DebugPrint("DungeonSettlement: ClickContinueButton")
  if self.IsTemple then
    self:DefaultContinue()
    return
  end
  if not self:CheckWalnutAgainAvailable() then
    self.Btn_Continue:ForbidBtn(true)
    self.WalnutAgainNotAvailable = true
    self:ForbidContinue()
    return
  end
  if self.CurActionPoint < self.DungeonCost then
    UIUtils.ShowActionRecover(self)
    return
  end
  local Avatar = GWorld:GetAvatar()
  if self.IsHardBoss then
    local RemainTimes
    if self.IsHardBossEvent then
      local DungeonCfg = DataMgr.HardBossEventDungeon[self.DungeonId]
      if not DungeonCfg or DungeonCfg.HardBossType ~= "Reward" then
        self:DefaultContinue()
        return
      end
      RemainTimes = Avatar.HardBossEvent and Avatar.HardBossEvent.RewardTimesLeft or 0
    else
      RemainTimes = Avatar.HardBoss.HardBossRewardTimesLeft or 0
    end
    local PopupCacheKey = self.IsHardBossEvent and "HardBossEventRewardPopup" or "IsBossBattlePopup"
    local IsNoMorePrompts = self:CheckNeedShowWindow(PopupCacheKey)
    if RemainTimes > 0 or IsNoMorePrompts then
      self:DefaultContinue()
      return
    end
    if not self.IsHardBossEvent then
      local DifficultyId = 1
      if GameState(self):IsInRegion() then
        DifficultyId = Avatar.HardBossInfo.DifficultyId
      else
        DifficultyId = DataMgr.HardBossDg[self.DungeonId].DifficultyId
      end
      if Avatar and DifficultyId and 0 == Avatar.HardBoss:GetPassCount(DifficultyId) then
        self:DefaultContinue()
        return
      end
    end
    self:ShowConfirmWindow()
  elseif Avatar and self.IsWeeklyDungeon then
    local RemainTimes = Avatar.WeeklyDungeonRewardLeft or 0
    local IsNoMorePrompts = self:CheckNeedShowWindow("IsWeeklyDungeonPopup")
    if RemainTimes > 0 or IsNoMorePrompts then
      self:DefaultContinue()
    else
      self:ShowConfirmWindow()
    end
  else
    self:DefaultContinue()
  end
end

function M:CheckNeedShowWindow(EMCacheKey)
  local IsNoMorePrompts = EMCache:Get(EMCacheKey .. "NoMorePrompts", true) or false
  if TimeUtils and IsNoMorePrompts then
    local CachedTimestamp = EMCache:Get(EMCacheKey .. "Timestamp", true)
    IsNoMorePrompts = TimeUtils.IsTimestampInCurrentWeek(CachedTimestamp)
  end
  return IsNoMorePrompts
end

function M:DefaultContinue()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if self.IsAutoNextRoundShowPanel then
    DebugPrint("ljl@ DunegonSettlement AutoNextRoundShowPanel", self.AutoNextRound:GetSelectCount())
    Avatar:SetDungeonAutoProgress(self.DungeonId, self.AutoNextRound:GetSelectCount())
  end
  if not Avatar:IsInNarrowDungeon() then
    self:RequestServerContinue()
    return
  end
  if self.IsIronDungeon then
    self:DoIronDungeonContinue()
    return
  end
  if self.IsWalnut and self:IsStandAloneSolo() then
    DebugPrint("ljl@WBP_DungeonSettlement_C M:DefaultContinue StandAloneSolo")
    self:AddDispatcher(EventID.SelectedWalnut, self, self.OnStandAloneSoloSelectedWalnut)
    local WalnutChoiceUI = UIManager(self):LoadUINew("WalnutChoice", CommonConst.WalnutUser.Settlement, self.DungeonId, GWorld.GameInstance.CombatData.TempTeamInfo)
    local WalnutUtils = require("BluePrints.UI.WBP.Walnut.WalnutChoice.WalnutUtils")
    local WalnutId = WalnutUtils:GetWalnutCacheIdByDungeonId(self.DungeonId)
    WalnutChoiceUI:SelectWalnutById(WalnutId)
  else
    DebugPrint("ljl@WBP_DungeonSettlement_C M:DefaultContinue Other")
    self:TryEnterDungeonAgain()
  end
end

function M:OnStandAloneSoloSelectedWalnut()
  self:RemoveDispatcher(EventID.SelectedWalnut)
  DebugPrint("ljl@WBP_DungeonSettlement_C M:OnStandAloneSoloSelectedWalnut")
  self.Btn_Continue:ForbidBtn(true)
  self:TryEnterDungeonAgain()
end

function M:RequestServerContinue(TicketId)
  self:BlockAllUIInput(true)
  local Avatar = GWorld:GetAvatar()
  local DungeonInfo = Avatar.Dungeons[self.DungeonId]
  Avatar:ContinueDungeonSettlement(self.BattleInfo, CommonUtils.Bind(self, self.DefaultContinueCallBack), TicketId, DungeonInfo and DungeonInfo.Squad or nil)
end

function M:DefaultContinueCallBack(Ret)
  DebugPrint("DungeonSettlement: ContinueCallBack")
  self:BlockAllUIInput(false)
  if Ret == ErrorCode.RET_SUCCESS then
    self:OnCloseSettlementUI()
    return
  end
  local Error = DataMgr.ErrorCode[Ret]
  if nil ~= Error then
    UIManager(self):ShowError(Error, 1.5)
  else
    UIManager(self):ShowError(DataMgr.ErrorCode[-1], 1.5)
  end
end

function M:Exit()
  DebugPrint("DungeonSettlement: ClickExitButton")
  self:BlockAllUIInput(true, "SP_DisplayOnly")
  local Avatar = GWorld:GetAvatar()
  Avatar:ExitDungeonSettlement()
  EventManager:AddEvent(EventID.OnExitDungeon, self, self.DefaultExit)
  if self.IsAutoNextRoundContinue then
    self:HideMainCountDownWidget()
  end
end

function M:DefaultExit()
  DebugPrint("DungeonSettlement: ExitCallBack")
  EventManager:RemoveEvent(EventID.OnExitDungeon, self)
  self:BlockAllUIInput(false)
  self:OnCloseSettlementUI()
  if self.IsNestBoss then
    GWorld.GameInstance:SetExitDungeonData({Type = "NestBoss"})
  end
  if self:IsDNASeasonDepute() then
    local ExitDungeonInfo = GWorld.GameInstance:GetExitDungeonData() or {}
    ExitDungeonInfo.Type = "DNASeasonDepute"
    ExitDungeonInfo.DungeonId = self.DungeonId
    GWorld.GameInstance:SetExitDungeonData(ExitDungeonInfo)
    return
  end
  local _DeputeType = self:GetDeputeType()
  if _DeputeType then
    local ExitDungeonInfo = GWorld.GameInstance:GetExitDungeonData() or {}
    ExitDungeonInfo.Type = "Depute"
    ExitDungeonInfo.DeputeType = _DeputeType
    GWorld.GameInstance:SetExitDungeonData(ExitDungeonInfo)
  end
end

function M:OnCloseSettlementUI()
  self:SetAllUIVisibility(false)
  USkillFeatureFunctionLibrary.SKillFeatureForceStop()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Player then
    Player:SetCanInteractiveTrigger(true)
    Player.PlayerAnimInstance:Montage_Stop(0)
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  GameInstance:ProcessSettlementCharacter()
  if self.IsWin == false then
    AudioManager(self):StopSound(Player, "FailedPlayerCharAudio")
  else
    AudioManager(self):StopSound(self, "WinSettlement")
  end
  self:SetCharDirLight(false)
  ChatController:GetModel():ClearReddotCount(CommonConst.ChatChannel.SettlementOnline)
  self:Close()
end

function M:IsDNASeasonDepute()
  local Commissions = DataMgr.DNASeasonCommissions
  return self.DungeonId ~= nil and nil ~= Commissions and Commissions[self.DungeonId] ~= nil
end

function M:GetDeputeType()
  for _, Info in pairs(DataMgr.SelectDungeon or {}) do
    for _, DungeonId in pairs(Info.DungeonList or {}) do
      if DungeonId == self.DungeonId then
        return "Regular"
      end
    end
  end
  for _, Info in pairs(DataMgr.ModDungeonMonReward or {}) do
    for _, DungeonId in pairs(Info.DungeonList or {}) do
      if DungeonId == self.DungeonId then
        return "NightBook"
      end
    end
  end
  for _, Info in pairs(DataMgr.WalnutSelectDungeon or {}) do
    for _, DungeonId in pairs(Info.DungeonId or {}) do
      if DungeonId == self.DungeonId then
        return "Walnut"
      end
    end
  end
  return nil
end

function M:CalcRoleAndRewardsInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  self:CalcRoleInfo(Avatar)
  self:PreInitPropInfo()
end

function M:CalcRoleInfo(Avatar)
  local IncrsExps = self:SetIncrsExps(self.Rewards.Exps)
  for RoleName, RoleItem in pairs(self.RoleItemInfos) do
    local OldBattleInfo = self.CombatData.OldBattleInfo[RoleName .. "_OldBattleInfo"]
    local CurBattleInfo = self.CombatData.CurBattleInfo[RoleName .. "_CurBattleInfo"]
    if 0 == IncrsExps[RoleName] then
      CurBattleInfo = {
        Exp = OldBattleInfo.Exp,
        Level = OldBattleInfo.Level
      }
    end
    local bReady
    if "Player" == RoleName and DNASeasonUtils.IsDNASeasonDungeon(self.DungeonId) then
      local Info = SeasonLevelData.ReadDungeonProgress(Avatar, self.DungeonId, self.SeasonSettlementRes, self.Rewards, self.SpRewards)
      bReady = RoleItem.Widget:SetSeasonItem(Info)
    else
      bReady = RoleItem.Widget:SetItem(OldBattleInfo, RoleName, IncrsExps[RoleName], false, CurBattleInfo, self.IsNoExpDungeon)
    end
    if false ~= bReady then
      RoleItem.Widget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      RoleItem.Widget:PlayInAnimation()
    else
      RoleItem.Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
end

function M:PreInitPropInfo()
  if not self.IsAutoBan then
    self.Switcher:SetActiveWidgetIndex(0)
  end
  self.TileView_Reward:ClearListItems()
  self.TileView_Prop:ClearListItems()
  self.TileView_Reward_Season:ClearListItems()
  self.TileView_Prop_Season:ClearListItems()
end

function M:InitRewardsInfo(RewardArr, RewardViewWidget, SeasonArr)
  local DropItemNumEachRow, DropRowNum = UIUtils.GetTileViewContentMaxCount(RewardViewWidget, "XY", true)
  local RewardTotalNum = #RewardArr
  local ExtraRows = 0
  if RewardTotalNum < 1 and not self:HasAnyReward() then
    self.Switcher:SetActiveWidgetIndex(1)
  else
    if RewardTotalNum < 1 and #(SeasonArr or {}) > 0 then
      RewardViewWidget:ClearListItems()
      RewardViewWidget:SetVisibility(ESlateVisibility.Collapsed)
      return ExtraRows, DropItemNumEachRow
    end
    if self.IsHardBoss or self.IsNestBoss then
      DropRowNum = math.max(self.EmptyLine or 0, DropRowNum)
    end
    if RewardTotalNum > 0 and #(SeasonArr or {}) > 0 and DropItemNumEachRow > 0 then
      local CapacityRows = DropRowNum
      DropRowNum = math.ceil(RewardTotalNum / DropItemNumEachRow)
      ExtraRows = math.max(0, CapacityRows - DropRowNum)
    end
    local MaxItemNum = DropRowNum * DropItemNumEachRow
    if RewardTotalNum > MaxItemNum then
      local RealRowNum = RewardTotalNum // DropItemNumEachRow
      if 0 ~= RewardTotalNum % DropItemNumEachRow then
        RealRowNum = RealRowNum + 1
      end
      MaxItemNum = RealRowNum * DropItemNumEachRow
    end
    local AddPropKey = RewardViewWidget:GetName()
    self.IsAllowPropInAnimation = true
    
    local function AddProp()
      local ShowNum = RewardViewWidget:GetNumItems()
      if ShowNum < MaxItemNum then
        RewardViewWidget:AddItem(self:NewPropContent(RewardArr[ShowNum + 1], RewardViewWidget))
      else
        self:RemoveTimer(AddPropKey, true)
        RewardViewWidget:SetVisibility(UIConst.VisibilityOp.Visible)
        self.IsAllowPropInAnimation = false
      end
      RewardViewWidget:SetEmptyGridItemCount(math.max(0, ShowNum - RewardTotalNum))
    end
    
    RewardViewWidget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self:AddTimer(self.IntervalTime, AddProp, true, self.FirstDelayTime, AddPropKey, true)
  end
  return ExtraRows, DropItemNumEachRow
end

function M:HasAnyReward()
  return #(self.SpRewardsArray or {}) > 0 or #(self.RewardsArray or {}) > 0 or #(self.SpSeasonRewardsArray or {}) > 0 or #(self.RewardsSeasonArray or {}) > 0
end

function M:InitSeasonRewardsInfo(RewardArr, RewardViewWidget, ExtraRows, PerRow)
  if not RewardViewWidget then
    return
  end
  local Count = #(RewardArr or {})
  if 0 == Count then
    RewardViewWidget:ClearListItems()
    RewardViewWidget:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  PerRow = tonumber(PerRow) or 0
  local ItemRows = PerRow > 0 and math.ceil(Count / PerRow) or 1
  local MaxItemNum = PerRow > 0 and (ItemRows + (ExtraRows or 0)) * PerRow or Count
  if Count > MaxItemNum then
    MaxItemNum = Count
  end
  RewardViewWidget:DisableScroll(true)
  RewardViewWidget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  local AddPropKey = RewardViewWidget:GetName()
  self.IsAllowPropInAnimation = true
  local Index = 0
  
  local function AddProp()
    Index = Index + 1
    if Index <= MaxItemNum then
      local Entry = Index <= Count and RewardArr[Index] or nil
      local Content = Entry and self:NewSeasonPropContent(Entry) or self:NewSeasonEmptyContent()
      if Content then
        RewardViewWidget:AddItem(Content)
      end
    else
      self:RemoveTimer(AddPropKey, true)
      RewardViewWidget:SetVisibility(UIConst.VisibilityOp.Visible)
      self.IsAllowPropInAnimation = false
    end
  end
  
  self:AddTimer(self.IntervalTime, AddProp, true, self.FirstDelayTime, AddPropKey, true)
end

function M:NewSeasonEmptyContent()
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.ParentWidget = self
  Content.IsShowDetails = false
  return Content
end

function M:NewSeasonPropContent(Entry)
  if not Entry then
    return nil
  end
  return SeasonEquipPreview.BuildItemContent(Entry, self, {bHideLock = true})
end

function M:InitRefundInfo(UnCostItemsInfo)
  if not UnCostItemsInfo then
    DebugPrint("thy  UnCostItemsInfo is nil")
    return
  end
  self.RefundItemsInfo = {}
  for _, value in pairs(UnCostItemsInfo) do
    for key, val in pairs(value) do
      self.RefundItemsInfo[_] = val
    end
  end
  self.Refund:SetVisibility(ESlateVisibility.Visible)
  self.Refund:InitRefund(self.RefundItemsInfo)
  GWorld.GameInstance.UnCostItemsInfo = nil
end

function M:CalcPropInfo()
  self:ShowCountDown()
  if self.IsAutoNextRoundContinue then
    local TotalTime = DataMgr.GlobalConstant.AutoRoundsCheckTime.ConstantValue or 5
    self:ShowMainCountDownWidget(TotalTime, self.AutoNextRound_CurProgress, self.AutoNextRound_MaxProgress, function()
      self:OnBtnContinueClicked()
    end)
  end
  if self.IsTemple then
    return
  end
  if self.IsAutoBan then
    return
  end
  self.TileView_Reward:DisableScroll(true)
  self.TileView_Prop:DisableScroll(true)
  self:AddTimer(0.01, function()
    local SpExtraRows, SpPerRow = self:InitRewardsInfo(self.SpRewardsArray, self.TileView_Reward, self.SpSeasonRewardsArray)
    local DropExtraRows, DropPerRow = self:InitRewardsInfo(self.RewardsArray, self.TileView_Prop, self.RewardsSeasonArray)
    self:InitSeasonRewardsInfo(self.SpSeasonRewardsArray, self.TileView_Reward_Season, SpExtraRows, SpPerRow)
    self:InitSeasonRewardsInfo(self.RewardsSeasonArray, self.TileView_Prop_Season, DropExtraRows, DropPerRow)
    if not self.IsWin then
      if self.IsHardBoss then
        if GameState(self):IsInRegion() then
          self.FailTips:InitialTips(self.BattleInfo.HardBossId, true)
        elseif self.IsHardBossEvent then
          self.FailTips:InitialTips(self.DungeonId, false)
        else
          local HardBossDgInfo = DataMgr.HardBossDg[self.DungeonId]
          local HardBossId = HardBossDgInfo and HardBossDgInfo.HardBossId or self.BattleInfo.HardBossId
          if HardBossId then
            self.FailTips:InitialTips(HardBossId, true)
          end
        end
      else
        self.FailTips:InitialTips(self.DungeonId, false)
      end
      if CommonUtils.Size(DataMgr.FailureGuidance) > 7 then
        self.FailTipsNum = CommonUtils.Size(DataMgr.FailureGuidance)
        self.CurFailTipIndex = 0
      end
      self:InitRefundInfo(GWorld.GameInstance.UnCostItemsInfo)
    end
  end)
  self:UpdateMainUI()
end

function M:SetDetailsContent()
  local Time = self.PlayerTime > 0 and self.PlayerTime or 0
  self.Widget_DetailsTime = self:InitDataContent(GText("UI_STAT_Time"), self:GetTimeStr(Time))
  self:SetOnlineDetails()
  self:SetDamageDetails()
  self:SetKillDetails()
  self:SetTakedDamageDetails()
  self:SetPhantomAttrsDetails()
  self:SetOtherDetails()
  local DeadCount = self.CombatData.DeadCount or 0
  self.Widget_DeadCount = self:InitDataContent(GText("UI_STAT_DEAD"), tostring(DeadCount))
end

function M:SetOtherDetails()
  local SpConsume = self.CombatData.SpConsume
  local BulletConsume = self.CombatData.BulletConsume
  local ChestOpenedCount = self.CombatData.ChestOpenedCount
  local BreakableItemCount = self.CombatData.BreakableItemCount
  local MaxComboCount = self.CombatData.MaxComboCount
  local MaxDamage = self.CombatData.MaxDamage
  self.Widget_Other = self:InitDataContent(GText("UI_STAT_Other"))
  local OtherDetails = {
    {
      Name = GText("UI_STAT_ActionPoint_Cost"),
      Value = SpConsume
    },
    {
      Name = GText("UI_STAT_Bullets_Cost"),
      Value = BulletConsume
    },
    {
      Name = GText("UI_STAT_Chest"),
      Value = ChestOpenedCount
    },
    {
      Name = GText("UI_STAT_Destructible"),
      Value = BreakableItemCount
    },
    {
      Name = GText("UI_STAT_Combo_Max"),
      Value = MaxComboCount
    },
    {
      Name = GText("UI_STAT_Damage_Max"),
      Value = MaxDamage
    }
  }
  self:WrapedInitChildDetailContentFunc(self.Widget_Other, OtherDetails, 6)
end

function M:SetOnlineDetails()
  if not self.CombatData.IsInOnlineDungeon then
    return
  end
  local TitleStr = ""
  local TeammateDamageInfos = self.CombatData.TeammateDamageInfos
  local TeammateNum = self.CombatData.TeammateNum
  local TeamModel = TeamController:GetModel()
  if not TeamModel then
    return
  end
  local SortTeammateDamageInfos = {}
  for _, TeammateDamageInfo in pairs(TeammateDamageInfos) do
    if TeammateDamageInfo and TeammateDamageInfo.Index then
      SortTeammateDamageInfos[TeammateDamageInfo.Index] = TeammateDamageInfo
    end
  end
  table.sort(SortTeammateDamageInfos)
  for TeamIndex, TeammateDamageInfo in pairs(SortTeammateDamageInfos) do
    if "" == TitleStr then
      TitleStr = GText("UI_STAT_Online_P" .. TeamIndex)
    else
      TitleStr = TitleStr .. "、" .. GText("UI_STAT_Online_P" .. TeamIndex)
    end
  end
  self.Widget_OnlineDetails = self:InitDataContent(GText("UI_STAT_Online"), TitleStr)
  for TeamIndex, TeammateDamageInfo in pairs(SortTeammateDamageInfos) do
    local OnlinePlayersDetails = {
      {
        Name = GText("UI_STAT_Online_Damage_" .. TeamIndex .. "P"),
        Value = TeammateDamageInfo.FinalDamage
      },
      {
        Name = GText("UI_STAT_Online_Kill_" .. TeamIndex .. "P"),
        Value = TeammateDamageInfo.TotalKillCount
      }
    }
    self:WrapedInitChildDetailContentFunc(self.Widget_OnlineDetails, OnlinePlayersDetails, 2)
  end
end

function M:SetPhantomAttrsDetails()
  local PhantomAttrInfos = self.CombatData.PhantomAttrInfos
  local PhantomNum = self.CombatData.PhantomNum
  local Battle = GWorld.Battle
  if not Battle then
    DebugPrint("[THY]  Battle为nil")
    return
  end
  if 0 == PhantomNum then
    DebugPrint("[THY]  没有魅影")
    return
  end
  local PhantomDetails = {}
  for PhantomNumber, PhantomAttrInfo in pairs(PhantomAttrInfos) do
    if PhantomAttrInfo and PhantomAttrInfo.PhantomRoleId and PhantomAttrInfo.PhantomRoleId > 999 then
      local PhantomName = DataMgr.Char[PhantomAttrInfo.PhantomRoleId].CharName
      self["Widget_PhantomDetails" .. PhantomNumber] = self:InitDataContent(GText("UI_STAT_Sigil"), GText(PhantomName))
      PhantomDetails = {
        {
          Name = GText("UI_STAT_Sigil_DAMAGE"),
          Value = PhantomAttrInfo.FinalDamage
        },
        {
          Name = GText("UI_STAT_Sigil_SUFFER"),
          Value = PhantomAttrInfo.TakedDamage
        },
        {
          Name = GText("UI_STAT_Sigil_KILL"),
          Value = PhantomAttrInfo.TotalKillCount
        },
        {
          Name = GText("UI_STAT_Sigil_DEAD"),
          Value = PhantomAttrInfo.DeathCount
        }
      }
      self:WrapedInitChildDetailContentFunc(self["Widget_PhantomDetails" .. PhantomNumber], PhantomDetails, 4)
      if AIDeBugLog.IsEnabled() or self.CombatData and self.CombatData.AIDeBugFightAttrEnabled then
        local Frame = UE4.UKismetSystemLibrary.GetFrameCount()
        print(string.format("[AIDeBug_FightAttr][Frame=%s][DISPLAY] %s", tostring(Frame), "Trigger=SetPhantomAttrsDetails" .. " | PhantomIndex=" .. tostring(PhantomNumber) .. " | PhantomRoleId=" .. tostring(PhantomAttrInfo.PhantomRoleId) .. " | PhantomFinalDamage=" .. tostring(PhantomAttrInfo.FinalDamage) .. " | PhantomTakedDamage=" .. tostring(PhantomAttrInfo.TakedDamage) .. " | PhantomKill=" .. tostring(PhantomAttrInfo.TotalKillCount) .. " | PhantomDeath=" .. tostring(PhantomAttrInfo.DeathCount)))
      end
    end
  end
end

function M:SetTakedDamageDetails()
  local TakeDamagePercent = self.CombatData.TakeDamagePercentage
  local TakedDamage = MiscUtils.Round(self.CombatData.TakedDamage)
  local TakedShieldDamage = self.CombatData.TakedShieldDamage
  local TakedHeal = self.CombatData.TakedHeal
  local TakeDamageText = tostring(MiscUtils.Round(TakedDamage))
  if not IsStandAlone(self) then
    TakeDamageText = TakeDamageText .. "(" .. MiscUtils.Round(TakeDamagePercent * 100) .. "%)"
  end
  self.Widget_TotalDamage = self:InitDataContent(GText("UI_STAT_SUFFER"), TakeDamageText)
  local TakedDamageDetails = {
    {
      Name = GText("UI_STAT_Shield"),
      Value = TakedShieldDamage
    },
    {
      Name = GText("UI_STAT_Healing"),
      Value = TakedHeal
    }
  }
  self:WrapedInitChildDetailContentFunc(self.Widget_TotalDamage, TakedDamageDetails, 2)
end

function M:SetDamageDetails()
  local TotalDamagePercent = self.CombatData.DamagePercentage or 0
  local TotalDamage = self.CombatData.TotalDamage or 0
  local MeleeDamage = self.CombatData.MeleeDamage or 0
  local RangedDamage = self.CombatData.RangedDamage or 0
  local SkillDamage = self.CombatData.SkillDamage or 0
  local SupportDamage = self.CombatData.SupportDamage or 0
  if AIDeBugLog.IsEnabled() or self.CombatData and self.CombatData.AIDeBugFightAttrEnabled then
    local Frame = UE4.UKismetSystemLibrary.GetFrameCount()
    print(string.format("[AIDeBug_FightAttr][Frame=%s][DISPLAY] %s", tostring(Frame), "Trigger=SetDamageDetails" .. " | TotalDamage=" .. tostring(TotalDamage) .. " | MeleeDamage=" .. tostring(MeleeDamage) .. " | RangedDamage=" .. tostring(RangedDamage) .. " | SkillDamageDisplayed=" .. tostring(SkillDamage) .. " | SupportDamage=" .. tostring(SupportDamage) .. " | TotalDamagePercent=" .. tostring(TotalDamagePercent)))
  end
  local TotalDamageText = tostring(MiscUtils.Round(TotalDamage))
  if not IsStandAlone(self) then
    TotalDamageText = TotalDamageText .. "(" .. MiscUtils.Round(TotalDamagePercent * 100) .. "%)"
  end
  self.Widget_DamageDetail = self:InitDataContent(GText("UI_STAT_DAMAGE_TITLE"), TotalDamageText)
  local DamageDetails = {
    {
      Name = GText("UI_STAT_DAMAGE_MELEE"),
      Value = MeleeDamage
    },
    {
      Name = GText("UI_STAT_DAMAGE_RANGE"),
      Value = RangedDamage
    },
    {
      Name = GText("UI_STAT_DAMAGE_CHAR"),
      Value = SkillDamage
    },
    {
      Name = GText("UI_STAT_DAMAGE_Pet"),
      Value = SupportDamage
    }
  }
  table.sort(DamageDetails, function(a, b)
    return a.Value > b.Value
  end)
  if AIDeBugLog.IsEnabled() or self.CombatData and self.CombatData.AIDeBugFightAttrEnabled then
    local Frame = UE4.UKismetSystemLibrary.GetFrameCount()
    print(string.format("[AIDeBug_FightAttr][Frame=%s][DISPLAY] %s", tostring(Frame), "Trigger=SetDamageDetailsSorted" .. " | Slot1=" .. tostring(DamageDetails[1] and DamageDetails[1].Name) .. ":" .. tostring(DamageDetails[1] and DamageDetails[1].Value) .. " | Slot2=" .. tostring(DamageDetails[2] and DamageDetails[2].Name) .. ":" .. tostring(DamageDetails[2] and DamageDetails[2].Value) .. " | Slot3=" .. tostring(DamageDetails[3] and DamageDetails[3].Name) .. ":" .. tostring(DamageDetails[3] and DamageDetails[3].Value) .. " | Slot4=" .. tostring(DamageDetails[4] and DamageDetails[4].Name) .. ":" .. tostring(DamageDetails[4] and DamageDetails[4].Value)))
  end
  self:WrapedInitChildDetailContentFunc(self.Widget_DamageDetail, DamageDetails, 4)
end

function M:SetKillDetails()
  local TotalKill = self.CombatData.TotalKill or 0
  local MeleeKill = self.CombatData.MeleeKill or 0
  local RangedKill = self.CombatData.RangedKill or 0
  local SkillKill = self.CombatData.SkillKill or 0
  local SupportKill = self.CombatData.SupportKill or 0
  self.Widget_KillDetail = self:InitDataContent(GText("UI_STAT_KILL_TITLE"), tostring(MiscUtils.Round(TotalKill)))
  local KillDetails = {
    {
      Name = GText("UI_STAT_KILL_MELEE"),
      Value = MeleeKill
    },
    {
      Name = GText("UI_STAT_KILL_RANGE"),
      Value = RangedKill
    },
    {
      Name = GText("UI_STAT_KILL_CHAR"),
      Value = SkillKill
    },
    {
      Name = GText("UI_STAT_KILL_Pet"),
      Value = SupportKill
    }
  }
  table.sort(KillDetails, function(a, b)
    return a.Value > b.Value
  end)
  self:WrapedInitChildDetailContentFunc(self.Widget_KillDetail, KillDetails, 4)
end

function M:WrapedInitChildDetailContentFunc(FatherWidget, ChildInfos, ChildInfoLength)
  local IsIntervalBg = true
  local ChildTargets = self:InitTargetContents(FatherWidget, ChildInfoLength)
  for i = 1, #ChildTargets do
    local ChildInfo = ChildInfos[i]
    self:SetTargetContent(ChildTargets[i], ChildInfo.Name, ChildInfo.Value, IsIntervalBg)
    IsIntervalBg = not IsIntervalBg
  end
end

function M:InitDataContent(TextTarget, TextNumber)
  local Data_Widget = self:CreateWidgetNew("DungeonSettlementData")
  self:SetTitleContent(Data_Widget.Title, TextTarget, TextNumber)
  self.Panel_CombatData.EMScrollBox_31:AddChild(Data_Widget)
  return Data_Widget
end

function M:InitTargetContents(Data_Widget, LenNum)
  local Targets = {}
  for i = 1, LenNum do
    local Target_Widget = self:CreateWidgetNew("DungeonSettlementTarget")
    Data_Widget.SubTitle:AddChildToVerticalBox(Target_Widget)
    Targets[i] = Target_Widget
  end
  return Targets
end

function M:SetTitleContent(Title, TextTarget, TextNumber)
  Title.Text_Main:SetText(TextTarget)
  Title.Text_Number:SetText(TextNumber)
end

function M:SetTargetContent(Target, TextMain, TextNumber, IsHideBg)
  Target.Text_Main:SetText(TextMain)
  if TextNumber then
    Target.Text_Number:SetText(MiscUtils.Round(TextNumber))
  end
  if IsHideBg then
    Target.Bg:SetVisibility(ESlateVisibility.Collapsed)
  else
    Target.Bg:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
end

function M:SetIncrsExps(Exps)
  local IncrsExps = {}
  for k, _ in pairs(self.RoleItemInfos) do
    IncrsExps[k] = 0
  end
  if not Exps then
    return IncrsExps
  end
  for id, num in pairs(Exps) do
    local SumExp = RewardBox:GetCount(num)
    if id == CommonConst.CharExpItemId then
      IncrsExps.Char = SumExp
    elseif id == CommonConst.MeleeWeaponExpItemId then
      IncrsExps.MeleeWeapon = SumExp
    elseif id == CommonConst.RangedWeaponExpItemId then
      IncrsExps.RangedWeapon = SumExp
    elseif id == CommonConst.PlayerExpId then
      IncrsExps.Player = SumExp
    end
  end
  return IncrsExps
end

function M:RewardsAddToArray(TotalRewards, Rewards, IsSpecial)
  if not Rewards then
    return
  end
  local RewardTypes = DataMgr.RewardType
  for RewardType, RewardTypeValue in pairs(RewardTypes) do
    if not RewardTypeValue.DungeonRewardType then
    elseif "IronTicket" == RewardType then
      self:CreateIronTicketRewards(TotalRewards, Rewards, RewardTypeValue, IsSpecial)
    else
      local Reward = Rewards[RewardType .. "s"]
      if not Reward then
      else
        for Id, NumTable in pairs(Reward) do
          local NormalNum = RewardBox:FindCountByTag(NumTable, "Normal")
          local ExtraNum = RewardBox:FindCountByTag(NumTable, "Extra")
          local WalnutNum = RewardBox:FindCountByTag(NumTable, "Walnut")
          local FirstNum = RewardBox:FindCountByTag(NumTable, "First")
          local ResourceData = self:CreateOneReward(RewardType, RewardTypeValue, Id, NormalNum, IsSpecial, false, false, false)
          local ExtraResourceData = self:CreateOneReward(RewardType, RewardTypeValue, Id, ExtraNum, IsSpecial, true, false, false)
          local WalnutResourceData = self:CreateOneReward(RewardType, RewardTypeValue, Id, WalnutNum, IsSpecial, false, true, false)
          local FirstRewardData = self:CreateOneReward(RewardType, RewardTypeValue, Id, FirstNum, IsSpecial, false, false, true)
          if ResourceData then
            table.insert(TotalRewards, ResourceData)
          end
          if ExtraResourceData then
            table.insert(TotalRewards, ExtraResourceData)
          end
          if WalnutResourceData then
            table.insert(TotalRewards, WalnutResourceData)
          end
          if FirstRewardData then
            table.insert(TotalRewards, FirstRewardData)
          end
        end
      end
    end
  end
end

function M:CreateOneReward(RewardType, RewardTypeValue, Id, Num, IsSpecial, IsExtra, IsWalnut, IsFirst, Uid)
  if 0 == Num then
    return
  end
  local RewardInfo = DataMgr[RewardType][tonumber(Id)]
  if RewardInfo then
    local ResourceData = {}
    if "UpgradeMod" == RewardType then
      ResourceData.ModLevel = RewardInfo.ModLevel
      local ModId = RewardInfo.ModId
      RewardInfo = DataMgr.Mod[ModId]
      RewardType = "Mod"
      Id = ModId
    end
    ResourceData.Priority = RewardTypeValue.DungeonRewardSeq or 0
    ResourceData.Id = Id
    ResourceData.Count = Num
    ResourceData.Icon = RewardInfo.Icon
    ResourceData.Rarity = RewardInfo.Rarity or RewardInfo[RewardType .. "Rarity"] or 0
    ResourceData.ItemType = RewardType
    ResourceData.IsSpecial = IsSpecial
    ResourceData.IsBonus = IsExtra
    ResourceData.IsWalnutBonus = IsWalnut
    ResourceData.IsFirst = IsFirst
    ResourceData.Uid = Uid
    return ResourceData
  else
    return
  end
end

function M:CreateIronTicketRewards(TotalRewards, RewardsTable, RewardTypeValue, IsSpecial)
  if not RewardsTable.Special or not RewardsTable.Special.IronTicket then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local IronTicketRewardUid2TicketId = {}
  for _, Uid in pairs(RewardsTable.Special.IronTicket) do
    if Avatar.IronSurvivalTicket then
      for _, ticket in pairs(Avatar.IronSurvivalTicket) do
        if ticket.Uid == Uid then
          IronTicketRewardUid2TicketId[Uid] = {
            TicketId = ticket.TicketId,
            Level = ticket.Level
          }
          break
        end
      end
    end
  end
  PrintTable(IronTicketRewardUid2TicketId, 3)
  for Uid, Info in pairs(IronTicketRewardUid2TicketId) do
    local RewardData = self:CreateOneReward("IronTicket", RewardTypeValue, Info.TicketId, 1, IsSpecial, false, false, false, Uid)
    local IronTicketInfo = DataMgr.IronTicket[Info.TicketId]
    if IronTicketInfo then
      local MaxLevel = IronTicketInfo.MaxLevel or 999
      if MaxLevel <= Info.Level then
        RewardData.Icon = IronTicketInfo.MaxIcon or RewardData.Icon
      end
    end
    table.insert(TotalRewards, RewardData)
  end
end

function M:SortRewardsArray(RewardsArray)
  table.sort(RewardsArray, function(a, b)
    if a.IsFirst ~= b.IsFirst then
      return a.IsFirst
    end
    if a.IsSpecial ~= b.IsSpecial then
      return a.IsSpecial
    end
    if a.Rarity ~= b.Rarity then
      return a.Rarity > b.Rarity
    end
    if a.Priority ~= b.Priority then
      return a.Priority > b.Priority
    end
    if a.Id ~= b.Id then
      return a.Id > b.Id
    end
    if a.IsBonus ~= b.IsBonus then
      return not a.IsBonus
    end
    if a.IsWalnut ~= b.IsWalnut then
      return not a.IsWalnut
    end
    if a.Count ~= b.Count then
      return a.Count > b.Count
    end
    return false
  end)
end

function M:NewPropContent(Content, RewardViewWidget)
  local ItemContent = NewObject(UIUtils.GetCommonItemContentClass())
  if nil ~= Content then
    ItemContent.ParentWidget = self
    ItemContent.Id = Content.Id
    ItemContent.Count = Content.Count
    
    function ItemContent.AfterInitCallback(Widget)
      if self.IsAllowPropInAnimation and not Widget.Content.IsPlayedInAnimation then
        Widget:PlayInAnimation()
        Widget.Content.IsPlayedInAnimation = true
      else
        Widget:PlayAnimation(Widget.Normal_In, Widget.Normal_In:GetEndTime())
      end
      self:OpenTipsBindEvents(Widget)
    end
    
    ItemContent.OnAddedToFocusPathEvent = {
      Obj = ItemContent.ParentWidget,
      Callback = function(Obj)
        if Obj.CurInputDeviceType == ECommonInputType.Gamepad then
          Obj.EMScrollBox_255:ScrollWidgetIntoView(ItemContent.SelfWidget)
        end
      end,
      Params = {}
    }
    if Content.ItemType == "Mod" and self:CheckIsNew(Content.Id) then
      ItemContent.RedDotType = UIConst.RedDotType.NewRedDot
    end
    if Content.Icon then
      ItemContent.Icon = Content.Icon
    end
    DebugPrint("thy     Content.Icon", Content.Icon)
    ItemContent.Rarity = Content.Rarity
    ItemContent.IsShowDetails = true
    ItemContent.ItemType = Content.ItemType
    ItemContent.IsSpecial = Content.IsSpecial
    if Content.IsWalnutBonus then
      ItemContent.BonusType = 3
    end
    if Content.IsBonus then
      ItemContent.BonusType = 1
    end
    if Content.IsFirst then
      ItemContent.BonusType = 2
    end
    ItemContent.UIName = "DungeonSettlement"
    if Content.Uid then
      ItemContent.Uuid = Content.Uid
    end
    if Content.ModLevel then
      ItemContent.ModLevel = Content.ModLevel
    end
  end
  return ItemContent
end

function M:CheckIsNew(Id)
  if not Id then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local NowTimeStamp = GWorld.GameInstance.GameEndTime
  local StartDungeonTime = NowTimeStamp - self.PlayerTime
  for ModId, GetTime in pairs(Avatar.HoldMods) do
    if ModId == Id then
      return GetTime > StartDungeonTime
    end
  end
  return false
end

function M:OpenTipsBindEvents(Widget)
  local Events = {}
  Events.OnMenuOpenChanged = self.ItemMenuAnchorChanged
  Widget:BindEvents(self, Events)
end

function M:ItemMenuAnchorChanged()
  if UIManager(self):IsHaveMenuAnchorOpen() then
    self:UpdateMainUIInGamePadClick()
  elseif self.CurInputDeviceType == ECommonInputType.Gamepad then
    self:SwitchMainUIPCToGamePad()
    self:SetFocusInGamePad()
    if 1 ~= self.Switcher:GetActiveWidgetIndex() then
      if self.IsCanAddFriend then
        self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), GText("UI_Controller_CheckDetails"), true, true)
      else
        self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
      end
    end
  else
    self:UpdateMainUIWithPCOrMoble()
  end
end

function M:OpenTempleTipsBindEvents(Widget)
  local Events = {}
  Events.OnMenuOpenChanged = self.TempleMenuAnchorChanged
  Widget:BindEvents(self, Events)
end

function M:TempleMenuAnchorChanged()
  if UIManager(self):IsHaveMenuAnchorOpen() then
    self:UpdateMainUIInGamePadClick()
    if self.WidgetRewards.Key_Controller_Qa then
      self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.Collapsed)
    end
  elseif self.CurInputDeviceType == ECommonInputType.Gamepad then
    if self.WidgetRewards.Key_Controller_Qa then
      self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    self:SwitchMainUIPCToGamePad()
    if self.IsCanAddFriend then
      self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), GText("UI_Controller_CheckDetails"), true, true)
    else
      self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
    end
  else
    self:UpdateMainUIWithPCOrMoble()
  end
end

function M:ShowSettlementInfo()
  if self.IsWin then
    self:PlayAnimation(self.Victory_In)
    AudioManager(self):PlayUISound(self, "event:/ui/common/level_sucess_hud_show", nil, nil)
    if self.IsStarLevel then
      local Star = self.CombatData.StarLevel
      if 1 == Star then
        AudioManager(self):PlayUISound(self, "event:/ui/common/level_success_hud_show_one_star", nil, nil)
      elseif 2 == Star then
        AudioManager(self):PlayUISound(self, "event:/ui/common/level_success_hud_show_two_stars", nil, nil)
      elseif 3 == Star then
        AudioManager(self):PlayUISound(self, "event:/ui/common/level_success_hud_show_three_stars", nil, nil)
      end
    end
    local PlayStruct = FPlayFMODSoundStruct()
    PlayStruct.FMODEventPath, PlayStruct.SelectKey = AudioManager(self):ContactPlayerStringPath(self.PlayerCharacter, "vo_victory")
    PlayStruct.EventKey = "vo_victory"
    PlayStruct.bStopWhenAttachedToDestoryed = true
    PlayStruct.bPlayAs2D = true
    PlayStruct = UE4.UAudioManager.SetObjectToFPlayFMODSoundStruct(PlayStruct, self)
    local SoundEventInstance = AudioManager(self):PlayFMODSound_Sync(PlayStruct)
  else
    self:PlayAnimation(self.Defeat_In)
    AudioManager(self):PlayUISound(self, "event:/ui/common/level_fail_hud_show", nil, nil)
    AudioManager(self):PlayFMODSoundByID(self.PlayerCharacter, 211, self.PlayerCharacter, "None", {
      bFollowSocket = true,
      EventKey = "FailedPlayerCharAudio"
    })
  end
  self:AddTimer(5.0, function()
    self:UpdateMainUI()
  end)
end

function M:ActivateDropPanelScrolling(bIsActive, RewardViewWidget)
  if bIsActive then
    RewardViewWidget:SetScrollBarVisibility(ESlateVisibility.Visible)
  else
    RewardViewWidget:SetScrollBarVisibility(ESlateVisibility.Collapsed)
  end
end

function M:ShowConfirmWindow()
  local CommonDialogParams = {}
  
  function CommonDialogParams.RightCallbackFunction(_, Data, PopupUI)
    PopupUI.DontPlayOutAnimation = true
    self:DefaultContinue()
    self:UpdateSelectedInfo(Data)
  end
  
  function CommonDialogParams.LeftCallbackFunction(_, Data, PopupUI)
    PopupUI.DontPlayOutAnimation = false
    self:UpdateSelectedInfo(Data)
  end
  
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if self.IsHardBoss then
    UIManager:ShowCommonPopupUI(Const.Popup_SecondConfirm, CommonDialogParams, self)
  elseif self.IsWeeklyDungeon then
    UIManager:ShowCommonPopupUI(100211, CommonDialogParams, self)
  end
end

function M:UpdateSelectedInfo(Data)
  local IsSelected = Data.SelectHint.IsSelected
  local CurTimestamp = TimeUtils.NowTime()
  if self.IsHardBoss then
    local PopupCacheKey = self.IsHardBossEvent and "HardBossEventRewardPopup" or "IsBossBattlePopup"
    EMCache:Set(PopupCacheKey .. "NoMorePrompts", IsSelected, true)
    EMCache:Set(PopupCacheKey .. "Timestamp", CurTimestamp, true)
  elseif self.IsWeeklyDungeon then
    EMCache:Set("IsWeeklyDungeonPopupNoMorePrompts", IsSelected, true)
    EMCache:Set("IsWeeklyDungeonPopupTimestamp", CurTimestamp, true)
  end
end

function M:ShowCountDown()
  self.RemainTime = 120
  self.MaxAutoExitTime = 120
  if not self.IsWin then
    self.RemainTime = 30
    self.MaxAutoExitTime = 30
  end
  self.CurrentTime = 0
  self.ProgressInterval = 0.06666666666666667
  self.Bar_Click:SetPercent(0)
  self.Bar_Click:SetVisibility(ESlateVisibility.Collapsed)
  self:AddTimer(1, self.ExitCountDown, true, -1, "ExitCountDown")
  self:AddTimer(self.ProgressInterval, self.SetProgressBar, true, -1, "SetProgressBar", nil, self.ProgressInterval)
end

function M:ExitCountDown()
  local Text = string.format(GText("UI_Text_ExitTime"), self.RemainTime)
  self.Text_ExitTime:SetText(Text)
  if self.RemainTime <= 0 then
    self:Exit()
    self:RemoveTimer("ExitCountDown")
    self:RemoveTimer("SetProgressBar")
  end
  self.RemainTime = self.RemainTime - 1
end

function M:SetProgressBar(Interval)
  self.CurrentTime = self.CurrentTime + Interval
  self.Bar_Click:SetPercent(self.CurrentTime / self.MaxAutoExitTime)
end

function M:CheckIsAutoNextRoundMode()
  self.IsAutoNextRound = false
  self.IsAutoNextRoundShowPanel = false
  self.IsAutoNextRoundContinue = false
  if not self:IsStandAloneSolo() then
    return
  end
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if DungeonInfo then
    self.IsAutoNextRound = DungeonInfo.AutoNextRound or false
  end
  if not self.IsAutoNextRound then
    return
  end
  if DungeonInfo.DungeonWinMode == CommonConst.DungeonWinMode.Endless then
    self.IsAutoNextRoundShowPanel = true
  elseif not self.IsWin then
    self.IsAutoNextRoundShowPanel = true
  else
    self.AutoNextRound_MaxProgress = self:GetMaxAutoProgress(self.DungeonId)
    self.AutoNextRound_CurProgress = GWorld.GameInstance:GetAutoNextRoundProgress(self.DungeonId)
    if self.AutoNextRound_CurProgress < self.AutoNextRound_MaxProgress then
      self.IsAutoNextRoundContinue = true
    else
      self.IsAutoNextRoundShowPanel = true
    end
  end
end

function M:GetMaxAutoProgress(DungeonId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return 0
  end
  return Avatar:GetDungeonAutoProgress(DungeonId)
end

function M:CheckIsNoExpMode()
  self.IsNoExpDungeon = false
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if DungeonInfo then
    local GameModeType = DungeonInfo.DungeonType
    if "Temple" == GameModeType then
      self.IsNoExpDungeon = true
    elseif "Party" == GameModeType then
      self.IsNoExpDungeon = true
    elseif "Abyss" == GameModeType then
      self.IsNoExpDungeon = true
    end
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    if self.IsHardBoss or self.IsNestBoss then
      self.IsNoExpDungeon = true
    elseif Avatar:IsInRougeLike() then
      self.IsNoExpDungeon = true
    end
  end
end

function M:CheckIsWalnutMode()
  self.IsWalnut = false
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if DungeonInfo then
    self.IsWalnut = DungeonInfo.IsWalnutDungeon == true
  end
end

function M:CheckIsIronDungeonMode()
  self.IsIronDungeon = false
  local DungeonInfo = DataMgr.IronSurvivalDungeon[self.DungeonId]
  self.IsIronDungeon = nil ~= DungeonInfo
end

function M:CheckIsHardBossMode()
  self.IsHardBoss = false
  self.IsHardBossEvent = false
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar:IsInHardBoss() then
    self.IsHardBoss = true
  end
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if DungeonInfo then
    local DungeonType = DungeonInfo.DungeonType
    if "HardBossDg" == DungeonType then
      self.IsHardBoss = true
    elseif "HardBossEvent" == DungeonType then
      self.IsHardBoss = true
      self.IsHardBossEvent = true
    end
  end
end

function M:CheckIsNestBossMode()
  self.IsNestBoss = false
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if DungeonInfo and DungeonInfo.DungeonType == "NestBoss" then
    self.IsNestBoss = true
  end
end

function M:GetNestBossName()
  local DungeonId = self.DungeonId
  if type(DungeonId) ~= "number" then
    DungeonId = "number" == type(self.BattleInfo) and self.BattleInfo or nil
  end
  local Info = DungeonId and DataMgr.NestBossInfo and DataMgr.NestBossInfo[DungeonId]
  if not Info or not Info.HardBossName then
    return ""
  end
  return GText(Info.HardBossName)
end

function M:GetHardBossEventCfg(DungeonId)
  local Selects = DataMgr.HardBossEventDungeonSelect
  for _, Cfg in pairs(Selects) do
    if Cfg and Cfg.DungeonId then
      for _, Id in pairs(Cfg.DungeonId) do
        if Id == DungeonId then
          return Cfg
        end
      end
    end
  end
  return nil
end

function M:CheckWalnutAgainAvailable()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return true
  end
  if not self.IsWalnut then
    return true
  end
  if Avatar.Walnuts and Avatar.Walnuts.ValidWalnutDungeons then
    for _, DungeonIds in pairs(Avatar.Walnuts.ValidWalnutDungeons) do
      for _, DungeonId in pairs(DungeonIds) do
        if DungeonId == self.DungeonId then
          return true
        end
      end
    end
  end
  return false
end

function M:CheckIronDungeonAgainAvailable()
  if not self.IsIronDungeon then
    return true
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  if not Avatar:IsInTeam() then
    return true
  end
  if self:IsTeamLeader(Avatar) then
    return true
  end
  return false
end

function M:IsTeamLeader(Avatar)
  Avatar = Avatar or GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local TeamModel = TeamController:GetModel()
  if not TeamModel then
    return false
  end
  local LeaderId = TeamModel:GetTeamLeaderId()
  return Avatar.Uid == LeaderId
end

function M:CheckIsAutoBanMode()
  self.IsAutoBan = false
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  self.ForbidDungeonRewardCount = Avatar.ForbidDungeonRewardCount or 0
  if self.ForbidDungeonRewardCount > 0 then
    self.IsAutoBan = true
  end
end

function M:CheckIsTempleMode()
  self.IsTemple = false
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
  end
  self.GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not self.GameMode then
    return
  end
  if Avatar:IsInDungeon() then
    local DungeonInfo = self:GetDungeonInfo(self.BattleInfo)
    if DungeonInfo.DungeonType and DungeonInfo.DungeonType == "Temple" then
      self.IsTemple = true
      self.Panel_Main:SetVisibility(ESlateVisibility.Collapsed)
      self.Panel_Consume:SetVisibility(ESlateVisibility.Collapsed)
      self.FailTips:SetVisibility(ESlateVisibility.Collapsed)
      self.Btn_Data:SetVisibility(ESlateVisibility.Collapsed)
      self.Group_Temple:SetVisibility(ESlateVisibility.Visible)
    end
  end
end

function M:CheckIsPartyMode()
  self.IsParty = false
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
  end
  self.GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not self.GameMode then
    return
  end
  if Avatar:IsInDungeon() then
    local DungeonInfo = self:GetDungeonInfo(self.BattleInfo)
    if DungeonInfo.DungeonType and DungeonInfo.DungeonType == "Party" then
      self.IsParty = true
      self.Panel_Main:SetVisibility(ESlateVisibility.Collapsed)
      self.Panel_Consume:SetVisibility(ESlateVisibility.Collapsed)
      self.FailTips:SetVisibility(ESlateVisibility.Collapsed)
      self.Btn_Data:SetVisibility(ESlateVisibility.Collapsed)
      self.Group_Temple:SetVisibility(ESlateVisibility.Visible)
    end
  end
end

function M:CalcTempleInfo()
  self.TempleInfo = DataMgr.Temple[self.DungeonId]
  if not self.TempleInfo then
    return
  end
  local StarLevel = 0
  local Score = 0
  local Collection = 0
  local Ids = self.TempleInfo.RewardId
  if 3 == #Ids then
    self.IsStarLevel = true
    if self.CombatData.StarLevel then
      StarLevel = self.CombatData.StarLevel
    end
    if StarLevel < 0 or StarLevel > 3 then
      error("本关设置星级超出可获得的范围")
    end
  elseif 1 == #Ids then
    self.IsStarLevel = false
  else
    error("本关奖励配置有误，请正确配置星级奖励或无星级奖励")
  end
  local FailReason = ""
  if not self.IsWin then
    FailReason = self.CombatData.FailReason
    StarLevel = 0
  end
  self.WidgetStar = self:CreateWidgetNew("TempleItem")
  self.WidgetStar.ParentUI = self
  self.WidgetStar.Btn_Qa:SetVisibility(ESlateVisibility.Collapsed)
  if self.IsStarLevel then
    self.WidgetStar:SetStarLevel(StarLevel, FailReason)
  else
    self.WidgetStar:SetNoStarLevel(FailReason)
  end
  local Rule = self.TempleInfo.SucRule
  if "Time" == Rule or "CountDown" == Rule and 1 == self.TempleInfo.UIShowType then
    local Time = 0
    if self.CombatData.TempleTime then
      Time = self.CombatData.TempleTime
    end
    local TimeText = self:CalcTimeInfo(Time)
    self.WidgetStar:SetPoints(TimeText)
    self.WidgetStar.Text_Title:SetText(GText("UI_TEMPLE_TOTAL_TIME"))
  elseif "CountDown" == Rule then
    local Time = 0
    if self.CombatData.RemainTempleTime then
      Time = self.CombatData.RemainTempleTime
    end
    local TimeText = self:CalcTimeInfo(Time)
    self.WidgetStar:SetPoints(TimeText)
    self.WidgetStar.Text_Title:SetText(GText("UI_TEMPLE_TOTAL_COUNTDOWN"))
  elseif "Score" == Rule then
    if self.CombatData.Score then
      Score = self.CombatData.Score
    end
    self.WidgetStar:SetPoints(Score)
    self.WidgetStar.Text_Title:SetText(GText("UI_TEMPLE_TOTAL_SCORE"))
  elseif "Collect" == Rule then
    if self.CombatData.Collection then
      Collection = self.CombatData.Collection
    end
    self.WidgetStar:SetPoints(Collection)
    self.WidgetStar.Text_Title:SetText(GText("UI_TEMPLE_TOTAL_COLLECT"))
  end
  self.WidgetStar:SetVisibility(ESlateVisibility.Hidden)
  self.SizeBox_Stars:AddChild(self.WidgetStar)
  self.WidgetRewards = self:CreateWidgetNew("TempleItem")
  self.WidgetRewards.ParentUI = self
  local RewardsInfo = {}
  if self.IsStarLevel then
    local MaxTempleStar = 0
    if self.CombatData.MaxTempleStar then
      MaxTempleStar = self.CombatData.MaxTempleStar
    end
    for i = 1, #Ids do
      local ItemData = self:GetFirstRewardInfoById(Ids[i])
      local Info = self:NewTempleContent(ItemData, i)
      table.insert(RewardsInfo, Info)
    end
    self.WidgetRewards:SetStarRewards(RewardsInfo, StarLevel, MaxTempleStar)
  else
    if nil ~= Ids[1] then
      local ItemDatas = RewardUtils:GetAllRewardByRewardId(Ids[1])
      local Rewards = {}
      self:RewardsAddToArray(Rewards, ItemDatas, false)
      self:SortRewardsArray(Rewards)
      RewardsInfo = Rewards
    end
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      error("Avatar is nil")
    end
    if Avatar.Dungeons[self.DungeonId] then
      local IsPass = Avatar.Dungeons[self.DungeonId].IsPass
      self.WidgetRewards:SetNoStarRewards(RewardsInfo, IsPass, self.IntervalTime, self.FirstDelayTime)
    end
  end
  self.WidgetRewards:SetVisibility(ESlateVisibility.Hidden)
  self.SizeBox_Rewards:AddChild(self.WidgetRewards)
  self.rewardItems = {
    self.WidgetRewards.Item01,
    self.WidgetRewards.Item02,
    self.WidgetRewards.Item03,
    self.WidgetRewards.Item_Repeat
  }
  local ConfigData = {
    OwnerWidget = self.WidgetRewards,
    TextContent = GText("UI_Temple_RewardDetail")
  }
  self.WidgetRewards.Btn_Qa:Init(ConfigData)
  self.WidgetRewards.Btn_Qa:SetVisibility(ESlateVisibility.Visible)
end

function M:CalcPartyInfo()
  self.PartyInfo = DataMgr.Party[self.DungeonId]
  if not self.PartyInfo then
    return
  end
  local StarLevel = 0
  local Score = 0
  local Collection = 0
  local Ids = self.PartyInfo.RewardId
  if 3 == #Ids then
    self.IsStarLevel = true
    if self.CombatData.StarLevel then
      StarLevel = self.CombatData.StarLevel
    else
      StarLevel = 0
    end
    if StarLevel < 0 or StarLevel > 3 then
      error("本关设置星级超出可获得的范围")
    end
  elseif 1 == #Ids then
    self.IsStarLevel = false
  else
    error("本关奖励配置有误，请正确配置星级奖励或无星级奖励")
  end
  local FailReason = ""
  if not self.IsWin then
    StarLevel = 0
  end
  self.WidgetStar = self:CreateWidgetNew("TempleItem")
  self.WidgetStar.ParentUI = self
  self.WidgetStar.Btn_Qa:SetVisibility(ESlateVisibility.Collapsed)
  self.WidgetStar.ParentUI = self
  if self.IsStarLevel then
    self.WidgetStar:SetStarLevel(StarLevel, FailReason)
  else
    self.WidgetStar:SetNoStarLevel(FailReason)
  end
  self.WidgetStar.Text_Title:SetText(GText("UI_TEMPLE_TOTAL_TIME"))
  local ScenePlayers = GWorld.GameInstance.ScenePlayers
  for CurPlayerIndex, Player in ipairs(ScenePlayers) do
    if Player.IsMainPlayer then
      if self.CombatData.PartyPlayerCompleteTime[CurPlayerIndex] then
        self.WidgetStar.Text_PointsNum:SetText(self:GetTimeStr(self.CombatData.PartyPlayerCompleteTime[CurPlayerIndex]))
        break
      end
      self.WidgetStar.Text_PointsNum:SetText(GText("UI_PARTY_PARKOUR_UNFINISH"))
      break
    end
  end
  self.WidgetStar:SetVisibility(ESlateVisibility.Hidden)
  self.SizeBox_Stars:AddChild(self.WidgetStar)
  self.WidgetRewards = self:CreateWidgetNew("TempleItem")
  self.WidgetRewards.ParentUI = self
  local RewardsInfo = {}
  local Avatar = GWorld:GetAvatar()
  if self.IsStarLevel then
    local MaxTempleStar = 0
    if Avatar.Dungeons[self.DungeonId].MaxStar then
      MaxTempleStar = Avatar.Dungeons[self.DungeonId].MaxStar
    else
      MaxTempleStar = 0
    end
    for i = 1, #Ids do
      local ItemData = self:GetFirstRewardInfoById(Ids[i])
      local Info = self:NewTempleContent(ItemData, i)
      table.insert(RewardsInfo, Info)
    end
    self.WidgetRewards:SetStarRewards(RewardsInfo, StarLevel, MaxTempleStar)
  else
    if nil ~= Ids[1] then
      local ItemDatas = RewardUtils:GetAllRewardByRewardId(Ids[1])
      local Rewards = {}
      self:RewardsAddToArray(Rewards, ItemDatas, false)
      self:SortRewardsArray(Rewards)
      RewardsInfo = Rewards
    end
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      error("Avatar is nil")
    end
    if Avatar.Dungeons[self.DungeonId] then
      local IsPass = Avatar.Dungeons[self.DungeonId].IsPass
      self.WidgetRewards:SetNoStarRewards(RewardsInfo, IsPass, self.IntervalTime, self.FirstDelayTime)
    end
  end
  self.WidgetRewards:SetVisibility(ESlateVisibility.Hidden)
  self.SizeBox_Rewards:AddChild(self.WidgetRewards)
  self.rewardItems = {
    self.WidgetRewards.Item01,
    self.WidgetRewards.Item02,
    self.WidgetRewards.Item03,
    self.WidgetRewards.Item_Repeat
  }
  self.WidgetRewards.Panel_RepeatReward:SetVisibility(ESlateVisibility.Collapsed)
  local Avatar = GWorld:GetAvatar()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not Avatar or not GameState then
    return
  end
  if self.IsParty then
    local RewardInfo = DataMgr.Reward[7005]
    local Obj = NewObject(UIUtils.GetCommonItemContentClass())
    local RepeatRewardMultiplier = {
      [0] = 0,
      [1] = 1.0,
      [2] = 1.5,
      [3] = 2.0,
      [4] = 2.5
    }
    if nil ~= RewardInfo then
      Obj.ParentWidget = self
      Obj.Id = 101
      Obj.ItemType = "Resource"
      if DataMgr.Party[self.DungeonId] then
        if not self.CombatData.NumOfPlayers then
          Obj.Count = 0
        else
          Obj.Count = DataMgr.Party[self.DungeonId].RewardCoin[self.CombatData.StarLevel + 1] * RepeatRewardMultiplier[self.CombatData.NumOfPlayers]
        end
      else
        Obj.Count = 0
      end
      Obj.Icon = ItemUtils.GetItemIconPath(101, "Resource")
      Obj.Rarity = 1
      Obj.IsShowDetails = true
      Obj.bHasGot = false
      Obj.UIName = "DungeonSettlement"
      
      function Obj.AfterInitCallback(Widget)
        if self.IsAllowPropInAnimation and not Widget.Content.IsPlayedInAnimation then
          Widget:PlayInAnimation()
          Widget.Content.IsPlayedInAnimation = true
        else
          Widget:PlayAnimation(Widget.Normal_In, Widget.Normal_In:GetEndTime())
        end
      end
      
      Obj.OnMouseButtonUpEvents = {
        Obj = self,
        Callback = function()
          self.TempleNeedFocusItemIndex = 4
        end
      }
      self.WidgetRewards.Panel_RepeatReward:SetVisibility(ESlateVisibility.Visible)
      self.WidgetRewards.Item_Repeat:SetVisibility(ESlateVisibility.Visible)
      local Resource = DataMgr.GlobalConstant.PartyRewardDailyLimit.ConstantValue
      local Obtained = Avatar.TodayPartyReward or 0
      if Resource <= Obj.Count + Obtained then
        Obtained = Resource
        Obj.bHasGot = true
        UIManager(self):ShowUITip("CommonToastMain", "UI_Party_RewardCoin_OnLimit_Toast")
        self.WidgetRewards.Text_RepeatReward:SetText(string.format(GText("UI_Party_RewardCoin_OnLimit"), Obtained, Resource))
      else
        self.WidgetRewards.Text_RepeatReward:SetText(string.format(GText("UI_Party_RewardCoin"), Obtained, Resource))
      end
      self.WidgetRewards.Item_Repeat:Init(Obj)
      local ConfigData = {
        OwnerWidget = self.WidgetRewards,
        TextContent = GText("UI_Party_RewardDetail")
      }
      self.WidgetRewards.Btn_Qa:Init(ConfigData)
      self.WidgetRewards.Btn_Qa:SetVisibility(ESlateVisibility.Visible)
    end
  else
    local ConfigData = {
      OwnerWidget = self.WidgetRewards,
      TextContent = GText("UI_Temple_RewardDetail")
    }
    self.WidgetRewards.Btn_Qa:Init(ConfigData)
  end
end

function M:ShowTempleStars()
  if self.WidgetStar then
    self.WidgetStar:SetVisibility(ESlateVisibility.Visible)
    self.WidgetStar:PlayStarInAnim()
  end
end

function M:ShowTemplePoints()
  if self.WidgetPoints then
    self.WidgetPoints:SetVisibility(ESlateVisibility.Visible)
    self.WidgetPoints:PlayPointsInAnim()
  end
end

function M:ShowTempleRewards()
  if self.WidgetRewards then
    self.WidgetRewards:SetVisibility(ESlateVisibility.Visible)
    self.WidgetRewards:PlayRewardsInAnim()
  end
end

function M:GetFirstRewardInfoById(RewardId)
  local RewardInfo = {}
  local RewardData = DataMgr.Reward[RewardId]
  if not RewardData then
    return RewardInfo
  end
  local RewardTypes = RewardData.Type
  local RewardIds = RewardData.Id
  local RewardCounts = RewardData.Count
  if not (RewardTypes and RewardIds) or not RewardCounts then
    return RewardInfo
  end
  RewardInfo.Type = RewardTypes[1]
  RewardInfo.Id = RewardIds[1]
  RewardInfo.Count = RewardCounts[1][1]
  local ItemInfo = DataMgr[RewardInfo.Type][RewardInfo.Id]
  if ItemInfo then
    RewardInfo.Name = ItemInfo.Name or ItemInfo[RewardInfo.Type .. "Name"]
    RewardInfo.Rarity = ItemInfo.Rarity or ItemInfo[RewardInfo.Type .. "Rarity"]
  end
  return RewardInfo
end

function M:NewTempleContent(Content, index)
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  if nil ~= Content then
    Obj.ParentWidget = self
    Obj.Id = Content.Id
    Obj.ItemType = Content.Type
    Obj.Count = Content.Count
    Obj.Icon = ItemUtils.GetItemIconPath(Content.Id, Content.Type)
    Obj.Rarity = Content.Rarity or 1
    Obj.IsShowDetails = true
    Obj.bHasGot = Content.IsGot or false
    Obj.UIName = "DungeonSettlement"
    Obj.bAsyncLoadIcon = true
    
    function Obj.AfterInitCallback(Widget)
      if self.IsAllowPropInAnimation and not Widget.Content.IsPlayedInAnimation then
        Widget:PlayInAnimation()
        Widget.Content.IsPlayedInAnimation = true
      else
        Widget:PlayAnimation(Widget.Normal_In, Widget.Normal_In:GetEndTime())
      end
      self:OpenTempleTipsBindEvents(Widget)
    end
    
    Obj.OnMouseButtonUpEvents = {
      Obj = self,
      Callback = function()
        self.TempleNeedFocusItemIndex = index
      end
    }
  end
  return Obj
end

function M:CalcTimeInfo(Time)
  local Hour = math.floor(Time / 3600)
  Time = Time % 3600
  local Minute = math.floor(Time / 60)
  local Second = math.floor(Time % 60)
  local FinalResult
  if Hour > 0 then
    FinalResult = string.format("%02d%s%02d%s", Hour, GText("UI_GameEvent_TimeRemain_Hour"), Minute, GText("UI_GameEvent_TimeRemain_Min"))
  else
    FinalResult = string.format("%02d%s%02d%s", Minute, GText("UI_GameEvent_TimeRemain_Min"), Second, GText("UI_GameEvent_TimeRemain_Sec"))
  end
  return FinalResult
end

function M:InitDeviceInfo()
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(PlayerController)
  self.NavigateWidget = self.GameInputModeSubsystem and self.GameInputModeSubsystem:GetNavigateWidget()
  if self.NavigateWidget then
    self.NavigateWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
  if IsValid(self.GameInputModeSubsystem) then
    self:RefreshOpInfoByInputDevice(self.GameInputModeSubsystem:GetCurrentInputType(), self.GameInputModeSubsystem:GetCurrentGamepadName())
  end
end

function M:InitListenEvent()
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
  end
end

function M:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  if not self:HasFocusedDescendants() and not self:HasAnyUserFocus() and self.CurInputDeviceType then
    return
  end
  self.CurInputDeviceType = CurInputDevice
  self.CurGamepadName = CurGamepadName
  self.IsSwitchDevice = true
  self:UpdateMainUI()
end

function M:UpdateMainUI()
  if self.IsAddFriendWindowOpening then
    self:SwitchFocusablePerHighLightWidget(true)
    self.IsInAddFriendMode = true
  else
    self:SwitchFocusablePerHighLightWidget(false)
    self.IsInAddFriendMode = false
  end
  if not self.IsNotFirstUpdateMainUI then
    self.IsNotFirstUpdateMainUI = true
    return
  end
  if not self.CurInputDeviceType then
    self.CurInputDeviceType = UIUtils.UtilsGetCurrentInputType()
  end
  if self.CurInputDeviceType == ECommonInputType.Touch then
    DebugPrint("IsMoblie")
    return
  end
  if not self:HasFocusedDescendants() and not self:HasAnyUserFocus() then
    DebugPrint("ljl@ 已聚焦至上级界面 不聚焦到该界面")
    return
  end
  self:SetFocus()
  DebugNetPrint("LogSlateDebugger2")
  if self.CurInputDeviceType == ECommonInputType.MouseAndKeyboard then
    DebugPrint("IsPC")
    self:UpdateMainUIWithPCOrMoble()
  else
    DebugPrint("IsGamePad")
    self:UpdateMainUIWithGamePad()
  end
end

function M:SetFocusInGamePad()
  DebugPrint("jly Set Focus In GamePad")
  if self:IsAnimationPlaying(self.Defeat_In) or self:IsAnimationPlaying(self.Victory_In) then
    DebugPrint("jly Set Focus In GamePad, but animation is playing")
    return
  end
  if not self:HasFocusedDescendants() and not self:HasAnyUserFocus() then
    return
  end
  if self.IsTemple then
    if self.IsStarLevel then
      if self.TempleNeedFocusItemIndex then
        local Item = self.rewardItems[self.TempleNeedFocusItemIndex]
        Item:SetFocus()
      else
        self.rewardItems[1]:SetFocus()
      end
    else
      self.WidgetRewards.List_Reward:SetFocus()
    end
    return
  end
  if self.IsInAddFriendMode then
    self:AddTimer(0.1, function()
      self["Data0" .. self.FriendIndex]:SetFocus()
    end, false, 0.1)
    return
  end
  
  local function FocusTileView(TileView)
    if not TileView then
      return
    end
    if TileView:GetItemAt(0) and TileView:GetItemAt(0).SelfWidget then
      self:SetFoucsOnTileView(TileView)
    else
      self:SetFocusOnTileViewDelay(TileView)
    end
  end
  
  local bHasSp = #self.SpRewardsArray > 0
  local bHasDrop = #self.RewardsArray > 0
  local bHasSpSeason = #(self.SpSeasonRewardsArray or {}) > 0
  local bHasDropSeason = #(self.RewardsSeasonArray or {}) > 0
  if not bHasSp and not bHasSpSeason then
    if bHasDrop then
      FocusTileView(self.TileView_Prop)
    elseif bHasDropSeason then
      FocusTileView(self.TileView_Prop_Season)
    else
      self:SetFocus()
      self.GameInputModeSubsystem:UpdateCurrentFocusWidgetPos()
      self.NavigateWidget:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    if bHasSp then
      FocusTileView(self.TileView_Reward)
    else
      FocusTileView(self.TileView_Reward_Season)
    end
    if not bHasDrop then
      self.TileView_Prop.bIsFocusable = true
    end
  end
  if self.IsCanAddFriend then
    if self:HasAnyReward() then
      self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), GText("UI_Controller_CheckDetails"), true, true)
    else
      self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), nil, true)
    end
  elseif self:HasAnyReward() then
    self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
  else
    self:UpdateBottomTabsInfo()
  end
end

function M:SetFocusOnTileViewDelay(TileView)
  self:AddTimer(0.1, function()
    DebugPrint("jly Focus On TileView Delay")
    if self:IsAnimationPlaying(self.Defeat_In) or self:IsAnimationPlaying(self.Victory_In) then
      DebugPrint("jly Focus On TileView Delay, but animation is playing")
      return
    end
    local ItemContent = TileView:GetItemAt(0)
    if ItemContent and ItemContent.SelfWidget then
      self.NavigateWidget:SetVisibility(ESlateVisibility.Visible)
      TileView.bIsFocusable = true
      TileView:SetFocus()
      TileView:SetSelectedIndex(0)
      local item = ItemContent.SelfWidget
      item:StopAllAnimations()
      item:PlayAnimation(item.Hover)
      self:RemoveTimer("SetFocusInGamePad")
    end
  end, true, 0.5, "SetFocusInGamePad")
end

function M:SetFoucsOnTileView(TileView)
  self.NavigateWidget:SetVisibility(ESlateVisibility.Visible)
  TileView.bIsFocusable = true
  TileView:SetFocus()
  TileView:SetSelectedIndex(0)
  local item = TileView:GetItemAt(0).SelfWidget
  item:StopAllAnimations()
  item:PlayAnimation(item.Hover)
end

function M:UpdateBottomTabsInfo(ATipName, BTipName, AddFriendModeA, AddFriendModeB)
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  if ATipName then
    local KeyInfo1 = {}
    if AddFriendModeA then
      KeyInfo1 = {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "X"}
        },
        Desc = ATipName
      }
    else
      KeyInfo1 = {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "A"}
        },
        Desc = ATipName
      }
    end
    self.Key_Confirm:SetVisibility(ESlateVisibility.Visible)
    self.Key_Confirm:CreateCommonKey(KeyInfo1)
  else
    self.Key_Confirm:SetVisibility(ESlateVisibility.Collapsed)
  end
  if BTipName then
    local KeyInfo2 = {}
    if AddFriendModeB then
      KeyInfo2 = {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "A"}
        },
        Desc = BTipName
      }
    else
      KeyInfo2 = {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "B"}
        },
        Desc = BTipName
      }
    end
    self.Key_Cancel:SetVisibility(ESlateVisibility.Visible)
    self.Key_Cancel:CreateCommonKey(KeyInfo2)
  else
    self.Key_Cancel:SetVisibility(ESlateVisibility.Collapsed)
  end
  if ATipName or BTipName then
    self.Panel_Controller:SetVisibility(ESlateVisibility.Visible)
    self.Panel_Key:SetVisibility(ESlateVisibility.Collapsed)
  else
  end
end

function M:UpdateMainUIWithGamePad()
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  if not self.IsFirstFocus then
    self:SetFocusInGamePad()
  end
  if self.Switch_Mode then
    self.Switch_Mode:SetActiveWidgetIndex(1)
  end
  local KeyInfo = {
    KeyInfoList = {
      {Type = "Img", ImgShortPath = "Menu"}
    }
  }
  self.Icon_Key_Data:CreateCommonKey(KeyInfo)
  local Params = {
    ResourceId = 103,
    bShowDenominator = true,
    CostText = nil,
    Denominator = self.DungeonCost,
    Numerator = self.CurActionPoint,
    KeyIconName = "LS",
    Owner = self
  }
  self.Cost:InitContent(Params)
  self.Btn_Continue:SetDefaultGamePadImg("Y")
  self.Btn_Close:SetDefaultGamePadImg("B")
  self.Refund:Show()
  self.Refund:UpdateGamePadIcon("RS")
  local KeyInfo2 = {
    KeyInfoList = {
      {Type = "Img", ImgShortPath = "RH"}
    },
    Desc = GText("UI_DynInteract_1")
  }
  self.Icon_Key_FailTips:CreateCommonKey(KeyInfo2)
  if not self.IsWin and CommonUtils.Size(DataMgr.FailureGuidance) > 7 then
    if self.Controller_FailTips then
      self.Controller_FailTips:SetVisibility(ESlateVisibility.Visible)
    end
  elseif self.Controller_FailTips then
    self.Controller_FailTips:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Panel_Controller:SetVisibility(ESlateVisibility.Visible)
  self.Panel_Key:SetVisibility(ESlateVisibility.Collapsed)
  if not self.IsTemple then
    if self:HasAnyReward() then
      if self.IsCanAddFriend then
        self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), GText("UI_Controller_CheckDetails"), true, true)
      else
        self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
      end
    elseif self.IsCanAddFriend then
      self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), nil, true)
    else
      self:UpdateBottomTabsInfo()
    end
    for i = 0, self.TileView_Reward:GetNumItems() - 1 do
      local Item = self.TileView_Reward:GetItemAt(i)
      if Item and Item.SelfWidget then
        Item.SelfWidget:SetNavigationRuleExplicit(EUINavigation.Down, self.TileView_Prop)
      end
    end
  else
    self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
    self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.Visible)
    self.WidgetRewards.Key_Controller_Qa:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "RS"}
      }
    })
    local lastItem
    for i, currentItem in ipairs(self.rewardItems) do
      if currentItem then
        if lastItem then
          lastItem:SetNavigationRuleExplicit(EUINavigation.Right, currentItem)
          currentItem:SetNavigationRuleExplicit(EUINavigation.Left, lastItem)
        else
          currentItem:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
        end
        local nextItem = self.rewardItems[i + 1]
        if not nextItem then
          currentItem:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
        end
        lastItem = currentItem
      end
    end
  end
  if self.WBP_Chat_CommonEnter and self.WBP_Chat_CommonEnter.IsShowGamePad then
    self.WBP_Chat_CommonEnter:IsShowGamePad(true)
  end
  self.AutoNextRound:UpdateUIStyleInPlatform(false)
end

function M:UpdateMainUIWithPCOrMoble()
  if self.Switch_Mode then
    self.Switch_Mode:SetActiveWidgetIndex(0)
  end
  local Params = {
    ResourceId = 103,
    bShowDenominator = true,
    CostText = nil,
    Denominator = self.DungeonCost,
    Numerator = self.CurActionPoint,
    KeyIconName = nil,
    Owner = self
  }
  self.Cost:InitContent(Params)
  self.Refund:UpdateGamePadIcon("None")
  if self.Controller_FailTips then
    self.Controller_FailTips:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Refund:Hide()
  if self.IsSwitchDevice and self.Panel_Controller then
    self.Panel_Controller:SetVisibility(ESlateVisibility.Collapsed)
    self.Panel_Key:SetVisibility(ESlateVisibility.Visible)
  else
    self:UpdateBottomTabsInfo()
  end
  if self.IsTemple and self.WidgetRewards.Key_Controller_Qa then
    self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self.WBP_Chat_CommonEnter and self.WBP_Chat_CommonEnter.IsShowGamePad then
    self.WBP_Chat_CommonEnter:IsShowGamePad(false)
  end
  self.AutoNextRound:UpdateUIStyleInPlatform(true)
  self.CurrentFocusType = ""
  DebugPrint("thy     Update PC")
  self:InitHandleKeyInfo()
end

function M:UpdateMainUIInGamePadClick()
  if self.Switch_Mode then
    self.Switch_Mode:SetActiveWidgetIndex(0)
  end
  self.Cost.Key:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn_Continue:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
  self.Btn_Continue:SetIconPanelVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Btn_Close:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
  self.Btn_Close:SetIconPanelVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self.Controller_FailTips then
    self.Controller_FailTips:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Refund:Hide()
  if self.Key_Confirm then
    self.Key_Confirm:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self.Key_Cancel then
    self.Key_Cancel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function M:SwitchMainUIPCToGamePad()
  if self.Switch_Mode then
    self.Switch_Mode:SetActiveWidgetIndex(1)
  end
  local KeyInfo = {
    KeyInfoList = {
      {Type = "Img", ImgShortPath = "Menu"}
    }
  }
  if self.Icon_Key_Data then
    self.Icon_Key_Data:CreateCommonKey(KeyInfo)
  end
  self.Cost.Key:SetVisibility(ESlateVisibility.Visible)
  self.Btn_Continue:SetGamePadVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Btn_Continue:SetIconPanelVisibility(UIConst.VisibilityOp.Collapsed)
  self.Btn_Close:SetGamePadVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Btn_Close:SetIconPanelVisibility(UIConst.VisibilityOp.Collapsed)
  self.Refund:Show()
  if not self.IsWin and CommonUtils.Size(DataMgr.FailureGuidance) > 7 then
    if self.Controller_FailTips then
      self.Controller_FailTips:SetVisibility(ESlateVisibility.Visible)
    end
  elseif self.Controller_FailTips then
    self.Controller_FailTips:SetVisibility(ESlateVisibility.Collapsed)
  end
  if not self.IsTemple then
    if self:HasAnyReward() then
      if self.IsCanAddFriend then
        self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), GText("UI_Controller_CheckDetails"), true, true)
      else
        self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
      end
    elseif self.IsCanAddFriend then
      self:UpdateBottomTabsInfo(GText("UI_Friend_AddFriend"), nil, true)
    else
      self:UpdateBottomTabsInfo()
    end
  end
end

function M:Handle_OnPCDown(InKeyName)
  DebugPrint("thy   Handle_OnPCDown", InKeyName)
  if "Escape" == InKeyName then
    self.Btn_Close:OnBtnClicked()
    return true
  elseif "V" == InKeyName then
    self.Btn_Data:OnBtnClicked()
    return true
  elseif "R" == InKeyName then
    self:OnBtnContinueClicked()
    return true
  end
  return false
end

function M:Handle_OnGamePadDown(InKeyName)
  if self.IsTemple then
    if "Gamepad_FaceButton_Top" == InKeyName then
      self:OnBtnContinueClicked()
      return true
    elseif "Gamepad_FaceButton_Right" == InKeyName then
      if self.IsFocusInTips and self.WidgetRewards.Key_Controller_Qa then
        self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.Visible)
        self:SetFocusInGamePad()
        self.IsFocusInTips = false
        self.WidgetRewards.Btn_Qa:CloseMenuAnchor()
        self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"))
      else
        self.Btn_Close:OnBtnClicked()
        return true
      end
      return true
    elseif "Gamepad_RightThumbstick" == InKeyName then
      self.IsFocusInTips = true
      if self.WidgetRewards.Key_Controller_Qa then
        self.WidgetRewards.Key_Controller_Qa:SetVisibility(ESlateVisibility.Collapsed)
      end
      local PlayerController = self:GetOwningPlayer()
      for i, item in ipairs(self.rewardItems) do
        if item and item:HasUserFocus(PlayerController) then
          self.TempleNeedFocusItemIndex = i
          break
        end
      end
      self.WidgetRewards.Btn_Qa:SetFocus()
      self.WidgetRewards.Btn_Qa:OpenMenuAnchor()
      self:UpdateBottomTabsInfo(nil, GText("UI_Tips_Close"))
      return true
    end
    return false
  end
  local IsDpadUp = true == self.GamePadPressingKeys[Const.GamepadDPadUp]
  DebugPrint("thy    Handle_OnGamePadDown", InKeyName, "CurrentFocusType", self.CurrentFocusType, "IsDpadUp", IsDpadUp)
  if "Gamepad_FaceButton_Top" == InKeyName then
    if self.IsInAddFriendMode then
      return false
    end
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    self:OnBtnContinueClicked()
    return true
  elseif "Gamepad_FaceButton_Left" == InKeyName then
    if self.IsCanAddFriend then
      self.IsInAddFriendMode = true
      self:SwitchFocusablePerHighLightWidget(true)
      self:AddTimer(0.1, function()
        self["Data0" .. self.FriendIndex]:SetFocus()
      end, false, 0.1)
      self:UpdateBottomTabsInfo(GText("UI_Tips_Ensure"), GText("UI_Tips_Close"))
    end
    return true
  elseif "Gamepad_Special_Right" == InKeyName then
    if self.IsInAddFriendMode then
      return false
    end
    if UIManager(self):GetUIObj("CommonDialog") then
      return false
    end
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    self:OnBtnChangePanelClicked()
    return true
  elseif "Gamepad_RightThumbstick" == InKeyName then
    if IsDpadUp then
      if self.IsAutoNextRoundShowPanel then
        self.GamePadPressingKeys.Gamepad_DPad_Up = nil
        self.GamePadPressingKeys.Gamepad_RightThumbstick = nil
        self.AutoNextRound:SetAutoNextRoundFocus(true)
        self.AutoNextRound:UpdateUIStyleInPlatform(true)
        self:UpdateMainUIInGamePadClick()
        self.CurrentFocusType = "AutoNextRound"
        return true
      else
        return false
      end
    else
      if self.CurrentFocusType == "AutoNextRound" then
        return false
      end
      if not self.IsWin then
        if self.Refund:GetFocusState() then
          self.IsInRefund = false
          self.Refund:CancelItemListFocus()
          self:SetFocusInGamePad()
          self:SwitchMainUIPCToGamePad()
          return true
        end
        self.IsInRefund = true
        self.NavigateWidget:SetVisibility(ESlateVisibility.Visible)
        self.Refund:SetItemListFocus()
        self:UpdateMainUIInGamePadClick()
        self:UpdateBottomTabsInfo(GText("UI_Controller_CheckDetails"), GText("UI_Tips_Close"))
      end
      return true
    end
  elseif "Gamepad_FaceButton_Right" == InKeyName then
    if self.IsInAddFriendMode then
      self.IsInAddFriendMode = false
      self:SwitchFocusablePerHighLightWidget(false)
      self:SetFocusInGamePad()
      return true
    end
    if self.CurrentFocusType == "AutoNextRound" then
      self.AutoNextRound:SetAutoNextRoundFocus(false)
      self.AutoNextRound:UpdateUIStyleInPlatform(false)
      self:SwitchMainUIPCToGamePad()
      self.CurrentFocusType = ""
      self:UpdateMainUI()
      return true
    end
    if not self.IsInRefund then
      self.Btn_Close:OnBtnClicked()
      return true
    end
    if not self.IsWin and self.Refund:GetFocusState() then
      self.IsInRefund = false
      self.Refund:CancelItemListFocus()
      self:SetFocusInGamePad()
    end
    self:SwitchMainUIPCToGamePad()
    return true
  elseif "Gamepad_LeftThumbstick" == InKeyName then
    if self.IsAutoBan then
      local Params = {}
      local PunishCountText = string.format(GText("UI_DungeonPunish_Times"), self.ForbidDungeonRewardCount)
      Params.Tips = {PunishCountText}
      AudioManager(self):PlayUISound(self, "event:/ui/activity/baned_click", nil, nil)
      UIManager(self):ShowCommonPopupUI(100333, Params)
    end
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    return true
  elseif "Gamepad_RightStick_Right" == InKeyName then
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    if self.FailTipsNum then
      self.CurFailTipIndex = math.min(self.CurFailTipIndex + 1, self.FailTipsNum)
      self.FailTips.List_Tips:NavigateToIndex(self.CurFailTipIndex)
    end
    return true
  elseif "Gamepad_RightStick_Left" == InKeyName then
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    if self.FailTipsNum then
      self.CurFailTipIndex = math.max(self.CurFailTipIndex - 1, 0)
      self.FailTips.List_Tips:NavigateToIndex(self.CurFailTipIndex)
    end
    return true
  end
  if InKeyName == Const.GamepadSpecialLeft then
    if self.CurrentFocusType == "AutoNextRound" then
      return false
    end
    if self.WBP_Chat_CommonEnter then
      if self.WBP_Chat_CommonEnter.ControllerKeyImg then
        self.WBP_Chat_CommonEnter.ControllerKeyImg:OnButtonPressed()
      else
        self.WBP_Chat_CommonEnter:OnClick()
      end
    end
    return true
  end
  return false
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local IsEventHandled = false
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    self.GamePadPressingKeys[InKeyName] = true
  end
  if "Enter" == InKeyName and self.WBP_Chat_CommonEnter and self.WBP_Chat_CommonEnter.OnClick then
    self.WBP_Chat_CommonEnter:OnClick()
    IsEventHandled = true
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:OnPreviewKeyUp(MyGeometry, InKeyEvent)
  local IsEventHandled = false
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    self.GamePadPressingKeys[InKeyName] = false
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local IsEventHandled = false
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    DebugPrint("thy    Key_IsGamepadKey", InKeyName)
    IsEventHandled = self:Handle_OnGamePadDown(InKeyName)
  else
    DebugPrint("thy    Key_IsPC", InKeyName)
    IsEventHandled = self:Handle_OnPCDown(InKeyName)
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  local IsEventHandled = false
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == Const.GamepadSpecialLeft then
    if self.WBP_Chat_CommonEnter and self.WBP_Chat_CommonEnter.ControllerKeyImg then
      self.WBP_Chat_CommonEnter.ControllerKeyImg:OnButtonReleased()
    end
    IsEventHandled = true
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:OnTeamMatchTimingStart()
  self.Btn_Continue:ForbidBtn(true)
end

function M:OnTeamMatchTimingEnd()
  if self.IsIronDungeon then
    if self:IsTeamLeader() then
      self.Btn_Continue:ForbidBtn(false)
    end
  else
    self.Btn_Continue:ForbidBtn(false)
  end
end

function M:TryEnterDungeonAgain()
  DebugPrint("gmy@WBP_DungeonSettlement_C M:TryEnterDungeonAgain")
  if self:CheckSeasonBeforeAgain() then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if nil == self.DungeonId then
    return
  end
  local bIsSolo = self:IsSolo()
  local bIsStandAloneSolo = self:IsStandAloneSolo()
  local DungeonData = DataMgr.Dungeon[self.DungeonId]
  local bNeedTicket = DungeonData.TicketId and 0 ~= #DungeonData.TicketId or DungeonData.NoTicketEnter
  DebugPrint("gmy@WBP_DungeonSettlement_C M:TryEnterDungeonAgain", bIsSolo, bIsStandAloneSolo, bNeedTicket)
  if bIsStandAloneSolo and bNeedTicket then
    self:OpenTicketDialog()
  elseif bIsSolo then
    if bNeedTicket then
      Avatar:EnterDungeonAgain(function(Ret)
        DebugPrint("gmy@WBP_DungeonSettlement_C M:EnterDungeonAgain Callback1", Ret)
      end)
    else
      Avatar:EnterDungeonAgain(function(Ret)
        DebugPrint("gmy@WBP_DungeonSettlement_C M:EnterDungeonAgain Callback2", Ret)
        if Ret == ErrorCode.RET_SUCCESS and not DungeonData.IsWalnutDungeon then
          UIManager(self):LoadUINew("DungeonMatchTimingBar", self.DungeonId, Const.DUNGEON_MATCH_BAR_STATE.WAITING_MATCHING_WITH_CANCEL, true)
        end
      end)
    end
  else
    Avatar:EnterDungeonAgain(function(Ret)
      DebugPrint("gmy@WBP_DungeonSettlement_C M:EnterDungeonAgain Callback", Ret)
      if Ret == ErrorCode.RET_SUCCESS then
        UIManager(self):LoadUINew("DungeonMatchTimingBar", self.DungeonId, Const.DUNGEON_MATCH_BAR_STATE.SPONSOR_WAITING_CONFIRM, false)
      end
    end)
  end
  if bIsStandAloneSolo and not bNeedTicket then
    self:OnAutoNextRoundContinue()
  end
end

function M:OnAutoNextRoundContinue()
  if self.IsAutoNextRoundContinue then
    DebugPrint("ljl@ DunegonSettlement AutoNextRoundContinue")
    GWorld.GameInstance:AddAutoNextRoundProgress(self.DungeonId)
  end
end

function M:IsSolo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return true
  end
  return not Avatar:IsInMultiSettlement()
end

function M:IsStandAloneSolo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return true
  end
  return Avatar.SettlementUidArray == nil
end

function M:OpenTicketDialog(DungeonId)
  local DialogParams = {
    DungeonId = self.DungeonId,
    ButtonBarName = "Dialog_Button_CountDown",
    RightCallbackObj = self,
    RightCallbackFunction = function(Obj, PackageData)
      local SelectedTicketId = PackageData.Content_1.TicketId
      if self.IsAutoNextRound then
        DebugPrint("ljl@WBP_DungeonSettlement_C M:OpenTicketDialog SetTicketId", SelectedTicketId)
        GWorld.GameInstance:SetTicketId(SelectedTicketId)
      end
      self:OnAutoNextRoundContinue()
      local Avatar = GWorld:GetAvatar()
      Avatar:EnterDungeonAgain(function(Ret)
        self:BlockAllUIInput(false)
        DebugPrint("gmy@WBP_DungeonSettlement_C M:OpenTicketDialog Callback", Ret)
      end, SelectedTicketId)
      self:BlockAllUIInput(true)
      self:AddTimer(10, function()
        if self and self:IsAllUIInputBlocked() then
          self:BlockAllUIInput(false)
        end
      end)
    end,
    ForbiddenRightCallbackObj = self,
    AutoFocus = true
  }
  local Avatar = GWorld:GetAvatar()
  local bIsInTeam = Avatar and (Avatar:IsInMultiSettlement() or Avatar:IsInTeam())
  local bIsInMultiDungeon = Avatar and Avatar:IsInMultiDungeon()
  local bIsInTempScene = GWorld.GameInstance:IsInTempScene()
  if bIsInTeam or bIsInMultiDungeon and not bIsInTempScene then
    DialogParams.CountDownSeconds = DataMgr.GlobalConstant.TicketSelectTime.ConstantValue
    
    function DialogParams.CountDownCallbackFunction(_, Data, PopupUI)
      if not bIsInTeam and bIsInMultiDungeon and not bIsInTempScene then
        local TicketId = Data and Data.Content_1 and Data.Content_1.TicketId
        EventManager:FireEvent(EventID.OnSelectTicketTimeout, TicketId)
      end
      if PopupUI then
        PopupUI:OnClose()
      end
    end
  end
  if self.IsAutoNextRoundContinue then
    DialogParams.IsAutoNextRoundContinue = true
    DialogParams.CountDownSeconds = DataMgr.GlobalConstant.AutoRoundsCheckTime.ConstantValue or 5
    
    function DialogParams.CountDownCallbackFunction(_, Data, PopupUI)
      if PopupUI and PopupUI.OnRightBtnClicked then
        PopupUI:OnRightBtnClicked()
      end
    end
  end
  local CommonDialog = UIManager(self):ShowCommonPopupUI(100123, DialogParams, self)
end

function M:DoIronDungeonContinue()
  UIManager(self):LoadUINew("IronExpPopup", {
    DungeonId = self.DungeonId,
    ParentWidget = self,
    StartCallback = function(TicketUid, TicketLevel)
      self:TryEnterIronDungeonAgain(TicketUid, TicketLevel)
    end,
    HideIronBtns = true
  })
end

function M:TryEnterIronDungeonAgain(TicketUid, TicketLevel)
  DebugPrint("ljl@WBP_DungeonSettlement_C M:TryEnterIronDungeonAgain StandAloneSolo TicketUid", TicketUid)
  local CustomParams = {IronTicketId = TicketUid}
  local Avatar = GWorld:GetAvatar()
  if self:IsStandAloneSolo() then
    Avatar:EnterDungeonAgain(function(Ret)
      self:BlockAllUIInput(false)
      DebugPrint("ljl@WBP_DungeonSettlement_C M:TryEnterIronDungeonAgain StandAloneSolo Callback", Ret)
      if Ret == ErrorCode.RET_IRONTICKET_REACH_MAX_AVAILABLE_LEVEL then
        UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText("UI_Toast_MaxTicketLevel"))
      end
    end, nil, CustomParams)
    self:BlockAllUIInput(true)
    self:AddTimer(10, function()
      if self and self:IsAllUIInputBlocked() then
        self:BlockAllUIInput(false)
      end
    end)
  else
    Avatar:EnterDungeonAgain(function(Ret)
      DebugPrint("ljl@WBP_DungeonSettlement_C M:TryEnterIronDungeonAgain InTeam Callback", Ret)
      if Ret == ErrorCode.RET_SUCCESS then
        UIManager(self):LoadUINew("DungeonMatchTimingBar", self.DungeonId, Const.DUNGEON_MATCH_BAR_STATE.SPONSOR_WAITING_CONFIRM, false, TicketLevel)
      elseif Ret == ErrorCode.RET_IRONTICKET_REACH_MAX_AVAILABLE_LEVEL then
        UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText("UI_Toast_MaxTicketLevel"))
      end
    end, nil, CustomParams)
  end
end

function M:BP_GetDesiredFocusTarget()
  DebugPrint("ljl@ BP_GetDesiredFocusTarget")
  if self:IsAnimationPlaying(self.Defeat_In) or self:IsAnimationPlaying(self.Victory_In) then
    return self
  end
  if self.IsTemple then
    return self.WidgetRewards.List_Reward
  end
  if self.SpRewardsArray then
    if 0 == #self.SpRewardsArray and 0 == #(self.SpSeasonRewardsArray or {}) then
      if 0 ~= #self.RewardsArray then
        return self.TileView_Prop
      elseif 0 ~= #(self.RewardsSeasonArray or {}) and self.TileView_Prop_Season then
        return self.TileView_Prop_Season
      else
        return self
      end
    elseif 0 ~= #self.SpRewardsArray then
      return self.TileView_Reward
    elseif self.TileView_Reward_Season then
      return self.TileView_Reward_Season
    end
  end
end

function M:InitHandleKeyInfo()
  if ModController:IsMobile() then
    return
  end
  self.Panel_Key:SetVisibility(ESlateVisibility.Visible)
  self.WBox_Key:ClearChildren()
  local Item1 = self:CreateWidgetNew("ComKeyTextDesc")
  local Item2 = self:CreateWidgetNew("ComKeyTextDesc")
  local Item3 = self:CreateWidgetNew("ComKeyTextDesc")
  Item1:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Text",
        Text = "V",
        ClickCallback = self.OnBtnChangePanelClicked,
        Owner = self
      }
    },
    Desc = GText("UI_BATTLE_DATA")
  })
  Item2:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Text",
        Text = "R",
        ClickCallback = function()
          self:OnBtnContinueClicked()
        end,
        Owner = self
      }
    },
    Desc = GText("UI_MISSION_AGAIN")
  })
  Item3:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Text",
        Text = "Esc",
        ClickCallback = self.Exit,
        Owner = self
      }
    },
    Desc = GText("UI_Esc_ExitDungeon")
  })
  local DungeonInfo = self:GetDungeonInfo(self.BattleInfo)
  if DungeonInfo and DungeonInfo.DungeonType and DungeonInfo.DungeonType ~= "Temple" and DungeonInfo.DungeonType ~= "Party" then
    self.WBox_Key:AddChild(Item1)
  elseif self.IsHardBoss then
    self.WBox_Key:AddChild(Item1)
  end
  self.WBox_Key:AddChild(Item2)
  self.WBox_Key:AddChild(Item3)
end

function M:OnBtnContinueClicked()
  if self.Btn_Continue:IsBtnForbidden() then
    self.Btn_Continue.CurrentClickIsForbid = true
  end
  self.Btn_Continue:OnBtnClicked()
end

function M:InitAutoNextRoundContent()
  if not self.IsAutoNextRound then
    self.AutoNextRound:SetVisibility(UE4.ESlateVisibility.Collapsed)
    return
  end
  if self.IsAutoNextRoundShowPanel then
    self.AutoNextRound:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.AutoNextRound:Init(DataMgr.Dungeon[self.DungeonId])
  else
    self.AutoNextRound:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function M:ShowMainCountDownWidget(TotalTime, CurProgress, TotalProgress, Callback)
  self.Auto_CountDown:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.MainCountDownTotalTime = TotalTime
  self.MainCountDownRemainTime = self.MainCountDownTotalTime
  self.CountDown.Text_CountDown:SetText(string.format("%d", TotalTime))
  self:AddTimer(0.1, self.OnUpdateMainCountDown, true, 0, "OnUpdateMainCountDown", true, Callback)
  self.Text_Tips:SetText(string.format(GText("UI_Auto_Round_DungeonTips_1"), CurProgress, TotalProgress))
end

function M:HideMainCountDownWidget()
  self.Auto_CountDown:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self:RemoveTimer("OnUpdateMainCountDown")
end

function M:OnUpdateMainCountDown(Callback)
  self.MainCountDownRemainTime = self.MainCountDownRemainTime - 0.1
  local IntCountDown = math.ceil(self.MainCountDownRemainTime)
  IntCountDown = math.max(IntCountDown, 0)
  local CountDownPercent = IntCountDown / self.MainCountDownTotalTime
  self.CountDown.Text_CountDown:SetText(string.format("%d", IntCountDown))
  self.Bar01:SetPercent(CountDownPercent)
  self.Bar02:SetPercent(CountDownPercent)
  if self.MainCountDownRemainTime <= 0 and self.IsInit then
    self:RemoveTimer("OnUpdateMainCountDown")
    if Callback then
      Callback()
    end
  end
end

function M:InitBanReward()
  if self.IsAutoBan then
    self.Switcher:SetActiveWidgetIndex(2)
    self.WBP_Ban:InitPunishCount(self.ForbidDungeonRewardCount)
  end
end

AssembleComponents(M)
return M

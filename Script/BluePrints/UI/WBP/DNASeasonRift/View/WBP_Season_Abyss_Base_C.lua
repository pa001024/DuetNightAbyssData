require("UnLua")
local TimeUtils = require("Utils.TimeUtils")
local UIUtils = require("Utils.UIUtils")
local CommonUtils = require("Utils.CommonUtils")
local RewardUtils = require("Utils.RewardUtils")
local ItemUtils = require("Utils.ItemUtils")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local DNASeasonActivityBackdrop = require("BluePrints.UI.WBP.Season.Common.DNASeasonActivityBackdrop")
local DNASeasonTierCommon = require("BluePrints.UI.WBP.DNASeasonTier.Common.DNASeasonTierCommon")
local PreviewScenePreloader = require("BluePrints.UI.Common.Preview.PreviewScenePreloader")
local PreviewLevelHandoffMask = require("BluePrints.UI.Common.Preview.PreviewLevelHandoffMask")
local table_insert = table.insert
local table_sort = table.sort
local table_concat = table.concat
local pairs = _ENV.pairs
local ipairs = _ENV.ipairs
local GText = _ENV.GText
local string_format = string.format
local LastShownUnlockFloorBySeason = {}
local LastSelectedTabType
local LastSelectedFloorByTab = {}
local M = Class({
  "BluePrints.UI.BP_UIState_C",
  "BluePrints.UI.WBP.Play.Widget.Common.TeamEnterDungeonComponent"
})
local EnterDungeonOnClickSolo = M.OnClickSolo
local OpenSoundKey = "SeasonAbyssOpen"
local ClickMidSound = "event:/ui/common/click_mid"

local function MuteDefaultClickSound()
end

M.TabType = {
  Material = CommonConst.DNARiftFloorType.Material,
  Rank = CommonConst.DNARiftFloorType.Ranking
}
M.BgSwitchIndex = {
  [1] = 0,
  [2] = 1
}
M.CountDownInterval = 1
M.FloorScrollDelay = 0.05
M.FloorScrollTimerKey = "SeasonAbyssFloorScroll"
M.FloorScrollRetryDelays = {
  0.05,
  0.15,
  0.3,
  0.5
}
M.FloorArrowTimerKey = "SeasonAbyssFloorArrow"
M.FloorScrollHoverWindow = 0.12
M.FloorHoverTimerKey = "SeasonAbyssFloorHover"
M.RewardFillTimerKey = "SeasonAbyssRewardFillEmpty"
M.RewardFillRetryInterval = 0.05
M.RewardFillMaxRetry = 10
M.RewardFillReadbackDelay = 0.2
M.RewardFillReadbackTimerKey = "SeasonAbyssRewardFillReadback"
M.ScrollEpsilon = 0.01
M.FloorTitleKey = "Raid_Season_Floor_UI_Floor"
M.TitleKeyCandidates = {
  [1] = {
    "UI_Rift_MaterialRiftName"
  },
  [2] = {
    "UI_Rift_RankRiftName"
  }
}
M.MainTitleKey = "UI_Rift_Title"
M.LastKeyCandidates = {
  "RaidDungeon_Time_Remain",
  "UI_SeasonAbyss_TimeRemain"
}
M.BagLongPressTimerKey = "SeasonAbyssBagLongPress"
M.JumpFloorLongPressTimerKey = "SeasonAbyssJumpFloorLongPress"
M.JumpFloorLongPressInterval = 1.5
M.JumpFloorTextKey = "Raid_Season_Floor_UI_Floor"
M.RankSeasonMaxTabCount = 3
M.RankRoleGroupPopupId = 100449
M.RankRoleGroupMaxCount = 6
M.RankRewardPreviewPopupId = 100458
M.RankSeasonState = {
  NotStarted = 1,
  Ongoing = 2,
  Ended = 3
}
M.RankSeasonLockTextKey = "UI_Theater_Donate_NotStart"
M.RankSeasonIconPaths = {
  "/Game/UI/Texture/Dynamic/Atlas/Permanent/T_Permanent_Level1.T_Permanent_Level1",
  "/Game/UI/Texture/Dynamic/Atlas/Permanent/T_Permanent_Level2.T_Permanent_Level2",
  "/Game/UI/Texture/Dynamic/Atlas/Permanent/T_Permanent_Level3.T_Permanent_Level3"
}
M.SeasonBagEntrancePathP = "WidgetBlueprint'/Game/UI/WBP/Season/PC/WBP_Season_EntranceBag_P.WBP_Season_EntranceBag_P'"
M.SeasonBagEntrancePathM = "WidgetBlueprint'/Game/UI/WBP/Season/Mobile/WBP_Season_EntranceBag_M.WBP_Season_EntranceBag_M'"
M.TabInfoDefs = {
  {
    TabId = 1,
    TextKey = "UI_Rift_Tab1"
  },
  {
    TabId = 3,
    TextKey = "UI_Rift_Tab3"
  },
  {
    TabId = 2,
    TextKey = "UI_Rift_Tab2"
  }
}
M.TabIdHiddenByTabType = {
  [M.TabType.Rank] = {
    [1] = true,
    [3] = true
  }
}
M.TabInfoBaseConfig = {
  LeftKey = "A",
  RightKey = "D",
  ChildWidgetBPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabSubItem01.WBP_Com_TabSubItem01'"
}
M.TabInfoDescKeyByTabType = {
  [M.TabType.Material] = "UI_Rift_MaterialRiftDesc",
  [M.TabType.Rank] = "UI_Rift_RankRiftDesc"
}
M.RankFetchNum = 500
M.RankFetchTimeout = 3
M.RankQueryGraceSeconds = 60
M.RankFetchTimerKey = "SeasonAbyssRankFetch"
M.RankingHandoffTimerKey = "SeasonAbyssRankingHandoff"
M.RankingHandoffTimeout = 5
M.bEnableSquadVisibleSwitch = true
M.RankTypeNameByRankType = {
  [CommonConst.RiftRankType.Solo] = CommonConst.RankType.RiftSoloRank,
  [CommonConst.RiftRankType.Role] = CommonConst.RankType.RiftRoleRank,
  [CommonConst.RiftRankType.Team] = CommonConst.RankType.RiftTeamRank
}

function M:GetRankTypeName(RankType)
  return M.RankTypeNameByRankType[RankType]
end

function M:BuildRankId(SubSeasonId, ConfigId)
  return string_format("%d_%d", SubSeasonId, ConfigId)
end

function M:ParseRankSquad(Raw)
  if nil == Raw or "" == Raw then
    return nil, nil, nil
  end
  local Squad = Raw
  if type(Raw) == "string" then
    local Ok, Inner = pcall(function()
      return require("BluePrints.Client.CustomTypes.BaseTypes").Bytes:load(Raw)
    end)
    if Ok and type(Inner) == "string" and "" ~= Inner then
      Squad = Inner
    end
  end
  local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
  local Ok, RoleInfo, PetInfo, WeaponInfo = pcall(GuildWarUtils.ParseMaxScoreSquad, Squad)
  if not Ok then
    DebugPrint("[SeasonAbyss][Rank] 阵容快照解析失败", Raw)
    return nil, nil, nil
  end
  return RoleInfo, PetInfo, WeaponInfo
end

function M:ApplyRankSquad(Info, Raw)
  if type(Info) ~= "table" then
    return Info
  end
  local RoleInfo, PetInfo, WeaponInfo = self:ParseRankSquad(Raw)
  if RoleInfo then
    local MainRole = RoleInfo[1]
    Info.RoleId = Info.RoleId or MainRole and MainRole.id
    Info.RoleLevel = MainRole and MainRole.level
    Info.Phantom1RoleId = RoleInfo[2] and RoleInfo[2].id
    Info.Phantom2RoleId = RoleInfo[3] and RoleInfo[3].id
  end
  if WeaponInfo then
    local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
    GuildWarUtils.ApplyRankWeaponInfo(Info, WeaponInfo)
  end
  if PetInfo then
    Info.PetId = PetInfo.id
    Info.PetLevel = PetInfo.level
  end
  return Info
end

function M:GetMyUid()
  local Avatar = GWorld and GWorld:GetAvatar()
  return Avatar and tonumber(Avatar.Uid) or nil
end

function M:IsRiftSquadVisible(Uid, Views)
  Uid = tonumber(Uid)
  if nil == Uid then
    return true
  end
  if Uid == self:GetMyUid() then
    return true
  end
  Views = Views or self.RiftSquadViews
  if type(Views) ~= "table" then
    return true
  end
  return false ~= Views[Uid] and false ~= Views[tostring(Uid)]
end

function M:GetMyRiftSquadVisible()
  local Uid = self:GetMyUid()
  if nil == Uid then
    return true
  end
  local Views = self.RiftSquadViews
  if type(Views) ~= "table" then
    return true
  end
  return false ~= Views[Uid] and false ~= Views[tostring(Uid)]
end

function M:MergeRiftSquadViews(Views)
  if type(Views) ~= "table" then
    return
  end
  self.RiftSquadViews = self.RiftSquadViews or {}
  for Key, Value in pairs(Views) do
    local Uid = tonumber(Key)
    if Uid then
      self.RiftSquadViews[Uid] = false ~= Value
    end
  end
end

function M:SetRiftSquadVisible(bVisible, OnDone)
  local Avatar = GWorld and GWorld:GetAvatar()
  if not Avatar or not Avatar.SetRiftSquadView then
    if OnDone then
      OnDone(false)
    end
    return
  end
  bVisible = true == bVisible
  Avatar:SetRiftSquadView(bVisible, function(ErrCode)
    local bSuccess = ErrCode == ErrorCode.RET_SUCCESS
    if not IsValid(self) then
      if OnDone then
        OnDone(bSuccess)
      end
      return
    end
    if not bSuccess then
      DebugPrint("[SeasonAbyss][Rank] 设置阵容公开失败", ErrCode)
      if ErrorCode and ErrorCode.Check then
        ErrorCode:Check(ErrCode, UIConst.Tip_CommonToast)
      end
      if OnDone then
        OnDone(false)
      end
      return
    end
    self.RiftSquadViews = self.RiftSquadViews or {}
    local Uid = self:GetMyUid()
    if Uid then
      self.RiftSquadViews[Uid] = bVisible
    end
    if OnDone then
      OnDone(true)
    end
  end)
end

function M:ConvertTeamMembers(Members, Views)
  local Result = {}
  if type(Members) ~= "table" then
    return Result
  end
  for _, Member in ipairs(Members) do
    if type(Member) == "table" then
      local bSquadVisible = self:IsRiftSquadVisible(Member.Uid, Views)
      Result[#Result + 1] = {
        Uid = Member.Uid,
        Nickname = Member.Nickname,
        Level = Member.Level,
        HeadIconId = Member.HeadIconId,
        HeadFrameId = Member.HeadFrameId,
        TitleBefore = Member.TitleBefore,
        TitleAfter = Member.TitleAfter,
        TitleFrame = Member.TitleFrame,
        RoleId = Member.RoleId,
        RawMaxSquad = bSquadVisible and Member.MaxSquad or nil,
        bSquadView = bSquadVisible
      }
    end
  end
  return Result
end

function M:EnsureTeamMembersSquads(RankInfo)
  if type(RankInfo) ~= "table" then
    return
  end
  local Members = RankInfo.TeamMembers or RankInfo.Members
  if type(Members) ~= "table" then
    return
  end
  for _, Member in ipairs(Members) do
    if type(Member) == "table" and not Member.bSquadParsed then
      Member.bSquadParsed = true
      local Raw = Member.RawMaxSquad
      Member.RawMaxSquad = nil
      if nil ~= Raw and "" ~= Raw then
        self:ApplyRankSquad(Member, Raw)
      end
    end
  end
end

function M:ConvertRankEntry(Entry, Views)
  if type(Entry) ~= "table" then
    return nil
  end
  local RankData = "table" == type(Entry.RankData) and Entry.RankData or {}
  local Extra = "table" == type(Entry.Extra) and Entry.Extra or {}
  local DurationMs = tonumber(RankData.durationMs)
  local Info = {
    Uid = Entry.EntryId,
    RankNum = tonumber(Entry.Rank),
    Nickname = Entry.Nickname,
    Level = Entry.Level,
    HeadIconId = Entry.HeadIconId,
    HeadFrameId = Entry.HeadFrameId,
    TitleBefore = Entry.TitleBefore,
    TitleAfter = Entry.TitleAfter,
    TitleFrame = Entry.TitleFrame,
    Floor = tonumber(RankData.score),
    PassTime = DurationMs and DurationMs > 0 and DurationMs / 1000 or nil,
    RoleId = Extra.RoleId,
    bSquadView = true
  }
  if "table" == type(Extra.Members) then
    Info.EntryId = Entry.EntryId
    Info.TeamMembers = self:ConvertTeamMembers(Extra.Members, Views)
    return Info
  end
  if not self:IsRiftSquadVisible(Entry.EntryId, Views) then
    Info.bSquadView = false
    return Info
  end
  self:ApplyRankSquad(Info, Extra.MaxSquad)
  if Extra.MaxSquad == nil then
    Info.bSquadView = false
  end
  return Info
end

function M:ConvertRankList(List, Views)
  local Result = {}
  if type(List) ~= "table" then
    return Result
  end
  for _, Entry in ipairs(List) do
    local Info = self:ConvertRankEntry(Entry, Views)
    if Info then
      table_insert(Result, Info)
    end
  end
  return Result
end

function M:Initialize(Initializer)
  self.Params = nil
  self.CurTabType = nil
  self.CurFloorId = nil
  self.CurFloorCfg = nil
  self.CurSelectedDungeonId = nil
  self.CurSelectedFloorId = nil
  self.FloorCfgList = {}
  self.FloorItemContents = {}
  self.SelectedContent = nil
  self.SelectedIndex = nil
  self.FloorListScrollEndTime = nil
  self.ScrollFloorRetryIndex = nil
  self.CurSubTabId = 1
  self.InfoDescText = nil
  self.bTabInfoInited = false
  self.TabInfoSign = nil
  self.CountDownTimerKey = "SeasonAbyssCountDown"
  self.bTabInited = false
  self.bSquadPresetInited = false
  self.SquadId = nil
  self.bJumpBtnBoundByApi = false
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
  self.bGamepadUpPressed = false
  self.bGamepadYPressed = false
  self.bGamepadJumpFloorFired = false
  self.bRankOpening = false
  self.RankOpenToken = (self.RankOpenToken or 0) + 1
  self:SetRankingBtnLoading(false)
  self.RiftSquadViews = nil
  self.LastFloorClickSoundFrame = nil
  self.LastFloorClickSoundId = nil
end

function M:OnLoaded(Params)
  M.Super.OnLoaded(self, Params)
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", OpenSoundKey, nil)
  self.bOpenSoundActive = true
  self:RefreshTempBagWarning()
  self.Params = self:NormalizeOpenParams(Params)
  self:InitEnterDungeon({
    SoloButton = self.Btn_Start,
    MultiButton = nil,
    EnterApi = "Rift"
  })
  if IsValid(self.Btn_Start) then
    self.Btn_Start:TryOverrideSoundFunc(MuteDefaultClickSound)
    self.Btn_Start:SetText(GText("UI_Rift_StartChallenge"))
  end
  self:InitSwitchTab()
  self:InitComTab()
  self:InitTabExtra()
  self:InitFloorList()
  self:InitDetailPanel()
  self:InitRewardEmptyContent()
  self:InitJumpFloorBtn()
  self:ApplyOpeningSelection(self.Params)
  self:AddDispatcher(EventID.CurrentSquadChange, self, self.OnCurrentSquadChange)
  self:AddDispatcher(EventID.UnLoadUI, self, self.OnSystemUIUnLoad)
  self:InitSquadPreset()
  self:RefreshRankGroupTips()
  self:StartCountDownTimer()
  self:RefreshCountDown()
  self:PlayOpenAnimation()
  self.bIsFocusable = true
  self:FocusSelfForKeyboard()
end

function M:RefreshTempBagWarning()
  local Warning = self.Text_Warning
  if not IsValid(Warning) then
    Warning = self:SeekWidgetByName("Text_Warning")
  end
  if not IsValid(Warning) then
    return
  end
  local bHasTempBagItem = DNASeasonUtils.IsTempBackpackHasItem()
  local Visibility = bHasTempBagItem and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if bHasTempBagItem then
    Warning:SetText(GText("UI_PopUp_TempBag_Full"))
  end
  local Panel = self:SeekWidgetByName("Panel_WarningHint")
  if IsValid(Panel) then
    Panel:SetVisibility(Visibility)
  end
  local WarningRow = self:SeekWidgetByName("HB_Warning")
  if IsValid(WarningRow) then
    WarningRow:SetVisibility(Visibility)
  end
  Warning:SetVisibility(Visibility)
end

function M:OnPreEnterDungeonCheck(DungeonId, bIsSolo, continueCallback)
  if not DNASeasonUtils.IsTempBackpackHasItem() then
    return true
  end
  UIManager(self):ShowCommonPopupUI(DNASeasonUtils.PopupTempBagFullId, {
    RightCallbackObj = self,
    RightCallbackFunction = function()
      if IsValid(self) and not self.IsBeginToClose and not self.IsMarkToRemove then
        continueCallback(true)
      end
    end,
    LeftCallbackFunction = function()
      continueCallback(false)
    end
  })
  return false
end

function M:OnEnterDungeonSuccess(RetCode, ...)
  if GWorld and GWorld.GameInstance then
    GWorld.GameInstance:SetExitDungeonData({Type = "Rift"})
  end
end

function M:ApplyOpeningSelection(Params)
  local TabType = Params.MainTab or Params.bFromSettlementExit and LastSelectedTabType or M.TabType.Material
  self:ChangeTabType(TabType, Params.Floor)
end

function M:NormalizeOpenParams(Params)
  if type(Params) == "table" then
    return Params
  end
  if type(Params) == "number" then
    return {MainTab = Params}
  end
  return {}
end

function M:FocusSelfForKeyboard()
  if UIUtils.IsGamepadInput() then
    return
  end
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    self:SetFocus()
  end, false, 0, "SeasonAbyssFocusSelf")
end

function M:Destruct()
  self:EndOpenSound()
  if IsValid(self.SeasonBagSoundEntrance) then
    self.SeasonBagSoundEntrance.ClickSoundPath = nil
    local Button = self.SeasonBagSoundEntrance.EnterButton
    if IsValid(Button) and Button.ResetSoundFunc then
      Button:ResetSoundFunc()
    end
  end
  self.SeasonBagSoundEntrance = nil
  self.RankOpenToken = (self.RankOpenToken or 0) + 1
  self:RemoveDispatcher(EventID.CurrentSquadChange)
  self:RemoveDispatcher(EventID.UnLoadUI)
  if self.ClearResourceGamepadFocus then
    self:ClearResourceGamepadFocus()
  end
  self:DeinitEnterDungeon()
  self:RemoveTimer(self.CountDownTimerKey)
  self:RemoveTimer("SeasonAbyssFocusSelf")
  self:RemoveTimer(M.FloorScrollTimerKey)
  self:RemoveTimer(M.FloorArrowTimerKey)
  self:RemoveTimer(M.FloorHoverTimerKey)
  self:RemoveTimer(M.RewardFillTimerKey)
  self:RemoveTimer(M.RewardFillReadbackTimerKey)
  self:RemoveTimer("SeasonAbyssFloorFocus")
  self:RemoveTimer("SeasonAbyssRewardTipsFocus")
  self:RemoveTimer("SeasonAbyssDetailFocusCheck")
  self:RemoveTimer("SeasonAbyssRestoreFocus")
  self:RemoveTimer("SeasonAbyssRestoreFocusRetry")
  self:RemoveTimer(M.BagLongPressTimerKey)
  self:RemoveTimer(M.JumpFloorLongPressTimerKey)
  self:RemoveTimer(M.RankFetchTimerKey)
  PreviewScenePreloader:Release()
  self:RemoveTimer(M.RankingHandoffTimerKey)
  local FloorList = self:GetFloorList()
  if IsValid(FloorList) and FloorList.OnListViewScrolled then
    FloorList.OnListViewScrolled:Remove(self, self.OnFloorListScrolled)
  end
  if IsValid(FloorList) and FloorList.BP_OnItemClicked then
    FloorList.BP_OnItemClicked:Remove(self, self.OnFloorListItemClicked)
  end
  if self.Btn_Ranking then
    self.Btn_Ranking:UnBindEventOnClickedByObj(self)
  end
  if self.Tab_Info and self.Tab_Info.BindEventOnTabSelected then
    self.Tab_Info:BindEventOnTabSelected(nil, nil)
  end
  if self.UnbindDetailListGamepadFocus then
    self:UnbindDetailListGamepadFocus()
  end
  if IsValid(self.List_Prop) and self.List_Prop.OnCreateEmptyContent then
    self.List_Prop.OnCreateEmptyContent:Unbind()
  end
  if not IsValid(self.Btn_JumpFloor) or self.bJumpBtnBoundByInit then
  elseif self.bJumpBtnBoundByApi and self.Btn_JumpFloor.UnBindEventOnClickedByObj then
    self.Btn_JumpFloor:UnBindEventOnClickedByObj(self)
  elseif self.Btn_JumpFloor.OnClicked then
    self.Btn_JumpFloor.OnClicked:Remove(self, self.OnClickJumpFloor)
  end
  self.FloorCfgList = nil
  self.FloorItemContents = nil
  self.SelectedContent = nil
  self.SelectedIndex = nil
  self.FloorListScrollEndTime = nil
  self.ScrollFloorRetryIndex = nil
  self.CurFloorCfg = nil
  self.Params = nil
  self.InfoDescText = nil
  self.bRankOpening = false
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
  self.bGamepadUpPressed = false
  self.bGamepadYPressed = false
  self.bGamepadJumpFloorFired = false
  self.bJumpFloorLongPressActive = false
  self.bJumpFloorLongPressFired = false
  self.bJumpFloorLongPressByPCKey = false
  self.bTeamMenuPressed = false
  self:RestoreMouseCursor()
  if M.Super.Destruct then
    M.Super.Destruct(self)
  end
end

function M:InitSwitchTab()
  if not self.SwitchTab then
    return
  end
  self.SwitchTab:SetConfig({
    TextOn = self:GetTitleText(M.TabType.Rank),
    TextOff = self:GetTitleText(M.TabType.Material),
    OnCheckLocked = function(bIsOn)
      return self:IsTabLocked(bIsOn and M.TabType.Rank or M.TabType.Material)
    end,
    OnChanged = function(bIsOn)
      if not IsValid(self) then
        return
      end
      self:ChangeTabType(bIsOn and M.TabType.Rank or M.TabType.Material, nil, true)
    end
  })
end

function M:GetMainTitleText()
  return GText(M.MainTitleKey)
end

function M:GetTitleKey(TabType)
  local Candidates = M.TitleKeyCandidates[TabType]
  if not Candidates then
    return nil
  end
  for _, Key in ipairs(Candidates) do
    local Text = GText(Key)
    if Text and "" ~= Text and Text ~= Key then
      return Key
    end
  end
  return Candidates[1]
end

function M:GetTitleText(TabType)
  local Candidates = M.TitleKeyCandidates[TabType]
  if Candidates then
    for _, Key in ipairs(Candidates) do
      local Text = GText(Key)
      if Text and "" ~= Text and Text ~= Key then
        return Text
      end
    end
    return Candidates[1] or ""
  end
  return ""
end

function M:GetTimeLastText()
  for _, Key in ipairs(M.LastKeyCandidates) do
    local Text = GText(Key)
    if Text and "" ~= Text and Text ~= Key then
      return Text
    end
  end
  return M.LastKeyCandidates[1] or ""
end

function M:GetCurSeasonCfg()
  local SeasonTable = DataMgr.RiftSeason
  if not SeasonTable then
    return nil
  end
  local NowTime = TimeUtils.NowTime()
  local NextSeason, NextStartTime, LastSeason, LastEndTime
  for _, Season in pairs(SeasonTable) do
    local StartTime, EndTime = Season.StartTime, Season.EndTime
    if StartTime and EndTime then
      if NowTime >= StartTime and NowTime <= EndTime then
        return Season
      end
      if NowTime < StartTime and (not NextStartTime or NextStartTime > StartTime) then
        NextSeason, NextStartTime = Season, StartTime
      end
      if NowTime > EndTime and (not LastEndTime or LastEndTime < EndTime) then
        LastSeason, LastEndTime = Season, EndTime
      end
    end
  end
  return NextSeason or LastSeason
end

function M:RefreshCountDown()
  if not self.Time then
    return
  end
  local Season = self:GetCurSeasonCfg()
  local StartTime = Season and Season.StartTime
  local EndTime = Season and Season.EndTime
  local NowTime = TimeUtils.NowTime()
  local bInSeason = nil == StartTime or StartTime <= NowTime
  local RemainTimeDict, TimeCount = UIUtils.GetLeftTimeStrStyle2(EndTime, NowTime)
  local bCounting = bInSeason and nil ~= EndTime and TimeCount and TimeCount > 0
  local ShowVis = bCounting and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if IsValid(self.Panel_CountDown) then
    self.Panel_CountDown:SetVisibility(ShowVis)
  end
  if self.Time.SetVisibility then
    self.Time:SetVisibility(ShowVis)
  end
  if self.Text_Last then
    self.Text_Last:SetText(self:GetTimeLastText())
    self.Text_Last:SetVisibility(ShowVis)
  end
  if bCounting then
    self.Time:SetTimeText("", RemainTimeDict)
  end
end

function M:StartCountDownTimer()
  self:AddTimer(M.CountDownInterval, function()
    self:RefreshCountDown()
  end, true, 0, self.CountDownTimerKey)
end

function M:GetFloorList()
  return self.List_Level
end

function M:InitFloorList()
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    DebugPrint("[SeasonAbyss][FloorList] List_Level 无效，层列表无法初始化（检查蓝图是否改名为 List_Level）")
    return
  end
  FloorList:ClearListItems()
  if FloorList.ScrollToTop then
    FloorList:ScrollToTop()
  end
  self.FloorItemContents = {}
  self.SelectedContent = nil
  self.SelectedIndex = nil
  self:ApplyFloorListNavigationLimit()
end

function M:ChangeTabType(TabType, Floor, bPlaySwitchSound)
  TabType = TabType or M.TabType.Material
  if bPlaySwitchSound and TabType ~= self.CurTabType then
    AudioManager(self):PlayUISound(self, "event:/ui/common/special_content_01_click", nil, nil)
  end
  self.CurTabType = TabType
  LastSelectedTabType = TabType
  if self.Title_Level then
    self.Title_Level:SetText(self:GetTitleText(TabType))
  end
  if self.SwitchTab then
    self.SwitchTab:SetIsOn(TabType == M.TabType.Rank, self.bTabInited == true)
  end
  self.bTabInited = true
  self:RefreshBackground(TabType)
  self:RefreshTabInfo(TabType)
  if 2 == self.CurSubTabId then
    self:RefreshInfoDesc()
  end
  self:RefreshFloorList(Floor or LastSelectedFloorByTab[TabType])
  self:RefreshJumpFloorBtn()
  self:RefreshSquadPresetForCurDungeon()
  self:RefreshRankGroupTips()
  if self.OnTabTypeSwitchedForGamepad then
    self:OnTabTypeSwitchedForGamepad()
  end
end

function M:IsTabLocked(TabType)
  return false
end

function M:RefreshBackground(TabType)
  if not self.WS_BG then
    return
  end
  local Index = M.BgSwitchIndex[TabType]
  if nil == Index then
    return
  end
  self.WS_BG:SetActiveWidgetIndex(Index)
end

function M:OnClickSwitchTab(TabType)
  local NextTab = TabType == M.TabType.Material and M.TabType.Rank or M.TabType.Material
  self:ChangeTabType(NextTab, nil, true)
end

function M:GetFloorCfgList(TabType)
  local Result = {}
  local FloorTable = DataMgr.RiftFloor
  if not FloorTable then
    return Result
  end
  local SeasonId = DNASeasonTierCommon.GetSeasonId(GWorld:GetAvatar())
  if not SeasonId then
    return Result
  end
  for _, Cfg in pairs(FloorTable) do
    if Cfg.SeasonID == SeasonId and Cfg.FloorType == TabType then
      table_insert(Result, Cfg)
    end
  end
  table_sort(Result, function(A, B)
    return (A.Floor or 0) < (B.Floor or 0)
  end)
  return Result
end

function M:GetSeasonDungeonData()
  local Avatar = GWorld:GetAvatar()
  local Season = Avatar and Avatar.DNASeason
  return Season and Season.Dungeon
end

function M:GetUnlockBaselineKey()
  local Season = self:GetCurSeasonCfg()
  return Season and Season.DNASeasonId or 0
end

function M:GetUnlockedFloorNum()
  local SeasonDungeon = self:GetSeasonDungeonData()
  if SeasonDungeon and SeasonDungeon.GetRiftUnlockFloor then
    return SeasonDungeon:GetRiftUnlockFloor() or 0
  end
  return 0
end

function M:GetPassedFloorNum()
  local SeasonDungeon = self:GetSeasonDungeonData()
  return SeasonDungeon and SeasonDungeon.RiftPassedFloor or 0
end

function M:IsFloorPassed(Cfg)
  if not Cfg then
    return false
  end
  if Cfg.FloorType == M.TabType.Material then
    return (Cfg.Floor or 0) <= self:GetPassedFloorNum()
  end
  return false
end

M.JumpTipKey = "Raid_Season_Floor_JumpTips"
M.JumpTipEnabled = false
M.UnlockTierTextSeparator = "、"

function M:GetFloorUnlockTierText(Cfg)
  if type(Cfg) ~= "table" then
    return nil
  end
  local TierIds = Cfg.UnlockTierId or Cfg.UnlockTierld
  if nil == TierIds then
    return nil
  end
  local TextList = {}
  if type(TierIds) == "table" then
    for _, TierId in ipairs(TierIds) do
      local Text = DNASeasonTierCommon.GetTierDisplayName(TierId)
      if Text then
        table_insert(TextList, Text)
      end
    end
  else
    local Text = DNASeasonTierCommon.GetTierDisplayName(TierIds)
    if Text then
      TextList[1] = Text
    end
  end
  if 0 == #TextList then
    return nil
  end
  return table_concat(TextList, M.UnlockTierTextSeparator)
end

function M:IsFloorTierFloor(Cfg)
  return type(Cfg) == "table" and (Cfg.UnlockTierId ~= nil or nil ~= Cfg.UnlockTierld)
end

function M:GetMaxUnlockedFloorId()
  local UnlockedNum = self:GetUnlockedFloorNum()
  if UnlockedNum <= 0 then
    return nil
  end
  for _, Cfg in ipairs(self.FloorCfgList or {}) do
    if (Cfg.Floor or 0) == UnlockedNum then
      return Cfg.FloorID
    end
  end
  return nil
end

function M:GetSkippedFloorNum()
  if self.CurTabType ~= M.TabType.Material then
    return 0
  end
  local Skipped = self:GetUnlockedFloorNum() - self:GetPassedFloorNum() - 1
  return Skipped > 0 and Skipped or 0
end

function M:GetFloorJumpTipText(Cfg)
  if not M.JumpTipEnabled then
    return nil
  end
  if not Cfg or (Cfg.Floor or 0) ~= self:GetUnlockedFloorNum() then
    return nil
  end
  if self:GetSkippedFloorNum() <= 0 then
    return nil
  end
  return GText(M.JumpTipKey)
end

function M:InitJumpFloorBtn()
  local Btn = self.Btn_JumpFloor
  if not IsValid(Btn) then
    DebugPrint("[SeasonAbyss] 蓝图无 Btn_JumpFloor，跳层功能不可用")
    return
  end
  if type(Btn.Init) == "function" then
    Btn:Init(self, function()
      self:OnClickJumpFloor()
    end)
    self.bJumpBtnBoundByInit = true
  elseif Btn.BindEventOnClicked then
    Btn:BindEventOnClicked(self, self.OnClickJumpFloor)
    self.bJumpBtnBoundByApi = true
  elseif Btn.OnClicked then
    Btn.OnClicked:Add(self, self.OnClickJumpFloor)
  end
  self:RefreshJumpFloorBtnText()
  self:RefreshJumpFloorBtn()
end

function M:RefreshJumpFloorBtnText(TargetFloorId)
  if not IsValid(self.Btn_JumpFloor) then
    return
  end
  TargetFloorId = TargetFloorId or self:GetMaxUnlockedFloorId()
  local Cfg = TargetFloorId and DataMgr.RiftFloor[TargetFloorId]
  local FloorNum = Cfg and Cfg.Floor or self:GetUnlockedFloorNum()
  if not FloorNum or FloorNum <= 0 then
    DebugPrint("[SeasonAbyss] 跳层按钮文案跳过：解锁层数无效", tostring(FloorNum))
    return
  end
  if self.Btn_JumpFloor.SetFloorNum then
    self.Btn_JumpFloor:SetFloorNum(FloorNum)
    return
  end
  local Text_Button = self.Btn_JumpFloor.Text_Button
  if not IsValid(Text_Button) then
    return
  end
  Text_Button:SetText(string_format(GText(M.JumpFloorTextKey), FloorNum))
end

function M:RefreshJumpFloorBtn()
  local Btn = self.Btn_JumpFloor
  if not IsValid(Btn) then
    return
  end
  local bMaterial = self.CurTabType ~= M.TabType.Rank
  local TargetFloorId = bMaterial and self:GetMaxUnlockedFloorId() or nil
  local bShow = nil ~= TargetFloorId and self.CurSelectedFloorId ~= TargetFloorId
  Btn:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  if bShow then
    self:RefreshJumpFloorBtnText(TargetFloorId)
  else
    self:StopJumpFloorLongPress()
  end
end

function M:CanTriggerJumpFloor()
  if self.CurTabType == M.TabType.Rank then
    return false
  end
  if not IsValid(self.Btn_JumpFloor) then
    return false
  end
  if self.Btn_JumpFloor:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  return self:GetMaxUnlockedFloorId() ~= nil
end

function M:StartJumpFloorLongPress(bPCKey)
  if self.bJumpFloorLongPressActive then
    return
  end
  if not self:CanTriggerJumpFloor() then
    if not self.bJumpFloorBlockedLogged then
      self.bJumpFloorBlockedLogged = true
      local Btn = self.Btn_JumpFloor
      DebugPrint("[SeasonAbyss] 长按跳层未启动：TabType:", self.CurTabType, "BtnValid:", IsValid(Btn), "BtnVisible:", IsValid(Btn) and Btn:GetVisibility() or "nil", "TargetFloor:", self:GetMaxUnlockedFloorId())
    end
    return
  end
  self.bJumpFloorBlockedLogged = false
  self.bJumpFloorLongPressActive = true
  self.bJumpFloorLongPressFired = false
  self.bJumpFloorLongPressByPCKey = true == bPCKey
  if not self.bJumpFloorLongPressByPCKey and IsValid(self.Btn_JumpFloor) and self.Btn_JumpFloor.StartGamepadLongPress then
    self.Btn_JumpFloor:StartGamepadLongPress()
  end
  local Interval = M.JumpFloorLongPressInterval
  DebugPrint("[SeasonAbyss] 长按跳层启动 byPC:", self.bJumpFloorLongPressByPCKey, "Interval:", Interval)
  self:AddTimer(Interval, function()
    if not IsValid(self) then
      return
    end
    self.bJumpFloorLongPressFired = true
    self.bGamepadJumpFloorFired = true
    if IsValid(self.Btn_JumpFloor) and self.Btn_JumpFloor.StopGamepadLongPress then
      self.Btn_JumpFloor:StopGamepadLongPress()
    end
    DebugPrint("[SeasonAbyss] 长按跳层到达阈值，执行跳层")
    self:OnClickJumpFloor()
  end, false, 0, M.JumpFloorLongPressTimerKey, true)
end

function M:StopJumpFloorLongPress()
  self:RemoveTimer(M.JumpFloorLongPressTimerKey)
  if not self.bJumpFloorLongPressFired and not self.bJumpFloorLongPressByPCKey and IsValid(self.Btn_JumpFloor) and self.Btn_JumpFloor.StopGamepadLongPress then
    self.Btn_JumpFloor:StopGamepadLongPress()
  end
  self.bJumpFloorLongPressActive = false
  self.bJumpFloorLongPressFired = false
  self.bJumpFloorLongPressByPCKey = false
end

function M:OnClickJumpFloor(_)
  local TargetFloorId = self:GetMaxUnlockedFloorId()
  if not TargetFloorId then
    DebugPrint("[SeasonAbyss] 跳转无目标：最高已解锁层不在当前页签配置里 UnlockedNum:", self:GetUnlockedFloorNum(), "TabType:", self.CurTabType)
    return
  end
  AudioManager(self):PlayUISound(self, ClickMidSound, nil, nil)
  self:SelectFloorItem(TargetFloorId, true, true)
  if UIUtils.IsGamepadInput() and self.FocusSelectedFloor then
    self:FocusSelectedFloor()
  end
  if self.ReturnToLayerListAfterFloorChange then
    self:ReturnToLayerListAfterFloorChange()
  end
end

function M:RefreshFloorList(Floor)
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    DebugPrint("[SeasonAbyss][FloorList] RefreshFloorList 退出：List_Level 无效")
    return
  end
  FloorList:ClearListItems()
  self.FloorItemContents = {}
  self.SelectedContent = nil
  self.SelectedIndex = nil
  local UnlockedNum = self:GetUnlockedFloorNum()
  self.FloorCfgList = {}
  for _, Cfg in ipairs(self:GetFloorCfgList(self.CurTabType)) do
    if UnlockedNum >= (Cfg.Floor or 0) then
      table_insert(self.FloorCfgList, Cfg)
    end
  end
  if 0 == #self.FloorCfgList then
    DebugPrint("[SeasonAbyss][FloorList] 已解锁层为空，检查 RiftFloor 配置与解锁进度 UnlockedNum:", UnlockedNum)
  end
  local TargetFloorId
  for Index, Cfg in ipairs(self.FloorCfgList) do
    local FloorNum = Cfg.Floor or 0
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.FloorId = Cfg.FloorID
    Content.Floor = FloorNum
    Content.bPassed = self:IsFloorPassed(Cfg)
    Content.TierText = self:GetFloorUnlockTierText(Cfg)
    Content.bTierFloor = self:IsFloorTierFloor(Cfg)
    Content.JumpTipText = self:GetFloorJumpTipText(Cfg)
    Content.bSelected = false
    Content.bForceSelectAnim = false
    Content.Index = Index - 1
    Content.Parent = self
    FloorList:AddItem(Content)
    self.FloorItemContents[Index] = Content
    if Floor and FloorNum == Floor then
      TargetFloorId = Cfg.FloorID
    end
  end
  LastShownUnlockFloorBySeason[self:GetUnlockBaselineKey()] = UnlockedNum
  TargetFloorId = TargetFloorId or self:GetDefaultFloorId()
  if TargetFloorId then
    local PreIndex = self:GetFloorIndexById(TargetFloorId)
    if PreIndex and FloorList.SetScrollOffset then
      self.bPrePositioning = true
      FloorList:SetScrollOffset(PreIndex)
      self.bPrePositioning = false
    end
  end
  self:SelectFloorItem(TargetFloorId, true, true)
  self:RefreshScrollArrowDeferred()
end

function M:OnShow(ShowTag)
  M.Super.OnShow(self, ShowTag)
  self:RefreshTempBagWarning()
  self:RefreshSeasonBagReddot()
  self:RestoreMouseCursor()
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
  self.bGamepadUpPressed = false
  self.bGamepadYPressed = false
  self.bGamepadJumpFloorFired = false
  self.PressedKeys = nil
  self.bTeamMenuPressed = false
  self:StopJumpFloorLongPress()
  local LastUnlockedNum = LastShownUnlockFloorBySeason[self:GetUnlockBaselineKey()]
  if nil ~= LastUnlockedNum and self:GetUnlockedFloorNum() ~= LastUnlockedNum then
    self:RefreshFloorList()
  end
  if self.SelectedContent then
    self:ScrollFloorItemIntoView(self.SelectedContent)
  end
  self:RefreshSeasonBagEntranceKey(self.CurInputDeviceType == ECommonInputType.Gamepad)
  self.bTeamMenuPressed = false
  if self.RestoreGamepadFocusOnShow then
    self:RestoreGamepadFocusOnShow()
  end
end

function M:OnSystemUIUnLoad(UIName)
  if not IsValid(self) or self.IsBeginToClose or self.IsMarkToRemove then
    return
  end
  if "DNASeasonBag" == UIName then
    self:RefreshSeasonBagReddot()
    return
  end
  if "ChatMain" ~= UIName then
    return
  end
  if self.RestoreFocusAfterChat then
    self:RestoreFocusAfterChat()
  end
end

function M:GetDefaultFloorId()
  local UnlockedNum = self:GetUnlockedFloorNum()
  local DefaultFloorId
  for _, Cfg in ipairs(self.FloorCfgList or {}) do
    if UnlockedNum >= (Cfg.Floor or 0) then
      DefaultFloorId = Cfg.FloorID
    end
  end
  return DefaultFloorId
end

function M:GetFloorIndexById(FloorId)
  if nil == FloorId then
    return nil
  end
  for Index, Cfg in ipairs(self.FloorCfgList or {}) do
    if Cfg.FloorID == FloorId then
      return Index - 1
    end
  end
  return nil
end

function M:GetFloorEntryByContent(Content)
  if not Content or Content.Index == nil then
    return nil
  end
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    return nil
  end
  local GetEntry = UE4.URuntimeCommonFunctionLibrary and UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem
  if not GetEntry then
    return nil
  end
  local Entry = GetEntry(FloorList, Content.Index)
  if IsValid(Entry) and Entry.FloorContent == Content then
    return Entry
  end
  return nil
end

function M:SelectFloorItem(FloorId, bScrollTo, bPlaySelectAnim)
  local Cfg = FloorId and DataMgr.RiftFloor[FloorId]
  if not Cfg then
    DebugPrint(string_format("[RiftDetail] SelectFloorItem 退出：RiftFloor[%s] 不存在", tostring(FloorId)))
    return false
  end
  local Index = self:GetFloorIndexById(FloorId)
  if nil == Index then
    DebugPrint(string_format("[RiftDetail] SelectFloorItem 退出：配表层里找不到 FloorId=%s（层数=%d）", tostring(FloorId), #(self.FloorCfgList or {})))
    return false
  end
  local Content = (self.FloorItemContents or {})[Index + 1]
  if not Content then
    DebugPrint(string_format("[RiftDetail] SelectFloorItem 退出：Content 缺失 FloorId=%s（下标=%d）", tostring(FloorId), Index))
    return false
  end
  self:ResetFloorItemsState(Content)
  local PrevContent = self.SelectedContent
  if PrevContent and PrevContent ~= Content then
    PrevContent.bSelected = false
  end
  Content.bSelected = true
  Content.bForceSelectAnim = true == bPlaySelectAnim
  self.SelectedContent = Content
  self.SelectedIndex = Index
  local Entry = self:GetFloorEntryByContent(Content)
  if IsValid(Entry) then
    Entry:SetSelect(true, bPlaySelectAnim)
  end
  self.CurFloorId = FloorId
  self.CurFloorCfg = Cfg
  self.CurSelectedFloorId = FloorId
  self.CurSelectedDungeonId = self:GetFloorRepresentDungeonId(Cfg)
  if bScrollTo then
    local FloorList = self:GetFloorList()
    if IsValid(FloorList) then
      self:ScrollFloorItemIntoView(Content)
    end
  end
  if self.CurTabType then
    LastSelectedFloorByTab[self.CurTabType] = Cfg.Floor
  end
  self:RefreshDetailInfo(Cfg)
  self:RefreshJumpFloorBtn()
  return true
end

function M:ScrollFloorItemIntoView(Content)
  self:RemoveTimer(M.FloorScrollTimerKey)
  self.ScrollFloorRetryIndex = 0
  self:ScheduleFloorScrollRetry(Content)
end

function M:ScheduleFloorScrollRetry(Content)
  local Delays = M.FloorScrollRetryDelays
  local Index = (self.ScrollFloorRetryIndex or 0) + 1
  self.ScrollFloorRetryIndex = Index
  local Delay = Delays[Index]
  if not Delay then
    return
  end
  self:RemoveTimer(M.FloorScrollTimerKey)
  self:AddTimer(Delay, function()
    self:TryScrollFloorItemIntoView(Content, Index >= #Delays)
  end, false, 0, M.FloorScrollTimerKey)
end

function M:GetFloorListCapacity(FloorList, VisibleCount)
  local Capacity = VisibleCount or 0
  if not IsValid(FloorList) or not FloorList.GetDisplayedEntryWidgets then
    return math.max(1, Capacity)
  end
  local EntryGeom
  for _, Entry in pairs(FloorList:GetDisplayedEntryWidgets()) do
    if IsValid(Entry) and Entry.GetCachedGeometry then
      EntryGeom = Entry:GetCachedGeometry()
    end
  end
  if EntryGeom and FloorList.GetTickSpaceGeometry then
    local ListGeom = FloorList:GetTickSpaceGeometry()
    if ListGeom then
      local ListHeight = UE4.USlateBlueprintLibrary.GetLocalSize(ListGeom).Y
      local EntryHeight = UE4.USlateBlueprintLibrary.GetLocalSize(EntryGeom).Y
      if ListHeight and EntryHeight and ListHeight > 0 and EntryHeight > 0 then
        Capacity = ListHeight / EntryHeight
      end
    end
  end
  return math.max(1, Capacity)
end

function M:TryScrollFloorItemIntoView(Content, bLastTry)
  if not (IsValid(self) and Content) or self.SelectedContent ~= Content then
    return
  end
  if self:IsFloorListScrolling() then
    return
  end
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    return
  end
  local Contents = self.FloorItemContents or {}
  local Displayed = FloorList.GetDisplayedEntryWidgets and FloorList:GetDisplayedEntryWidgets() or nil
  local VisibleCount = Displayed and Displayed:Length() or 0
  local bLayoutReady = VisibleCount > 0 and (VisibleCount >= 2 or #Contents <= 2)
  if not bLayoutReady then
    if bLastTry then
      if FloorList.ScrollIndexIntoView then
        FloorList:ScrollIndexIntoView(Content.Index)
      end
      self:RefreshScrollArrow()
      return
    end
    self:ScheduleFloorScrollRetry(Content)
    return
  end
  local Capacity = self:GetFloorListCapacity(FloorList, VisibleCount)
  local Offset = FloorList.GetScrollOffset and (FloorList:GetScrollOffset() or 0) or 0
  local Target = Offset
  if Offset > Content.Index then
    Target = Content.Index
  elseif Content.Index > Offset + Capacity - 1 then
    Target = Content.Index - Capacity + 1
  end
  local MaxOffset = math.max(0, #Contents - Capacity)
  Target = math.max(0, math.min(Target, MaxOffset))
  if math.abs(Target - Offset) > 0.01 and FloorList.SetScrollOffset then
    FloorList:SetScrollOffset(Target)
    self:RefreshScrollArrow()
  end
end

function M:ResetFloorItemsState(KeepContent)
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) or not FloorList.GetDisplayedEntryWidgets then
    return
  end
  for _, Item in pairs(FloorList:GetDisplayedEntryWidgets() or {}) do
    if IsValid(Item) and Item.FloorContent ~= KeepContent and Item.ResetStateAnim then
      Item:ResetStateAnim()
    end
  end
end

function M:OnClickFloorItem(FloorId)
  self:PlayFloorClickSound(FloorId)
  self:SelectFloorItem(FloorId, false)
end

function M:PlayFloorClickSound(FloorId)
  if FloorId == self.CurSelectedFloorId then
    return
  end
  local Frame = UE4.UKismetSystemLibrary.GetFrameCount()
  if self.LastFloorClickSoundFrame == Frame and self.LastFloorClickSoundId == FloorId then
    return
  end
  self.LastFloorClickSoundFrame = Frame
  self.LastFloorClickSoundId = FloorId
  AudioManager(self):PlayUISound(self, ClickMidSound, nil, nil)
end

function M:OnFloorFocused(FloorId)
  if not FloorId or not UIUtils.IsGamepadInput() then
    return
  end
  if self.CurSelectedFloorId == FloorId then
    return
  end
  self:SelectFloorItem(FloorId, false)
end

function M:ApplyFloorListNavigationLimit()
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    return
  end
  if FloorList.SetIsLimitNavigationInside then
    FloorList:SetIsLimitNavigationInside(true)
  end
  if FloorList.SetNavigationRuleBase then
    FloorList:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
    FloorList:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
    FloorList:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
    FloorList:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
end

function M:ClearFloorListNavigationLimit()
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    return
  end
  if FloorList.SetIsLimitNavigationInside then
    FloorList:SetIsLimitNavigationInside(false)
  end
  if FloorList.SetNavigationRuleBase then
    FloorList:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
    FloorList:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
  end
end

function M:OnFloorListItemClicked(Content)
  if not Content then
    return
  end
  self:PlayFloorClickSound(Content.FloorId)
  if self.CurSelectedFloorId == Content.FloorId then
    return
  end
  local bPcPlatform = self.IsPcPlatform and self:IsPcPlatform() or false
  self:SelectFloorItem(Content.FloorId, false, not bPcPlatform)
end

function M:RefreshScrollArrow()
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) then
    return
  end
  local CurrentOffset = FloorList:GetScrollOffset() or 0
  local TotalCount = #(self.FloorItemContents or {})
  local Displayed = FloorList.GetDisplayedEntryWidgets and FloorList:GetDisplayedEntryWidgets() or nil
  local VisibleCount = Displayed and Displayed:Length() or 0
  local EndOffset = math.max(0, TotalCount - self:GetFloorListCapacity(FloorList, VisibleCount))
  local bAtTop = CurrentOffset <= M.ScrollEpsilon
  local bAtBottom = EndOffset <= M.ScrollEpsilon or CurrentOffset >= EndOffset - M.ScrollEpsilon
  if self.List_ArrowTop then
    self.List_ArrowTop:SetVisibility(bAtTop and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.List_ArrowBottom then
    self.List_ArrowBottom:SetVisibility(bAtBottom and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
end

function M:RefreshScrollArrowDeferred()
  self:RemoveTimer(M.FloorArrowTimerKey)
  self:AddTimer(M.FloorScrollDelay, function()
    if not IsValid(self) then
      return
    end
    self:RefreshScrollArrow()
  end, false, 0, M.FloorArrowTimerKey)
end

function M:InitDetailPanel()
  if self.Panel_Info then
    self.Panel_Info:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  local FloorList = self:GetFloorList()
  if IsValid(FloorList) and FloorList.OnListViewScrolled then
    FloorList.OnListViewScrolled:Add(self, self.OnFloorListScrolled)
  end
  if IsValid(FloorList) and FloorList.BP_OnItemClicked then
    FloorList.BP_OnItemClicked:Add(self, self.OnFloorListItemClicked)
  end
  if self.Btn_Monster then
    self.Btn_Monster:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Btn_Ranking then
    self.Btn_Ranking:TryOverrideSoundFunc(MuteDefaultClickSound)
    self.Btn_Ranking:BindEventOnClicked(self, self.OnClickRanking)
  end
  self:InitTabInfo()
end

function M:InitTabInfo()
  if not self.Tab_Info then
    return
  end
  self.Tab_Info:BindEventOnTabSelected(self, self.OnSubTabChanged)
end

function M:GetVisibleTabDefs(TabType)
  local Hidden = M.TabIdHiddenByTabType[TabType or M.TabType.Material] or {}
  local Result = {}
  for _, Def in ipairs(M.TabInfoDefs) do
    if not Hidden[Def.TabId] then
      Result[#Result + 1] = Def
    end
  end
  return Result
end

function M:RefreshTabInfo(TabType)
  if not self.Tab_Info then
    DebugPrint("[RiftDetail] RefreshTabInfo 跳过：Tab_Info 为 nil（蓝图控件名不一致或没勾 Is Variable）")
    return
  end
  local Defs = self:GetVisibleTabDefs(TabType)
  local Tabs, Ids = {}, {}
  for Index, Def in ipairs(Defs) do
    Tabs[Index] = {
      Text = GText(Def.TextKey or ""),
      TabId = Def.TabId
    }
    Ids[Index] = tostring(Def.TabId)
  end
  local Sign = #Ids > 0 and table_concat(Ids, "_") or "none"
  if Sign == self.TabInfoSign then
    return
  end
  self.TabInfoSign = Sign
  self.bRefreshingTabInfo = true
  if self.bTabInfoInited then
    self.Tab_Info:UpdateTabs(Tabs)
  else
    local Config = {
      LeftKey = M.TabInfoBaseConfig.LeftKey,
      RightKey = M.TabInfoBaseConfig.RightKey,
      ChildWidgetBPPath = M.TabInfoBaseConfig.ChildWidgetBPPath,
      SoundFunc = MuteDefaultClickSound,
      Tabs = Tabs
    }
    self.Tab_Info:Init(Config)
    self.Tab_Info:BindEventOnTabSelected(self, self.OnSubTabChanged)
    self.bTabInfoInited = true
  end
  self.Tab_Info:SelectTab(1)
  self.bRefreshingTabInfo = false
  if 1 == #Tabs and IsValid(self.Tab_Info) then
    self.Tab_Info:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    if IsValid(self.Tab_Info.Key_Left) then
      self.Tab_Info.Key_Left:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if IsValid(self.Tab_Info.Key_Right) then
      self.Tab_Info.Key_Right:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  local bCurVisible = false
  for _, Def in ipairs(Defs) do
    if Def.TabId == self.CurSubTabId then
      bCurVisible = true
      break
    end
  end
  if not bCurVisible then
    self:ApplySubTab(Defs[1] and Defs[1].TabId or nil)
  end
end

function M:OnSubTabChanged(TabWidget)
  if not TabWidget then
    DebugPrint("[RiftDetail] OnSubTabChanged 收到 nil，跳过")
    return
  end
  local TabId = TabWidget.Info and TabWidget.Info.TabId or TabWidget.Idx or 1
  if not self.bRefreshingTabInfo and TabId ~= self.CurSubTabId then
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_sort_tab", nil, nil)
  end
  self:ApplySubTab(TabId)
end

function M:ApplySubTab(TabId)
  self.CurSubTabId = TabId
  if self.Group_LevelInfo then
    self.Group_LevelInfo:SetVisibility(1 == TabId and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if self.Group_RewardInfo then
    self.Group_RewardInfo:SetVisibility(3 == TabId and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
    if 3 == TabId then
      self:RequestFillRewardEmptyContent()
    end
  end
  if self.Group_InfoDesc then
    local bInfoDesc = 2 == TabId
    self.Group_InfoDesc:SetVisibility(bInfoDesc and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
    if bInfoDesc then
      self:RefreshInfoDesc()
    end
  end
  if self.Group_MonsterInfo then
    self.Group_MonsterInfo:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self:RefreshChatEntryCache()
  if self.OnDetailTabChangedForGamepad then
    self:OnDetailTabChangedForGamepad()
  end
end

function M:RefreshInfoDesc()
  if not self.List_Info then
    DebugPrint("[RiftDetail] RefreshInfoDesc 跳过：List_Info 为 nil（蓝图控件名不一致或没勾 Is Variable）")
    return
  end
  local TabType = self.CurTabType or M.TabType.Material
  local Key = M.TabInfoDescKeyByTabType[TabType]
  if not Key then
    DebugPrint(string_format("[RiftDetail] RefreshInfoDesc 跳过：类型 %s 没有配置文案 key", tostring(TabType)))
    return
  end
  local Text = GText(Key)
  if nil == Text or "" == Text then
    DebugPrint(string_format("[RiftDetail] 关卡信息文案未配置或未导出，直接显示 key：%s", Key))
    Text = Key
  end
  if self.InfoDescText == Text and self:SafeNumItems(self.List_Info) > 0 then
    return
  end
  self.List_Info:ClearListItems()
  self.InfoDescText = Text
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.DetailDesc = Text
  self.List_Info:AddItem(Content)
end

function M:RefreshChatEntryCache()
  local Tab = self.Tab
  local GroupChat = IsValid(Tab) and Tab.Group_Chat or nil
  if not IsValid(GroupChat) then
    return
  end
  local Chat = GroupChat:GetChildAt(0)
  if Chat and Chat.NotInvalidationBoxCacheForAWhile then
    Chat:NotInvalidationBoxCacheForAWhile(self)
  end
end

function M:RefreshDetailInfo(Cfg)
  if not Cfg then
    DebugPrint("[RiftDetail] RefreshDetailInfo 收到 Cfg=nil，直接返回")
    return
  end
  self:RefreshFloorInfo(Cfg)
  self:RefreshTrialList(Cfg)
  self:RefreshRewardList(Cfg)
end

function M:FormatSeconds(Sec)
  Sec = math.max(0, math.floor(tonumber(Sec) or 0))
  return string_format("%02d:%02d", math.floor(Sec / 60), Sec % 60)
end

function M:SafeNumItems(List)
  if not IsValid(List) then
    return -1
  end
  local Ok, Num = pcall(function()
    return List:GetNumItems()
  end)
  if Ok and type(Num) == "number" then
    return Num
  end
  Ok, Num = pcall(function()
    return #List:GetListItems()
  end)
  if Ok and type(Num) == "number" then
    return Num
  end
  return -1
end

function M:FindFirstTextBlock(Widget, Depth)
  if not IsValid(Widget) or (Depth or 0) > 5 then
    return nil
  end
  if Widget.SetText and Widget.GetText then
    return Widget
  end
  if Widget.GetChildrenCount and Widget.GetChildAt then
    for i = 0, Widget:GetChildrenCount() - 1 do
      local Found = self:FindFirstTextBlock(Widget:GetChildAt(i), (Depth or 0) + 1)
      if Found then
        return Found
      end
    end
  end
  if Widget.WidgetTree and Widget.WidgetTree.RootWidget then
    return self:FindFirstTextBlock(Widget.WidgetTree.RootWidget, (Depth or 0) + 1)
  end
  return nil
end

function M:RefreshFloorInfo(Cfg)
  if IsValid(self.Panel_Floor) then
    self.Panel_Floor:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  local TextWidget = self.Text_Floor
  if not IsValid(TextWidget) and IsValid(self.Panel_Floor) then
    TextWidget = self:FindFirstTextBlock(self.Panel_Floor)
  end
  if IsValid(TextWidget) then
    local FloorKeyText = GText(M.FloorTitleKey)
    TextWidget:SetText(string_format(FloorKeyText, Cfg.Floor or 0))
  end
end

function M:BuildTrialContent(Title, DetailTitle, DetailDesc, Icon)
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Title = Title
  Content.DetailTitle = DetailTitle
  Content.DetailDesc = DetailDesc
  Content.Icon = Icon
  return Content
end

function M:NormalizeIconPath(Path)
  if type(Path) ~= "string" or "" == Path then
    return nil
  end
  local Inner = string.match(Path, "'([^']+)'")
  return Inner or Path
end

function M:FillTrialListByChallenge(Cfg)
  local Ids = Cfg and Cfg.ChallengeId
  if type(Ids) ~= "table" or #Ids <= 0 then
    return 0
  end
  local Added = 0
  for Index, ChallengeId in ipairs(Ids) do
    local Conf = DataMgr.RiftChallenge[ChallengeId]
    if not Conf then
      DebugPrint(string_format("[RiftDetail] [试炼] RiftChallenge 缺行 ChallengeId=%s", tostring(ChallengeId)))
    else
      local Title = GText(Conf.Title or "")
      local DetailTitle = GText(Conf.DetailTitle or "")
      local DetailDesc = GText(Conf.DetailDesc or "")
      local TitleTime = tonumber(Conf.Param1) or 0
      if string.find(DetailTitle, "%%s", 1, false) then
        if TitleTime <= 0 then
          DebugPrint(string_format("[RiftDetail] [试炼] %s 未配 Param1，按 0 秒显示", tostring(ChallengeId)))
        end
        local TitleSeconds = math.max(0, math.floor(TitleTime))
        DetailTitle = string_format(DetailTitle, tostring(TitleSeconds))
      end
      local ParamTime = self:FormatSeconds(tonumber(Conf.Param1) or 0)
      if string.find(DetailDesc, "%%s", 1, false) then
        DetailDesc = string_format(DetailDesc, ParamTime)
      end
      local Icon = self:NormalizeIconPath(Conf.Icon)
      local Content = self:BuildTrialContent(Title, DetailTitle, DetailDesc, Icon)
      self.List_Trial:AddItem(Content)
      Added = Added + 1
    end
  end
  return Added
end

function M:RefreshTrialList(Cfg)
  if not self.List_Trial then
    DebugPrint("[RiftDetail] RefreshTrialList 直接返回：List_Trial 为 nil（蓝图控件名不一致或没勾 Is Variable）")
    return
  end
  self.List_Trial:ClearListItems()
  if self:FillTrialListByChallenge(Cfg) <= 0 then
    DebugPrint(string_format("[RiftDetail] [试炼] 层 %s 未配 ChallengeId，挑战详情留空", tostring(Cfg and Cfg.FloorID)))
  end
end

function M:InitRewardEmptyContent()
  self:EnsureRewardListFillSlot()
  if not IsValid(self.List_Prop) or not self.List_Prop.OnCreateEmptyContent then
    DebugPrint("[RiftReward] 空态回调绑定跳过：List_Prop 无效或委托缺失")
    return
  end
  self.List_Prop.OnCreateEmptyContent:Unbind()
  self.List_Prop.OnCreateEmptyContent:Bind(self, self.CreateRewardEmptyItem)
end

function M:EnsureRewardListFillSlot()
  if not IsValid(self.List_Prop) then
    return
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(self.List_Prop)
  if not Slot then
    return
  end
  local Rule = FSlateChildSize()
  Rule.SizeRule = UE4.ESlateSizeRule.Fill
  Rule.Value = 1
  Slot:SetSize(Rule)
  DebugPrint("[RiftReward] List_Prop 槽位设为 Fill（空态填充需要列表拿到父容器宽）")
end

function M:CreateRewardEmptyItem()
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Id = 0
  Content.IsEmpty = true
  Content.NotInteractive = true
  return Content
end

function M:RequestFillRewardEmptyContent()
  if not (3 == self.CurSubTabId and IsValid(self.List_Prop)) or not self.List_Prop.RequestFillEmptyContent then
    return
  end
  if self.RewardEmptyFilled then
    return
  end
  self:RemoveTimer(M.RewardFillTimerKey)
  self.RewardFillRetryCount = 0
  self:AddTimer(0.001, function()
    self:TryFillRewardEmptyContent()
  end, false, 0, M.RewardFillTimerKey, true)
end

function M:TryFillRewardEmptyContent()
  if not IsValid(self) or 3 ~= self.CurSubTabId or not IsValid(self.List_Prop) then
    return
  end
  local ListSize = UE4.USlateBlueprintLibrary.GetLocalSize(self.List_Prop:GetCachedGeometry())
  if ListSize.X <= 0 then
    local Retry = self.RewardFillRetryCount or 0
    if Retry < M.RewardFillMaxRetry then
      self.RewardFillRetryCount = Retry + 1
      self:AddTimer(M.RewardFillRetryInterval, function()
        self:TryFillRewardEmptyContent()
      end, false, 0, M.RewardFillTimerKey, true)
      return
    end
    DebugPrint(string_format("[RiftReward] 布局未就绪，放弃本次空态填充（已重试 %d 次）", Retry))
    return
  end
  self.RewardFillRetryCount = 0
  self.RewardEmptyFilled = true
  self.List_Prop:RequestFillEmptyContent()
  self:AddTimer(M.RewardFillReadbackDelay, function()
    if not IsValid(self) or not IsValid(self.List_Prop) then
      return
    end
    local ItemCount = self:SafeNumItems(self.List_Prop)
    local RealCount = self.RewardRealItemCount or 0
    if ItemCount <= RealCount then
      self.RewardEmptyFilled = false
      DebugPrint(string_format("[RiftReward] 空态未补出格子：ItemCount=%s RealCount=%s ListWidth=%s", tostring(ItemCount), tostring(RealCount), tostring(UE4.USlateBlueprintLibrary.GetLocalSize(self.List_Prop:GetCachedGeometry()).X)))
      return
    end
    DebugPrint(string_format("[RiftReward] 空态补齐：真实 %s 条 + 空态 %s 格", tostring(RealCount), tostring(ItemCount - RealCount)))
  end, false, 0, M.RewardFillReadbackTimerKey, true)
end

function M:RefreshRewardList(Cfg)
  if not self.List_Prop then
    return
  end
  self.List_Prop:ClearListItems()
  local RewardId = Cfg.PassReward
  local RealCount = 0
  if RewardId and DataMgr.Reward[RewardId] then
    local RewardList = RewardUtils:GetRewardViewInfoById(RewardId)
    RewardUtils:SortByRarity(RewardList)
    for _, ItemData in ipairs(RewardList) do
      local Content = NewObject(UIUtils.GetCommonItemContentClass())
      Content.Id = ItemData.Id
      Content.Icon = ItemUtils.GetItemIconPath(ItemData.Id, ItemData.Type)
      Content.ParentWidget = self
      Content.ItemType = ItemData.Type
      Content.Rarity = ItemData.Rarity or 1
      Content.IsShowDetails = true
      if ItemData.Quantity then
        Content.Count = ItemData.Quantity[1]
        Content.MaxCount = ItemData.Quantity[2] or nil
      end
      self.List_Prop:AddItem(Content)
      RealCount = RealCount + 1
    end
  end
  self.RewardRealItemCount = RealCount
  self.RewardEmptyFilled = false
  self:RequestFillRewardEmptyContent()
end

function M:OnFloorListScrolled(OffsetInItems, DistanceRemaining)
  self:RefreshScrollArrow()
  if self.bPrePositioning then
    return
  end
  self:MarkFloorListScrolling()
end

function M:MarkFloorListScrolling()
  local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
  self.FloorListScrollEndTime = Now + M.FloorScrollHoverWindow
  self:RemoveTimer(M.FloorHoverTimerKey)
  self:AddTimer(M.FloorScrollHoverWindow + 0.02, function()
    if not IsValid(self) then
      return
    end
    self.FloorListScrollEndTime = nil
    self:RefreshFloorHoverAfterScroll()
  end, false, 0, M.FloorHoverTimerKey)
end

function M:IsFloorListScrolling()
  local EndTime = self.FloorListScrollEndTime
  if not EndTime then
    return false
  end
  local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
  return EndTime > Now
end

function M:RefreshFloorHoverAfterScroll()
  local FloorList = self:GetFloorList()
  if not IsValid(FloorList) or not FloorList.GetDisplayedEntryWidgets then
    return
  end
  local MousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  for _, Entry in pairs(FloorList:GetDisplayedEntryWidgets() or {}) do
    if IsValid(Entry) and Entry.ApplyHoverStateAfterScroll then
      Entry:ApplyHoverStateAfterScroll(MousePos)
    end
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self.Handle_OnGamePadDown and self:Handle_OnGamePadDown(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  elseif self:HandlePCKeyDown(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local SuperRet = M.Super and M.Super.OnKeyDown and M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
  if nil ~= SuperRet then
    return SuperRet
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self.Handle_OnGamePadPreview and self:Handle_OnGamePadPreview(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local SuperRet = M.Super and M.Super.OnPreviewKeyDown and M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  if nil ~= SuperRet then
    return SuperRet
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self.Handle_OnGamePadUp and self:Handle_OnGamePadUp(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  elseif "X" == InKeyName then
    self:StopJumpFloorLongPress()
  end
  local SuperRet = M.Super and M.Super.OnKeyUp and M.Super.OnKeyUp(self, MyGeometry, InKeyEvent)
  if nil ~= SuperRet then
    return SuperRet
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:HandlePCKeyDown(InKeyName)
  if "Escape" == InKeyName then
    self:OnReturnKeyDown()
    return true
  end
  if "A" == InKeyName then
    if self.Tab_Info then
      self.Tab_Info:TabToLeft()
      return true
    end
    return false
  end
  if "D" == InKeyName then
    if self.Tab_Info then
      self.Tab_Info:TabToRight()
      return true
    end
    return false
  end
  if "I" == InKeyName then
    self:OpenSeasonBag()
    return true
  end
  if "X" == InKeyName then
    self:StartJumpFloorLongPress(true)
    return true
  end
  return false
end

function M:InitTabExtra()
  if not IsValid(self.Tab) then
    DebugPrint("[SeasonAbyss] InitTabExtra: Tab 无效，跳过按键/组队/入口初始化")
    return
  end
  self:SyncTabInputDevice()
  local BottomKeyInfo = self:BuildBottomKeyInfo()
  if self.Tab.UpdateBottomKeyInfo then
    self.Tab:UpdateBottomKeyInfo(BottomKeyInfo)
  end
  self:InitTeamHead()
  self:FixTopRightOrder()
  self:InitSeasonBagEntrance()
end

function M:FixTopRightOrder()
  if not self:IsPcPlatform() then
    self:FixMobileTopRightOrder()
    return
  end
  local Tab = self.Tab
  if not IsValid(Tab) then
    return
  end
  local HB = Tab.HB_RC
  local Entrance = Tab.WBP_Com_Tab_Node_Entrance
  local ResourceBar = Tab.WBP_Com_Tab_ResourceBar
  if not (IsValid(HB) and IsValid(Entrance)) or not IsValid(ResourceBar) then
    DebugPrint("[SeasonAbyss] FixTopRightOrder: 节点无效 HB_RC:", IsValid(HB), "Entrance:", IsValid(Entrance), "ResourceBar:", IsValid(ResourceBar))
    return
  end
  local EntranceIdx = HB:GetChildIndex(Entrance)
  local ResourceIdx = HB:GetChildIndex(ResourceBar)
  if EntranceIdx < 0 or EntranceIdx > ResourceIdx then
    return
  end
  if not HB:RemoveChild(Entrance) then
    DebugPrint("[SeasonAbyss] FixTopRightOrder: RemoveChild 失败，放弃调整")
    return
  end
  local NewSlot = HB:AddChildToHorizontalBox(Entrance)
  if HB:GetChildIndex(Entrance) < 0 then
    DebugPrint("[SeasonAbyss] FixTopRightOrder: AddChildToHorizontalBox 未生效 NewSlot:", nil ~= NewSlot, "，改走 AddChild")
    HB:AddChild(Entrance)
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(Entrance)
  if Slot then
    Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Center)
    Slot:SetPadding(FMargin(10, 0, 0, 0))
  end
end

function M:FixMobileTopRightOrder()
  local Tab = self.Tab
  local Entrance = IsValid(Tab) and Tab.WBP_Com_Tab_Node_Entrance or nil
  local Chat = IsValid(Tab) and Tab.Panel_Chat or nil
  if not IsValid(Entrance) or not IsValid(Chat) then
    return
  end
  local HB = Entrance:GetParent()
  if not IsValid(HB) or Chat:GetParent() ~= HB or not HB.AddChildToHorizontalBox then
    return
  end
  local EntranceIdx = HB:GetChildIndex(Entrance)
  local ChatIdx = HB:GetChildIndex(Chat)
  if EntranceIdx < 0 or ChatIdx < 0 or EntranceIdx > ChatIdx then
    return
  end
  local Right = Tab.Pos_Right
  local bMoveRight = IsValid(Right) and Right:GetParent() == HB and ChatIdx < HB:GetChildIndex(Right)
  if not HB:RemoveChild(Entrance) then
    return
  end
  bMoveRight = bMoveRight and HB:RemoveChild(Right)
  local EntranceSlot = HB:AddChildToHorizontalBox(Entrance)
  if not EntranceSlot then
    HB:AddChild(Entrance)
    EntranceSlot = UE4.UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(Entrance)
  end
  if EntranceSlot then
    EntranceSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Center)
    EntranceSlot:SetPadding(FMargin(0, 0, 10, 0))
  end
  if bMoveRight then
    local RightSlot = HB:AddChildToHorizontalBox(Right)
    if not RightSlot then
      HB:AddChild(Right)
      RightSlot = UE4.UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(Right)
    end
    if RightSlot then
      RightSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Center)
      RightSlot:SetPadding(FMargin(10, 0, 0, 0))
    end
  end
end

function M:SyncTabInputDevice()
  local Tab = self.Tab
  if not IsValid(Tab) or not Tab.RefreshOpInfoByInputDevice then
    return
  end
  local InputType = UIUtils.UtilsGetCurrentInputType()
  if InputType ~= ECommonInputType.MouseAndKeyboard and InputType ~= ECommonInputType.Gamepad then
    return
  end
  if Tab.CurInputDeviceType ~= InputType then
    Tab:RefreshOpInfoByInputDevice(InputType)
  end
end

function M:InitTeamHead()
  local Tab = self.Tab
  if not IsValid(Tab) then
    return
  end
  local IsPc = self:IsPcPlatform()
  local AttachWidget = IsPc and Tab.Group_Team or Tab.Panel_Team
  if not IsValid(AttachWidget) then
    return
  end
  AttachWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if not IsValid(self.TeamHeadUI) then
    if IsPc then
      self.TeamHeadUI = TeamController:OpenHeadUI2(AttachWidget)
    else
      self.TeamHeadUI = TeamController:OpenHeadUI(AttachWidget)
    end
  end
end

function M:InitSeasonBagEntrance()
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  if not IsValid(EntranceNode) or not EntranceNode.AddEntranceWidget then
    return
  end
  EntranceNode:AddEntranceWidget({
    UIConfig = self:IsPcPlatform() and M.SeasonBagEntrancePathP or M.SeasonBagEntrancePathM,
    NameTag = "SeasonBag",
    Index = 1,
    InitCallback = function(_, EntranceWidget)
      self.SeasonBagSoundEntrance = EntranceWidget
      EntranceWidget.ClickSoundPath = ClickMidSound
      local Button = EntranceWidget.EnterButton
      if IsValid(Button) and Button.TryOverrideSoundFunc then
        Button:TryOverrideSoundFunc(MuteDefaultClickSound)
      end
    end,
    ConditionCallback = function()
      return true
    end
  })
  if EntranceNode.SetHostAllowGamePadKey then
    EntranceNode:SetHostAllowGamePadKey(true)
  end
  if EntranceNode.SetMenuKeyAllowed then
    EntranceNode:SetMenuKeyAllowed(false)
  end
  local EntranceWidget = EntranceNode.EntranceWidgetList and EntranceNode.EntranceWidgetList.SeasonBag
  DebugPrint("[SeasonAbyss][BagKey] InitSeasonBagEntrance 完成，入口有效:", IsValid(EntranceWidget), "HostAllow:", EntranceNode.bHostAllowGamePadKey, "有SetGamePadKeyVisible:", IsValid(EntranceWidget) and EntranceWidget.SetGamePadKeyVisible ~= nil or false, "KeyController有效:", IsValid(EntranceWidget) and IsValid(EntranceWidget.Key_Controller) or false)
  self:RefreshSeasonBagEntranceKey(UIUtils.IsGamepadInput())
end

function M:RefreshSeasonBagReddot()
  local Tab = self.Tab
  local EntranceNode = IsValid(Tab) and Tab.WBP_Com_Tab_Node_Entrance or nil
  local EntranceWidget = self.SeasonBagSoundEntrance
  if IsValid(EntranceNode) then
    local EntranceList = EntranceNode.EntranceWidgetList
    local Widget = EntranceList and EntranceList.SeasonBag
    if IsValid(Widget) then
      EntranceWidget = Widget
    end
  end
  if not IsValid(EntranceWidget) or type(EntranceWidget.RefreshTempBagReddot) ~= "function" then
    return
  end
  EntranceWidget:RefreshTempBagReddot(DNASeasonUtils.IsTempBackpackHasItem())
end

function M:RefreshSeasonBagEntranceKey(bGamepad)
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  if not IsValid(EntranceNode) then
    return
  end
  local EntranceWidget = EntranceNode.EntranceWidgetList and EntranceNode.EntranceWidgetList.SeasonBag
  if not IsValid(EntranceWidget) then
    return
  end
  if EntranceWidget.SetGamePadKeyVisible then
    EntranceWidget:SetGamePadKeyVisible(true == bGamepad)
  end
  DebugPrint("[SeasonAbyss][BagKey] RefreshSeasonBagEntranceKey 请求:", true == bGamepad)
end

function M:BuildBottomKeyInfo()
  local BagKeyDesc = GText("UI_Season_Bag_Title")
  return {
    {
      KeyInfoList = {
        {
          Type = "Text",
          Text = "I",
          ClickCallback = self.OnOpenSeasonBagKey,
          Owner = self
        }
      },
      Desc = BagKeyDesc
    },
    {
      KeyInfoList = {
        {
          Type = "Text",
          Text = "Esc",
          ClickCallback = self.OnClickClose,
          Owner = self
        }
      },
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
          ClickCallback = self.OnClickClose,
          Owner = self
        }
      },
      Desc = GText("UI_BACK")
    }
  }
end

function M:InitComTab()
  if not IsValid(self.Tab) or not self.Tab.Init then
    return
  end
  self.Tab:Init({
    TitleName = self:GetMainTitleText(),
    DynamicNode = {
      "Back",
      "BottomKey",
      "ResourceBar"
    },
    ForceHideTabs = true,
    LeftKey = "NotShow",
    RightKey = "NotShow",
    GamePadLeftKey = "NotShow",
    GamePadRightKey = "NotShow",
    BottomKeyInfo = self:BuildBottomKeyInfo(),
    BackCallback = self.OnClickClose,
    OwnerPanel = self
  })
end

function M:OnClickClose()
  if IsValid(self) then
    self:Close()
  end
end

function M:OnOpenSeasonBagKey()
  if IsValid(self) then
    self:OpenSeasonBag()
  end
end

function M:OnReturnKeyDown()
  if IsValid(self) then
    self:Close()
  end
end

function M:RestoreMouseCursor()
  if not self or not IsValid(self) then
    return
  end
  local PC = UE4.UGameplayStatics.GetPlayerController(self, 0)
  if not IsValid(PC) then
    return
  end
  PC.bShowMouseCursor = true
  PC.bEnableClickEvents = true
  PC.bEnableMouseOverEvents = true
end

function M:Close()
  if not self or not IsValid(self) then
    return
  end
  self:RestoreMouseCursor()
  if not self.IsInit then
    M.Super.Close(self)
    return
  end
  if self.IsBeginToClose then
    return
  end
  self:EndOpenSound()
  self.RankOpenToken = (self.RankOpenToken or 0) + 1
  local bRankOpening = self.bRankOpening
  self.bRankOpening = false
  self:RemoveTimer(M.RankFetchTimerKey)
  if bRankOpening then
    PreviewScenePreloader:Release()
  end
  self:SetRankingBtnLoading(false)
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  if IsValid(self.Out) then
    self.Auto_Out = self.Out
  end
  DNASeasonActivityBackdrop.PrepareForReturnToActivity(self)
  M.Super.Close(self)
end

function M:EndOpenSound()
  if self.bOpenSoundActive then
    self.bOpenSoundActive = false
    AudioManager(self):SetEventSoundParam(self, OpenSoundKey, {ToEnd = 1})
  end
end

function M:PlayOpenAnimation()
  if not IsValid(self) then
    return
  end
  if IsValid(self.Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
    if self:IsAnimationPlaying(self.Out) then
      self:StopAnimation(self.Out)
    end
  end
  if IsValid(self.In) then
    self:PlayAnimationForward(self.In)
  end
end

function M:OpenSeasonBag()
  AudioManager(self):PlayUISound(self, ClickMidSound, nil, nil)
  local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
  local BagView, Reason = SeasonBagController:OpenBag({}, self)
  if not BagView then
    DebugPrint("[SeasonAbyss] 打开赛季背包失败:", Reason)
  end
end

function M:IsRankRequestCurrent(Token)
  return IsValid(self) and not self.IsBeginToClose and not self.IsMarkToRemove and self.bRankOpening == true and self.RankOpenToken == Token
end

function M:OpenRanking()
  if self.IsBeginToClose or self.IsMarkToRemove or self.bRankOpening then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/click", nil, nil)
  self.bRankOpening = true
  self.RankOpenToken = (self.RankOpenToken or 0) + 1
  local Token = self.RankOpenToken
  self:SetRankingBtnLoading(true)
  self:ReqRiftRankData(function(Params)
    if not self:IsRankRequestCurrent(Token) then
      return
    end
    PreviewScenePreloader:Preload(self, "CommonRanking", function()
      if not self:IsRankRequestCurrent(Token) then
        return
      end
      PreviewLevelHandoffMask.Show(self)
      self:StartRankingHandoffTimeout()
      self.bRankOpening = false
      self:SetRankingBtnLoading(false)
      local RankingUI = UIManager(self):LoadUINew("CommonRanking", Params)
      if not IsValid(RankingUI) and IsValid(self) then
        self:RemoveTimer(M.RankingHandoffTimerKey)
        PreviewLevelHandoffMask.Hide(self)
      end
    end)
  end)
end

function M:StartRankingHandoffTimeout()
  self:RemoveTimer(M.RankingHandoffTimerKey)
  self:AddTimer(M.RankingHandoffTimeout, function()
    if IsValid(self) then
      DebugPrint("[SeasonAbyss] 排行榜预览场景超时未就绪，强制撤掉交接黑屏")
      PreviewLevelHandoffMask.Hide(self)
    end
  end, false, 0, M.RankingHandoffTimerKey, true)
end

function M:SetRankingBtnLoading(bLoading)
  if not IsValid(self.Btn_Ranking) then
    return
  end
  if self.Btn_Ranking.SetIsEnabled then
    self.Btn_Ranking:SetIsEnabled(not bLoading)
  end
  self.Btn_Ranking:SetRenderOpacity(bLoading and 0.6 or 1)
end

function M:OpenRankPlayerTeam(Owner, RankInfo)
  self:EnsureTeamMembersSquads(RankInfo)
  local SeasonAbyssRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
  return SeasonAbyssRankingUtils.OpenPlayerTeamDialog(Owner, RankInfo)
end

function M:BuildRankParams(TopNBySeason, SelfBySeason)
  local SeasonAbyssRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
  local SeasonList = self:GetRankSeasonTabList()
  local CurIndex = self:GetDefaultRankSeasonIndex(SeasonList)
  local NowTime = TimeUtils.NowTime()
  local SeasonTabs, BoardsBySeason = {}, {}
  local SubSeasonIdByTabIndex = {}
  self.RankSubSeasonIdByTabIndex = SubSeasonIdByTabIndex
  for Index, Item in ipairs(SeasonList) do
    local SubSeasonId = self:GetSeasonSubSeasonId(Item)
    SubSeasonIdByTabIndex[Index] = SubSeasonId
    local bLocked = self:GetRankSeasonState(Item.Cfg, NowTime) == M.RankSeasonState.NotStarted
    local TabText = self:GetRankSeasonText(Item.Cfg, Index)
    local TabInfo = {
      Text = TabText,
      IconPath = M.RankSeasonIconPaths[math.min(Index, #M.RankSeasonIconPaths)],
      TabId = Index,
      SubSeasonId = SubSeasonId,
      IsLocked = bLocked,
      HoverText = TabText
    }
    if bLocked then
      TabInfo.LockReasonText = self:GetRankSeasonLockText()
      TabInfo.HoverText = TabInfo.LockReasonText
    end
    table_insert(SeasonTabs, TabInfo)
    local Board = self:BuildRankSeasonBoard(TopNBySeason and TopNBySeason[Index], SelfBySeason and SelfBySeason[Index])
    Board.ResetEndTime = Item.Cfg.EndTime
    BoardsBySeason[Index] = Board
  end
  local CurBoard = BoardsBySeason[CurIndex]
  CurBoard = CurBoard or self:BuildRankSeasonBoard(nil, nil)
  
  local function OnSquadVisibleChanged(bVisible, Owner)
    self:SetRiftSquadVisible(bVisible, function(bSuccess)
      if not bSuccess and Owner and Owner.RevertSortVisibleSelection then
        Owner:RevertSortVisibleSelection()
      end
    end)
  end
  
  local function BuildSquadVisibleOptions()
    return SeasonAbyssRankingUtils.BuildSquadVisibleOptions(self:GetMyRiftSquadVisible(), OnSquadVisibleChanged)
  end
  
  local Params = {
    TitleText = self:GetTitleKey(M.TabType.Rank),
    MainTab = {
      TitleName = self:GetTitleText(M.TabType.Rank),
      DynamicNode = {"Back", "BottomKey"},
      ForceHideTabs = true,
      Tabs = SeasonTabs
    },
    BoardsBySeason = BoardsBySeason,
    FilterBar = {
      BtnReward = {
        Text = SeasonAbyssRankingUtils.TextKeys.RewardOverview,
        OnClicked = function(Owner)
          self:OpenRankRewardPreview(Owner)
        end
      },
      Detail = {
        Text = "UI_CTL_Details",
        OnClicked = function(Owner)
          return self:OpenRankRoleGroupDialog(Owner)
        end
      },
      ShowTeam = {
        bEnable = true,
        bDefaultChecked = false,
        HideWhenEmptyByPrimaryTab = {
          [CommonConst.RiftRankType.Solo] = true,
          [CommonConst.RiftRankType.Role] = true
        }
      },
      SortVisible = M.bEnableSquadVisibleSwitch and {
        Options = BuildSquadVisibleOptions(),
        RebuildOptions = BuildSquadVisibleOptions
      } or nil
    },
    OnOpenPlayerTeam = function(Owner, RankInfo)
      return self:OpenRankPlayerTeam(Owner, RankInfo)
    end,
    OnOpenRewardPreview = function(Owner)
      self:OpenRankRewardPreview(Owner)
    end,
    ResetTimeTipText = SeasonAbyssRankingUtils.GetResetTimeTipText(),
    bUseTabHideUIButton = not self:IsPcPlatform(),
    bHidePreviewWhenEmpty = true,
    FillRankingEmptyContent = true
  }
  for Key, Value in pairs(CurBoard) do
    Params[Key] = Value
  end
  return Params
end

function M:BuildRankSeasonBoard(TopNByTab, SelfByTab)
  local SeasonAbyssRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
  TopNByTab = TopNByTab or {}
  SelfByTab = SelfByTab or {}
  local GroupChildren, TeamChildren = {}, {}
  local bTeamBoardByTab = {}
  local LeafIds = {}
  for TabId, Cfg in pairs(DataMgr.RiftRankConfig or {}) do
    LeafIds[self:GetRankLeafTabId(Cfg, TabId)] = Cfg
  end
  local SortedLeafIds = {}
  for LeafId in pairs(LeafIds) do
    table_insert(SortedLeafIds, LeafId)
  end
  table_sort(SortedLeafIds, function(A, B)
    return A < B
  end)
  for _, LeafId in ipairs(SortedLeafIds) do
    local Cfg = LeafIds[LeafId]
    TopNByTab[LeafId] = TopNByTab[LeafId] or {}
    if Cfg.RankType == CommonConst.RiftRankType.Role then
      table_insert(GroupChildren, {
        Text = self:GetRankGroupText(Cfg.RankSubType),
        TabId = LeafId,
        bTextResolved = true,
        ShowStar = 1 == Cfg.RankSubType
      })
    elseif Cfg.RankType == CommonConst.RiftRankType.Team then
      table_insert(TeamChildren, {
        Text = self:GetRankTeamText(Cfg.RankSubType),
        TabId = LeafId,
        bTextResolved = true
      })
      bTeamBoardByTab[LeafId] = true
    end
  end
  local SubTabs = {
    {
      Text = SeasonAbyssRankingUtils.TextKeys.TabTotalRank,
      TabId = CommonConst.RiftRankType.Solo,
      bShowSquadView = true
    },
    {
      Text = SeasonAbyssRankingUtils.TextKeys.TabRoleGroup,
      TabId = CommonConst.RiftRankType.Role,
      Children = GroupChildren,
      bShowDetail = true,
      bShowSquadView = true
    },
    {
      Text = SeasonAbyssRankingUtils.TextKeys.TabOnline,
      TabId = CommonConst.RiftRankType.Team,
      Children = TeamChildren,
      bShowSquadView = true
    }
  }
  return SeasonAbyssRankingUtils.BuildCommonRankParams({
    SubTab = SubTabs,
    TopNByTab = TopNByTab,
    SelfByTab = SelfByTab,
    bTeamBoardByTab = bTeamBoardByTab,
    FillRankingEmptyContent = true,
    PreviewActorTabId = CommonConst.RiftRankType.Solo
  })
end

function M:GetRankSeasonList()
  local Result = {}
  for SeasonId, Cfg in pairs(DataMgr.RiftSeason or {}) do
    if Cfg.StartTime then
      table_insert(Result, {SeasonId = SeasonId, Cfg = Cfg})
    end
  end
  table_sort(Result, function(A, B)
    return (A.Cfg.StartTime or 0) < (B.Cfg.StartTime or 0)
  end)
  return Result
end

function M:GetRankSeasonTabList()
  local Result = self:GetRankSeasonList()
  local CurIndex = self:GetDefaultRankSeasonIndex(Result)
  return {
    Result[CurIndex]
  }
end

function M:GetRankSeasonState(Cfg, NowTime)
  NowTime = NowTime or TimeUtils.NowTime()
  local StartTime, EndTime = Cfg and Cfg.StartTime, Cfg and Cfg.EndTime
  if not StartTime then
    return M.RankSeasonState.Ongoing
  end
  if NowTime < StartTime then
    return M.RankSeasonState.NotStarted
  end
  if EndTime and NowTime > EndTime then
    return M.RankSeasonState.Ended
  end
  return M.RankSeasonState.Ongoing
end

function M:IsRankSeasonQueryable(Cfg, NowTime)
  if not Cfg then
    return false
  end
  local MainSeason = Cfg.DNASeasonId and DataMgr.DNASeasonMain and DataMgr.DNASeasonMain[Cfg.DNASeasonId]
  if not MainSeason or not MainSeason.EndTime then
    return true
  end
  NowTime = NowTime or TimeUtils.NowTime()
  return NowTime < MainSeason.EndTime + M.RankQueryGraceSeconds
end

function M:GetRankSeasonLockText()
  return GText(M.RankSeasonLockTextKey)
end

function M:GetCurRankSeasonIndex(SeasonList)
  local NowTime = TimeUtils.NowTime()
  for Index, Item in ipairs(SeasonList) do
    local StartTime, EndTime = Item.Cfg.StartTime, Item.Cfg.EndTime
    if StartTime and EndTime and NowTime >= StartTime and NowTime <= EndTime then
      return Index
    end
  end
  return #SeasonList > 0 and #SeasonList or 1
end

function M:GetDefaultRankSeasonIndex(SeasonList)
  local NowTime = TimeUtils.NowTime()
  local LastEndedIndex, LastEndedTime
  for Index, Item in ipairs(SeasonList) do
    local StartTime, EndTime = Item.Cfg.StartTime, Item.Cfg.EndTime
    if StartTime and EndTime and NowTime >= StartTime and NowTime <= EndTime then
      return Index
    end
    if EndTime and NowTime > EndTime and (not LastEndedTime or LastEndedTime < EndTime) then
      LastEndedIndex, LastEndedTime = Index, EndTime
    end
  end
  if LastEndedIndex then
    return LastEndedIndex
  end
  return 1
end

function M:GetRankSeasonText(Cfg, Index)
  local BigSeasonNum = tonumber(Cfg and Cfg.DNASeasonId) or Index
  local PhaseNum = tonumber(Cfg and Cfg.DNASubSeasonNum) or 0
  return string_format(GText("UI_Rift_RankSeasonPeriod"), BigSeasonNum, PhaseNum)
end

function M:GetFloorRepresentDungeonId(Cfg)
  local DungeonID = Cfg and Cfg.DungeonID
  if type(DungeonID) == "table" then
    return DungeonID[1]
  end
  return DungeonID
end

function M:GetCurSquadId()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.DungeonSquad then
    return 0
  end
  local DungeonCfg = self.CurSelectedDungeonId and DataMgr.Dungeon[self.CurSelectedDungeonId]
  local DungeonType = DungeonCfg and DungeonCfg.DungeonType or "Rift"
  return Avatar.DungeonSquad[DungeonType] or 0
end

function M:OnCurrentSquadChange(SquadId, IsComMissing, CurSelectedDungeonId)
  if not IsValid(self) then
    return
  end
  if nil ~= CurSelectedDungeonId and nil ~= self.CurSelectedDungeonId and CurSelectedDungeonId ~= self.CurSelectedDungeonId then
    return
  end
  self.SquadId = SquadId or 0
  self:RefreshRankGroupTips()
end

function M:InitSquadPreset()
  if not IsValid(self.DefaultList) then
    return
  end
  if IsValid(self.Tab) then
    local TabSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Tab)
    local PresetSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.DefaultList)
    if IsValid(TabSlot) and IsValid(PresetSlot) and TabSlot:GetZOrder() <= PresetSlot:GetZOrder() then
      TabSlot:SetZOrder(PresetSlot:GetZOrder() + 1)
    end
  end
  self.SquadId = self:GetCurSquadId()
  self.DefaultList:Init(self, false, self.SquadId, self.CurSelectedDungeonId, false, {OpenEditorDirectly = true})
  self.DefaultList:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.bSquadPresetInited = true
end

function M:RefreshSquadPresetForCurDungeon()
  if not self.bSquadPresetInited then
    return
  end
  if not IsValid(self.DefaultList) or not self.CurSelectedDungeonId then
    return
  end
  self.DefaultList.CurSelectedDungeonId = self.CurSelectedDungeonId
  if self.DefaultList.UpdateCurrentDungeonSquad then
    self.DefaultList:UpdateCurrentDungeonSquad(self.SquadId or self:GetCurSquadId())
  end
end

function M:RefreshRankGroupTips()
  if not IsValid(self.Panel_Tips) or not IsValid(self.Text_Tips) then
    return
  end
  local GroupIndex = self.CurTabType == M.TabType.Rank and self:GetMainCharRankGroup() or nil
  if not GroupIndex then
    self.Panel_Tips:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local GroupLetter = string.char(64 + GroupIndex)
  self.Text_Tips:SetText(string_format(GText("UI_Rift_MainControlRoleGroup"), GroupLetter))
  self.Panel_Tips:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:GetMainCharRankGroup()
  local CharId
  if IsValid(self.DefaultList) then
    CharId = self.DefaultList.CurrentCharId
  end
  if not CharId then
    local Avatar = GWorld:GetAvatar()
    local CurrentChar = Avatar and Avatar.CurrentChar
    local CharInfo = CurrentChar and Avatar.Chars and Avatar.Chars[CurrentChar]
    CharId = CharInfo and CharInfo.CharId
  end
  if not CharId then
    return nil
  end
  local SubSeasonId = self:ResolveRankRoleSeasonId()
  for _, RoleCfg in pairs(DataMgr.RiftRankRole or {}) do
    if nil == SubSeasonId or RoleCfg.SubSeasonID == SubSeasonId then
      for _, RoleId in ipairs(RoleCfg.RoleID or {}) do
        if RoleId == CharId then
          return RoleCfg.RankRoleGroup
        end
      end
    end
  end
  return nil
end

function M:OpenRankRewardPreview(Owner)
  Owner = Owner or self
  if not IsValid(Owner) then
    return
  end
  local ShortTextParams = self:GetRankRewardDescParams()
  local RewardTime = self:GetRankRewardTime()
  local PeriodEndedText
  if not RewardTime then
    local TextKey = "UI_Rift_RankRewardPeriodEnded"
    PeriodEndedText = GText(TextKey)
    if PeriodEndedText == TextKey then
      PeriodEndedText = GText("UI_GuildBoss_PeriodEnded_2")
    end
  end
  local PopupParams = {
    ShortTextParams = ShortTextParams,
    RewardItems = self:BuildRankRewardItems(),
    EndTime = RewardTime,
    PeriodEndedText = PeriodEndedText,
    TipText = GText("UI_Rift_RankRewardMailTip"),
    bTipIsRaw = true,
    OnCloseCallbackObj = Owner,
    OnCloseCallbackFunction = function()
      if IsValid(Owner) and Owner.SetFocus then
        Owner:SetFocus()
      end
    end
  }
  local PopupId = M.RankRewardPreviewPopupId
  if DataMgr.CommonPopupUIContext and DataMgr.CommonPopupUIContext[PopupId] then
    return UIManager(Owner):ShowCommonPopupUI(PopupId, PopupParams, Owner)
  end
  DebugPrint("[SeasonAbyss][Rank] 通用弹窗 " .. tostring(PopupId) .. " 未配置，退回直连奖励预览")
  local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
  local Dialog = UIManager(self):CreateWidget(ComRankingUtils.DialogWidgetPath.RewardPreview, true)
  if not Dialog then
    DebugPrint("[SeasonAbyss] 奖励预览弹窗创建失败")
    return
  end
  if Dialog.Init then
    Dialog:Init({
      DescText = PopupParams.DescText,
      bDescIsRaw = true,
      RewardItems = PopupParams.RewardItems,
      EndTime = PopupParams.EndTime,
      PeriodEndedText = PopupParams.PeriodEndedText,
      TipText = PopupParams.TipText,
      bTipIsRaw = PopupParams.bTipIsRaw,
      OnClose = PopupParams.OnCloseCallbackFunction
    })
  end
end

function M:BuildRankRewardItems()
  local Items = {}
  local SeenMailId = {}
  local SubSeasonId = self:GetRankRewardSubSeasonId()
  for _, Cfg in pairs(DataMgr.RiftRankReward or {}) do
    local MailId = Cfg.RewardMailID
    if (nil == SubSeasonId or Cfg.SubSeasonID == SubSeasonId) and MailId and not SeenMailId[MailId] then
      SeenMailId[MailId] = true
      local MailCfg = DataMgr.Mail[MailId]
      local RewardId = MailCfg and MailCfg.MailReward
      if RewardId and DataMgr.Reward[RewardId] then
        for _, ItemData in pairs(RewardUtils:GetRewardViewInfoById(RewardId)) do
          local Content = NewObject(UIUtils.GetCommonItemContentClass())
          Content.Id = ItemData.Id
          Content.Icon = ItemUtils.GetItemIconPath(ItemData.Id, ItemData.Type)
          Content.ParentWidget = self
          Content.ItemType = ItemData.Type
          Content.Rarity = ItemData.Rarity or 1
          Content.IsShowDetails = true
          if ItemData.Quantity then
            Content.Count = ItemData.Quantity[1]
            Content.MaxCount = ItemData.Quantity[2] or nil
          end
          table_insert(Items, Content)
        end
      end
    end
  end
  return Items
end

function M:GetRankRewardTime()
  local SubSeasonId = self:GetRankRewardSubSeasonId()
  local Season = SubSeasonId and DataMgr.RiftSeason[SubSeasonId]
  local PeriodConfig = DataMgr.RiftGlobal.RiftRankRewardTime
  local PeriodWeeks = PeriodConfig and PeriodConfig.ConstantValue
  if not (Season and Season.StartTime and Season.EndTime and PeriodWeeks) or PeriodWeeks <= 0 then
    return nil
  end
  local StartTime = type(Season.StartTime) == "table" and Season.StartTime:GetTime() or Season.StartTime
  local EndTime = type(Season.EndTime) == "table" and Season.EndTime:GetTime() or Season.EndTime
  local Now = TimeUtils.NowTime()
  if EndTime <= Now then
    return nil
  end
  local StartDate = TimeUtils.TimestampToDataObj(StartTime)
  local Sunday = StartDate.day - (StartDate.wday + 5) % 7 + PeriodWeeks * 7 - 1
  local RewardTime = TimeUtils.DataToTimestamp(StartDate.year, StartDate.month, Sunday, table.unpack(CommonConst.GAME_REFRESH_HMS))
  local PeriodSeconds = PeriodWeeks * CommonConst.SECOND_IN_WEEKDAY
  if StartTime > RewardTime then
    RewardTime = RewardTime + PeriodSeconds
  end
  if Now >= RewardTime then
    RewardTime = RewardTime + (math.floor((Now - RewardTime) / PeriodSeconds) + 1) * PeriodSeconds
  end
  if EndTime < RewardTime then
    return nil
  end
  for _, Reward in pairs(DataMgr.RiftRankReward or {}) do
    if Reward.SubSeasonID == SubSeasonId and Reward.RewardType == CommonConst.RiftRankRewardType.Period then
      return RewardTime
    end
  end
end

function M:GetRankRewardSubSeasonId()
  local SeasonList = self:GetRankSeasonList()
  local CurSeason = SeasonList[self:GetCurRankSeasonIndex(SeasonList)]
  local CurSeasonId = CurSeason and CurSeason.SeasonId
  local bCurHasCfg = false
  local LatestSeasonId
  for _, Cfg in pairs(DataMgr.RiftRankReward or {}) do
    local SeasonId = Cfg.SubSeasonID
    if SeasonId then
      if nil == LatestSeasonId or LatestSeasonId < SeasonId then
        LatestSeasonId = SeasonId
      end
      if CurSeasonId and SeasonId == CurSeasonId then
        bCurHasCfg = true
      end
    end
  end
  if bCurHasCfg then
    return CurSeasonId
  end
  return LatestSeasonId
end

function M:GetRankRewardDescParams()
  local SubSeasonId = self:GetRankRewardSubSeasonId()
  local SoloMax, RoleMax
  for _, Cfg in pairs(DataMgr.RiftRankReward or {}) do
    if nil == SubSeasonId or Cfg.SubSeasonID == SubSeasonId then
      local Max = Cfg.RankRange and Cfg.RankRange[2]
      if Max then
        if Cfg.RankType == CommonConst.RiftRankType.Solo then
          SoloMax = math.max(SoloMax or 0, Max)
        elseif Cfg.RankType == CommonConst.RiftRankType.Role then
          RoleMax = math.max(RoleMax or 0, Max)
        end
      end
    end
  end
  return {
    SoloMax or "-",
    RoleMax or "-"
  }
end

function M:GetRankLeafTabId(Cfg, TabId)
  local RankType = CommonConst.RiftRankType
  if Cfg.RankType == RankType.Role then
    return 20 + (Cfg.RankSubType or 0)
  end
  if Cfg.RankType == RankType.Team then
    return 30 + (Cfg.RankSubType or 0)
  end
  return RankType.Solo
end

function M:GetRankGroupText(RankSubType)
  local GroupIndex = math.max(1, math.min(26, RankSubType or 1))
  return string_format(GText("UI_Rift_GroupCountTip"), string.char(64 + GroupIndex))
end

function M:GetSeasonSubSeasonId(Item)
  if not Item then
    return nil
  end
  return not Item.SeasonId and Item.Cfg and Item.Cfg.DNASubSeasonId
end

function M:HasRankRoleCfg(SubSeasonId)
  if nil == SubSeasonId then
    return false
  end
  for _, RoleCfg in pairs(DataMgr.RiftRankRole or {}) do
    if RoleCfg.SubSeasonID == SubSeasonId then
      return true
    end
  end
  return false
end

function M:GetLatestRankRoleSeasonId()
  local Latest
  for _, RoleCfg in pairs(DataMgr.RiftRankRole or {}) do
    local SeasonId = RoleCfg.SubSeasonID
    if SeasonId and (nil == Latest or Latest < SeasonId) then
      Latest = SeasonId
    end
  end
  return Latest
end

function M:ResolveRankRoleSeasonId(SubSeasonId)
  if nil == SubSeasonId then
    local SeasonList = self:GetRankSeasonTabList()
    SubSeasonId = self:GetSeasonSubSeasonId(SeasonList[self:GetDefaultRankSeasonIndex(SeasonList)])
  end
  if nil == SubSeasonId then
    return nil
  end
  if self:HasRankRoleCfg(SubSeasonId) then
    return SubSeasonId
  end
  local Fallback = self:GetLatestRankRoleSeasonId()
  if Fallback and Fallback ~= SubSeasonId then
    DebugPrint("[SeasonAbyss][Rank] RiftRankRole 缺第", SubSeasonId, "期配置，回退到第", Fallback, "期")
  end
  return Fallback
end

function M:GetRankSubSeasonId(Owner)
  local SeasonTabId = Owner and Owner.SeasonTabId
  local SubSeasonIdByTabIndex = self.RankSubSeasonIdByTabIndex
  local SubSeasonId
  if SeasonTabId and SubSeasonIdByTabIndex and SubSeasonIdByTabIndex[SeasonTabId] then
    SubSeasonId = SubSeasonIdByTabIndex[SeasonTabId]
  end
  if not SubSeasonId then
    local Tabs = Owner and Owner.Params and Owner.Params.MainTab and Owner.Params.MainTab.Tabs
    if Tabs and SeasonTabId then
      for _, Tab in ipairs(Tabs) do
        if Tab.TabId == SeasonTabId and Tab.SubSeasonId then
          SubSeasonId = Tab.SubSeasonId
          break
        end
      end
    end
  end
  return self:ResolveRankRoleSeasonId(SubSeasonId)
end

function M:BuildRankRoleCharItems(CharIds, OnDetailClick)
  local SeasonAbyssRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
  local OwnedCharIdSet = SeasonAbyssRankingUtils.BuildOwnedCharIdSet()
  local Items = {}
  for _, CharId in ipairs(CharIds or {}) do
    local Item = SeasonAbyssRankingUtils.MakeRankRoleCharItem(CharId, OwnedCharIdSet)
    if Item then
      Item.bCanSelect = false
      Item.OnDetailClick = OnDetailClick
      table_insert(Items, Item)
    end
  end
  return Items
end

function M:OpenRankRoleGroupDialog(Owner, GroupIndex)
  local SeasonAbyssRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
  local SubSeasonId = self:GetRankSubSeasonId(Owner)
  local Groups = SeasonAbyssRankingUtils.GetRankRoleGroups(SubSeasonId)
  local MaxGroup = 0
  for GroupIdx in pairs(Groups) do
    if GroupIdx > MaxGroup then
      MaxGroup = GroupIdx
    end
  end
  if MaxGroup <= 0 then
    MaxGroup = M.RankRoleGroupMaxCount
  end
  local Tabs, GroupIds = {}, {}
  for GroupIndex = 1, MaxGroup do
    Tabs[#Tabs + 1] = {
      Text = self:GetRankGroupText(GroupIndex),
      TabId = GroupIndex,
      bTextResolved = true,
      ShowStar = 1 == GroupIndex
    }
    GroupIds[GroupIndex] = Groups[GroupIndex] or {}
  end
  local CurGroupIndex = math.max(1, math.min(MaxGroup, tonumber(GroupIndex) or 1))
  
  local function BuildItems(GIdx)
    return self:BuildRankRoleCharItems(GroupIds[GIdx], function(ItemWidget)
      self:OpenRankRolePreview(Owner, GIdx, ItemWidget)
    end)
  end
  
  local Popup = UIManager(Owner):ShowCommonPopupUI(M.RankRoleGroupPopupId, {
    Title = GText("UI_Rift_GroupDetailTitle"),
    Tabs = Tabs,
    CharItems = BuildItems(CurGroupIndex),
    OnTabSelected = function(DialogWidget, TabInfo)
      CurGroupIndex = tonumber(TabInfo and TabInfo.TabId) or CurGroupIndex
      if DialogWidget and DialogWidget.RefreshCharList then
        DialogWidget:RefreshCharList(BuildItems(CurGroupIndex))
      end
    end,
    OnCloseCallbackObj = Owner,
    OnCloseCallbackFunction = function()
      if Owner and Owner.SetFocus then
        Owner:SetFocus()
      end
    end
  }, Owner)
  if Owner and Owner.SetRankingPopup then
    Owner:SetRankingPopup(Popup)
  end
  return Popup
end

function M:OpenRankRolePreview(Owner, GroupIndex, ItemWidget)
  local CharId = ItemWidget and ItemWidget.Content and ItemWidget.Content.StuffId
  if not CharId then
    return
  end
  if IsValid(Owner) and Owner.CloseRankingPopup then
    Owner:CloseRankingPopup()
  end
  local PreviewUI = UIManager(self):LoadUINew("ArmoryDetail", {
    PreviewCharIds = {CharId},
    bFromOptRewardPreview = true,
    bHideSquadBuildBtn = true,
    EPreviewSceneType = CommonConst.EPreviewSceneType.PreviewCommon,
    bHideBoxBtn = true,
    bNoEndCamera = true,
    bHideCharAppearance = true,
    bHideWeaponAppearance = true,
    OnCloseDelegate = {
      self,
      function()
        self:ReopenRankRoleGroupDialog(Owner, GroupIndex)
      end
    }
  })
  if not PreviewUI then
    self:OpenRankRoleGroupDialog(Owner, GroupIndex)
  end
end

function M:ReopenRankRoleGroupDialog(Owner, GroupIndex)
  if not IsValid(self) or not IsValid(Owner) then
    return
  end
  self:OpenRankRoleGroupDialog(Owner, GroupIndex)
end

function M:GetRankTeamText(RankSubType)
  local TeamKeys = {
    "UI_Rift_TabTeamTwo",
    "UI_Rift_TabTeamThree",
    "UI_Rift_TabTeamFour"
  }
  local Index = math.max(1, math.min(3, RankSubType or 1))
  return GText(TeamKeys[Index] or "")
end

function M:ReqRiftRankData(Callback)
  local Token = self.RankOpenToken
  
  local function OpenWith(TopNBySeason, SelfBySeason)
    if Callback and self:IsRankRequestCurrent(Token) then
      Callback(self:BuildRankParams(TopNBySeason, SelfBySeason))
    end
  end
  
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.CallServer then
    DebugPrint("[SeasonAbyss][Rank] Avatar 无效，按空榜打开")
    OpenWith(nil)
    return
  end
  local SeasonList = self:GetRankSeasonTabList()
  if 0 == #SeasonList then
    DebugPrint("[SeasonAbyss][Rank] RiftSeason 无可用期，按空榜打开")
    OpenWith(nil)
    return
  end
  local NowTime = TimeUtils.NowTime()
  local Requests = {}
  local SkippedRankType = {}
  for Index, Item in ipairs(SeasonList) do
    local State = self:GetRankSeasonState(Item.Cfg, NowTime)
    if State ~= M.RankSeasonState.NotStarted and self:IsRankSeasonQueryable(Item.Cfg, NowTime) then
      for ConfigId, Cfg in pairs(DataMgr.RiftRankConfig or {}) do
        local RankTypeName = self:GetRankTypeName(Cfg.RankType)
        if RankTypeName then
          table_insert(Requests, {
            SeasonIndex = Index,
            SubSeasonId = self:GetSeasonSubSeasonId(Item),
            LeafId = self:GetRankLeafTabId(Cfg, ConfigId),
            ConfigId = ConfigId,
            RankTypeName = RankTypeName
          })
        else
          SkippedRankType[Cfg.RankType] = true
        end
      end
    end
  end
  if next(SkippedRankType) ~= nil then
    local Names = {}
    for RankType in pairs(SkippedRankType) do
      table_insert(Names, tostring(RankType))
    end
    DebugPrint("[SeasonAbyss][Rank] 以下榜类型缺 RankType 名，暂不请求（页签显示空态）:", table_concat(Names, ","))
  end
  local TopNBySeason, SelfBySeason = {}, {}
  local FailCount = {}
  local Pending = #Requests
  local bFinished = false
  
  local function Finish()
    if bFinished or not self:IsRankRequestCurrent(Token) then
      return
    end
    bFinished = true
    self:RemoveTimer(M.RankFetchTimerKey)
    if not IsValid(self) then
      return
    end
    for Index, Count in pairs(FailCount) do
      DebugPrint("[SeasonAbyss][Rank] 第", Index, "期有", Count, "个榜拉取失败（该期榜显示空态）")
    end
    OpenWith(TopNBySeason, SelfBySeason)
  end
  
  if 0 == Pending then
    Finish()
    return
  end
  for _, Req in ipairs(Requests) do
    TopNBySeason[Req.SeasonIndex] = TopNBySeason[Req.SeasonIndex] or {}
    SelfBySeason[Req.SeasonIndex] = SelfBySeason[Req.SeasonIndex] or {}
    Avatar:CallServer("GetCommonRankList", function(ErrCode, Result)
      if not self:IsRankRequestCurrent(Token) or bFinished then
        return
      end
      if ErrCode == ErrorCode.RET_SUCCESS then
        local Views = type(Result) == "table" and Result.RiftSquadViews or nil
        self:MergeRiftSquadViews(Views)
        TopNBySeason[Req.SeasonIndex][Req.LeafId] = self:ConvertRankList(type(Result) == "table" and Result.List or nil, Views)
        local SelfInfo = self:ConvertRankEntry(type(Result) == "table" and Result.Entry or nil, Views)
        if SelfInfo then
          SelfBySeason[Req.SeasonIndex][Req.LeafId] = SelfInfo
        end
      else
        FailCount[Req.SeasonIndex] = (FailCount[Req.SeasonIndex] or 0) + 1
        DebugPrint("[SeasonAbyss][Rank] 拉榜失败 期:", Req.SeasonIndex, "LeafId:", Req.LeafId, "ConfigId:", Req.ConfigId, "ErrCode:", ErrCode, ErrorCode:Name(ErrCode))
      end
      Pending = Pending - 1
      if Pending <= 0 then
        Finish()
      end
    end, {
      RankType = Req.RankTypeName,
      RankId = self:BuildRankId(Req.SubSeasonId, Req.ConfigId),
      Num = M.RankFetchNum,
      NeedAvatarInfo = true
    })
  end
  if not bFinished and self:IsRankRequestCurrent(Token) then
    self:AddTimer(M.RankFetchTimeout, Finish, false, 0, M.RankFetchTimerKey)
  end
end

function M:OnClickRanking()
  self:OpenRanking()
end

function M:OnClickSolo(DungeonId)
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
  return EnterDungeonOnClickSolo(self, DungeonId)
end

return M

local PersonInfoModel = require("BluePrints.UI.WBP.PersonInfo.PersonInfoModel")
local PersonInfoCommon = require("BluePrints.UI.WBP.PersonInfo.PersonInfoCommon")
local PersonInfoEditModel = require("BluePrints.UI.WBP.PersonInfo.Edit.PersonInfoEditModel")
local PersonInfoDataModel = require("BluePrints.UI.WBP.PersonInfo.Data.PersonInfoDataModel")
local GuildBaseInfo = require("BluePrints.UI.WBP.Guild.Common.GuildBaseInfo")
local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
local PersonInfoRankingParams = require("BluePrints.UI.WBP.PersonInfo.Data.PersonInfoRankingParams")
local PreviewLevelHandoffMask = require("BluePrints.UI.Common.Preview.PreviewLevelHandoffMask")
local M = Class("BluePrints.Common.MVC.Controller")
M.PageEnum = {
  MainPage = 1,
  EditPage = 2,
  DataPage = 3
}

function M:GetPageEnum()
  return M.PageEnum
end

function M:Init()
  M.Super.Init(self)
  PersonInfoEditModel:Init()
  self.CurPage = nil
  self.bIsHide = false
  self.HistoryRankOpenToken = 0
  self.RankPrefetch = nil
end

function M:Destory()
  M.Super.Destory(self)
end

function M:GetModel()
  return PersonInfoModel
end

function M:GetEdirModel()
  return PersonInfoEditModel
end

function M:GetEventName()
  return EventID.PersonInfoControllerEvent
end

function M:OpenView(PlayerInfo, ForceServerData)
  if PlayerInfo and PlayerInfo.Uuid == PersonInfoModel._Avatar.Uid and true ~= ForceServerData then
    PlayerInfo = nil
  end
  if PlayerInfo then
    PersonInfoModel:SetPersonID(PlayerInfo.Uid)
  end
  self.CurPage = M.PageEnum.MainPage
  self.RankPrefetch = nil
  PersonInfoModel:CancelWaitOtherRaidRankRecord()
  PersonInfoModel:InitData(PlayerInfo)
  self.bIsHide = false
  self.bReturnMain = false
  self.MainPage = M.Super.OpenView(self, nil, PersonInfoCommon.UIName)
  self.MainPage:SetFocus()
  self.CurPage = M.PageEnum.MainPage
  return self.MainPage
end

function M:IsMainPageUIHidden()
  return self.bIsHide == true
end

function M:SetMainPageUIHidden(bHidden)
  self.bIsHide = true == bHidden
end

function M:NeedHideUI()
  if self.bAutoHideUIOnNextOpen ~= true then
    return false
  end
  local Draft = PersonInfoModel.GetCustomDisplayDraft and PersonInfoModel:GetCustomDisplayDraft() or nil
  if type(Draft) ~= "table" then
    return false
  end
  for _, Slot in ipairs(Draft.CharacterSlots or {}) do
    if Slot and Slot.CharData then
      return true
    end
  end
  return false
end

function M:RefreshMainPageGuildInfo()
  if not self.MainPage or not self.MainPage.PersonInfoMainPage then
    return
  end
  local PersonInfoMainPage = self.MainPage.PersonInfoMainPage
  if PersonInfoMainPage.RefreshGuildInfo then
    PersonInfoMainPage:RefreshGuildInfo()
  else
    PersonInfoMainPage:InitGuildInfo(PersonInfoModel:GetPersonalBaseInfo())
  end
end

function M:IsViewingOtherPlayer(PlayerUuid)
  if nil == PlayerUuid or PersonInfoModel:IsOwener() then
    return false
  end
  local OtherPersonInfo = PersonInfoModel.OtherPersonInfo
  if type(OtherPersonInfo) ~= "table" then
    return false
  end
  return tostring(OtherPersonInfo.Uuid) == tostring(PlayerUuid)
end

function M:HandleOtherPlayerGuildSimpleInfo(PlayerUuid, GuildSimpleInfo)
  if not self:IsViewingOtherPlayer(PlayerUuid) or type(GuildSimpleInfo) ~= "table" then
    return
  end
  local Info = GuildSimpleInfo
  if Info.LogoInfo == nil and nil ~= Info.Logo then
    Info = GuildBaseInfo.New(GuildSimpleInfo)
  end
  if not Info or not PersonInfoModel:ApplyOtherGuildSimpleInfo(Info) then
    return
  end
  self:RefreshMainPageGuildInfo()
end

function M:HandleOpenOtherPlayerView(PlayerInfo, ForceServerData)
  if type(PlayerInfo) ~= "table" then
    return
  end
  self:OpenView(PlayerInfo, ForceServerData)
end

function M:OpenEditView(TabName, BoxIndex)
  if self.CurPage == M.PageEnum.EditPage then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", "PersonInfoEditPageOpen", nil)
  self.CurPage = M.PageEnum.EditPage
  self:ExitMainPage()
  if self.MainPage.PersonInfoMainPage.ActorController then
    self.MainPage.PersonInfoMainPage.ActorController:HideAllCharacterActors("PersonInfoEdit", true)
  end
  local Platform = CommonUtils.GetDeviceTypeByPlatformName(self)
  local PCBluePrint
  if "PC" == Platform then
    PCBluePrint = " WidgetBlueprint'/Game/UI/WBP/PersonalInfo/PC/WBP_PersonalInfo_Edit_P.WBP_PersonalInfo_Edit_P'"
  else
    PCBluePrint = "WidgetBlueprint'/Game/UI/WBP/PersonalInfo/Mobile/WBP_PersonalInfo_Edit_M.WBP_PersonalInfo_Edit_M'"
  end
  self.EditPage = UIManager(self):CreateWidget(PCBluePrint)
  if self.EditPage == nil then
    return
  end
  self.EditPage.Root = self.MainPage
  self.MainPage.Content:AddChildToOverlay(self.EditPage)
  local ContentOverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(self.EditPage)
  ContentOverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  ContentOverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  self.EditPage:InitBaseView(TabName, BoxIndex)
  self.EditPage:SetFocus()
  self.EditPage:PlayAnimation(self.EditPage.In)
end

function M:OpenDataView()
  if self.DataPage and self.DataPage.IsClosing then
    DebugPrint("数据统计界面正在关闭中")
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", "PersonInfoDataPageOpen", nil)
  self.CurPage = M.PageEnum.DataPage
  self:ExitMainPageWithoutTab()
  PersonInfoDataModel:Init(PersonInfoModel.OtherPersonInfo)
  self:CreatDataPage()
  self.DataPage.Root = self.MainPage
  self.DataPage:InitBaseView()
  local ActorController = self.MainPage.PersonInfoMainPage.ActorController
  if -1 ~= self.MainPage.PersonInfoMainPage.SelectCharIndex and ActorController then
    ActorController:SetArmoryMontageTag(nil)
  end
  self:PrefetchPersonalRanking()
end

function M:CreatDataPage()
  local Platform = CommonUtils.GetDeviceTypeByPlatformName(self)
  local PCBluePrint
  if "PC" == Platform then
    PCBluePrint = "WidgetBlueprint'/Game/UI/WBP/PersonalInfo/PC/WBP_PersonalInfo_Data_P.WBP_PersonalInfo_Data_P'"
  else
    PCBluePrint = "WidgetBlueprint'/Game/UI/WBP/PersonalInfo/Mobile/WBP_PersonalInfo_Data_M.WBP_PersonalInfo_Data_M'"
  end
  self.DataPage = UIManager(self):CreateWidget(PCBluePrint)
  if self.DataPage == nil then
    ScreenPrint("--------------数据统计界面加载失败-----------------")
    return
  end
  self.MainPage.Content:AddChildToOverlay(self.DataPage)
  local ContentOverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(self.DataPage)
  ContentOverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  ContentOverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  self.DataPage:SetFocus()
  self.DataPage.IsClosing = false
end

function M:OnCloseDateView()
  AudioManager(self):SetEventSoundParam(self, "PersonInfoDataPageOpen", {ToEnd = 1})
  self.CurPage = M.PageEnum.MainPage
  self.MainPage.PersonInfoMainPage:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.MainPage:InitTabInfo()
  self.MainPage.PersonInfoMainPage:PlayAnimation(self.MainPage.PersonInfoMainPage.In)
  self.DataPage:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  self.DataPage.IsClosing = true
  self.MainPage.PersonInfoMainPage:SetOriginFocus()
  if self.MainPage.Com_BtnVisible then
    self.MainPage.PersonInfoMainPage:FreshHideButton()
  end
end

function M:ReallyCloseDateView(Page)
  if not self.DataPage or not self.DataPage.IsClosing then
    DebugPrint("没有数据统计界面，应该是打开时失败")
    return
  end
  if Page then
    Page:RemovefromParent()
  else
    DebugPrint("没有编辑界面，应该是打开时失败")
  end
  self.DataPage = nil
end

function M:CloseEditView()
  PersonInfoEditModel.Handler = nil
  AudioManager(self):SetEventSoundParam(self, "PersonInfoEditPageOpen", {ToEnd = 1})
  if self.EditPage then
    self.EditPage:RemovefromParent()
    self.EditPage:PlayAnimation(self.EditPage.Out)
  else
    DebugPrint("没有编辑界面，应该是打开时失败")
  end
  self.bReturnMain = true
  self:ReturnMainPage()
  self.CurPage = M.PageEnum.MainPage
end

function M:ExitMainPage()
  self.MainPage.MainPageItem:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.MainPage.PersonInfoMainPage:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:ExitMainPageWithoutTab()
  self.MainPage.PersonInfoMainPage:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:ReturnMainPage()
  self.CurPage = M.PageEnum.MainPage
  self.MainPage.MainPageItem:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self.MainPage.PersonInfoMainPage.ActorController then
    self.MainPage.PersonInfoMainPage.ActorController:HideAllCharacterActors("PersonInfoEdit", false)
  end
  self.MainPage.PersonInfoMainPage:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.MainPage.PersonInfoMainPage:InitDisplayBoxView()
  local RootPage = self.MainPage
  if RootPage and RootPage.GameInputModeSubsystem and RootPage.GameInputModeSubsystem.GetCurrentInputType then
    RootPage.CurInputDeviceType = RootPage.GameInputModeSubsystem:GetCurrentInputType()
  end
  if RootPage and RootPage.FreshViewByInputDevice then
    RootPage:FreshViewByInputDevice(RootPage.CurInputDeviceType == ECommonInputType.Gamepad)
  end
  self.MainPage.PersonInfoMainPage:SetOriginFocus()
  if RootPage and RootPage.CurInputDeviceType == ECommonInputType.Gamepad and RootPage.AddTimer then
    RootPage:AddTimer(0.01, function()
      if not RootPage or not RootPage.PersonInfoMainPage then
        return
      end
      RootPage.PersonInfoMainPage:FreshFocusLeaveEditListView()
      RootPage.PersonInfoMainPage:SetOriginFocus()
    end)
  end
end

function M:RestoreMainPageAfterCustomEditClosed()
  local RootPage = self.MainPage
  if not RootPage or not RootPage.PersonInfoMainPage then
    return
  end
  if RootPage.GameInputModeSubsystem and RootPage.GameInputModeSubsystem.GetCurrentInputType then
    RootPage.CurInputDeviceType = RootPage.GameInputModeSubsystem:GetCurrentInputType()
  end
  local PersonInfoMainPage = RootPage.PersonInfoMainPage
  if PersonInfoMainPage.RefreshMainPageStickerPreview then
    PersonInfoMainPage:RefreshMainPageStickerPreview()
  end
  if RootPage.FreshViewByInputDevice then
    RootPage:FreshViewByInputDevice(RootPage.CurInputDeviceType == ECommonInputType.Gamepad)
  end
  if RootPage._RefreshMainPageFocusAfterCustomEditClosed then
    RootPage:_RefreshMainPageFocusAfterCustomEditClosed()
    return
  end
  if PersonInfoMainPage.SetOriginFocus then
    PersonInfoMainPage:SetOriginFocus()
  end
end

function M:GetView(WorldContex)
  return M.Super.GetView(self, WorldContex, PersonInfoCommon.UIName)
end

function M:GetPersonInfo(PlayerInfo)
  UIManager(self):ShowUITip("CommonToastMain", GText("TOAST_DUNGEON_CANCEL_LEAVETEAM"), 1.5)
  self:OpenView(PlayerInfo.Uid)
end

function M:RestoreHistoryRankTab()
  if self.DataPage then
    if self.DataPage.InitNormalBottonKey then
      self.DataPage:InitNormalBottonKey()
    elseif self.DataPage.InitTab then
      self.DataPage:InitTab()
    end
  elseif self.MainPage and self.MainPage.InitTabInfo then
    self.MainPage:InitTabInfo()
  end
end

function M:OnCloseGuildWarHistoryRank()
  if not self.HistoryRankPage then
    return
  end
  if self.DataPage then
    self.DataPage:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.DataPage.IsClosing = false
  end
  self:RestoreHistoryRankTab()
  if self.DataPage and self.DataPage.SetFocus then
    self.DataPage:SetFocus()
  end
  self.HistoryRankPage.IsClosing = true
end

function M:ReallyCloseGuildWarHistoryRank(Page)
  if not self.HistoryRankPage or not self.HistoryRankPage.IsClosing then
    return
  end
  if Page then
    Page:RemovefromParent()
  end
  self.HistoryRankPage = nil
end

function M:CloseGuildWarHistoryRank()
  self:OnCloseGuildWarHistoryRank()
  self:ReallyCloseGuildWarHistoryRank(self.HistoryRankPage)
end

function M:OpenGuildWarHistoryRank()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  self.HistoryRankOpenToken = (self.HistoryRankOpenToken or 0) + 1
  local Token = self.HistoryRankOpenToken
  local BaseInfo = PersonInfoModel:GetGuildWarHistoryBaseInfo()
  
  local function OpenWithRecord(RankRecord)
    if self.IsDestroied or Token ~= self.HistoryRankOpenToken then
      return
    end
    local TopNInfo = PersonInfoModel:BuildGuildWarHistoryTopN(BaseInfo, RankRecord or {})
    local Params = GuildWarUtils.BuildHistoryRankParams(TopNInfo)
    local Manager = UIManager(self)
    local ExistRank = Manager and Manager:GetUI("CommonRanking") or nil
    if IsValid(ExistRank) then
      if ExistRank._bIsClosing and type(ExistRank.ReloadWhileClosing) == "function" then
        ExistRank:ReloadWhileClosing(Params)
        return
      end
      local Entry = self.MainPage
      if IsValid(Entry) then
        local Page = Entry.PersonInfoMainPage
        if IsValid(Page) then
          Page.bStackCovered = true
          PreviewLevelHandoffMask.Show(Entry)
          local Service = Page.ActorController and Page.ActorController.SceneService
          if Service and Service.UnloadScene then
            Service:UnloadScene(true)
          end
        end
      end
      ExistRank._bStackCovered = nil
      if ExistRank.PreviewScene then
        ExistRank.PreviewScene.bStackCovered = nil
      end
      local bPlaced = Manager:PlaceUIStateToTop("CommonRanking")
      if IsValid(ExistRank) then
        local CurrentState = Manager.GetCurrentState and Manager:GetCurrentState() or nil
        if bPlaced or CurrentState == ExistRank then
          ExistRank:OnLoaded(Params)
        end
      end
      return
    end
    Manager:LoadUINew("CommonRanking", Params)
  end
  
  if PersonInfoModel.DebugCachedRankData then
    OpenWithRecord(PersonInfoModel.DebugCachedRankData)
    return
  end
  if PersonInfoModel:IsOwener() then
    Avatar:GetRaidSeasonRankRecord(function(ErrCode, Ret)
      if ErrorCode:Check(ErrCode) then
        OpenWithRecord(Ret)
      else
        OpenWithRecord({})
      end
    end)
    return
  end
  OpenWithRecord(PersonInfoModel.OtherRaidSeasonRankRecord or {})
end

function M:PlaceOrLoadCommonRanking(Params)
  local Manager = UIManager(self)
  if not Manager then
    return
  end
  local ExistRank = Manager:GetUI("CommonRanking")
  if IsValid(ExistRank) then
    if ExistRank._bIsClosing and type(ExistRank.ReloadWhileClosing) == "function" then
      ExistRank:ReloadWhileClosing(Params)
      return
    end
    local Entry = self.MainPage
    if IsValid(Entry) then
      local Page = Entry.PersonInfoMainPage
      if IsValid(Page) then
        Page.bStackCovered = true
        PreviewLevelHandoffMask.Show(Entry)
        local Service = Page.ActorController and Page.ActorController.SceneService
        if Service and Service.UnloadScene then
          Service:UnloadScene(true)
        end
      end
    end
    ExistRank._bStackCovered = nil
    if ExistRank.PreviewScene then
      ExistRank.PreviewScene.bStackCovered = nil
    end
    local bPlaced = Manager:PlaceUIStateToTop("CommonRanking")
    if IsValid(ExistRank) then
      local CurrentState = Manager.GetCurrentState and Manager:GetCurrentState() or nil
      if bPlaced or CurrentState == ExistRank then
        ExistRank:OnLoaded(Params)
      end
    end
    return
  end
  Manager:LoadUINew("CommonRanking", Params)
end

local RANK_OPEN_TIMEOUT_SEC = 2
local RANK_WAIT_BUDGET_SEC = 0.6

function M:BuildRaidHistoryRows(RankRecord)
  local BaseInfo = PersonInfoModel:GetGuildWarHistoryBaseInfo()
  return PersonInfoModel:BuildGuildWarHistoryTopN(BaseInfo, RankRecord or {})
end

function M:PrefetchPersonalRanking()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not PersonInfoModel:IsOwener() then
    return
  end
  local Cache = self.RankPrefetch
  if not Cache then
    Cache = {
      Rift = {State = "idle"},
      Raid = {State = "idle"},
      Waiters = {}
    }
    self.RankPrefetch = Cache
  end
  
  local function Finish(Kind)
    local Waiters = Cache.Waiters[Kind]
    Cache.Waiters[Kind] = nil
    if not Waiters then
      return
    end
    for _, Cb in ipairs(Waiters) do
      Cb(Cache[Kind].Records)
    end
  end
  
  local function Request(Kind, MethodName)
    local Slot = Cache[Kind]
    if Slot.State == "success" or Slot.State == "inflight" then
      return
    end
    if type(Avatar[MethodName]) ~= "function" then
      Slot.State = "failed"
      return
    end
    Slot.State = "inflight"
    Avatar[MethodName](Avatar, function(ErrCode, Ret)
      if self.RankPrefetch ~= Cache then
        return
      end
      if ErrorCode:Check(ErrCode) then
        Slot.State = "success"
        Slot.Records = Ret
      else
        Slot.State = "failed"
        Slot.Records = nil
      end
      Finish(Kind)
    end)
  end
  
  Request("Raid", "GetRaidSeasonRankRecord")
end

function M:ConsumeRankPrefetch(Kind, OnReady)
  local Cache = self.RankPrefetch
  if not Cache then
    return false
  end
  local Slot = Cache[Kind]
  if not Slot then
    return false
  end
  if Slot.State == "success" then
    OnReady(Slot.Records)
    return true
  end
  if Slot.State == "inflight" then
    Cache.Waiters[Kind] = Cache.Waiters[Kind] or {}
    table.insert(Cache.Waiters[Kind], OnReady)
    return true
  end
  return false
end

function M:RefreshOpenRankingRaidTab(Rows)
  local Manager = UIManager(self)
  local RankUI = Manager and Manager:GetUI("CommonRanking") or nil
  if not IsValid(RankUI) or type(RankUI.Params) ~= "table" then
    return
  end
  if RankUI.Params.SourceTag ~= PersonInfoRankingParams.SourceTag then
    return
  end
  local RaidTabId = PersonInfoRankingParams.RaidTabId
  local ParamsTopN = RankUI.Params.TopNRankInfo
  if type(ParamsTopN) ~= "table" or nil == ParamsTopN[RaidTabId] then
    return
  end
  local NewRows = Rows or {}
  ParamsTopN[RaidTabId] = NewRows
  RankUI.TopNRankInfo = RankUI.TopNRankInfo or {}
  RankUI.TopNRankInfo[RaidTabId] = NewRows
  if RankUI.TopNContents then
    RankUI.TopNContents[RaidTabId] = nil
  end
  if RankUI.TabId ~= RaidTabId then
    return
  end
  if RankUI.UpdateRankInfos then
    RankUI:UpdateRankInfos(RaidTabId)
  end
  if type(RankUI.Params.OnTabActivated) == "function" then
    RankUI.Params.OnTabActivated(RankUI, RaidTabId, RaidTabId)
  end
end

function M:OpenPersonalRanking()
  DebugPrint("PersonInfo OpenPersonalRanking")
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    DebugPrint("PersonInfo OpenPersonalRanking no avatar")
    return
  end
  self.HistoryRankOpenToken = (self.HistoryRankOpenToken or 0) + 1
  local Token = self.HistoryRankOpenToken
  PersonInfoModel:CancelWaitOtherRaidRankRecord()
  local bOpened = false
  local Pending = {Rift = nil, Raid = nil}
  local bRiftDone, bRaidDone = true, false
  local TimerKey = "PersonInfoRankOpenTimeout"
  
  local function OpenOnce()
    if bOpened or self.IsDestroied or Token ~= self.HistoryRankOpenToken then
      return
    end
    if not bRiftDone or not bRaidDone then
      return
    end
    bOpened = true
    self:StopTimer(TimerKey)
    local TargetUid = PersonInfoModel:IsOwener() and Avatar.Uid or PersonInfoModel:GetOtherPersonUid()
    self:PlaceOrLoadCommonRanking(PersonInfoRankingParams.Build(Pending.Rift or {}, Pending.Raid or {}, TargetUid))
  end
  
  local function MarkRaidDone(Rows)
    bRaidDone = true
    Pending.Raid = Rows
    if bOpened then
      self:RefreshOpenRankingRaidTab(Rows)
      return
    end
    OpenOnce()
  end
  
  local bOwner = PersonInfoModel:IsOwener()
  
  local function ApplyOtherRaidRows()
    local TargetUid = PersonInfoModel:GetOtherPersonUid()
    local Cached = PersonInfoModel:GetOtherRaidRankRecord(TargetUid)
    if not Cached and PersonInfoModel:HasRaidSeasonHistory() then
      Cached = PersonInfoModel.OtherRaidSeasonRankRecord
    end
    if not Cached then
      return false
    end
    MarkRaidDone(self:BuildRaidHistoryRows(Cached))
    return true
  end
  
  local bFlushImmediately = false
  if bOwner then
    self:AddTimer(RANK_OPEN_TIMEOUT_SEC, function()
      bRiftDone = true
      bRaidDone = true
      OpenOnce()
    end, false, 0, TimerKey, true)
  else
    local Budget = RANK_WAIT_BUDGET_SEC
    local ReadyTime = PersonInfoModel.OtherInfoReadyTime
    if ReadyTime and GWorld and GWorld.GetCurrentTime then
      local Remain = Budget - (GWorld:GetCurrentTime() - ReadyTime)
      if Budget > Remain then
        Budget = Remain
      end
    end
    if Budget > 0 then
      self:AddTimer(Budget, function()
        if not bRaidDone then
          ApplyOtherRaidRows()
        end
        bRiftDone = true
        bRaidDone = true
        OpenOnce()
      end, false, 0, TimerKey, true)
    else
      bFlushImmediately = true
    end
  end
  if bOwner then
    local bFromPrefetch = self:ConsumeRankPrefetch("Raid", function(Records)
      if self.IsDestroied or Token ~= self.HistoryRankOpenToken then
        return
      end
      MarkRaidDone(self:BuildRaidHistoryRows(Records))
    end)
    if not bFromPrefetch then
      if type(Avatar.GetRaidSeasonRankRecord) == "function" then
        Avatar:GetRaidSeasonRankRecord(function(ErrCode, Ret)
          if self.IsDestroied or Token ~= self.HistoryRankOpenToken then
            return
          end
          local Records = ErrorCode:Check(ErrCode) and Ret or nil
          MarkRaidDone(self:BuildRaidHistoryRows(Records))
        end)
      else
        MarkRaidDone(self:BuildRaidHistoryRows(nil))
      end
    end
  elseif not ApplyOtherRaidRows() then
    if PersonInfoModel:HasRaidSeasonHistory() then
      DebugPrint("PersonInfo OpenPersonalRanking wait other raid rank record")
      PersonInfoModel:WaitOtherRaidRankRecord(PersonInfoModel:GetOtherPersonUid(), function(RankRecord)
        if self.IsDestroied or Token ~= self.HistoryRankOpenToken then
          return
        end
        MarkRaidDone(self:BuildRaidHistoryRows(RankRecord))
      end)
    else
      MarkRaidDone(self:BuildRaidHistoryRows(nil))
    end
  end
  if bFlushImmediately then
    if not bRaidDone then
      ApplyOtherRaidRows()
    end
    bRiftDone = true
    bRaidDone = true
    OpenOnce()
  end
end

function M:OnClose()
  self.HistoryRankOpenToken = (self.HistoryRankOpenToken or 0) + 1
  self:StopTimer("PersonInfoRankOpenTimeout")
  self.RankPrefetch = nil
  PersonInfoModel:CancelWaitOtherRaidRankRecord()
  local FocusWidget = UIManager(self):GetLastestAndFocusableUIWidgetObj()
  if FocusWidget and FocusWidget.SetFocus_Lua and type(FocusWidget.SetFocus_Lua) == "function" then
    FocusWidget:SetFocus_Lua()
  end
  self.CurPage = nil
  self.MainPage = nil
  self.EditPage = nil
  self.DataPage = nil
  if self.HistoryRankPage then
    self.HistoryRankPage:RemovefromParent()
    self.HistoryRankPage = nil
  end
  PersonInfoModel:ClearModel()
  PersonInfoDataModel:ClearModel()
end

_G.PersonInfoController = M
return M

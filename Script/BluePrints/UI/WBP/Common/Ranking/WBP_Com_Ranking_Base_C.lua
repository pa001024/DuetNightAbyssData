require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local RankingPreviewScene = require("BluePrints.UI.WBP.Common.Ranking.RankingPreviewScene")
local RankingAppearancePreview = require("BluePrints.UI.WBP.Common.Ranking.RankingAppearancePreview")
local PreviewLevelHandoffMask = require("BluePrints.UI.Common.Preview.PreviewLevelHandoffMask")
local StickerPreviewHost = require("BluePrints.UI.WBP.PersonInfo.Edit.PersonInfo_CustomEditStickerPreviewHost")
local ArmoryActorController = require("BluePrints.UI.WBP.Armory.ActorController.Armory_ActorController")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})
StickerPreviewHost.BindMethods(M)
M._components = {
  "BluePrints.UI.WBP.Armory.MainComponent.Armory_PointerInputComponent",
  "BluePrints.UI.KeyInputComponent"
}
local TypeWidgetPath = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/WBP_Com_Ranking_Type.WBP_Com_Ranking_Type'"
local RANKING_NEXT_FRAME_SEC = 0.001
M.RankEmptyPreviewTag = "RankingEmptyPreview"

function M:Initialize()
  self._SubTabStripOriginWidth = nil
  self._SubTabStripOriginX = nil
  self._CoveredCustomDisplayRevision = nil
end

function M:Construct()
  M.Super.Construct(self)
  self:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self:InitRankingEmptyContent()
end

function M:InitRankingEmptyContent()
  if self.List_Ranking and self.List_Ranking.OnCreateEmptyContent then
    self.List_Ranking.OnCreateEmptyContent:Bind(self, self.OnCreateRankingEmptyContent)
  end
end

function M:ShouldFillRankingEmptyContent()
  local Params = self.Params
  if not Params or Params.FillRankingEmptyContent == nil then
    return true
  end
  return Params.FillRankingEmptyContent == true
end

function M:OnCreateRankingEmptyContent()
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Empty = true
  Content.TabId = self.TabId or 1
  Content.ParentWidget = self
  Content.Columns = self:BuildEmptyColumns(self:GetEffectiveColumnSchema(Content.TabId))
  return Content
end

function M:ResolveDefaultRankIndex(TabId)
  TabId = TabId or self.TabId or 1
  local SavedRankNum = self.SelectedRankNumByTab and self.SelectedRankNumByTab[TabId]
  if SavedRankNum and self.ValidItemNum and SavedRankNum >= 1 and SavedRankNum <= self.ValidItemNum then
    return SavedRankNum - 1
  end
  return 0
end

function M:EnsureDefaultSelectedRankNum(TabId)
  TabId = TabId or self.TabId or 1
  if not self.SelectedRankNumByTab then
    self.SelectedRankNumByTab = {}
  end
  if not self.ValidItemNum or self.ValidItemNum <= 0 then
    return
  end
  local SavedRankNum = self.SelectedRankNumByTab[TabId]
  if not SavedRankNum or SavedRankNum < 1 or SavedRankNum > self.ValidItemNum then
    self.SelectedRankNumByTab[TabId] = 1
  end
  local Index = self:ResolveDefaultRankIndex(TabId)
  self.NavigatedRankIndex = Index
  local Content = self:GetRankItemContentByIndex(Index)
  if Content and not Content.Empty then
    self.LastClickedItem = Content
  end
end

function M:SelectDefaultRankEntry()
  if not (self.List_Ranking and self.ValidItemNum) or self.ValidItemNum <= 0 then
    return
  end
  local TabId = self.TabId or 1
  local Index = self:ResolveDefaultRankIndex(TabId)
  self.NavigatedRankIndex = Index
  self.List_Ranking:NavigateToIndex(Index)
  self:RemoveTimer("RankingSelectDefaultEntry")
  self.bAutoSelectingRankEntry = true
  local FocusRequestId = self._RankingFocusRequestId or 0
  self:AddTimer(0.05, function()
    if not IsValid(self) or FocusRequestId ~= (self._RankingFocusRequestId or 0) then
      return
    end
    if (self.TabId or 1) ~= TabId or self.IsGamePad and not self:CanFocusRankingList() then
      self.bAutoSelectingRankEntry = false
      return
    end
    local Content = self:GetRankItemContentByIndex(Index)
    if not Content or Content.Empty then
      self.bAutoSelectingRankEntry = false
      return
    end
    local SelectedRankNum = self.SelectedRankNumByTab and self.SelectedRankNumByTab[TabId]
    if SelectedRankNum == Content.RankNum then
      if self.bRankingListScrollReady then
        self:ScrollRankListToIndex(Index)
      else
        self.PendingMyselfScrollIndex = Index
      end
      if self.IsShowActor and self._PreviewRankContent ~= Content then
        self._PreviewRankContent = Content
        self:RequestRankTargetPreview(nil, Content.RankInfo)
      end
      self:RefreshDisplayedRankSelection(nil, nil)
    else
      if not self.bRankingListScrollReady then
        self.PendingMyselfScrollIndex = Index
      end
      self:ApplyRankListSelection(Index, true)
    end
    if self.IsGamePad and self.FocusSelectedListEntry then
      self:FocusSelectedListEntry(Index, true)
    end
    self.bAutoSelectingRankEntry = false
  end, false, 0, "RankingSelectDefaultEntry", true)
end

function M:CancelRankingDeferredFocus()
  self._RankingFocusRequestId = (self._RankingFocusRequestId or 0) + 1
  self:RemoveTimer("RankingSelectDefaultEntry")
  self:RemoveTimer("RankingDeferredScroll")
  self:RemoveTimer("RankingDeferredFocus")
  self.bAutoSelectingRankEntry = false
end

function M:CancelRankingTransientInput()
  self:CancelRankingDeferredFocus()
  self.PendingMyselfScrollIndex = nil
  if self.CancelRankingLongPresses then
    self:CancelRankingLongPresses()
  end
end

function M:CanFocusRankingList()
  if self.IsGamePad == false or false == self._bRankingShown or self._bIsClosing or self._bStackCovered or self:IsRankingUIHidden() then
    return false
  end
  if self:GetActiveRankingPopup() or self:IsSelectedItemHeadMenuOpen() then
    return false
  end
  if self.CanSwitchQa or self.IsHeaderQaMenuOpen and self:IsHeaderQaMenuOpen() then
    return false
  end
  if self.Sort_Visible and self.Sort_Visible.IsListViewOpened or self.SortUp and self.SortUp.IsListViewOpened then
    return false
  end
  return true
end

function M:CancelPendingRankSelection()
  self:CancelRankingTransientInput()
end

function M:ReceiveExitState(StackAction)
  self:CancelRankingTransientInput()
  M.Super.ReceiveExitState(self, StackAction)
  if 0 ~= StackAction then
    return
  end
  local Manager = UIManager(self)
  local IncomingName
  if Manager and Manager.CurrentUIList then
    local UINameList = Manager.CurrentUIList:ToTable()
    IncomingName = UINameList[#UINameList]
  end
  if "PersonInfoPageMain" ~= IncomingName and "AppearanceMain" ~= IncomingName then
    return
  end
  self._bStackCovered = true
  local Context = self.PreviewContext
  if Context then
    Context.BuildingPreview = nil
    if Context.HiddenPreview then
      self:ConsumeHiddenRankPreview(false)
      self.PreviewScene:ClearPreviewForEmptyBoard()
    end
    Context.AppliedPreview = nil
  end
  if "PersonInfoPageMain" == IncomingName and self.Avatar then
    self._CoveredCustomDisplayRevision = self.Avatar.LocalCustomDisplayRevision or 0
  end
  PreviewLevelHandoffMask.Show(self)
  if self.PreviewScene and self.PreviewScene.ReleaseLevelForStack then
    self.PreviewScene:ReleaseLevelForStack()
  end
  local Controller = self.DefaultArmoryController
  if Controller and self.ActorController == Controller and self._DefaultArmoryArgs then
    self._PendingDefaultArmoryPreview = self._DefaultArmoryArgs
    if not self._bDefaultArmoryLevelUnloaded then
      self._bDefaultArmoryLevelUnloaded = true
      Controller:UnloadPreviewScene(true)
    end
  end
end

function M:ReceiveEnterState(StackAction)
  M.Super.ReceiveEnterState(self, StackAction)
  if 1 ~= StackAction or not self._bStackCovered then
    return
  end
  local CoveredRevision = self._CoveredCustomDisplayRevision
  self._CoveredCustomDisplayRevision = nil
  local Avatar = self.Avatar
  local Context = self.PreviewContext
  if nil ~= CoveredRevision and Avatar and Context and not Context.bBackgroundOnly and CoveredRevision ~= (Avatar.LocalCustomDisplayRevision or 0) and self:IsSelfUid(Context.PendingPreviewUid or self._RankingStickerUid) then
    RankingAppearancePreview:RequestPreview(Context, Avatar.Uid)
  end
  self._bStackCovered = nil
  if self.PreviewScene and self.PreviewScene.RestoreLevelForStack then
    self.PreviewScene:RestoreLevelForStack()
  end
  local Pending = self._PendingDefaultArmoryPreview
  self._PendingDefaultArmoryPreview = nil
  if Pending then
    if not self._bDefaultArmoryLevelUnloaded then
      PreviewLevelHandoffMask.Hide(self)
    end
    local bShown = self:ShowDefaultArmoryPreview(Pending.DummyAvatar, Pending.CharData, Pending.WeaponData, Pending.bBackgroundOnly, Pending.PreviewUid, Pending.PreviewRequestId)
    if not bShown then
      self:HandleDefaultArmoryPreviewFailure(Pending)
    end
  end
end

function M:Destruct()
  self:CloseOpenedRankHeadMenus()
  self._bRankingShown = false
  self._bStackCovered = nil
  self._CoveredCustomDisplayRevision = nil
  if self._bIsClosing then
    self:BlockAllUIInput(false)
    self._bIsClosing = false
  end
  self:UnloadRankingResetTimeWidget()
  self:CancelPendingRankSelection()
  self:RemoveTimer("RankingFillEmptyContent")
  self:RemoveTimer("RankingFillEmptyReady")
  self:RemoveTimer("RankingScrollRefresh")
  self:RemoveTimer("FitRankingSubTab")
  self:RemoveTimer("DelaySelectTab")
  self:UnbindAllFromAnimationFinished(self.Out)
  if self.SubTab and self.SubTab.BindEventOnTabSelected then
    self.SubTab:BindEventOnTabSelected(nil, nil)
  end
  if self.SubTab02 and self.SubTab02.BindEventOnTabSelected then
    self.SubTab02:BindEventOnTabSelected(nil, nil)
  end
  if self.List_Ranking then
    if self.List_Ranking.OnCreateEmptyContent then
      self.List_Ranking.OnCreateEmptyContent:Unbind()
    end
    if self.List_Ranking.BP_OnItemClicked then
      self.List_Ranking.BP_OnItemClicked:Clear()
    end
    if self.List_Ranking.BP_OnItemIsHoveredChanged then
      self.List_Ranking.BP_OnItemIsHoveredChanged:Clear()
    end
    if self.List_Ranking.OnListViewScrolled then
      self.List_Ranking.OnListViewScrolled:Clear()
    end
  end
  EventManager:RemoveEvent(EventID.OnPlayerRankAccessoryInfo, self, self.OnPlayerRankAccessoryInfo)
  self:ResetRankingUIHiddenState()
  if self.PreviewContext then
    self.PreviewContext.PendingPreviewUid = nil
    self.PreviewContext.PendingPreviewRankInfo = nil
  end
  local DefaultArmoryController = self.DefaultArmoryController
  if DefaultArmoryController and DefaultArmoryController.IsPreviewSceneLoading then
    PreviewLevelHandoffMask.Hide(self)
  end
  self:DestroyDefaultArmoryPreview()
  if self.PreviewScene then
    self.PreviewScene:Destroy()
    self.PreviewScene = nil
  end
  self.PreviewContext = nil
  self:ClearRankingStickerPreview()
  self._SubTabStripOriginWidth = nil
  self._SubTabStripOriginX = nil
  M.Super.Destruct(self)
end

function M:OnLoaded(...)
  self:CancelRankingTransientInput()
  self.Params = (...) or {}
  self.MainTab = self.Params.MainTab or {}
  self.TopNRankInfo = self.Params.TopNRankInfo or {}
  self.SelfRankInfo = self.Params.SelfRankInfo or {}
  self.bSelfBarEnabled = self.Params.SelfRankInfo ~= nil
  self.ColumnSchema = self.Params.ColumnSchema or {}
  self.PreviewActorTabId = self.Params.PreviewActorTabId or 1
  self.Avatar = GWorld:GetAvatar()
  self._bRankingShown = false
  self._bIsClosing = false
  self._bStackCovered = nil
  self._CoveredCustomDisplayRevision = nil
  self:DestroyDefaultArmoryPreview()
  if self.PreviewScene then
    self.PreviewScene:Destroy()
    self.PreviewScene = nil
  end
  self:ClearRankingStickerPreview()
  if self.PreviewContext then
    self.PreviewContext.PendingPreviewUid = nil
    self.PreviewContext.PendingPreviewRankInfo = nil
    self.PreviewContext = nil
  end
  local BgParams = self.Params.BgParams
  self.IsShowActor = not BgParams or not BgParams.BgWidgetPath
  self.PreviewScene = nil
  self.PreviewContext = nil
  EventManager:AddEvent(EventID.OnPlayerRankAccessoryInfo, self, self.OnPlayerRankAccessoryInfo)
  self.SelectedRankNumByTab = {}
  local ShowTeamCfg = self.Params.FilterBar and self.Params.FilterBar.ShowTeam
  self.bShowTeam = not ShowTeamCfg or ShowTeamCfg.bEnable ~= true or true == ShowTeamCfg.bDefaultChecked
  self.bShowTeamByTab = {}
  self.TopNContents = {}
  self.SelfContents = {}
  self.SelfRankNumByTab = {}
  self.TabId = nil
  self.PrimaryTabId = nil
  self.LastClickedItem = nil
  self.NavigatedRankIndex = 0
  self.ValidItemNum = 0
  self.bAutoSelectingRankEntry = false
  self.bRankingListScrolling = false
  self._HoveredRankContent = nil
  self._PreviewRankContent = nil
  self:ResetRankingUIHiddenState()
  self:InitMainTab()
  self:InitSubTab()
  self:InitRankingChromeTexts()
  self:InitBackground()
  self:ShowRankingUI()
end

function M:ForceHideStackUnderUI()
  local UiMgr = UIManager(self)
  local UnderUI = UiMgr and UiMgr:GetUnderState()
  if not UnderUI or not IsValid(UnderUI) then
    return
  end
  if UnderUI.CancelTweenOutSystemStackChange then
    UnderUI:CancelTweenOutSystemStackChange()
  end
  if UnderUI.SetUIVisibilityTag then
    UnderUI:SetUIVisibilityTag(UIConst.CommonHideTagName.UIStackChange, true, UE4.ESlateVisibility.Collapsed)
  elseif UnderUI.SetVisibility then
    UnderUI:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function M:ShowRankingUI()
  if self._bRankingShown or not IsValid(self) then
    return
  end
  self._bRankingShown = true
  self:ForceHideStackUnderUI()
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:PlayInAnimation()
  self:RequestFillRankingEmptyContent()
end

function M:InitMainTab()
  if IsValid(self.MainTabSubWidget) then
    self.MainTabSubWidget:RemoveFromParent()
    self.MainTabSubWidget = nil
  end
  local SubWidgetInfo = self.MainTab.SubWidgetInfo
  if not SubWidgetInfo then
    return
  end
  self.MainTabSubWidget = UIManager(self):CreateWidget(SubWidgetInfo.WidgetPath)
  if self.MainTabSubWidget then
    self.Tab.Pos_Common:AddChild(self.MainTabSubWidget)
    if self.MainTabSubWidget.Init then
      self.MainTabSubWidget:Init({Parent = self})
    end
  end
end

function M:ApplyRankingSeasonBoard(SeasonTabId)
  local Boards = self.Params and self.Params.BoardsBySeason
  local Board = Boards and Boards[SeasonTabId]
  if type(Board) ~= "table" then
    return false
  end
  self.SeasonTabId = SeasonTabId
  if Board.SubTab then
    self.Params.SubTab = Board.SubTab
  end
  if Board.ColumnSchema then
    self.Params.ColumnSchema = Board.ColumnSchema
    self.ColumnSchema = Board.ColumnSchema
  end
  if Board.TopNRankInfo then
    self.Params.TopNRankInfo = Board.TopNRankInfo
    self.TopNRankInfo = Board.TopNRankInfo
  end
  self.Params.SelfRankInfo = Board.SelfRankInfo or {}
  self.SelfRankInfo = self.Params.SelfRankInfo
  if Board.PreviewActorTabId then
    self.Params.PreviewActorTabId = Board.PreviewActorTabId
    self.PreviewActorTabId = Board.PreviewActorTabId
  end
  if Board.ResetEndTime ~= nil then
    self.Params.ResetEndTime = Board.ResetEndTime
  end
  if nil ~= Board.RankEmptyText then
    self.Params.RankEmptyText = Board.RankEmptyText
  end
  return true
end

function M:InitSubTab()
  if not self.Params then
    return
  end
  if self.Text_Title then
    local Title = GText(self.Params.TitleText or "")
    if Title and "" ~= Title then
      self.Text_Title:SetText(Title)
      self.Text_Title:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Text_Title:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  self:SetSecondarySubTabVisible(false)
  local Tabs = self.Params.SubTab
  if not Tabs or #Tabs <= 1 then
    if self.Panel_Tab then
      self.Panel_Tab:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    local FirstTabId = Tabs and Tabs[1] and Tabs[1].TabId or 1
    self:UpdateSubTab(nil, {TabId = FirstTabId})
    return
  end
  if self.Panel_Tab then
    self.Panel_Tab:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.SubTab then
    self.SubTab:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    local LocalizedTabs = {}
    for _, Tab in ipairs(Tabs) do
      local TabCopy = {}
      for Key, Value in pairs(Tab) do
        TabCopy[Key] = Value
      end
      if Tab.bTextResolved ~= true then
        TabCopy.Text = GText(Tab.Text or "")
      end
      table.insert(LocalizedTabs, TabCopy)
    end
    self.SubTab:Init({
      Tabs = LocalizedTabs,
      SoundFunc = function()
        AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_sort_tab", nil, nil)
      end
    })
    self.SubTab:BindEventOnTabSelected(self, self.UpdateSubTab)
    local DefaultIndex = 1
    local DefaultTabId = self.Params.DefaultSubTabId
    if DefaultTabId then
      for Index, Tab in ipairs(Tabs) do
        if Tab.TabId == DefaultTabId then
          DefaultIndex = Index
          break
        end
      end
    end
    local FirstTabId = Tabs[DefaultIndex] and Tabs[DefaultIndex].TabId or 1
    self:UpdateSubTab(nil, {TabId = FirstTabId})
    self:AddTimer(0.1, function()
      if not IsValid(self) or not self.SubTab then
        return
      end
      self.SubTab:SelectTab(DefaultIndex)
      if self.IsGamePad and self.FocusSelectedItem then
        self:FocusSelectedItem()
      elseif self.IsGamePad and self.FocusSelectedListEntry then
        self:FocusSelectedListEntry(self.NavigatedRankIndex or 0, true)
      else
        self:SetFocus()
      end
    end, nil, nil, "DelaySelectTab", true)
    if self.BlockSubTabGamepadNavigation then
      self:BlockSubTabGamepadNavigation()
    end
  end
end

function M:GetPrimaryTabChildren(PrimaryTabId)
  local Tabs = self.Params and self.Params.SubTab
  if not Tabs then
    return nil
  end
  for _, Tab in ipairs(Tabs) do
    if Tab.TabId == PrimaryTabId then
      local Children = Tab.Children
      if type(Children) == "table" and #Children > 0 then
        return Children
      end
      return nil
    end
  end
  return nil
end

function M:SetSecondarySubTabVisible(bShow)
  if self.Panel_Tab02 then
    self.Panel_Tab02:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if self.SubTab02 then
    self.SubTab02:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:RefreshSecondarySubTab(PrimaryTabId)
  local Children = self:GetPrimaryTabChildren(PrimaryTabId)
  if not Children then
    if self.SubTab02 and self.SubTab02.BindEventOnTabSelected then
      self.SubTab02:BindEventOnTabSelected(nil, nil)
    end
    self:SetSecondarySubTabVisible(false)
    self:ApplyLeafTabId(PrimaryTabId)
    return
  end
  self:SetSecondarySubTabVisible(true)
  if not self.SubTab02 then
    local FirstChildId = Children[1] and Children[1].TabId or PrimaryTabId
    self:ApplyLeafTabId(FirstChildId)
    return
  end
  local LocalizedChildren = {}
  for _, Tab in ipairs(Children) do
    local TabCopy = {}
    for Key, Value in pairs(Tab) do
      TabCopy[Key] = Value
    end
    if Tab.bTextResolved ~= true then
      TabCopy.Text = GText(Tab.Text or "")
    end
    table.insert(LocalizedChildren, TabCopy)
  end
  self.SubTab02:Init({
    ChildWidgetBPPath = "/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabSubItem01_02.WBP_Com_TabSubItem01_02",
    Tabs = LocalizedChildren,
    LeftKey = "Z",
    RightKey = "C",
    LeftGamePadKey = "DPadLeft",
    RightGamePadKey = "DPadRight",
    SoundFunc = function()
      AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_sort_tab", nil, nil)
    end
  })
  self.SubTab02:BindEventOnTabSelected(self, self.UpdateSecondarySubTab)
  local FirstChildId = Children[1] and Children[1].TabId or PrimaryTabId
  self:ApplyLeafTabId(FirstChildId)
  self.SubTab02:SelectTab(1)
end

local function SetHBoxSlotAutomatic(Child)
  if not (Child and Child.Slot) or not Child.Slot.SetSize then
    return
  end
  local SizeStruct = FSlateChildSize()
  SizeStruct.SizeRule = UE.ESlateSizeRule.Automatic
  Child.Slot:SetSize(SizeStruct)
end

function M:UpdateSecondarySubTab(TabWidget, TabInfo)
  local NewTabId = TabInfo and TabInfo.TabId or self.PrimaryTabId or 1
  self:ApplyLeafTabId(NewTabId)
end

function M:UpdateSubTab(TabWidget, TabInfo)
  local NewPrimaryId = TabInfo and TabInfo.TabId or 1
  if self.PrimaryTabId == NewPrimaryId and self.TabId ~= nil then
    self:UpdateBottomKeyOnSubTabChange()
    return
  end
  self.PrimaryTabId = NewPrimaryId
  self:RefreshSecondarySubTab(NewPrimaryId)
  if self.UpdateDetailButtonVisibility then
    self:UpdateDetailButtonVisibility()
  end
  if self.UpdateSquadViewVisibility then
    self:UpdateSquadViewVisibility()
  end
end

function M:ApplyLeafTabId(LeafTabId)
  LeafTabId = LeafTabId or 1
  if self.TabId == LeafTabId then
    self:UpdateBottomKeyOnSubTabChange()
    return
  end
  local PrevTabId = self.TabId
  self.TabId = LeafTabId
  if self.bShowTeamByTab[LeafTabId] ~= nil then
    self.bShowTeam = self.bShowTeamByTab[LeafTabId]
    if self.CheckBox_ShowTeam and self.CheckBox_ShowTeam.SetChecked then
      self.CheckBox_ShowTeam:SetChecked(self.bShowTeam, false)
    end
  end
  self:UpdateRankInfos(LeafTabId)
  self:UpdateSelfInfos(LeafTabId)
  self:UpdateHeaderInfo(LeafTabId)
  self:UpdateBottomKeyOnSubTabChange()
  if self.Params and type(self.Params.OnTabActivated) == "function" then
    self.Params.OnTabActivated(self, LeafTabId, PrevTabId)
  end
  if PrevTabId and LeafTabId ~= PrevTabId and self.Change then
    self:PlayAnimation(self.Change)
  end
end

function M:InitRankingChromeTexts()
  local function ApplyOptionalText(Widget, TextKey)
    if not Widget then
      return
    end
    local Text = GText(TextKey or "")
    if not Text or "" == Text then
      Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
      return
    end
    Widget:SetText(Text)
    Widget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  
  local Params = self.Params or {}
  ApplyOptionalText(self.Text_ResetTime or self:FindRankingWidget("Text_ResetTime"), Params.ResetTimeText)
  ApplyOptionalText(self.Text_RewardTime or self:FindRankingWidget("Text_RewardTime"), Params.RewardTimeText)
end

local RankingTabTimePath = "WidgetBlueprint'/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabTime.WBP_Com_TabTime'"
local RankingTabHideUIPath = "WidgetBlueprint'/Game/UI/WBP/Common/Button/WBP_Com_BtnVisible02.WBP_Com_BtnVisible02'"
M.RankingResetTimeInterval = 1
M.RankingResetTimerKey = "RankingResetTimeTick"

function M:GetRankingResetTimeTipText()
  local Text = self.Params and self.Params.ResetTimeTipText
  if type(Text) ~= "string" or "" == Text then
    return GText("UI_GameEvent_EventTimeRemain")
  end
  if string.match(Text, "^[%w_]+$") then
    local Translated = GText(Text)
    if Translated and "" ~= Translated and Translated ~= Text then
      return Translated
    end
  end
  return Text
end

function M:GetRankingResetTimeHost()
  if not IsValid(self.Tab) then
    return nil
  end
  if IsValid(self.MainTabSubWidget) and IsValid(self.Tab.Pos_Right) then
    return self.Tab.Pos_Right
  end
  return self.Tab.Pos_Common
end

function M:LoadRankingResetTimeWidget()
  local Host = self:GetRankingResetTimeHost()
  if not IsValid(Host) then
    return
  end
  self:UnloadRankingResetTimeWidget()
  Host:ClearChildren()
  self._RankingResetTimeHost = Host
  self.RankingResetTimeWidget = UIManager(self):CreateWidget(RankingTabTimePath, false)
  if IsValid(self.RankingResetTimeWidget) then
    Host:AddChild(self.RankingResetTimeWidget)
  else
    Host:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Params and self.Params.bUseTabHideUIButton then
    self:LoadRankingTabHideUIButton()
  end
end

function M:LoadRankingTabHideUIButton()
  local Host = self.Tab.Pos_Right
  if not IsValid(Host) or Host == self._RankingResetTimeHost or Host:GetChildrenCount() > 0 then
    return
  end
  local Widget = UIManager(self):CreateWidget(RankingTabHideUIPath, false)
  local VisibleButton = IsValid(Widget) and Widget.Btn_Visible
  local Button = IsValid(VisibleButton) and VisibleButton.Button_Area
  if not IsValid(Button) or not Button.OnClicked then
    return
  end
  if not Host:AddChild(Widget) then
    return
  end
  self.RankingTabHideUIWidget = Widget
  self._RankingTabHideUIHost = Host
  self._RankingTabHideUIHostVisibility = Host:GetVisibility()
  Host:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  Button.OnClicked:Add(self, self.OnHideUIClick)
  self.RankingTabHideUIButton = Button
  if IsValid(self.Btn_Visible) then
    self._RankingOriginalHideUIVisibility = self.Btn_Visible:GetVisibility()
    self.Btn_Visible:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:UnloadRankingResetTimeWidget()
  self:StopRankingResetTimeTick()
  if IsValid(self.RankingTabHideUIButton) then
    self.RankingTabHideUIButton.OnClicked:Remove(self, self.OnHideUIClick)
  end
  self.RankingTabHideUIButton = nil
  if IsValid(self.RankingTabHideUIWidget) then
    self.RankingTabHideUIWidget:RemoveFromParent()
  end
  self.RankingTabHideUIWidget = nil
  if IsValid(self._RankingTabHideUIHost) then
    self._RankingTabHideUIHost:SetVisibility(self._RankingTabHideUIHostVisibility)
  end
  self._RankingTabHideUIHost = nil
  self._RankingTabHideUIHostVisibility = nil
  if IsValid(self.Btn_Visible) and nil ~= self._RankingOriginalHideUIVisibility then
    self.Btn_Visible:SetVisibility(self._RankingOriginalHideUIVisibility)
  end
  self._RankingOriginalHideUIVisibility = nil
  if IsValid(self.RankingResetTimeWidget) then
    self.RankingResetTimeWidget:RemoveFromParent()
    self.RankingResetTimeWidget = nil
  end
  local Host = self._RankingResetTimeHost
  self._RankingResetTimeHost = nil
  if IsValid(Host) then
    Host:ClearChildren()
    Host:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RefreshRankingResetTime()
  local Host = self._RankingResetTimeHost or self:GetRankingResetTimeHost()
  if not IsValid(Host) then
    self:StopRankingResetTimeTick()
    return
  end
  local TimeWidget = self.RankingResetTimeWidget
  if not IsValid(TimeWidget) then
    Host:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:StopRankingResetTimeTick()
    return
  end
  local EndTime = self.Params and self.Params.ResetEndTime
  local Now = TimeUtils and TimeUtils.NowTime and TimeUtils.NowTime() or os.time()
  if not EndTime or EndTime <= Now then
    Host:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:StopRankingResetTimeTick()
    return
  end
  local ComTime = TimeWidget.Com_Time
  if not IsValid(ComTime) or not ComTime.SetTimeText then
    Host:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:StopRankingResetTimeTick()
    return
  end
  local TimeDict = UIUtils.GetLeftTimeStrStyle2(EndTime, Now)
  ComTime:SetTimeText(self:GetRankingResetTimeTipText(), TimeDict)
  Host:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:StartRankingResetTimeTick()
end

function M:StartRankingResetTimeTick()
  if self._bRankingResetTicking then
    return
  end
  self._bRankingResetTicking = true
  self:AddTimer(M.RankingResetTimeInterval, function()
    if not IsValid(self) then
      return
    end
    self:RefreshRankingResetTime()
  end, true, 0, M.RankingResetTimerKey)
end

function M:StopRankingResetTimeTick()
  if not self._bRankingResetTicking then
    return
  end
  self._bRankingResetTicking = false
  self:RemoveTimer(M.RankingResetTimerKey)
end

function M:UpdateRankHeaderVisibility(bHasRankRows)
  if self.HBox_Type then
    local bShow = bHasRankRows or self.Params and self.Params.bShowHeaderWhenEmpty
    self.HBox_Type:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:UpdateHeaderInfo(TabId)
  local HeaderNames = self:GetEffectiveHeaderNames(TabId)
  if not HeaderNames or not self.HBox_Type then
    return
  end
  local TopNInfo = self.TopNRankInfo and self.TopNRankInfo[TabId]
  self:UpdateRankHeaderVisibility(not ComRankingUtils.IsEmptyTable(TopNInfo))
  self.HBox_Type:ClearChildren()
  self.HeaderColumns = {}
  self.QaWidgets = {}
  self.CurQaIndex = nil
  for _, NameInfo in ipairs(HeaderNames) do
    local ColumnWidget = UIManager(self):CreateWidget(TypeWidgetPath)
    if ColumnWidget then
      self.HBox_Type:AddChild(ColumnWidget)
      table.insert(self.HeaderColumns, ColumnWidget)
      local Width = self:GetHeaderDesignWidth(NameInfo.Type)
      if Width then
        SetHBoxSlotAutomatic(ColumnWidget)
        self:SetHeaderColumnWidth(ColumnWidget, Width)
      end
      if ColumnWidget.Text then
        ColumnWidget.Text:SetText(GText(NameInfo.Text or ""))
      end
      if ColumnWidget.Btn_Qa then
        if NameInfo.QaText then
          ColumnWidget.Btn_Qa:Init({
            OwnerWidget = self,
            TextContent = GText(NameInfo.QaText),
            SoundFunc = function(Obj)
              AudioManager(Obj):PlayUISound(Obj, "event:/ui/common/click_btn_small", nil, nil)
            end
          })
          ColumnWidget.Btn_Qa:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
          table.insert(self.QaWidgets, ColumnWidget.Btn_Qa)
        else
          ColumnWidget.Btn_Qa:SetVisibility(UIConst.VisibilityOp.Collapsed)
        end
      end
    end
  end
  local FirstColumn = self.HeaderColumns[1]
  if FirstColumn and FirstColumn.Line then
    FirstColumn.Line:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:GetHeaderDesignWidth(ColumnType)
  local WidgetPath = ComRankingUtils.ColumnWidgetPathByType[ColumnType]
  if not WidgetPath then
    return nil
  end
  self.HeaderDesignWidths = self.HeaderDesignWidths or {}
  local Width = self.HeaderDesignWidths[ColumnType]
  if Width then
    return Width
  end
  local Widget = UIManager(self):CreateWidget(WidgetPath)
  local Content = Widget and Widget.WS_Type
  local Slot = Content and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Content)
  if Slot then
    Width = Slot:GetSize().X
    if Width > 0 then
      self.HeaderDesignWidths[ColumnType] = Width
      return Width
    end
  end
  return nil
end

function M:SetHeaderColumnWidth(ColumnWidget, Width)
  if not ColumnWidget or type(Width) ~= "number" or Width <= 0 then
    return
  end
  local RootWidget = ColumnWidget.WidgetTree and ColumnWidget.WidgetTree.RootWidget
  if RootWidget and RootWidget.SetWidthOverride then
    RootWidget:SetWidthOverride(Width)
  end
end

function M:ShouldShowMyselfBar(TabId)
  TabId = TabId or self.TabId or 1
  local TopNInfo = self.TopNRankInfo and self.TopNRankInfo[TabId]
  if not TopNInfo or ComRankingUtils.IsEmptyTable(TopNInfo) then
    return false
  end
  return true
end

function M:UpdateSelfInfos(TabId)
  TabId = TabId or 1
  if not self:ShouldShowMyselfBar(TabId) then
    if self.Ranking_Myself then
      self.Ranking_Myself:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  if self.Ranking_Myself then
    local Content = self:GetSelfContent(TabId)
    if not Content then
      self.Ranking_Myself:SetVisibility(UIConst.VisibilityOp.Collapsed)
      return
    end
    self.Ranking_Myself:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Ranking_Myself._bIsMyselfBar = true
    self.Ranking_Myself:OnListItemObjectSet(Content)
    if self.Ranking_Myself.EnsureBtnAeraBindings then
      self.Ranking_Myself:EnsureBtnAeraBindings()
    end
    if self.Ranking_Myself.Btn_Aera then
      self.Ranking_Myself.Btn_Aera.OnPressed:Clear()
    end
    if self.Ranking_Myself.ApplySelectedState then
      self.Ranking_Myself:ApplySelectedState(false, false)
    end
  end
end

function M:FindSelfRankInfoOnList(TabId)
  for _, RankInfo in ipairs(self.TopNRankInfo and self.TopNRankInfo[TabId] or {}) do
    if self:IsSelfRankInfo(RankInfo) then
      return RankInfo
    end
  end
  return nil
end

function M:BuildSelfRankInfo(TabId)
  TabId = TabId or 1
  if not self.bSelfBarEnabled then
    return nil
  end
  local CurRankInfo = self:FindSelfRankInfoOnList(TabId) or self.SelfRankInfo and self.SelfRankInfo[TabId] or {}
  return self:BuildRankInfoWithLocalPlayer(CurRankInfo, true)
end

local LocalPlayerDisplayKeys = {
  "HeadIconId",
  "HeadFrameId",
  "Level",
  "Nickname",
  "TitleBefore",
  "TitleAfter",
  "TitleFrame",
  "Signature",
  "Uid"
}

function M:ApplyLocalPlayerDisplayFields(Target)
  local Avatar = self.Avatar
  if Target and Avatar then
    for _, Key in ipairs(LocalPlayerDisplayKeys) do
      Target[Key] = Avatar[Key]
    end
  end
  return Target
end

function M:BuildRankInfoWithLocalPlayer(Source, bForceSelf)
  local RankInfo = {}
  for Key, Value in pairs(Source or {}) do
    RankInfo[Key] = Value
  end
  if bForceSelf or self:IsSelfUid(RankInfo.Uid) then
    self:ApplyLocalPlayerDisplayFields(RankInfo)
  end
  local MembersKey = RankInfo.TeamMembers ~= nil and "TeamMembers" or "Members"
  local Members = RankInfo[MembersKey]
  if type(Members) == "table" then
    local NewMembers
    for Index, Member in ipairs(Members) do
      if type(Member) == "table" and self:IsSelfUid(Member.Uid) then
        if not NewMembers then
          NewMembers = {}
          for CopyIndex, CopyMember in ipairs(Members) do
            NewMembers[CopyIndex] = CopyMember
          end
        end
        local NewMember = {}
        for Key, Value in pairs(Member) do
          NewMember[Key] = Value
        end
        NewMembers[Index] = self:ApplyLocalPlayerDisplayFields(NewMember)
      end
    end
    if NewMembers then
      RankInfo[MembersKey] = NewMembers
    end
  end
  return RankInfo
end

function M:ResolveSelfContentRankNum(TabId)
  TabId = TabId or 1
  local OnListRankNum = self.SelfRankNumByTab and self.SelfRankNumByTab[TabId]
  if OnListRankNum and OnListRankNum >= 1 then
    return OnListRankNum
  end
  local SelfInfo = self.SelfRankInfo and self.SelfRankInfo[TabId]
  local ServerRankNum = SelfInfo and tonumber(SelfInfo.RankNum)
  if ServerRankNum and ServerRankNum >= 1 then
    return ServerRankNum
  end
  return -1
end

function M:RefreshSelfContent(Content, TabId)
  TabId = TabId or 1
  local RankInfo = self:BuildSelfRankInfo(TabId)
  if not RankInfo then
    return false
  end
  local RankNum = self:ResolveSelfContentRankNum(TabId)
  Content.Empty = false
  Content.bIsSelfRow = true
  Content.TabId = TabId
  Content.RankNum = RankNum
  Content.RankInfo = RankInfo
  Content.Columns = self:BuildColumns(self:GetEffectiveColumnSchema(TabId), RankInfo, RankNum, true)
  Content.ParentWidget = self
  Content.SelfAvatar = self.Avatar
  Content.CallbackObj = self
  Content.ClickCallback = self.OnMyselfButtonClicked
  Content.MenuOpenCallback = self.OnHeadMenuOpenChanged
  return true
end

function M:GetSelfContent(TabId)
  TabId = TabId or 1
  if not self.SelfContents then
    self.SelfContents = {}
  end
  if self.SelfContents[TabId] then
    local Cached = self.SelfContents[TabId]
    if not self:RefreshSelfContent(Cached, TabId) then
      self.SelfContents[TabId] = nil
      return nil
    end
    return Cached
  end
  local RankInfo = self:BuildSelfRankInfo(TabId)
  if not RankInfo then
    return
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  self:RefreshSelfContent(Content, TabId)
  self.SelfContents[TabId] = Content
  return Content
end

function M:ClearRankPreview()
  local Scene = self.PreviewScene
  local Controller = Scene and Scene.Controller or nil
  local HiddenPreview = self.PreviewContext and self.PreviewContext.HiddenPreview
  self:ConsumeHiddenRankPreview(false)
  if Controller and (not HiddenPreview or HiddenPreview.Subject.bArmory) then
    if Controller.ClearEntities then
      Controller:ClearEntities()
    elseif Controller.SetPreviewEntitiesHidden then
      Controller:SetPreviewEntitiesHidden("RankingEmptyPreview", true)
    end
  end
  local DefaultController = self.DefaultArmoryController
  if DefaultController and DefaultController.HidePlayerActor then
    DefaultController:HidePlayerActor(M.RankEmptyPreviewTag, true)
  end
  if self.PreviewContext then
    self.PreviewContext.BuildingPreview = nil
    self.PreviewContext.AppliedPreview = nil
    self.PreviewContext.PendingPreviewUid = nil
    self.PreviewContext.PendingPreviewRankInfo = nil
  end
  self._PreviewRankContent = nil
  self:ClearRankingStickerPreview()
end

function M:UpdateRankInfos(TabId)
  TabId = TabId or 1
  self:CancelPendingRankSelection()
  self._PreviewRankContent = nil
  self._HoveredRankContent = nil
  self.bRankingListScrolling = false
  local TopNInfo = self.TopNRankInfo[TabId]
  if not TopNInfo or ComRankingUtils.IsEmptyTable(TopNInfo) then
    local EmptyPage = self.WS_Type and self.WS_Type:GetChildAt(1) or nil
    if IsValid(self.WS_Type) then
      if IsValid(EmptyPage) then
        self.WS_Type:SetActiveWidget(EmptyPage)
      else
        DebugPrint("[Ranking] 空态页缺失：WS_Type 没有第 2 页（Panel_Empty）")
      end
    end
    if IsValid(self.Com_Empty) then
      self.Com_Empty:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
    self:UpdateRankHeaderVisibility(false)
    local EmptyText = GText(self.Params and self.Params.RankEmptyText or "UI_AppearanceScore_NoRanktoast")
    local EmptyTextWidget = self.Text_Empty
    if not IsValid(EmptyTextWidget) and IsValid(self.Com_Empty) then
      EmptyTextWidget = self.Com_Empty.Text_Empty
    end
    if IsValid(EmptyTextWidget) then
      EmptyTextWidget:SetText(EmptyText)
      EmptyTextWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
    if self.List_Ranking then
      self.List_Ranking:ClearListItems()
    end
    self.ValidItemNum = 0
    self.LastClickedItem = nil
    if self.Params.bHidePreviewWhenEmpty and self.PreviewScene then
      self:ShowEmptyRankPreview()
    else
      self:ClearRankPreview()
    end
    return
  end
  self:UpdateRankHeaderVisibility(true)
  self.WS_Type:SetActiveWidgetIndex(0)
  if IsValid(self.Com_Empty) then
    self.Com_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self.List_Ranking:ClearListItems()
  self.LastClickedItem = nil
  self.bRankingListScrollReady = false
  self.PendingMyselfScrollIndex = nil
  if not self.TopNContents then
    self.TopNContents = {}
  end
  self.TopNContents[TabId] = {}
  local TopNContents = self:GetTopNContens(TabId)
  self:EnsureDefaultSelectedRankNum(TabId)
  for _, Content in ipairs(TopNContents) do
    self.List_Ranking:AddItem(Content)
  end
  self:RequestFillRankingEmptyContent()
  self:SelectDefaultRankEntry()
  if self.List_Ranking.BP_OnItemClicked then
    self.List_Ranking.BP_OnItemClicked:Clear()
    self.List_Ranking.BP_OnItemClicked:Add(self, self.OnListRankItemClicked)
  end
  if self.List_Ranking.BP_OnItemIsHoveredChanged then
    self.List_Ranking.BP_OnItemIsHoveredChanged:Clear()
    self.List_Ranking.BP_OnItemIsHoveredChanged:Add(self, self.OnListRankItemIsHoveredChanged)
  end
  if self.List_Ranking.OnListViewScrolled then
    self.List_Ranking.OnListViewScrolled:Clear()
    self.List_Ranking.OnListViewScrolled:Add(self, self.OnListRankScrolled)
  end
end

function M:RequestFillRankingEmptyContent()
  local CurTopNInfo = self.TopNRankInfo and self.TopNRankInfo[self.TabId or 1]
  if not CurTopNInfo or ComRankingUtils.IsEmptyTable(CurTopNInfo) then
    self:MarkRankingListScrollReady()
    return
  end
  if not (self:ShouldFillRankingEmptyContent() and self.List_Ranking) or not self.List_Ranking.RequestFillEmptyContent then
    self:MarkRankingListScrollReady()
    return
  end
  if not self._bRankingShown then
    return
  end
  self:RemoveTimer("RankingFillEmptyContent")
  self:AddTimer(0.1, function()
    if not IsValid(self) or not self.List_Ranking then
      return
    end
    self.List_Ranking:RequestFillEmptyContent()
    self:RemoveTimer("RankingFillEmptyReady")
    self:AddTimer(RANKING_NEXT_FRAME_SEC, function()
      if not IsValid(self) then
        return
      end
      self:MarkRankingListScrollReady()
    end, false, 0, "RankingFillEmptyReady", true)
  end, false, 0, "RankingFillEmptyContent", true)
end

function M:MarkRankingListScrollReady()
  self.bRankingListScrollReady = true
  self:FlushPendingMyselfScroll()
end

function M:FlushPendingMyselfScroll()
  local Index = self.PendingMyselfScrollIndex
  if nil == Index then
    return
  end
  self.PendingMyselfScrollIndex = nil
  if not IsValid(self) or not self.List_Ranking then
    return
  end
  self:ScrollRankListToIndex(Index)
  self:ApplyRankListSelection(Index, true)
end

function M:ScrollRankListToIndex(Index)
  if not (self.List_Ranking and self.ValidItemNum) or self.ValidItemNum <= 0 then
    return
  end
  Index = Index or self.NavigatedRankIndex or 0
  if Index < 0 then
    Index = 0
  end
  if Index >= self.ValidItemNum then
    Index = self.ValidItemNum - 1
  end
  if self.List_Ranking.ScrollIndexIntoView then
    self.List_Ranking:ScrollIndexIntoView(Index)
  end
  self.List_Ranking:NavigateToIndex(Index)
end

function M:GetTopNContens(TabId)
  TabId = TabId or 1
  if not self.TopNContents then
    self.TopNContents = {}
  end
  if not self.TopNContents[TabId] then
    self.TopNContents[TabId] = {}
  end
  if not ComRankingUtils.IsEmptyTable(self.TopNContents[TabId]) then
    self.ValidItemNum = #self.TopNContents[TabId]
    return self.TopNContents[TabId]
  end
  if not self.SelfRankNumByTab then
    self.SelfRankNumByTab = {}
  end
  self.SelfRankNumByTab[TabId] = nil
  local TopNInfo = self.TopNRankInfo[TabId]
  if not TopNInfo or ComRankingUtils.IsEmptyTable(TopNInfo) then
    self.ValidItemNum = 0
    return self.TopNContents[TabId]
  end
  local ColumnSchema = self:GetEffectiveColumnSchema(TabId)
  local RankCount = 0
  for _, RankInfo in ipairs(TopNInfo or {}) do
    RankCount = RankCount + 1
    if self:IsSelfRankInfo(RankInfo) then
      self.SelfRankNumByTab[TabId] = RankCount
    end
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.Empty = false
    Content.TabId = TabId
    Content.RankNum = RankCount
    local ShownRank = RankCount
    local ExplicitRank = tonumber(RankInfo.DisplayRank)
    if ExplicitRank and ExplicitRank > 0 then
      ShownRank = math.floor(ExplicitRank)
    end
    local DisplayRankInfo = self:BuildRankInfoWithLocalPlayer(RankInfo)
    Content.RankInfo = DisplayRankInfo
    Content.Columns = self:BuildColumns(ColumnSchema, DisplayRankInfo, ShownRank)
    Content.ParentWidget = self
    Content.SelfAvatar = self.Avatar
    Content.CallbackObj = self
    Content.ClickCallback = self.OnListRankItemClicked
    Content.MenuOpenCallback = self.OnHeadMenuOpenChanged
    table.insert(self.TopNContents[TabId], Content)
  end
  self.ValidItemNum = RankCount
  return self.TopNContents[TabId]
end

function M:BuildColumns(ColumnSchema, RankInfo, RankNum, bPlaceholderWhenNil)
  local Columns = {}
  for _, ColumnDecl in ipairs(ColumnSchema or {}) do
    local ColumnType = ColumnDecl.Type
    if "RankingNum" == ColumnType then
      table.insert(Columns, {
        Type = "RankingNum",
        RankNum = RankNum,
        RankNumText = RankInfo.RankNumText
      })
    elseif "GradeIcon" == ColumnType then
      table.insert(Columns, {
        Type = "GradeIcon",
        GroupId = RankInfo.PreRaidGroupId
      })
    elseif "Name" == ColumnType then
      table.insert(Columns, {Type = "Name", RankInfo = RankInfo})
    elseif "TextInfo" == ColumnType then
      table.insert(Columns, {
        Type = "TextInfo",
        Text1 = self:FormatTextInfoLine(RankInfo, ColumnDecl.Text1, bPlaceholderWhenNil),
        Text2 = self:FormatTextInfoLine(RankInfo, ColumnDecl.Text2, bPlaceholderWhenNil)
      })
    elseif "Team" == ColumnType then
      local CharSlots, PhantomSlots = ComRankingUtils.GetSquadInfo(RankInfo)
      table.insert(Columns, {
        Type = "Team",
        CharSlots = CharSlots,
        PhantomSlots = PhantomSlots,
        bHide = RankInfo.bSquadView == false
      })
    elseif "PlayerTeam" == ColumnType then
      table.insert(Columns, {
        Type = "PlayerTeam",
        Members = ComRankingUtils.GetTeamMembers(RankInfo)
      })
    end
  end
  return Columns
end

function M:BuildEmptyColumns(ColumnSchema)
  local Columns = {}
  for _, ColumnDecl in ipairs(ColumnSchema or {}) do
    local ColumnType = ColumnDecl.Type
    if "RankingNum" == ColumnType then
      table.insert(Columns, {Type = "RankingNum"})
    elseif "GradeIcon" == ColumnType then
      table.insert(Columns, {Type = "GradeIcon"})
    elseif "Name" == ColumnType then
      table.insert(Columns, {Type = "Name"})
    elseif "TextInfo" == ColumnType then
      table.insert(Columns, {Type = "TextInfo"})
    elseif "Team" == ColumnType then
      table.insert(Columns, {Type = "Team"})
    elseif "PlayerTeam" == ColumnType then
      table.insert(Columns, {Type = "PlayerTeam"})
    end
  end
  return Columns
end

function M:ResolveColumnFormat(TextMapId)
  if not TextMapId or "" == TextMapId then
    return nil
  end
  local FormatStr = GText(TextMapId)
  if not FormatStr or "" == FormatStr then
    FormatStr = TextMapId
  end
  return FormatStr
end

function M:CountFormatSpecs(FormatStr)
  local Count = 0
  local Index = 1
  local Len = #FormatStr
  while Index <= Len do
    local Percent = FormatStr:find("%", Index, true)
    if not Percent then
      break
    end
    if "%" == FormatStr:sub(Percent + 1, Percent + 1) then
      Index = Percent + 2
    else
      Count = Count + 1
      Index = Percent + 1
    end
  end
  return Count
end

function M:BuildFormatPlaceholder(FormatStr)
  if not FormatStr or "" == FormatStr then
    return "-"
  end
  local Out = {}
  local Index = 1
  local Len = #FormatStr
  while Index <= Len do
    local Char = FormatStr:sub(Index, Index)
    if "%" ~= Char then
      Out[#Out + 1] = Char
      Index = Index + 1
    elseif FormatStr:sub(Index + 1, Index + 1) == "%" then
      Out[#Out + 1] = "%"
      Index = Index + 2
    else
      local Cursor = Index + 1
      local Slice = FormatStr:sub(Cursor)
      local Flags = Slice:match("^[-+ #0]*") or ""
      Cursor = Cursor + #Flags
      Slice = FormatStr:sub(Cursor)
      local Width = Slice:match("^%d*") or ""
      Cursor = Cursor + #Width
      local Prec = ""
      if FormatStr:sub(Cursor, Cursor) == "." then
        local PrecDigits = FormatStr:sub(Cursor + 1):match("^%d*") or ""
        Prec = "." .. PrecDigits
        Cursor = Cursor + #Prec
      end
      local TypeSpec = FormatStr:sub(Cursor, Cursor):match("^[cdiouxXeEfgGaAsq]")
      if not TypeSpec then
        Out[#Out + 1] = "%"
        Index = Index + 1
      else
        local WidthNum = tonumber(Width)
        local DashCount = WidthNum and WidthNum > 0 and WidthNum or 1
        local PrecNum = tonumber(Prec:match("%d+"))
        local TypeLower = string.lower(TypeSpec)
        if ("f" == TypeLower or "e" == TypeLower or "g" == TypeLower or "a" == TypeLower) and PrecNum and PrecNum > 0 then
          Out[#Out + 1] = string.rep("-", DashCount) .. "." .. string.rep("-", PrecNum)
        else
          Out[#Out + 1] = string.rep("-", DashCount)
        end
        Index = Cursor + 1
      end
    end
  end
  if 0 == #Out then
    return "-"
  end
  return table.concat(Out)
end

function M:FormatColumnText(Value, TextMapId)
  if nil == Value then
    return nil
  end
  if not TextMapId or "" == TextMapId then
    return Value
  end
  local FormatStr = self:ResolveColumnFormat(TextMapId)
  if type(Value) == "string" and self:CountFormatSpecs(FormatStr) > 1 then
    return Value
  end
  local Ok, Result = pcall(string.format, FormatStr, Value)
  if Ok then
    return Result
  end
  DebugPrint("[ComRanking] FormatColumnText failed", tostring(FormatStr), tostring(Value), tostring(Result))
  return tostring(Value)
end

function M:FormatTextInfoLine(RankInfo, TextDecl, bPlaceholderWhenNil)
  if type(RankInfo) ~= "table" or type(TextDecl) ~= "table" then
    return nil
  end
  if not TextDecl.TextMapId or not TextDecl.ValueKey then
    return nil
  end
  local Value = RankInfo[TextDecl.ValueKey]
  local NumberValue = tonumber(Value)
  local bEmptyScore = nil == Value or "" == Value or nil ~= NumberValue and 0 == NumberValue
  if bEmptyScore then
    if bPlaceholderWhenNil then
      return self:BuildFormatPlaceholder(self:ResolveColumnFormat(TextDecl.TextMapId))
    end
    if nil == Value or "" == Value then
      return nil
    end
  end
  return self:FormatColumnText(Value, TextDecl.TextMapId)
end

function M:GetEffectiveColumnSchema(TabId)
  local Schema = self.ColumnSchema and self.ColumnSchema[TabId]
  if self.bShowTeam then
    return Schema
  end
  local Filtered = {}
  for _, ColumnDecl in ipairs(Schema or {}) do
    if ColumnDecl.bAlwaysShow or ColumnDecl.Type ~= "Team" and ColumnDecl.Type ~= "PlayerTeam" then
      table.insert(Filtered, ColumnDecl)
    end
  end
  return Filtered
end

function M:GetEffectiveHeaderNames(TabId)
  local HeaderNames = {}
  for _, ColumnDecl in ipairs(self:GetEffectiveColumnSchema(TabId) or {}) do
    local HeaderText = ColumnDecl.HeaderName or ComRankingUtils.HeaderNameByType[ColumnDecl.Type]
    table.insert(HeaderNames, {
      Type = ColumnDecl.Type,
      Text = HeaderText or "",
      QaText = ColumnDecl.QaText
    })
  end
  return HeaderNames
end

function M:ApplyShowTeam(bShow)
  if self.bShowTeam == bShow then
    return
  end
  self.bShowTeam = bShow
  local TabId = self.TabId or 1
  self.bShowTeamByTab = self.bShowTeamByTab or {}
  self.bShowTeamByTab[TabId] = bShow
  self.SelfContents = {}
  self:UpdateRankInfos(TabId)
  self:UpdateSelfInfos(TabId)
  self:UpdateHeaderInfo(TabId)
  if self.Change then
    self:PlayAnimation(self.Change)
  end
end

function M:OnPlayerTeamCheckClicked(Content)
  local Cb = self.Params and self.Params.OnOpenPlayerTeam
  if Cb then
    Cb(self, Content and Content.RankInfo)
  end
end

function M:InitBackground()
  local BgParams = self.Params.BgParams
  local BgWidgetPath = BgParams and BgParams.BgWidgetPath
  local HasBGWidget = BgParams and BgWidgetPath
  self.IsShowActor = not HasBGWidget
  if self.IsShowActor then
    self:InitRankingPreviewScene()
  else
    self:InitBackgroundImage()
  end
end

function M:InitBackgroundImage()
end

function M:EnsurePreviewContext()
  if not self.PreviewContext then
    self.PreviewScene = RankingPreviewScene:New(self, {
      UIName = DataMgr.SystemUI.CommonRanking.UIName,
      PreviewInstanceKey = "CommonRanking"
    })
    self.PreviewScene.bKeepDraftScene = type(self.Params) == "table" and self.Params.KeepLocalShowcaseScene == true
    if self._bStackCovered then
      self.PreviewScene.bStackCovered = true
    end
    self.PreviewContext = {
      UI = self,
      Scene = self.PreviewScene,
      Avatar = self.Avatar,
      ShowDefaultPreview = function(DummyAvatar, CharData, WeaponData, bBackgroundOnly)
        if not IsValid(self) then
          return false
        end
        local Context = self.PreviewContext
        return self:ShowDefaultArmoryPreview(DummyAvatar, CharData, WeaponData, bBackgroundOnly, Context.PendingPreviewUid, Context.PreviewRequestId)
      end,
      HideDefaultPreview = function()
        if IsValid(self) then
          self:HideDefaultArmoryPreview()
        end
      end
    }
  else
    self.PreviewContext.Avatar = self.Avatar
  end
  return self.PreviewContext
end

function M:ShowDefaultArmoryPreview(DummyAvatar, CharData, WeaponData, bBackgroundOnly, PreviewUid, PreviewRequestId)
  if not CharData then
    DebugPrint("[AccessoryRank] DefaultArmoryPreview missing char data")
    return false
  end
  if self.PreviewScene then
    self.PreviewScene:SuspendView()
  end
  local PreviewArgs = {
    DummyAvatar = DummyAvatar,
    CharData = CharData,
    WeaponData = WeaponData,
    bBackgroundOnly = bBackgroundOnly,
    PreviewUid = PreviewUid,
    PreviewRequestId = PreviewRequestId
  }
  if self._bStackCovered then
    self._PendingDefaultArmoryPreview = PreviewArgs
    return true
  end
  self._DefaultArmoryArgs = PreviewArgs
  local Controller = self.DefaultArmoryController
  if Controller then
    local bReplacePlayer = self._bReplaceDefaultArmoryPlayer
    if self._bDefaultArmoryLevelUnloaded then
      PreviewLevelHandoffMask.Show(self)
      Controller:TryLoadPreviewScene()
      if not Controller.bPreviewSceneLoaded then
        PreviewLevelHandoffMask.Hide(self)
        return false
      end
      self._bDefaultArmoryLevelUnloaded = nil
    end
    if not Controller.IsControlled then
      Controller:ViewTarget(bReplacePlayer)
    end
    if not Controller:IsViewTarget() then
      PreviewLevelHandoffMask.Hide(self)
      return false
    end
    if bReplacePlayer then
      Controller:CancelPendingDelayFramePreview()
      Controller:StopPlayerMontage({DontStopSequance = true})
    end
    Controller:SetAvatar(DummyAvatar)
    Controller:ChangeCharModel(CharData, true, nil, bReplacePlayer)
    if bReplacePlayer then
      Controller:RestorePreviewPlayerTransform()
    end
    self._bReplaceDefaultArmoryPlayer = nil
  else
    Controller = ArmoryActorController:New({
      ViewUI = self,
      IsPreviewMode = true,
      bSuppressPreviewEmoIdle = true,
      Avatar = DummyAvatar,
      Char = CharData,
      EPreviewSceneType = CommonConst.EPreviewSceneType.PreviewCommon,
      PreviewInstanceKey = "CommonRankingArmory",
      OnDeferredPreviewSceneLoadFailed = function(FailedController)
        if IsValid(self) and self.DefaultArmoryController == FailedController and self._DefaultArmoryArgs then
          self._bDefaultArmoryLevelUnloaded = true
          self:HandleDefaultArmoryPreviewFailure(self._DefaultArmoryArgs)
        end
      end
    })
    self.DefaultArmoryController = Controller
    Controller:OnOpened(nil, true)
    if not Controller.bPreviewSceneLoaded then
      PreviewLevelHandoffMask.Hide(self)
      self:DestroyDefaultArmoryPreview()
      Controller:DestroyHelper()
      return false
    end
  end
  self.ActorController = Controller
  if WeaponData then
    Controller:ChangeWeaponModel(WeaponData)
  elseif Controller.CurrentWeaponInfo then
    local Player = Controller:GetPlayerActor()
    if IsValid(Player) then
      Player:ClearWeapon()
    end
    Controller.CurrentWeaponInfo = nil
    Controller.CurrentWeaponAppearanceInfo = nil
  end
  
  local function ApplyMontageAndCamera()
    if WeaponData then
      local WeaponTag = WeaponData.IsMelee and WeaponData:IsMelee() and "Melee" or "Ranged"
      Controller:SetMontageAndCamera("Weapon", WeaponTag)
    else
      Controller:SetMontageAndCamera("Char", "Char", "Char")
    end
  end
  
  if Controller.bPreviewSceneLoaded and Controller:IsSceneActorLoading() then
    Controller:DoSomethingWithScene("RankingDefaultPreviewCamera", function()
      if Controller:WaitForPreviewSceneLoadFinished() and IsValid(self) and not self._bStackCovered and self._DefaultArmoryArgs == PreviewArgs and self.ActorController == Controller and Controller:IsViewTarget() then
        ApplyMontageAndCamera()
      end
    end)
  else
    ApplyMontageAndCamera()
  end
  Controller:HidePlayerActor(M.RankEmptyPreviewTag, true == bBackgroundOnly)
  Controller:HideWeaponActor(M.RankEmptyPreviewTag, true == bBackgroundOnly)
  return true
end

function M:HandleDefaultArmoryPreviewFailure(PreviewArgs)
  local Context = self.PreviewContext
  local Uid = PreviewArgs.PreviewUid
  if Context and Uid and Context.PreviewRequestId == PreviewArgs.PreviewRequestId and (not Context.PendingPreviewUid or ComRankingUtils.IsSameUid(Context.PendingPreviewUid, Uid)) then
    RankingAppearancePreview:HandleRequestFailure(Context, Uid)
  end
end

function M:HideDefaultArmoryPreview()
  if self._DefaultArmoryArgs and self._DefaultArmoryArgs.bBackgroundOnly then
    self.DefaultArmoryController:HideWeaponActor(M.RankEmptyPreviewTag, false)
  end
  self._PendingDefaultArmoryPreview = nil
  self._DefaultArmoryArgs = nil
  self.ActorController = nil
  local Controller = self.DefaultArmoryController
  self._bReplaceDefaultArmoryPlayer = Controller and true or nil
  if Controller and not self._bDefaultArmoryLevelUnloaded then
    self._bDefaultArmoryLevelUnloaded = true
    Controller:UnloadPreviewScene(true)
  end
end

function M:DestroyDefaultArmoryPreview()
  if self._DefaultArmoryArgs and self._DefaultArmoryArgs.bBackgroundOnly then
    self.DefaultArmoryController:HideWeaponActor(M.RankEmptyPreviewTag, false)
  end
  self._PendingDefaultArmoryPreview = nil
  self._DefaultArmoryArgs = nil
  self._bDefaultArmoryLevelUnloaded = nil
  self._bReplaceDefaultArmoryPlayer = nil
  self.ActorController = nil
  local Controller = self.DefaultArmoryController
  self.DefaultArmoryController = nil
  if not Controller then
    return
  end
  if Controller.IsControlled then
    Controller:OnClosed()
  end
  Controller:OnDestruct()
end

function M:ConsumeHiddenRankPreview(bReuse)
  local Context = self.PreviewContext
  local HiddenPreview = Context and Context.HiddenPreview
  if not HiddenPreview then
    return
  end
  Context.HiddenPreview = nil
  if not bReuse then
    Context.AppliedPreview = nil
  end
  if HiddenPreview.Subject.bArmory then
    if bReuse then
      local Args = self._DefaultArmoryArgs
      Args.bBackgroundOnly = nil
      Args.PreviewRequestId = Context.PreviewRequestId
      local Controller = self.DefaultArmoryController
      Controller:HidePlayerActor(M.RankEmptyPreviewTag, false)
      Controller:HideWeaponActor(M.RankEmptyPreviewTag, false)
    end
  else
    local Controller = self.PreviewScene.Controller
    if not bReuse then
      Controller:CancelDeferredEntityRebuild()
      Controller:ClearEntities()
    end
    Controller:SetPreviewEntitiesHidden(M.RankEmptyPreviewTag, false, true)
  end
end

function M:ShowEmptyRankPreview()
  local Context = self.PreviewContext
  if Context.bBackgroundOnly then
    return
  end
  Context.bBackgroundOnly = true
  Context.PreviewRequestId = (Context.PreviewRequestId or 0) + 1
  Context.PendingPreviewUid = nil
  Context.PendingPreviewRankInfo = nil
  local Scene = self.PreviewScene
  local Previous = Context.AppliedPreview
  if Previous and not self._bStackCovered then
    if Previous.Subject.bArmory then
      local Controller = self.DefaultArmoryController
      if Controller and self.ActorController == Controller and self._DefaultArmoryArgs then
        self._DefaultArmoryArgs.bBackgroundOnly = true
        Controller:HidePlayerActor(M.RankEmptyPreviewTag, true)
        Controller:HideWeaponActor(M.RankEmptyPreviewTag, true)
        Context.HiddenPreview = Previous
      end
    elseif Scene.LastDraft and Scene.Controller then
      Scene.Controller:SetPreviewEntitiesHidden(M.RankEmptyPreviewTag, true, true)
      Context.HiddenPreview = Previous
    end
    if Context.HiddenPreview then
      self:ClearRankingStickerPreview()
      return
    end
  end
  self:ClearRankPreview()
  Scene:ClearPreviewForEmptyBoard()
  if self._DefaultArmoryArgs then
    self._DefaultArmoryArgs.bBackgroundOnly = true
    self.DefaultArmoryController:HideWeaponActor(M.RankEmptyPreviewTag, true)
  end
  if self._PendingDefaultArmoryPreview then
    self._PendingDefaultArmoryPreview.bBackgroundOnly = true
  end
  if Scene.LastDraft or self._DefaultArmoryArgs or self._PendingDefaultArmoryPreview then
    return
  end
  local Uid = self.Avatar and tonumber(self.Avatar.Uid)
  if Uid and Uid > 0 then
    RankingAppearancePreview:RequestPreview(Context, Uid)
  end
end

function M:RefreshInitialRankPreview(TabId)
  if not self.PreviewContext then
    return
  end
  local TopNInfo = self.TopNRankInfo[TabId]
  local RankInfo = TopNInfo and TopNInfo[1]
  local PreviewUid = ComRankingUtils.ResolvePreviewUid(RankInfo)
  if PreviewUid then
    self:RequestRankTargetPreview(PreviewUid, RankInfo)
  elseif not self.Params.bHidePreviewWhenEmpty and self.Avatar then
    self:RequestRankTargetPreview(self.Avatar.Uid)
  end
end

function M:InitRankingPreviewScene()
  self:EnsurePreviewContext()
  self.PreviewScene:Init()
  local TabId = self.PreviewActorTabId
  if self.Params.bHidePreviewWhenEmpty then
    TabId = self.TabId or TabId
    if ComRankingUtils.IsEmptyTable(self.TopNRankInfo[TabId]) then
      self:ShowEmptyRankPreview()
      return
    end
  end
  self:RefreshInitialRankPreview(TabId)
end

function M:OnRankPreviewFailed(Uid)
  if self.PreviewContext and self.PreviewContext.bBackgroundOnly then
    return
  end
  self:ClearRankPreview()
  if self.PreviewScene then
    self.PreviewScene.LastDraft = nil
  end
  self._DefaultArmoryArgs = nil
  self._PendingDefaultArmoryPreview = nil
end

function M:RequestRankTargetPreview(Uid, RankInfo)
  local Context = self.PreviewContext
  if not Context then
    return
  end
  if self.Params.bHidePreviewWhenEmpty and ComRankingUtils.IsEmptyTable(self.TopNRankInfo[self.TabId or self.PreviewActorTabId]) then
    return
  end
  if (nil == Uid or 0 == Uid) and RankInfo then
    Uid = ComRankingUtils.ResolvePreviewUid(RankInfo)
  end
  Uid = tonumber(Uid)
  if not Uid or Uid <= 0 then
    return
  end
  if RankInfo then
    Context.PendingPreviewRankInfo = RankInfo
  end
  if not Context.bBackgroundOnly and Context.PendingPreviewUid == Uid then
    return
  end
  Context.bBackgroundOnly = nil
  RankingAppearancePreview:RequestPreview(Context, Uid)
end

function M:GetStickerPreviewHostCanvas()
  return self.Group_Stickers
end

function M:ApplyRankingStickerPreview(StickerData, PreviewUid)
  if self.IsShowActor ~= true then
    self:ClearConfirmedStickerPreview()
    if nil ~= PreviewUid then
      self._RankingStickerUid = PreviewUid
    end
    return
  end
  if type(StickerData) ~= "table" or nil == StickerData.StickerId or StickerData.StickerId == "" then
    self:ClearConfirmedStickerPreview()
    if nil ~= PreviewUid then
      self._RankingStickerUid = PreviewUid
    end
    return
  end
  self:ShowConfirmedStickerPreview(StickerData)
  if nil ~= PreviewUid then
    self._RankingStickerUid = PreviewUid
  end
end

function M:ClearRankingStickerPreview()
  self:ClearConfirmedStickerPreview()
  self._RankingStickerUid = nil
end

function M:OnPlayerRankAccessoryInfo(Obj, Ret)
  if self.PreviewContext then
    RankingAppearancePreview:HandleEventPayload(self.PreviewContext, Ret)
  end
end

function M:OnListRankItemIsHoveredChanged(Item, IsHovered)
  if not Item or Item.Empty then
    return
  end
  if IsHovered then
    self._HoveredRankContent = Item
  elseif self._HoveredRankContent == Item then
    self._HoveredRankContent = nil
  end
  if self.bRankingListScrolling then
    return
  end
  local ItemWidget = self:GetRankItemWidgetFromContent(Item)
  if ItemWidget and ItemWidget.SetRowHovered then
    ItemWidget:SetRowHovered(true == IsHovered)
  end
end

function M:ClearDisplayedRankHover()
  for _, EntryWidget in ipairs(self:GetDisplayedRankEntryWidgets()) do
    if EntryWidget and EntryWidget.ClearRowHoverVisual then
      EntryWidget:ClearRowHoverVisual()
    end
  end
end

function M:RestoreHoveredRankEntry()
  if self.IsGamePad then
    return
  end
  local Content = self._HoveredRankContent
  if not Content or Content.Empty then
    return
  end
  local ItemWidget = self:GetRankItemWidgetFromContent(Content)
  if ItemWidget and ItemWidget.SetRowHovered then
    ItemWidget._bRowHovered = false
    ItemWidget:SetRowHovered(true)
  end
end

function M:OnListRankScrolled()
  local bWasScrolling = self.bRankingListScrolling
  self.bRankingListScrolling = true
  for _, EntryWidget in ipairs(self:GetDisplayedRankEntryWidgets()) do
    if EntryWidget and EntryWidget.IsHeadMenuOpen and EntryWidget:IsHeadMenuOpen() then
      EntryWidget:CloseHeadMenu()
    end
  end
  if not bWasScrolling then
    self:ClearDisplayedRankHover()
  end
  self:RemoveTimer("RankingScrollRefresh")
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    self.bRankingListScrolling = false
    self:RefreshDisplayedRankSelection(nil, nil)
    self:RestoreHoveredRankEntry()
  end, false, 0, "RankingScrollRefresh", true)
end

function M:GetDisplayedRankEntryWidgets()
  if not self.List_Ranking or not self.List_Ranking.GetDisplayedEntryWidgets then
    return {}
  end
  local Entries = self.List_Ranking:GetDisplayedEntryWidgets()
  if not Entries or type(Entries.ToTable) ~= "function" then
    return {}
  end
  return Entries:ToTable()
end

function M:RefreshDisplayedRankSelection(PrevRankNum, NewRankNum)
  local TabId = self.TabId or 1
  local SelectedRankNum = self.SelectedRankNumByTab and self.SelectedRankNumByTab[TabId]
  for _, EntryWidget in ipairs(self:GetDisplayedRankEntryWidgets()) do
    if EntryWidget and EntryWidget.ApplySelectedState then
      local Content = EntryWidget.Content
      local RankNum
      if Content and not Content.Empty and not Content.bIsSelfRow then
        RankNum = Content.RankNum
      end
      local bSelected = nil ~= RankNum and RankNum == SelectedRankNum
      local bPlayAnim = nil ~= RankNum and (RankNum == PrevRankNum or RankNum == NewRankNum)
      EntryWidget:ApplySelectedState(bSelected, bPlayAnim)
    end
  end
end

function M:OnListRankItemClicked(Content, bForceRefresh)
  if not Content or Content.Empty then
    return
  end
  if not bForceRefresh and not self.bAutoSelectingRankEntry then
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_mid", nil, nil)
  end
  local TabId = Content.TabId or self.TabId or 1
  local NewRankNum = Content.RankNum
  local OldRankNum = self.SelectedRankNumByTab[TabId]
  if OldRankNum == NewRankNum then
    local Context = self.PreviewContext
    local PreviewUid = tonumber(ComRankingUtils.ResolvePreviewUid(Content.RankInfo))
    if self.IsShowActor and Context and PreviewUid and Context.FailedPreviewUid == PreviewUid then
      self._PreviewRankContent = Content
      self:RequestRankTargetPreview(PreviewUid, Content.RankInfo)
    end
    self:RefreshDisplayedRankSelection(nil, nil)
    return
  end
  self.SelectedRankNumByTab[TabId] = NewRankNum
  self.LastClickedItem = Content
  if Content.RankNum then
    self.NavigatedRankIndex = Content.RankNum - 1
  end
  if self.IsShowActor and self._PreviewRankContent ~= Content then
    self._PreviewRankContent = Content
    self:RequestRankTargetPreview(nil, Content.RankInfo)
  end
  if self.bAutoSelectingRankEntry then
    self:RefreshDisplayedRankSelection(nil, nil)
  else
    self:RefreshDisplayedRankSelection(OldRankNum, NewRankNum)
  end
  return true
end

function M:ApplyRankListSelection(Index, bForceRefresh)
  local Content = self:GetRankItemContentByIndex(Index)
  if not Content or Content.Empty then
    return false
  end
  return self:OnListRankItemClicked(Content, false ~= bForceRefresh) == true
end

function M:GetRankItemContentByIndex(Index)
  Index = Index or self.NavigatedRankIndex or 0
  local TabId = self.TabId or 1
  local Contents = self.TopNContents and self.TopNContents[TabId]
  if Contents and Contents[Index + 1] and not Contents[Index + 1].Empty then
    return Contents[Index + 1]
  end
  if self.List_Ranking and self.List_Ranking.GetItemAt then
    local Item = self.List_Ranking:GetItemAt(Index)
    if Item and not Item.Empty then
      return Item
    end
  end
  return nil
end

function M:GetRankItemWidgetFromContent(Content)
  if not Content or Content.Empty then
    return nil
  end
  local Cached = Content.SelfWidget
  if Cached and Cached.Content == Content then
    return Cached
  end
  if not self.List_Ranking then
    return nil
  end
  local Index = (Content.RankNum or 1) - 1
  local EntryWidget = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(self.List_Ranking, Index)
  if EntryWidget and EntryWidget.Content == Content then
    return EntryWidget
  end
  return nil
end

function M:GetSelectedRankItemContent()
  local TabId = self.TabId or 1
  local SelectedRankNum = self.SelectedRankNumByTab and self.SelectedRankNumByTab[TabId]
  if SelectedRankNum then
    local Content = self:GetRankItemContentByIndex(SelectedRankNum - 1)
    if Content and not Content.Empty then
      return Content
    end
  end
  local Content = self.LastClickedItem
  if not Content or Content.Empty then
    Content = self:GetRankItemContentByIndex(self.NavigatedRankIndex or 0)
  end
  if Content and Content.Empty then
    return nil
  end
  return Content
end

function M:OpenSelectedRankItemHeadMenu()
  return self:OpenHeadMenuForRankContent(self:GetSelectedRankItemContent())
end

local function GetOpenRankingHeadMenuRow(self)
  local MyselfRow = self.Ranking_Myself
  if MyselfRow and MyselfRow.IsHeadMenuOpen and MyselfRow:IsHeadMenuOpen() then
    return MyselfRow
  end
  local SelectedRow = self:GetRankItemWidgetFromContent(self:GetSelectedRankItemContent())
  if SelectedRow and SelectedRow.IsHeadMenuOpen and SelectedRow:IsHeadMenuOpen() then
    return SelectedRow
  end
  for _, Row in ipairs(self:GetDisplayedRankEntryWidgets()) do
    if Row ~= SelectedRow and Row and Row.IsHeadMenuOpen and Row:IsHeadMenuOpen() then
      return Row
    end
  end
  return nil
end

function M:GetOpenHeadMenuWidget()
  local ItemWidget = GetOpenRankingHeadMenuRow(self)
  if ItemWidget and ItemWidget.GetHeadMenuWidget then
    return ItemWidget:GetHeadMenuWidget()
  end
  return nil
end

function M:IsSelectedItemHeadMenuOpen()
  return nil ~= GetOpenRankingHeadMenuRow(self)
end

function M:OpenHeadMenuForRankContent(Content)
  if not Content or Content.Empty then
    return false
  end
  local ItemWidget = self:GetRankItemWidgetFromContent(Content)
  if ItemWidget and ItemWidget.OpenHeadMenu then
    return ItemWidget:OpenHeadMenu()
  end
  return false
end

function M:CloseOpenedRankHeadMenus(ExceptRow)
  self:RemoveTimer("RankingHeadMenuDeferredOpen")
  local MyselfRow = self.Ranking_Myself
  if MyselfRow and MyselfRow ~= ExceptRow and MyselfRow.CloseHeadMenu then
    MyselfRow:CloseHeadMenu()
  end
  for _, EntryWidget in ipairs(self:GetDisplayedRankEntryWidgets()) do
    if EntryWidget and EntryWidget ~= ExceptRow and EntryWidget.CloseHeadMenu then
      EntryWidget:CloseHeadMenu()
    end
  end
end

function M:FocusSelectedListEntry(Index, bSilent)
  if not (self:CanFocusRankingList() and self.List_Ranking and self.ValidItemNum) or self.ValidItemNum <= 0 then
    return
  end
  self:CancelRankingDeferredFocus()
  local FocusRequestId = self._RankingFocusRequestId
  Index = Index or self.NavigatedRankIndex or 0
  if Index < 0 then
    Index = 0
  end
  if Index >= self.ValidItemNum then
    Index = self.ValidItemNum - 1
  end
  if bSilent then
    self.bAutoSelectingRankEntry = true
  end
  self.NavigatedRankIndex = Index
  local TabId = self.TabId or 1
  local bDeferScroll = self.PendingMyselfScrollIndex ~= nil
  if not bDeferScroll then
    self:ScrollRankListToIndex(Index)
  end
  
  local function IsStillValid()
    return IsValid(self) and self._RankingFocusRequestId == FocusRequestId and (self.TabId or 1) == TabId and self:CanFocusRankingList()
  end
  
  local Content = self:GetRankItemContentByIndex(Index)
  local bSameItem = Content and self.SelectedRankNumByTab[TabId] == Content.RankNum
  local bSelectionApplied = false
  
  local function TryApplySelection()
    if not IsStillValid() then
      return
    end
    if bSilent and bSameItem then
      self:RefreshDisplayedRankSelection(nil, nil)
      return
    end
    if bSelectionApplied then
      return
    end
    bSelectionApplied = self:ApplyRankListSelection(Index, true) == true
  end
  
  TryApplySelection()
  
  local function SyncEntryFocus()
    if not IsStillValid() or not self.List_Ranking then
      return
    end
    local EntryWidget = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(self.List_Ranking, Index)
    if EntryWidget and EntryWidget.SetFocus then
      EntryWidget:SetFocus()
    elseif self.List_Ranking.SetFocus then
      self.List_Ranking:SetFocus()
    end
  end
  
  local function EndSilentSelect()
    if bSilent and IsValid(self) and self._RankingFocusRequestId == FocusRequestId then
      self.bAutoSelectingRankEntry = false
    end
  end
  
  SyncEntryFocus()
  self:RemoveTimer("RankingDeferredScroll")
  self:AddTimer(0.05, function()
    if not IsStillValid() then
      EndSilentSelect()
      return
    end
    if not bDeferScroll then
      self:ScrollRankListToIndex(Index)
    end
    SyncEntryFocus()
    TryApplySelection()
    EndSilentSelect()
  end, false, 0, "RankingDeferredScroll", true)
end

function M:GetLastClickedRankItemWidget()
  return self:GetRankItemWidgetFromContent(self:GetSelectedRankItemContent())
end

function M:OnListRankItemGamepadConfirm()
  local IsGamePad = self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  if not IsGamePad then
    return false
  end
  return self:OpenSelectedRankItemHeadMenu()
end

function M:IsSelfUid(Uid)
  return ComRankingUtils.IsSameUid(Uid, self.Avatar and self.Avatar.Uid)
end

function M:IsSelfRankInfo(RankInfo)
  if type(RankInfo) ~= "table" then
    return false
  end
  if self:IsSelfUid(RankInfo.Uid) then
    return true
  end
  local Members = RankInfo.TeamMembers or RankInfo.Members
  if type(Members) == "table" then
    for _, Member in ipairs(Members) do
      if type(Member) == "table" and self:IsSelfUid(Member.Uid) then
        return true
      end
    end
  end
  return false
end

function M:GetSelfRankNumOnList(TabId)
  TabId = TabId or self.TabId or 1
  local RankNum = self.SelfRankNumByTab and self.SelfRankNumByTab[TabId]
  if RankNum and RankNum >= 1 then
    return RankNum
  end
  local Contents = self.TopNContents and self.TopNContents[TabId]
  if Contents then
    for _, Content in ipairs(Contents) do
      if Content and not Content.Empty and self:IsSelfRankInfo(Content.RankInfo) then
        return Content.RankNum
      end
    end
  end
  return nil
end

function M:OnMyselfButtonClicked()
  local TabId = self.TabId or 1
  local SelfRankNum = self:GetSelfRankNumOnList(TabId)
  if not SelfRankNum then
    UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText("UI_AppearanceScore_NoRanktoast"))
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_mid", nil, nil)
  if self.Ranking_Myself and self.Ranking_Myself.ApplySelectedState then
    self.Ranking_Myself:ApplySelectedState(false, false)
  end
  local Index = SelfRankNum - 1
  local IsGamePad = self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  if not IsGamePad and not self.bRankingListScrollReady then
    self.PendingMyselfScrollIndex = Index
  elseif not IsGamePad then
    self:ScrollRankListToIndex(Index)
  end
  if IsGamePad then
    self:FocusSelectedListEntry(Index, true)
    return
  end
  local TargetContent = self:GetRankItemContentByIndex(Index)
  if TargetContent and not TargetContent.Empty then
    self:OnListRankItemClicked(TargetContent, false)
  end
end

function M:TryCloseListRankItemHeadMenu()
  local ItemWidget = GetOpenRankingHeadMenuRow(self)
  if ItemWidget and ItemWidget.CloseHeadMenu then
    ItemWidget:CloseHeadMenu()
    if ItemWidget ~= self.Ranking_Myself then
      if self.FocusSelectedItem then
        self:FocusSelectedItem()
      elseif ItemWidget.SetFocus then
        ItemWidget:SetFocus()
      end
    end
    return true
  end
  return false
end

function M:OnHeadMenuOpenChanged(bOpen)
end

function M:SetRankingPopup(Popup)
  if nil ~= Popup and IsValid(Popup) then
    self:CancelRankingTransientInput()
    self._RankingPopup = Popup
  else
    self._RankingPopup = nil
  end
end

function M:GetActiveRankingPopup()
  local Popup = self._RankingPopup
  if not Popup then
    return nil
  end
  if not IsValid(Popup) or Popup.IsClosing or Popup.IsMarkToRemove then
    self._RankingPopup = nil
    return nil
  end
  return Popup
end

function M:CloseRankingPopup()
  local Popup = self:GetActiveRankingPopup()
  if not Popup then
    return false
  end
  if Popup.OnClose then
    Popup:OnClose()
  elseif Popup.CloseSelf then
    Popup:CloseSelf()
  elseif Popup.Close then
    Popup:Close()
  end
  self._RankingPopup = nil
  return true
end

function M:UpdateBottomKeyOnSubTabChange()
end

function M:PlayInAnimation()
  self:StopAllAnimations()
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", "CommonRankingIn", nil)
  self:PlayAnimation(self.In)
end

function M:PlayOutAnimation()
  self:StopAllAnimations()
  self:PlayAnimation(self.Out)
end

function M:CloseSelf()
  if self._bIsClosing then
    return
  end
  if self:IsRankingUIHidden() then
    self:RecoverRankingUI()
  end
  if self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  self:CloseOpenedRankHeadMenus()
  self._bIsClosing = true
  self:CancelRankingTransientInput()
  AudioManager(self):SetEventSoundParam(self, "CommonRankingIn", {ToEnd = 1})
  self:BlockAllUIInput(true, "SP_DisplayOnly")
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
    self:BindToAnimationFinished(self.Out, {
      self,
      self.OnRankingOutFinished
    })
    self:PlayAnimation(self.Out)
  else
    self:OnRankingOutFinished()
  end
end

function M:OnRankingOutFinished()
  if not self._bIsClosing then
    return
  end
  self._bIsClosing = false
  self:UnbindAllFromAnimationFinished(self.Out)
  self:BlockAllUIInput(false)
  self:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self:Close()
end

function M:ReloadWhileClosing(...)
  if not self._bIsClosing then
    return
  end
  self:UnbindAllFromAnimationFinished(self.Out)
  if self.Out then
    self:StopAnimation(self.Out)
  end
  self._bIsClosing = false
  self._bRankingShown = false
  self:BlockAllUIInput(false)
  if self.PreviewScene then
    self.PreviewScene:Destroy()
    self.PreviewScene = nil
  end
  self.PreviewContext = nil
  self:OnLoaded(...)
end

function M:FindRankingWidget(Name)
  if not Name then
    return nil
  end
  return self[Name]
end

function M:GetRankingChromeWidgetNames()
  local Names = {
    "VerticalBox_2",
    "Tab",
    "Sort_Visible",
    "BackgroundBlurWithMask_99",
    "Com_BgSwitch"
  }
  if self.IsShowActor then
    table.insert(Names, "Bg")
  end
  return Names
end

function M:IsRankingUIHidden()
  return self._bRankingUIHidden == true
end

function M:ResetRankingUIHiddenState()
  if self._bRankingUIHidden then
    self:ApplyRankingChromeHidden(false)
  end
  self._bRankingUIHidden = false
  self._SavedRankingChromeVis = nil
  self:SetRankingNavigateOpacity(1)
end

function M:SetRankingNavigateOpacity(Opacity)
  local Subsystem = self.GameInputModeSubsystem
  if not IsValid(Subsystem) then
    Subsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    self.GameInputModeSubsystem = Subsystem
  end
  if IsValid(Subsystem) and Subsystem.SetNavigateWidgetOpacity then
    Subsystem:SetNavigateWidgetOpacity(Opacity)
  end
end

function M:CloseRankingOverlaysBeforeHide()
  self:CloseOpenedRankHeadMenus()
  if self.IsHeaderQaMenuOpen and self:IsHeaderQaMenuOpen() and self.CloseHeaderQaMenu then
    self:CloseHeaderQaMenu()
  end
  if self.TryCloseListRankItemHeadMenu then
    self:TryCloseListRankItemHeadMenu()
  end
  if self.TryCloseSortList then
    self:TryCloseSortList()
  end
end

function M:ApplyRankingChromeHidden(bHidden)
  if bHidden then
    self._SavedRankingChromeVis = {}
    local Names = self:GetRankingChromeWidgetNames()
    for _, Name in ipairs(Names) do
      local Widget = self:FindRankingWidget(Name)
      if Widget and Widget.GetVisibility then
        self._SavedRankingChromeVis[Name] = Widget:GetVisibility()
        Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
    end
    return
  end
  local Saved = self._SavedRankingChromeVis or {}
  for Name, Vis in pairs(Saved) do
    local Widget = self:FindRankingWidget(Name)
    if Widget and Widget.SetVisibility and nil ~= Vis then
      Widget:SetVisibility(Vis)
    end
  end
  self._SavedRankingChromeVis = nil
end

function M:HideRankingUI()
  if self._bRankingUIHidden then
    return
  end
  self:CancelRankingTransientInput()
  self._bRankingUIHidden = true
  self:CloseRankingOverlaysBeforeHide()
  self:ApplyRankingChromeHidden(true)
  self:SetRankingNavigateOpacity(0)
  if self.SetFocus then
    self:SetFocus()
  end
end

function M:RecoverRankingUI()
  if not self._bRankingUIHidden then
    return
  end
  self:ApplyRankingChromeHidden(false)
  self._bRankingUIHidden = false
  self:SetRankingNavigateOpacity(1)
  if self.IsGamePad and self.FocusSelectedItem then
    self:FocusSelectedItem()
  end
end

function M:OnHideUIClick()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_mid", nil, nil)
  if self:IsRankingUIHidden() then
    self:RecoverRankingUI()
  else
    self:HideRankingUI()
  end
end

function M:OnBackgroundClicked()
  if not self:IsRankingUIHidden() then
    return nil
  end
  self:RecoverRankingUI()
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:On_Image_Click_MouseButtonDown(MyGeometry, MouseEvent)
  return self:OnPointerDown(MyGeometry, MouseEvent)
end

function M:OnMouseWheel(MyGeometry, MouseEvent)
  return self:OnMouseWheelScroll(MyGeometry, MouseEvent)
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  return self:OnPointerUp(MyGeometry, MouseEvent)
end

function M:OnMouseMove(MyGeometry, MouseEvent)
  return self:OnPointerMove(MyGeometry, MouseEvent)
end

function M:OnTouchEnded(MyGeometry, InTouchEvent)
  return self:OnPointerUp(MyGeometry, InTouchEvent)
end

function M:OnTouchMoved(MyGeometry, InTouchEvent)
  return self:OnPointerMove(MyGeometry, InTouchEvent)
end

function M:OnMouseCaptureLost()
  self:OnPointerCaptureLost()
end

AssembleComponents(M)
return M

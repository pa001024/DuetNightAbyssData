require("UnLua")
local M = Class({
  "BluePrints.UI.WBP.Common.Ranking.WBP_Com_Ranking_Base_C"
})
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local BottomKeyState = ComRankingUtils.BottomKeyState
local HeaderQaDirection = {Left = -1, Right = 1}
local ShowTeamTextKey = "UI_Ranking_ShowSquad"
local StageTipTextKey = "TheaterOnline_Donate_Step"
local SortGamepadKey = "View"
local RewardGamepadKey = "Y"
local DetailGamepadKey = "View"

function M:Initialize()
  M.Super.Initialize(self)
  self._bDetailViewKeyRegistered = false
end

function M:Construct()
  M.Super.Construct(self)
  if self.SetIsShowNavigateGuide then
    self:SetIsShowNavigateGuide(false)
  end
  if self.Com_Empty and self.Com_Empty.SetIsShowNavigateGuide then
    self.Com_Empty:SetIsShowNavigateGuide(false)
  end
  if self.List_Ranking then
    self._SavedRankingListFocusable = self.List_Ranking.bIsFocusable
  end
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self:GetOwningPlayer())
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
  end
  self:RefreshOpInfoByInputDevice(UIUtils.UtilsGetCurrentInputType())
  self:BindRankingHideUIButton()
end

function M:BindRankingHideUIButton()
  if not self.Btn_Visible then
    return
  end
  if self.Btn_Visible.UnBindEventOnClickedByObj then
    self.Btn_Visible:UnBindEventOnClickedByObj(self)
  end
  if self.Btn_Visible.BindEventOnClicked then
    self.Btn_Visible:BindEventOnClicked(self, self.OnHideUIClick)
  end
end

function M:SetRankingNavigateCursorVisible(bVisible)
  local Subsystem = self.GameInputModeSubsystem
  if not IsValid(Subsystem) then
    Subsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    self.GameInputModeSubsystem = Subsystem
  end
  if not IsValid(Subsystem) or not Subsystem.SetNavigateWidgetVisibility then
    return
  end
  if not bVisible then
    local bExists = true
    if Subsystem.GetNavigateWidget then
      bExists = IsValid(Subsystem:GetNavigateWidget(false))
    end
    if not bExists then
      self._bNavigateCursorHidden = false
      return
    end
  end
  Subsystem:SetNavigateWidgetVisibility(bVisible, true == bVisible)
  self._bNavigateCursorHidden = true ~= bVisible
  DebugPrint("[Ranking][Cursor] 导航光标", bVisible and "显示" or "收起", "IsGamePad", self.IsGamePad, "ValidItemNum", self.ValidItemNum)
end

function M:SetEmptyStateBottomFocusLocked(bLocked)
  if not self._EmptyStateFocusSaved then
    self._EmptyStateFocusSaved = {}
  end
  local Widgets = {
    self.Btn_Reward,
    self.Btn_Detail,
    self.Sort_Visible,
    self.CheckBox_ShowTeam
  }
  for _, Widget in ipairs(Widgets) do
    if IsValid(Widget) then
      if bLocked then
        if self._EmptyStateFocusSaved[Widget] == nil then
          self._EmptyStateFocusSaved[Widget] = Widget.bIsFocusable ~= false
        end
        Widget.bIsFocusable = false
        if Widget.SetIsFocusable then
          Widget:SetIsFocusable(false)
        end
      else
        local bOriginal = self._EmptyStateFocusSaved[Widget]
        if nil ~= bOriginal then
          Widget.bIsFocusable = bOriginal
          if Widget.SetIsFocusable then
            Widget:SetIsFocusable(bOriginal)
          end
          self._EmptyStateFocusSaved[Widget] = nil
        end
      end
    end
  end
  self._bEmptyStateBottomFocusLocked = true == bLocked
  if not self._EmptyStateGuideSaved then
    self._EmptyStateGuideSaved = {}
  end
  for _, Widget in ipairs({
    self.Tab,
    self.SubTab
  }) do
    if IsValid(Widget) and Widget.SetIsShowNavigateGuide then
      if bLocked then
        if nil == self._EmptyStateGuideSaved[Widget] then
          self._EmptyStateGuideSaved[Widget] = false ~= Widget:GetIsShowNavigateGuide()
        end
        Widget:SetIsShowNavigateGuide(false)
      else
        local bOriginalGuide = self._EmptyStateGuideSaved[Widget]
        if nil ~= bOriginalGuide then
          Widget:SetIsShowNavigateGuide(bOriginalGuide)
          self._EmptyStateGuideSaved[Widget] = nil
        end
      end
    end
  end
end

function M:HideRankingListNavigation()
  self:SetRankingNavigateCursorVisible(false)
  self:SetEmptyStateBottomFocusLocked(true)
  if not self.List_Ranking then
    return
  end
  if self.List_Ranking.SetIsShowNavigateGuide then
    self.List_Ranking:SetIsShowNavigateGuide(false)
  end
  if self._SavedRankingListFocusable == nil then
    self._SavedRankingListFocusable = self.List_Ranking.bIsFocusable
  end
  self.List_Ranking.bIsFocusable = false
  if self.List_Ranking.SetIsFocusable then
    self.List_Ranking:SetIsFocusable(false)
  end
end

function M:ShowRankingListNavigation()
  self:SetEmptyStateBottomFocusLocked(false)
  if not self.List_Ranking then
    return
  end
  local bFocusable = self._SavedRankingListFocusable ~= false
  self.List_Ranking.bIsFocusable = bFocusable
  if self.List_Ranking.SetIsFocusable then
    self.List_Ranking:SetIsFocusable(bFocusable)
  end
  if self.List_Ranking.SetIsShowNavigateGuide then
    self.List_Ranking:SetIsShowNavigateGuide(true)
  end
  if self.IsGamePad and self._bNavigateCursorHidden and self.List_Ranking and UIUtils.HasAnyFocus(self.List_Ranking) then
    self:SetRankingNavigateCursorVisible(true)
  end
end

function M:IsRankingListEmpty()
  if not self.ValidItemNum or self.ValidItemNum <= 0 then
    return true
  end
  if self.WS_Type and self.Com_Empty then
    return self.WS_Type:GetActiveWidget() == self.Com_Empty
  end
  return false
end

function M:Destruct()
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.RefreshOpInfoByInputDevice)
  end
  self:RemoveTimer("RankingHideUnderUI")
  self:RemoveTimer("RankingDeferredFocus")
  self:RemoveTimer("RankingPopupFocus")
  self:ClearPlayerTeamMenuKeyEvents()
  self:ClearDetailViewKeyEvents()
  if self.Btn_Reward then
    self.Btn_Reward:UnBindEventOnClickedByObj(self)
  end
  if self.Btn_Detail and self.Btn_Detail.UnBindEventOnClickedByObj then
    self.Btn_Detail:UnBindEventOnClickedByObj(self)
  end
  if self.CheckBox_ShowTeam then
    self.CheckBox_ShowTeam:RemoveEventOnCheckStateChanged(self)
  end
  if self.Sort_Visible then
    self.Sort_Visible:BindEventOnSelectionsChanged(nil, nil)
  end
  if self.SortUp and self.SortUp.BindEventOnSelectionsChanged then
    self.SortUp:BindEventOnSelectionsChanged(nil, nil)
  end
  if self.Btn_Visible and self.Btn_Visible.UnBindEventOnClickedByObj then
    self.Btn_Visible:UnBindEventOnClickedByObj(self)
  end
  if self.Tab and self.Tab.BindEventOnTabSelected then
    self.Tab:BindEventOnTabSelected(nil, nil)
  end
  self:UnbindRankingSeasonStageHoverTips()
  self:SetEmptyStateBottomFocusLocked(false)
  if self._bNavigateCursorHidden then
    if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
      self:SetRankingNavigateCursorVisible(true)
    else
      self._bNavigateCursorHidden = false
    end
  end
  M.Super.Destruct(self)
end

function M:ShowRankingUI()
  if self._bRankingShown or not IsValid(self) then
    return
  end
  self._bRankingShown = true
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self:IsRankingListEmpty() then
    self:SetRankingNavigateCursorVisible(false)
  end
  self:PlayInAnimation()
  self:RequestFillRankingEmptyContent()
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem:SetTargetUIFocusWidget(self)
  end
  self:RemoveTimer("RankingHideUnderUI")
  self:AddTimer(0.3, function()
    if not IsValid(self) then
      return
    end
    self:ForceHideStackUnderUI()
  end, false, 0, "RankingHideUnderUI", true)
  if self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    self:RemoveTimer("RankingDeferredFocus")
    local FocusRequestId = self._RankingFocusRequestId or 0
    self:AddTimer(0.05, function()
      if not IsValid(self) or FocusRequestId ~= (self._RankingFocusRequestId or 0) or not self:CanFocusRankingList() then
        return
      end
      self:FocusSelectedItem()
    end, false, 0, "RankingDeferredFocus", true)
  end
end

function M:InitBottomTabInfo()
  self.HideUIBottomKeyInfo = {
    KeyInfoList = {
      {
        Type = "Text",
        Text = "U",
        ClickCallback = self.OnHideUIClick,
        Owner = self
      }
    },
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft,
        ClickCallback = self.OnHideUIClick,
        Owner = self
      }
    },
    Desc = GText("UI_Dye_HideUI"),
    bLongPress = false
  }
  self.NormalBottomKeyInfo = {
    {
      GamePadInfoList = {
        {Type = "Img", ImgShortPath = "LS"}
      },
      Desc = GText("UI_CTL_PositionPlayer"),
      bLongPress = false
    },
    {
      GamePadInfoList = {
        {Type = "Img", ImgShortPath = "A"}
      },
      Desc = GText("UI_Controller_Check"),
      bLongPress = false
    }
  }
  if self.IsShowActor then
    table.insert(self.NormalBottomKeyInfo, {
      GamePadInfoList = {
        {Type = "Img", ImgShortPath = "RH"}
      },
      Desc = GText("UI_CTL_RotatePreview")
    })
  end
  table.insert(self.NormalBottomKeyInfo, self.HideUIBottomKeyInfo)
  table.insert(self.NormalBottomKeyInfo, {
    KeyInfoList = {
      {Type = "Text", Text = "Esc"}
    },
    GamePadInfoList = {
      {Type = "Img", ImgShortPath = "B"}
    },
    Desc = GText("UI_BACK"),
    bLongPress = false
  })
  self.NoItemsBottomKeyInfo = {
    self.HideUIBottomKeyInfo,
    {
      KeyInfoList = {
        {Type = "Text", Text = "Esc"}
      },
      GamePadInfoList = {
        {Type = "Img", ImgShortPath = "B"}
      },
      Desc = GText("UI_BACK"),
      bLongPress = false
    }
  }
  self.HeaderQaOpenBottomKeyInfo = {
    {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight
        }
      },
      Desc = GText("UI_BACK"),
      bLongPress = false
    }
  }
  self.EmptyStateBottomKeyInfo = {}
end

function M:InitMainTab()
  M.Super.InitMainTab(self)
  local SubWidgetInfo = self.MainTab.SubWidgetInfo
  if SubWidgetInfo then
    self.CustomGamepadKey = SubWidgetInfo.GamepadKey
  end
  self:InitBottomTabInfo()
  self.TabBottomKeyStateStack = {}
  self.bTabStateSaved = false
  self:InitFilterBar()
  local TabConfig = self.MainTab or {}
  TabConfig.OwnerPanel = self
  if not TabConfig.BackCallback then
    TabConfig.BackCallback = self.CloseSelf
  end
  if not TabConfig.BottomKeyInfo then
    TabConfig.BottomKeyInfo = self.NormalBottomKeyInfo
  end
  local Boards = self.Params and self.Params.BoardsBySeason
  if type(Boards) == "table" then
    self:StampRankingSeasonStageIndex(TabConfig.Tabs)
  end
  self.Tab:Init(TabConfig, true)
  self:BindRankingSeasonTabs()
  self:LoadRankingResetTimeWidget()
  self:RefreshRankingResetTime()
  self:BindRankingHideUIButton()
end

function M:BindRankingSeasonTabs()
  local Tabs = self.MainTab and self.MainTab.Tabs
  local Boards = self.Params and self.Params.BoardsBySeason
  if type(Tabs) ~= "table" or #Tabs <= 1 or type(Boards) ~= "table" then
    return
  end
  self:BindRankingSeasonStageHoverTips()
  if not self.Tab or not self.Tab.BindEventOnTabSelected then
    return
  end
  self.Tab:BindEventOnTabSelected(self, self.OnRankingSeasonTabSelected)
  local DefaultId = self.MainTab.DefaultTabId
  local OrderedTabs = self.Tab.Tabs or Tabs
  if not DefaultId then
    for _, Tab in ipairs(OrderedTabs) do
      if not Tab.IsLocked then
        DefaultId = Tab.TabId
        break
      end
    end
  end
  if not DefaultId then
    return
  end
  self:ApplyRankingSeasonBoard(DefaultId)
  if self.Tab.SelectTabById then
    self.Tab:SelectTabById(DefaultId)
  end
end

function M:OnRankingSeasonTabSelected(_, TabInfo)
  if not TabInfo or TabInfo.IsLocked then
    return
  end
  if self.SeasonTabId == TabInfo.TabId and self.TabId ~= nil then
    return
  end
  if not self:ApplyRankingSeasonBoard(TabInfo.TabId) then
    return
  end
  if self.TabId == nil then
    return
  end
  if self.Change then
    self:PlayAnimation(self.Change)
  end
  self.PrimaryTabId = nil
  self.TabId = nil
  self.SelectedRankNumByTab = {}
  self:RemoveTimer("DelaySelectTab")
  self:InitSubTab()
  self:RefreshRankingResetTime()
end

function M:ApplySortVisibleOptions(Options)
  if not self.Sort_Visible then
    return
  end
  if type(Options) ~= "table" or 0 == #Options then
    self._SortOptions = nil
    self:SetFilterBarItemVisible(self.Sort_Visible, false)
    return
  end
  local TextList = {}
  for _, Opt in ipairs(Options) do
    table.insert(TextList, Opt.bTextResolved and Opt.Text or GText(Opt.Text or ""))
  end
  self._SortOptions = Options
  self.Sort_Visible:Init(TextList, SortGamepadKey, self)
  self.Sort_Visible:BindEventOnSelectionsChanged(self, self.OnSortVisibleSelectionsChanged)
  self:SetFilterBarItemVisible(self.Sort_Visible, true)
  self:UpdateSquadViewVisibility()
end

function M:RevertSortVisibleSelection()
  local Cfg = self.Params and self.Params.FilterBar and self.Params.FilterBar.SortVisible
  if not Cfg or not Cfg.RebuildOptions then
    return
  end
  local Options = Cfg.RebuildOptions()
  if type(Options) ~= "table" or 0 == #Options then
    return
  end
  self:ApplySortVisibleOptions(Options)
end

function M:InitFilterBar()
  local FilterBar = self.Params and self.Params.FilterBar
  if not FilterBar then
    self:SetFilterBarItemVisible(self.Btn_Reward, false)
    self:SetFilterBarItemVisible(self.SizeBox_Reward, false)
    self:SetFilterBarItemVisible(self.CheckBox_ShowTeam, false)
    self:SetFilterBarItemVisible(self.Text_ShowTeam, false)
    self:SetFilterBarItemVisible(self.Sort_Visible, false)
    self:SetFilterBarItemVisible(self.Btn_Detail, false)
    self:SetSortUpVisible(false)
    self:RefreshShowTeamControllerVisibility()
    return
  end
  local BtnRewardCfg = FilterBar.BtnReward
  if BtnRewardCfg and self.Btn_Reward then
    if BtnRewardCfg.Text then
      self.Btn_Reward:SetText(GText(BtnRewardCfg.Text))
    end
    self._BtnRewardCallback = not BtnRewardCfg.OnClicked and self.Params and self.Params.OnOpenRewardPreview
    if self._BtnRewardCallback then
      self.Btn_Reward:BindEventOnClicked(self, self.OnBtnRewardClicked)
    end
    if self.Btn_Reward.SetGamePadImg then
      self.Btn_Reward:SetGamePadImg(RewardGamepadKey)
    end
    self:SetFilterBarItemVisible(self.Btn_Reward, true)
    self:SetFilterBarItemVisible(self.SizeBox_Reward, true)
  else
    self._BtnRewardCallback = nil
    self:SetFilterBarItemVisible(self.Btn_Reward, false)
    self:SetFilterBarItemVisible(self.SizeBox_Reward, false)
  end
  local DetailCfg = FilterBar.Detail
  local DetailCallback = (not DetailCfg or not DetailCfg.OnClicked) and self.Params and self.Params.OnOpenGrouping
  if (DetailCfg or DetailCallback) and self.Btn_Detail then
    if DetailCfg and DetailCfg.Text and self.Btn_Detail.SetText then
      self.Btn_Detail:SetText(GText(DetailCfg.Text))
    end
    self._BtnDetailCallback = DetailCallback
    if self._BtnDetailCallback and self.Btn_Detail.BindEventOnClicked then
      self.Btn_Detail:BindEventOnClicked(self, self.OnBtnDetailClicked)
    end
    self:SetFilterBarItemVisible(self.Btn_Detail, false)
    self:UpdateDetailButtonVisibility()
  else
    self._BtnDetailCallback = nil
    self:SetFilterBarItemVisible(self.Btn_Detail, false)
  end
  if self.CheckBox_ShowTeam then
    if self:IsShowTeamFeatureEnabled() then
      self._ShowTeamCallback = FilterBar.ShowTeam.OnCheckChanged
      if self.CheckBox_ShowTeam.AddEventOnCheckStateChanged then
        self.CheckBox_ShowTeam:AddEventOnCheckStateChanged(self, self.OnShowTeamCheckChanged)
      end
      self.bShowTeam = FilterBar.ShowTeam.bDefaultChecked == true
      self.CheckBox_ShowTeam:SetChecked(self.bShowTeam, false)
      self:UpdateShowTeamToggleVisibility()
    else
      self:UpdateShowTeamToggleVisibility()
    end
  end
  if self:IsShowTeamFeatureEnabled() and self.Controller_ShowTeam and self.Controller_ShowTeam.CreateCommonKey then
    self.Controller_ShowTeam:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.RightThumb
        }
      }
    })
  end
  local SortVisibleCfg = FilterBar.SortVisible
  self:ApplySortVisibleOptions(SortVisibleCfg and SortVisibleCfg.Options)
  local SortUpCfg = FilterBar.SortUp
  local SortUpOptions = SortUpCfg and SortUpCfg.Options or {}
  if SortUpCfg and #SortUpOptions > 0 and self.SortUp then
    local TextList = {}
    for _, Opt in ipairs(SortUpOptions) do
      table.insert(TextList, Opt.bTextResolved and Opt.Text or GText(Opt.Text or ""))
    end
    self._SortUpOptions = SortUpOptions
    if self.SortUp.Init then
      self.SortUp:Init(TextList, SortGamepadKey, self)
    end
    if self.SortUp.BindEventOnSelectionsChanged then
      self.SortUp:BindEventOnSelectionsChanged(self, self.OnSortUpSelectionsChanged)
    end
    self:SetSortUpVisible(true)
  else
    self._SortUpOptions = nil
    self:SetSortUpVisible(false)
  end
  self:RefreshShowTeamControllerVisibility()
end

function M:SetSortUpVisible(bShow)
  self:SetFilterBarItemVisible(self.SizeBox_SortUp, bShow)
  self:SetFilterBarItemVisible(self.SortUp, bShow)
end

function M:OnBtnDetailClicked()
  if self._BtnDetailCallback then
    self:SetRankingPopup(self._BtnDetailCallback(self))
  end
end

function M:OnPlayerTeamCheckClicked(Content)
  local Cb = self.Params and self.Params.OnOpenPlayerTeam
  if Cb then
    self:SetRankingPopup(Cb(self, Content and Content.RankInfo))
  end
end

function M:SetRankingPopup(Popup)
  if nil ~= Popup and IsValid(Popup) then
    self:CancelRankingTransientInput()
    self._RankingPopup = Popup
    self:FocusRankingPopup(Popup)
  else
    self._RankingPopup = nil
  end
end

function M:FocusRankingPopup(Popup)
  local bGamePad = self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  if not bGamePad or not Popup then
    return
  end
  self:RemoveTimer("RankingPopupFocus")
  self:AddTimer(0.05, function()
    local Active = self:GetActiveRankingPopup()
    if not Active then
      return
    end
    if Active.SetFocus then
      Active:SetFocus()
    end
    local ContentTable = Active.ContentWidgetTable
    if type(ContentTable) ~= "table" then
      return
    end
    for _, ContentWidget in pairs(ContentTable) do
      if ContentWidget and ContentWidget.FocusDefault then
        ContentWidget:FocusDefault()
      elseif ContentWidget and ContentWidget.InitGamepadView then
        ContentWidget:InitGamepadView()
      end
    end
  end, false, 0, "RankingPopupFocus", true)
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
  self:RemoveTimer("RankingPopupFocus")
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

function M:HasPlayerTeamColumn()
  local ColumnSchema = self.ColumnSchema and self.TabId and self.ColumnSchema[self.TabId]
  for _, ColumnDecl in ipairs(ColumnSchema or {}) do
    if ColumnDecl.Type == "PlayerTeam" then
      return true
    end
  end
  return false
end

function M:TryOpenSelectedPlayerTeam()
  if not (self.Params and self.Params.OnOpenPlayerTeam) or not self:HasPlayerTeamColumn() then
    return false
  end
  local Content = self:GetSelectedRankItemContent()
  if not Content or not Content.RankInfo then
    return false
  end
  self:OnPlayerTeamCheckClicked(Content)
  return true
end

function M:TryOpenSelfPlayerTeam()
  if not (self.Params and self.Params.OnOpenPlayerTeam) or not self:HasPlayerTeamColumn() then
    return false
  end
  if not self.BuildSelfRankInfo then
    return false
  end
  local RankInfo = self:BuildSelfRankInfo(self.TabId)
  if not RankInfo then
    return false
  end
  self:OnPlayerTeamCheckClicked({RankInfo = RankInfo})
  return true
end

function M:CancelRankingLongPresses(KeyName)
  local Keys = KeyName and {KeyName} or {
    UIConst.GamePadKey.SpecialLeft,
    UIConst.GamePadKey.SpecialRight
  }
  for _, Key in ipairs(Keys) do
    self:RemoveTimer(Key .. "_LongPress")
    self:RemoveTimer(Key .. "_LongPressEnd")
    local IsKeyDown = rawget(self, "IsKeyDown")
    local IsLongPressing = rawget(self, "IsLongPressing")
    if IsKeyDown then
      IsKeyDown[Key] = false
    end
    if IsLongPressing then
      IsLongPressing[Key] = false
    end
  end
end

function M:RefreshPlayerTeamMenuKeyEvents()
  self:ClearPlayerTeamMenuKeyEvents()
  if not self.AddKeyClickEvent or not self.AddLongPressEvent then
    return
  end
  if not self.KeyClickEvents or not self.LongPressEvents then
    if self.ClearAllKeyEvents then
      self:ClearAllKeyEvents()
    else
      return
    end
  end
  if not (self.Params and self.Params.OnOpenPlayerTeam) or not self:HasPlayerTeamColumn() then
    return
  end
  self:AddKeyClickEvent(UIConst.GamePadKey.SpecialRight, self.OnPlayerTeamMenuShortPress)
  self:AddLongPressEvent(UIConst.GamePadKey.SpecialRight, Const.LongPressThreshold, nil, nil, self.OnPlayerTeamMenuLongPress)
  self._bPlayerTeamMenuKeyRegistered = true
end

function M:ClearPlayerTeamMenuKeyEvents()
  self:CancelRankingLongPresses(UIConst.GamePadKey.SpecialRight)
  if self.RemoveKeyClickEvent then
    self:RemoveKeyClickEvent(UIConst.GamePadKey.SpecialRight)
  end
  if self.RemoveLongPressEvent then
    self:RemoveLongPressEvent(UIConst.GamePadKey.SpecialRight)
  end
  self._bPlayerTeamMenuKeyRegistered = false
end

function M:RefreshDetailViewKeyEvents()
  self:ClearDetailViewKeyEvents()
  if not (self:IsDetailButtonAvailable() and self.AddKeyClickEvent) or not self.AddLongPressEvent then
    return
  end
  self:AddKeyClickEvent(UIConst.GamePadKey.SpecialLeft, self.OnDetailViewShortPress)
  self:AddLongPressEvent(UIConst.GamePadKey.SpecialLeft, Const.LongPressThreshold, nil, nil, self.OnDetailViewLongPress)
  self._bDetailViewKeyRegistered = true
end

function M:ClearDetailViewKeyEvents()
  self:CancelRankingLongPresses(UIConst.GamePadKey.SpecialLeft)
  if self.RemoveKeyClickEvent then
    self:RemoveKeyClickEvent(UIConst.GamePadKey.SpecialLeft)
  end
  if self.RemoveLongPressEvent then
    self:RemoveLongPressEvent(UIConst.GamePadKey.SpecialLeft)
  end
  self._bDetailViewKeyRegistered = false
end

function M:OnDetailViewShortPress()
  if self:IsSortVisibleFeatureEnabled() and self.Sort_Visible and self.Sort_Visible.FocusToSelf then
    self:CancelRankingTransientInput()
    self.Sort_Visible:FocusToSelf()
  end
end

function M:OnDetailViewLongPress()
  self:OnBtnDetailClicked()
end

function M:OnPlayerTeamMenuShortPress()
  self:TryOpenSelectedPlayerTeam()
end

function M:OnPlayerTeamMenuLongPress()
  self:TryOpenSelfPlayerTeam()
end

function M:IsDetailButtonAvailable()
  return self._bDetailButtonShown == true and self._BtnDetailCallback ~= nil
end

function M:RefreshDetailButtonGamepadKey()
  local Btn = self.Btn_Detail
  if not Btn or not Btn.SetGamePadImg then
    return
  end
  if Btn.SetDefaultGamePadImg then
    Btn:SetDefaultGamePadImg(DetailGamepadKey)
  else
    Btn:SetGamePadImg(DetailGamepadKey)
  end
end

function M:UpdateDetailButtonVisibility()
  local bShow = false
  if self.Btn_Detail and self._BtnDetailCallback then
    local Tabs = self.Params and self.Params.SubTab
    for _, Tab in ipairs(Tabs or {}) do
      if Tab.TabId == self.PrimaryTabId and Tab.bShowDetail == true then
        bShow = true
        break
      end
    end
  end
  self._bDetailButtonShown = bShow
  self:SetFilterBarItemVisible(self.Btn_Detail, bShow)
  if self.Btn_Detail and self.Btn_Detail.SetButtonIsLongPress then
    self.Btn_Detail:SetButtonIsLongPress(bShow and true == self.IsGamePad)
  end
  self:RefreshDetailButtonGamepadKey()
  self:RefreshDetailViewKeyEvents()
end

function M:IsSquadViewTabRestricted()
  local Tabs = self.Params and self.Params.SubTab
  for _, Tab in ipairs(Tabs or {}) do
    if Tab.bShowSquadView == true then
      return true
    end
  end
  return false
end

function M:UpdateSquadViewVisibility()
  if not self.Sort_Visible then
    return
  end
  if not self._SortOptions or #self._SortOptions < 1 then
    self:SetFilterBarItemVisible(self.Sort_Visible, false)
    return
  end
  local bShow = true
  if self:IsSquadViewTabRestricted() then
    bShow = false
    for _, Tab in ipairs(self.Params and self.Params.SubTab or {}) do
      if Tab.TabId == self.PrimaryTabId and Tab.bShowSquadView == true then
        bShow = true
        break
      end
    end
  end
  self:SetFilterBarItemVisible(self.Sort_Visible, bShow)
end

function M:OnSortUpSelectionsChanged(Index)
  local Opt = self._SortUpOptions and self._SortUpOptions[Index]
  if Opt and Opt.Callback then
    Opt.Callback(self, Index)
  end
end

function M:SetFilterBarItemVisible(Widget, bShow)
  if not Widget then
    return
  end
  Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:IsShowTeamFeatureEnabled()
  local ShowTeam = self.Params and self.Params.FilterBar and self.Params.FilterBar.ShowTeam
  if not ShowTeam or ShowTeam.bEnable ~= true then
    return false
  end
  return self:HasToggleableSquadColumn()
end

function M:HasBoardData()
  local CurTopNInfo = self.TopNRankInfo and self.TopNRankInfo[self.TabId or 1]
  if not CurTopNInfo or ComRankingUtils.IsEmptyTable(CurTopNInfo) then
    return false
  end
  return true
end

function M:ShouldShowTeamToggle()
  if not self:IsShowTeamFeatureEnabled() then
    return false
  end
  local HideWhenEmptyByPrimaryTab = self.Params.FilterBar.ShowTeam.HideWhenEmptyByPrimaryTab
  return not HideWhenEmptyByPrimaryTab or not HideWhenEmptyByPrimaryTab[self.PrimaryTabId] or self:HasBoardData()
end

function M:UpdateShowTeamToggleVisibility()
  if self.Text_ShowTeam then
    self.Text_ShowTeam:SetText(GText(ShowTeamTextKey))
  end
  local bShow = self:ShouldShowTeamToggle()
  self:SetFilterBarItemVisible(self.CheckBox_ShowTeam, bShow)
  self:SetFilterBarItemVisible(self.Text_ShowTeam, bShow)
  self:RefreshShowTeamControllerVisibility()
end

function M:IsBtnRewardFeatureEnabled()
  if not self._BtnRewardCallback or not self.Btn_Reward then
    return false
  end
  local Visibility = self.Btn_Reward:GetVisibility()
  return Visibility ~= UIConst.VisibilityOp.Collapsed and Visibility ~= UIConst.VisibilityOp.Hidden
end

function M:IsSortVisibleFeatureEnabled()
  if not (self.Sort_Visible and self._SortOptions) or #self._SortOptions < 1 then
    return false
  end
  local Visibility = self.Sort_Visible:GetVisibility()
  return Visibility ~= UIConst.VisibilityOp.Collapsed and Visibility ~= UIConst.VisibilityOp.Hidden
end

function M:HasTeamColumn()
  if not self.ColumnSchema then
    return false
  end
  
  local function SchemaHasTeam(ColumnSchema)
    for _, ColumnDecl in ipairs(ColumnSchema or {}) do
      if ColumnDecl.Type == "Team" then
        return true
      end
    end
    return false
  end
  
  if self.TabId and self.ColumnSchema[self.TabId] then
    return SchemaHasTeam(self.ColumnSchema[self.TabId])
  end
  for _, ColumnSchema in pairs(self.ColumnSchema) do
    if SchemaHasTeam(ColumnSchema) then
      return true
    end
  end
  return false
end

function M:HasToggleableSquadColumn()
  if not self.ColumnSchema then
    return false
  end
  
  local function SchemaHasSquad(ColumnSchema)
    for _, ColumnDecl in ipairs(ColumnSchema or {}) do
      if not ColumnDecl.bAlwaysShow and (ColumnDecl.Type == "Team" or ColumnDecl.Type == "PlayerTeam") then
        return true
      end
    end
    return false
  end
  
  if self.TabId and self.ColumnSchema[self.TabId] then
    return SchemaHasSquad(self.ColumnSchema[self.TabId])
  end
  for _, ColumnSchema in pairs(self.ColumnSchema) do
    if SchemaHasSquad(ColumnSchema) then
      return true
    end
  end
  return false
end

function M:OnBtnRewardClicked()
  if self._BtnRewardCallback then
    self:SetRankingPopup(self._BtnRewardCallback(self))
  end
end

function M:OnShowTeamCheckChanged(bChecked)
  self:ApplyShowTeam(true == bChecked)
  if self._ShowTeamCallback then
    self._ShowTeamCallback(bChecked)
  end
end

function M:OnSortVisibleSelectionsChanged(Index)
  local Opt = self._SortOptions and self._SortOptions[Index]
  if Opt and Opt.Callback then
    Opt.Callback(self, Index)
  end
end

function M:UpdateTabBottomKeyInfo(State)
  if not State then
    return
  end
  if not self.Tab or not self.Tab.UpdateBottomKeyInfo then
    return
  end
  if State == BottomKeyState.Normal then
    self.Tab:UpdateBottomKeyInfo(self.NormalBottomKeyInfo)
  elseif State == BottomKeyState.NoItems then
    self.Tab:UpdateBottomKeyInfo(self.NoItemsBottomKeyInfo)
  elseif State == BottomKeyState.HeaderQaTipOpen then
    if self.QaWidgets and #self.QaWidgets > 0 then
      self.Tab:UpdateBottomKeyInfo(self.HeaderQaOpenBottomKeyInfo)
    else
      self.Tab:UpdateBottomKeyInfo(self.EmptyStateBottomKeyInfo)
    end
  else
    State = BottomKeyState.EmptyState
    self.Tab:UpdateBottomKeyInfo(self.EmptyStateBottomKeyInfo)
  end
  self.MainTabState = State
end

function M:InitBackgroundImage()
  local BgParams = self.Params.BgParams
  local BgWidgetPath = BgParams and BgParams.BgWidgetPath
  if not BgWidgetPath then
    return
  end
  local BgWidget = UIManager(self):CreateWidget(BgWidgetPath)
  if not BgWidget then
    return
  end
  self.Bg:ClearChildren()
  self.Bg:AddChild(BgWidget)
  local OffsetParams
  if UIUtils.IsMobileInput() then
    OffsetParams = BgParams.MobileSlotOffset or BgParams.PCSlotOffset
  else
    OffsetParams = BgParams.PCSlotOffset
  end
  if not OffsetParams then
    return
  end
  local CanvasSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Bg)
  if CanvasSlot then
    local Offset = FMargin()
    Offset.Left = OffsetParams[1]
    Offset.Top = OffsetParams[2]
    Offset.Right = OffsetParams[3]
    Offset.Bottom = OffsetParams[4]
    CanvasSlot:SetOffsets(Offset)
  end
end

local function StopWidgetNavigationRuleBase(Widget)
  if not Widget then
    return
  end
  if Widget.SetIsShowNavigateGuide then
    Widget:SetIsShowNavigateGuide(false)
  end
  Widget:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
end

function M:BlockSubTabGamepadNavigation()
  if not self.SubTab or not self.SubTab.List_Tab then
    return
  end
  self.SubTab.bIsFocusable = false
  if self.SubTab.SetIsFocusable then
    self.SubTab:SetIsFocusable(false)
  end
  StopWidgetNavigationRuleBase(self.SubTab)
  local TabCount = self.SubTab.List_Tab:GetChildrenCount()
  for i = 0, TabCount - 1 do
    local TabWidget = self.SubTab.List_Tab:GetChildAt(i)
    if TabWidget then
      TabWidget.bIsFocusable = false
      if TabWidget.SetIsFocusable then
        TabWidget:SetIsFocusable(false)
      end
      StopWidgetNavigationRuleBase(TabWidget)
    end
    local Btn = TabWidget and TabWidget.Btn_Click
    if Btn then
      Btn.bIsFocusable = false
      if Btn.SetIsFocusable then
        Btn:SetIsFocusable(false)
      end
      StopWidgetNavigationRuleBase(Btn)
    end
  end
end

function M:UpdateBottomKeyOnSubTabChange()
  self:RefreshPlayerTeamMenuKeyEvents()
  if not self.TabId then
    self:UpdateTabBottomKeyInfo(BottomKeyState.EmptyState)
    return
  end
  local TopNInfo = self.TopNRankInfo[self.TabId]
  if not TopNInfo or ComRankingUtils.IsEmptyTable(TopNInfo) then
    self:UpdateTabBottomKeyInfo(BottomKeyState.NoItems)
  else
    self:UpdateTabBottomKeyInfo(BottomKeyState.Normal)
  end
end

function M:UpdateRankInfos(TabId)
  local bWasEmpty = self._bEmptyStateBottomFocusLocked == true
  M.Super.UpdateRankInfos(self, TabId)
  self:UpdateShowTeamToggleVisibility()
  if self:IsRankingListEmpty() then
    self:HideRankingListNavigation()
  else
    self:ShowRankingListNavigation()
    if self.IsGamePad and bWasEmpty then
      self:FocusSelectedItem()
    end
  end
end

function M:UpdateHeaderInfo(TabId)
  M.Super.UpdateHeaderInfo(self, TabId)
  if not self.HeaderColumns then
    return
  end
  for _, ColumnWidget in ipairs(self.HeaderColumns) do
    local ControllerQa = ColumnWidget.Controller_Qa
    local BtnQa = ColumnWidget.Btn_Qa
    if ControllerQa then
      if BtnQa and BtnQa:GetVisibility() ~= UIConst.VisibilityOp.Collapsed and ControllerQa.CreateCommonKey then
        ControllerQa:CreateCommonKey({
          KeyInfoList = {
            {
              Type = "Img",
              ImgShortPath = UIConst.GamePadImgKey.DPadRight
            }
          }
        })
        ControllerQa:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      else
        ControllerQa:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
    end
  end
  self:RefreshHeaderQaControllerVisibility()
end

function M:RefreshHeaderQaControllerVisibility()
  local bIsGamepad = self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  if not self.HeaderColumns then
    return
  end
  for _, ColumnWidget in ipairs(self.HeaderColumns) do
    local ControllerQa = ColumnWidget.Controller_Qa
    local BtnQa = ColumnWidget.Btn_Qa
    if ControllerQa then
      if bIsGamepad and BtnQa and BtnQa:GetVisibility() ~= UIConst.VisibilityOp.Collapsed then
        ControllerQa:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      else
        ControllerQa:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
    end
  end
end

function M:RefreshShowTeamControllerVisibility()
  if not self.Controller_ShowTeam then
    return
  end
  local bIsGamepad = self.IsGamePad or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  local bShow = bIsGamepad and self:ShouldShowTeamToggle()
  self.Controller_ShowTeam:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  local bWasGamePad = self.IsGamePad
  self.IsGamePad = CurInputDevice == ECommonInputType.Gamepad
  if bWasGamePad ~= self.IsGamePad then
    self:CancelRankingTransientInput()
  end
  if self.IsGamePad then
    if not bWasGamePad then
      self:RefreshDisplayedRankSelection(nil, nil)
    end
    self:BlockSubTabGamepadNavigation()
    if UIUtils.HasAnyFocus(self) then
      self:FocusSelectedItem()
    end
  end
  if self.Btn_Detail and self.Btn_Detail.SetButtonIsLongPress then
    self.Btn_Detail:SetButtonIsLongPress(self.IsGamePad and self:IsDetailButtonAvailable())
  end
  self:RefreshDetailButtonGamepadKey()
  if self._bRankingShown and self:IsRankingListEmpty() then
    self:SetRankingNavigateCursorVisible(false)
  end
  self:RefreshHeaderQaControllerVisibility()
  self:RefreshShowTeamControllerVisibility()
end

function M:PushTabBottomKeyState()
  if not self.TabBottomKeyStateStack then
    self.TabBottomKeyStateStack = {}
  end
  table.insert(self.TabBottomKeyStateStack, self.MainTabState)
  self.bTabStateSaved = true
  self:UpdateTabBottomKeyInfo(BottomKeyState.HeaderQaTipOpen)
end

function M:PopTabBottomKeyState()
  local Stack = self.TabBottomKeyStateStack
  if not Stack or #Stack < 1 then
    self.bTabStateSaved = false
    self:UpdateBottomKeyOnSubTabChange()
    return
  end
  local LastTabState = table.remove(Stack)
  self.bTabStateSaved = #Stack > 0
  self.LastTabState = nil
  if LastTabState then
    self:UpdateTabBottomKeyInfo(LastTabState)
  else
    self:UpdateBottomKeyOnSubTabChange()
  end
end

function M:OnHeadMenuOpenChanged(bOpen)
  if bOpen then
    self:CancelRankingTransientInput()
    self:PushTabBottomKeyState()
  else
    self:PopTabBottomKeyState()
  end
end

function M:ShowHeaderQaInfoView(bShow)
  if bShow then
    self:CancelRankingTransientInput()
    self:PushTabBottomKeyState()
    self:SwitchHeaderQaView(HeaderQaDirection.Right)
  else
    self:PopTabBottomKeyState()
    if self.QaWidgets and self.CurQaIndex then
      local QaWidget = self.QaWidgets[self.CurQaIndex]
      if QaWidget then
        QaWidget:OnViewInfoClick(false)
      end
    end
    self.CurQaIndex = nil
  end
end

function M:IsHeaderQaMenuOpen()
  if self.CurQaIndex and self.QaWidgets and self.QaWidgets[self.CurQaIndex] then
    local QaWidget = self.QaWidgets[self.CurQaIndex]
    if QaWidget.IsMenuAnchorOpen and QaWidget:IsMenuAnchorOpen() then
      return true
    end
  end
  return false
end

function M:CloseHeaderQaMenu()
  self.CanSwitchQa = false
  self:ShowHeaderQaInfoView(false)
  self:FocusSelectedItem()
  return true
end

function M:SwitchHeaderQaView(Direction)
  if not self.QaWidgets or #self.QaWidgets < 1 then
    return
  end
  local QaNum = #self.QaWidgets
  
  local function GetTargetIndex()
    if self.CurQaIndex then
      return self.CurQaIndex + Direction
    end
    return Direction > 0 and 1 or QaNum
  end
  
  local TargetIndex = GetTargetIndex()
  if TargetIndex <= 0 or QaNum < TargetIndex then
    return
  end
  if self.CurQaIndex and self.CurQaIndex ~= TargetIndex then
    local QaWidget = self.QaWidgets[self.CurQaIndex]
    if QaWidget then
      QaWidget:OnViewInfoClick(false)
    end
  end
  self.CurQaIndex = TargetIndex
  local QaWidget = self.QaWidgets[self.CurQaIndex]
  if QaWidget then
    QaWidget:OnViewInfoClick(true)
  end
end

function M:TrySwitchSecondarySubTabOnGamepad(InKeyName)
  if not self:IsSecondarySubTabActive() or not self.SubTab02.Handle_KeyEventOnGamePad then
    return false
  end
  return self.SubTab02:Handle_KeyEventOnGamePad(InKeyName) == true
end

function M:OnGamepadHeaderQaPressed()
  local bQaOpen = self.CanSwitchQa or self:IsHeaderQaMenuOpen()
  if not bQaOpen and self:TrySwitchSecondarySubTabOnGamepad(UIConst.GamePadKey.DPadRight) then
    return true
  end
  if not self.QaWidgets or #self.QaWidgets < 1 then
    return false
  end
  if bQaOpen then
    self:SwitchHeaderQaView(HeaderQaDirection.Right)
    return true
  end
  self.CanSwitchQa = true
  self:ShowHeaderQaInfoView(true)
  return true
end

function M:OnGamepadHeaderQaSwitchLeft()
  if not self.CanSwitchQa and not self:IsHeaderQaMenuOpen() then
    return self:TrySwitchSecondarySubTabOnGamepad(UIConst.GamePadKey.DPadLeft)
  end
  if not self.QaWidgets or #self.QaWidgets < 1 then
    return false
  end
  self:SwitchHeaderQaView(HeaderQaDirection.Left)
  return true
end

function M:OnGamepadRightThumbPressed()
  if not self:ShouldShowTeamToggle() then
    return false
  end
  local bNew = self.bShowTeam ~= true
  if self.CheckBox_ShowTeam and self.CheckBox_ShowTeam.SetChecked then
    self.CheckBox_ShowTeam:SetChecked(bNew, true)
  else
    self:OnShowTeamCheckChanged(bNew)
  end
  return true
end

function M:IsSortListOpen()
  return self.Sort_Visible ~= nil and self.Sort_Visible.IsListViewOpened == true
end

function M:TryCloseSortList()
  if not self:IsSortListOpen() then
    return false
  end
  if self.Sort_Visible.OnListClosed then
    self.Sort_Visible:OnListClosed()
  end
  return true
end

function M:GetSortGamepadKeyName()
  if self.Sort_Visible and self.Sort_Visible.GamePadKey then
    return self.Sort_Visible.GamePadKey
  end
  return Const.ShortKeyToGamePadKey and Const.ShortKeyToGamePadKey[SortGamepadKey]
end

function M:HandleGamepadKeyDown(InKeyName, MyGeometry, InKeyEvent)
  local bIsHideUIKey = InKeyName == UIConst.GamePadKey.FaceButtonLeft or "Gamepad_FaceButton_Left" == InKeyName
  local bIsBackKey = InKeyName == UIConst.GamePadKey.FaceButtonRight or "Gamepad_FaceButton_Right" == InKeyName
  if self:IsRankingUIHidden() then
    if bIsHideUIKey then
      self:OnHideUIClick()
      return true
    end
    if bIsBackKey then
      self:RecoverRankingUI()
      return true
    end
    return true
  end
  if bIsHideUIKey and self:IsSelectedItemHeadMenuOpen() then
    local HeadMenu = self:GetOpenHeadMenuWidget()
    if HeadMenu and HeadMenu.bCanOpenGuildDetail and HeadMenu.OpenGuildDetailPopup then
      HeadMenu:OpenGuildDetailPopup()
    elseif HeadMenu and not HeadMenu.bCanOpenGuildDetail and HeadMenu.DoShowRecordAction then
      HeadMenu:DoShowRecordAction()
    end
    return true
  end
  if bIsHideUIKey then
    self:OnHideUIClick()
    return true
  end
  if self:IsSelectedItemHeadMenuOpen() then
    local HeadMenu = self:GetOpenHeadMenuWidget()
    if InKeyName == UIConst.GamePadKey.SpecialLeft or "Gamepad_Special_Left" == InKeyName then
      if HeadMenu and HeadMenu.DoBlockAction then
        HeadMenu:DoBlockAction()
        return true
      end
    elseif InKeyName == UIConst.GamePadKey.SpecialRight or "Gamepad_Special_Right" == InKeyName then
      if HeadMenu and HeadMenu.DoReportAction then
        HeadMenu:DoReportAction()
        return true
      end
    elseif InKeyName == UIConst.GamePadKey.FaceButtonBottom or "Gamepad_FaceButton_Bottom" == InKeyName then
      return false
    elseif InKeyName == UIConst.GamePadKey.RightThumb or "Gamepad_RightThumbstick" == InKeyName then
      return true
    elseif InKeyName ~= UIConst.GamePadKey.FaceButtonRight and "Gamepad_FaceButton_Right" ~= InKeyName then
      return false
    end
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight or "Gamepad_FaceButton_Right" == InKeyName then
    if self:CloseRankingPopup() then
      return true
    end
    if self:IsHeaderQaMenuOpen() then
      self:CloseHeaderQaMenu()
      return true
    end
    if self:TryCloseListRankItemHeadMenu() then
      return true
    end
    if self:TryCloseSortList() then
      self:FocusSelectedItem()
      return true
    end
    self:CloseSelf()
    return true
  elseif InKeyName == UIConst.GamePadKey.LeftShoulder or "Gamepad_LeftShoulder" == InKeyName or InKeyName == UIConst.GamePadKey.RightShoulder or "Gamepad_RightShoulder" == InKeyName then
    if self.Tab and self.Tab.Handle_KeyEventOnGamePad then
      return self.Tab:Handle_KeyEventOnGamePad(InKeyName) == true
    end
    return false
  elseif InKeyName == UIConst.GamePadKey.FaceButtonBottom or "Gamepad_FaceButton_Bottom" == InKeyName then
    if self:IsSelectedItemHeadMenuOpen() then
      return false
    end
    if not self.CanSwitchQa and self:OpenSelectedRankItemHeadMenu() then
      return true
    end
    if self.SubTab and self.SubTab.Handle_KeyEventOnGamePad then
      return true == self.SubTab:Handle_KeyEventOnGamePad(InKeyName)
    end
    return false
  elseif InKeyName == UIConst.GamePadKey.LeftThumb or "Gamepad_LeftThumbstick" == InKeyName then
    if self:IsSortListOpen() then
      self:TryCloseSortList()
    end
    if not self:ShouldShowMyselfBar(self.TabId) then
      return true
    end
    self:OnMyselfButtonClicked()
    return true
  elseif InKeyName == UIConst.GamePadKey.FaceButtonTop or "Gamepad_FaceButton_Top" == InKeyName then
    if self:IsBtnRewardFeatureEnabled() then
      self:OnBtnRewardClicked()
      return true
    end
    return false
  elseif self._bDetailViewKeyRegistered and (InKeyName == UIConst.GamePadKey.SpecialLeft or "Gamepad_Special_Left" == InKeyName) then
    if InKeyEvent and self.ProcessOnKeyDown then
      self:ProcessOnKeyDown(MyGeometry, InKeyEvent)
    end
    return true
  elseif self:IsSortVisibleFeatureEnabled() and InKeyName == self:GetSortGamepadKeyName() then
    if self.Sort_Visible and self.Sort_Visible.FocusToSelf then
      self:CancelRankingTransientInput()
      return true == self.Sort_Visible:FocusToSelf()
    end
    return false
  elseif InKeyName == UIConst.GamePadKey.SpecialRight or "Gamepad_Special_Right" == InKeyName then
    if self._bPlayerTeamMenuKeyRegistered then
      if InKeyEvent and self.ProcessOnKeyDown then
        self:ProcessOnKeyDown(MyGeometry, InKeyEvent)
      end
      return true
    end
    if InKeyName == self.CustomGamepadKey and self.MainTabSubWidget then
      self.MainTabSubWidget:Handle_OnGamePadDown(InKeyName)
      return true
    end
    return false
  elseif InKeyName == self.CustomGamepadKey and self.MainTabSubWidget then
    self.MainTabSubWidget:Handle_OnGamePadDown(InKeyName)
    return true
  elseif InKeyName == UIConst.GamePadKey.RightThumb or "Gamepad_RightThumbstick" == InKeyName then
    return self:OnGamepadRightThumbPressed()
  elseif InKeyName == UIConst.GamePadKey.DPadRight or "Gamepad_DPad_Right" == InKeyName then
    return self:OnGamepadHeaderQaPressed()
  elseif InKeyName == UIConst.GamePadKey.DPadLeft or "Gamepad_DPad_Left" == InKeyName then
    return self:OnGamepadHeaderQaSwitchLeft()
  elseif InKeyName == UIConst.GamePadKey.LeftStickLeft or InKeyName == UIConst.GamePadKey.LeftStickRight then
    if self.CanSwitchQa then
      local Direction = InKeyName == UIConst.GamePadKey.LeftStickRight and HeaderQaDirection.Right or HeaderQaDirection.Left
      self:SwitchHeaderQaView(Direction)
      return true
    end
  else
    if self.SubTab and self.SubTab.Handle_KeyEventOnGamePad and true == self.SubTab:Handle_KeyEventOnGamePad(InKeyName) then
      return true
    end
    return self:TrySwitchSecondarySubTabOnGamepad(InKeyName)
  end
  return false
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) and self:HandleGamepadKeyDown(InKeyName, MyGeometry, InKeyEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) and (InKeyName == UIConst.GamePadKey.SpecialLeft or "Gamepad_Special_Left" == InKeyName) and self._bDetailViewKeyRegistered and self.ProcessOnKeyUp then
    self:ProcessOnKeyUp(MyGeometry, InKeyEvent)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) and (InKeyName == UIConst.GamePadKey.SpecialRight or "Gamepad_Special_Right" == InKeyName) and self._bPlayerTeamMenuKeyRegistered and self.ProcessOnKeyUp then
    self:ProcessOnKeyUp(MyGeometry, InKeyEvent)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if M.Super.OnKeyUp then
    return M.Super.OnKeyUp(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:OnPreviewMouseButtonDown(MyGeometry, MouseEvent)
  local Popup = self:GetActiveRankingPopup()
  if not Popup or not Popup.GetCachedGeometry then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local ScreenPos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
  local Geo = Popup:GetCachedGeometry()
  if UE4.USlateBlueprintLibrary.IsUnderLocation(Geo, ScreenPos) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  self:CloseRankingPopup()
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self:HandleGamepadKeyDown(InKeyName, MyGeometry, InKeyEvent) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  if self:Handle_OnPCDown(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:Handle_OnPCDown(InKeyName)
  if self:IsRankingUIHidden() then
    if "U" == InKeyName then
      self:OnHideUIClick()
      return true
    end
    if "Escape" == InKeyName or "Android_Back" == InKeyName then
      self:RecoverRankingUI()
      return true
    end
    return true
  end
  if "U" == InKeyName then
    self:OnHideUIClick()
    return true
  end
  if ("Q" == InKeyName or "E" == InKeyName) and self.Tab and self.Tab.Handle_KeyEventOnPC and self.Tab:Handle_KeyEventOnPC(InKeyName) == true then
    return true
  end
  if "Escape" == InKeyName then
    if self:CloseRankingPopup() then
      return true
    end
    if self:IsHeaderQaMenuOpen() then
      self:CloseHeaderQaMenu()
      return true
    end
    if self:TryCloseListRankItemHeadMenu() then
      return true
    end
    if self:TryCloseSortList() then
      return true
    end
    self:CloseSelf()
    return true
  end
  if self.SubTab and self.SubTab.Handle_KeyEventOnPC and true == self.SubTab:Handle_KeyEventOnPC(InKeyName) then
    return true
  end
  if self:IsSecondarySubTabActive() and self.SubTab02.Handle_KeyEventOnPC then
    return true == self.SubTab02:Handle_KeyEventOnPC(InKeyName)
  end
  return false
end

function M:IsSecondarySubTabActive()
  if not self.SubTab02 or not self.SubTab02.GetVisibility then
    return false
  end
  local Visibility = self.SubTab02:GetVisibility()
  return Visibility ~= UIConst.VisibilityOp.Collapsed and Visibility ~= UIConst.VisibilityOp.Hidden
end

function M:Handle_OnGamePadDown(InKeyName)
  self:HandleGamepadKeyDown(InKeyName)
end

function M:OnFocusReceived()
  if not self.IsGamePad then
    return UIUtils.Unhandled
  end
  self:FocusSelectedItem()
  return UIUtils.Handled
end

function M:FocusSelectedItem()
  if not self:CanFocusRankingList() then
    return
  end
  if self:IsRankingListEmpty() then
    self:CancelRankingDeferredFocus()
    self:HideRankingListNavigation()
    if self.SetIsShowNavigateGuide then
      self:SetIsShowNavigateGuide(false)
    end
    if self.Com_Empty and self.Com_Empty.SetIsShowNavigateGuide then
      self.Com_Empty:SetIsShowNavigateGuide(false)
    end
    self:SetFocus()
    if IsValid(self.GameInputModeSubsystem) then
      self.GameInputModeSubsystem:SetTargetUIFocusWidget(self)
    end
    return
  end
  self:ShowRankingListNavigation()
  local Index = self.NavigatedRankIndex or 0
  local SelectedRankNum = self.SelectedRankNumByTab and self.SelectedRankNumByTab[self.TabId or 1]
  if SelectedRankNum then
    Index = SelectedRankNum - 1
  end
  self:FocusSelectedListEntry(Index, true)
end

function M:GetDesiredFocusTarget()
  if self:IsRankingListEmpty() then
    return self.Com_Empty or self
  end
  return self:GetLastClickedRankItemWidget() or self
end

function M:BP_GetDesiredFocusTarget()
  return self:GetDesiredFocusTarget()
end

function M:StampRankingSeasonStageIndex(Tabs)
  if type(Tabs) ~= "table" then
    return
  end
  if not self._RankingStageIndexByInfo then
    self._RankingStageIndexByInfo = {}
  end
  for Index, TabInfo in ipairs(Tabs) do
    if type(TabInfo) == "table" and self._RankingStageIndexByInfo[TabInfo] == nil then
      self._RankingStageIndexByInfo[TabInfo] = Index
    end
  end
end

function M:GetRankingSeasonStageTipText(TabInfo)
  if type(TabInfo) ~= "table" then
    return nil
  end
  if type(TabInfo.HoverText) == "string" and TabInfo.HoverText ~= "" then
    return TabInfo.HoverText
  end
  local StageIndex = self._RankingStageIndexByInfo and self._RankingStageIndexByInfo[TabInfo]
  if type(StageIndex) ~= "number" then
    return nil
  end
  local Format = GText(StageTipTextKey)
  if not Format or "" == Format then
    return nil
  end
  return string.format(Format, StageIndex)
end

local StageTipQaPath = "WidgetBlueprint'/Game/UI/WBP/Common/Button/WBP_Com_CheckBoxQa.WBP_Com_CheckBoxQa'"

local function GetStageTipMenuPlacement()
  local Ok, Value = pcall(function()
    return EMenuPlacement.MenuPlacement_CenteredBelowAnchor
  end)
  if Ok and Value then
    return Value
  end
  return EMenuPlacement.MenuPlacement_BelowAnchor
end

local function GetWidgetClassName(Widget)
  if not Widget or not Widget.GetClass then
    return ""
  end
  local Class = Widget:GetClass()
  if not Class or not Class.GetName then
    return ""
  end
  return Class:GetName() or ""
end

local function FindPanelHost(Widget, Depth)
  if not Widget or Depth > 8 then
    return nil
  end
  local ClassName = GetWidgetClassName(Widget)
  if "CanvasPanel" == ClassName or "Overlay" == ClassName then
    return Widget
  end
  if Widget.GetChildrenCount and Widget.GetChildAt then
    local Count = Widget:GetChildrenCount()
    for Index = 0, Count - 1 do
      local Found = FindPanelHost(Widget:GetChildAt(Index), Depth + 1)
      if Found then
        return Found
      end
    end
  end
  return nil
end

local function FillParentSlot(Child)
  if not Child then
    return
  end
  local CanvasSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Child)
  if CanvasSlot then
    local Anchors = FAnchors()
    Anchors.Minimum = FVector2D(0, 0)
    Anchors.Maximum = FVector2D(1, 1)
    CanvasSlot:SetAnchors(Anchors)
    CanvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
    return
  end
  local OverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(Child)
  if OverlaySlot then
    OverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    OverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  end
end

function M:BindRankingSeasonStageHoverTips()
  self:UnbindRankingSeasonStageHoverTips()
  local Scroll = self.Tab and self.Tab.EMScrollBox_TabItem
  if not Scroll or not Scroll.GetChildrenCount then
    return
  end
  self._RankingStageHoverBinds = {}
  local Count = Scroll:GetChildrenCount()
  for Index = 0, Count - 1 do
    local TabItem = Scroll:GetChildAt(Index)
    if TabItem and TabItem.Btn and TabItem.Info then
      self:EnsureRankingSeasonStageTipQa(TabItem)
      
      local function HoverFunc()
        self:ShowRankingSeasonStageTip(TabItem)
      end
      
      local function UnhoverFunc()
        self:HideRankingSeasonStageTip(TabItem)
      end
      
      TabItem.Btn.OnHovered:Add(self, HoverFunc)
      TabItem.Btn.OnUnhovered:Add(self, UnhoverFunc)
      table.insert(self._RankingStageHoverBinds, {
        TabItem = TabItem,
        Hover = HoverFunc,
        Unhover = UnhoverFunc
      })
    end
  end
end

function M:UnbindRankingSeasonStageHoverTips()
  self:HideRankingSeasonStageTip()
  local Binds = self._RankingStageHoverBinds
  self._RankingStageHoverBinds = nil
  if not Binds then
    return
  end
  for _, Bind in ipairs(Binds) do
    local TabItem = Bind.TabItem
    if IsValid(TabItem) and TabItem.Btn then
      if Bind.Hover then
        TabItem.Btn.OnHovered:Remove(self, Bind.Hover)
      end
      if Bind.Unhover then
        TabItem.Btn.OnUnhovered:Remove(self, Bind.Unhover)
      end
    end
    local Qa = TabItem and rawget(TabItem, "_RankingStageTipQa")
    if IsValid(Qa) then
      if Qa.CloseMenuAnchor then
        Qa:CloseMenuAnchor()
      end
      Qa:RemoveFromParent()
    end
    if TabItem then
      rawset(TabItem, "_RankingStageTipQa", nil)
    end
  end
end

function M:EnsureRankingSeasonStageTipQa(TabItem)
  local Existing = rawget(TabItem, "_RankingStageTipQa")
  if IsValid(Existing) then
    return Existing
  end
  local Qa = UIManager(self):CreateWidget(StageTipQaPath)
  Qa = Qa or UIManager(self):CreateWidget("WidgetBlueprint'/Game/UI/WBP/Common/BtnInfo/WBP_Com_CheckBoxQa.WBP_Com_CheckBoxQa'")
  if not Qa then
    return nil
  end
  local Host = FindPanelHost(UIUtils.GetRootUWidget(TabItem), 0) or TabItem
  Host:AddChild(Qa)
  FillParentSlot(Qa)
  Qa:Init({
    OwnerWidget = self,
    TextContent = self:GetRankingSeasonStageTipText(TabItem.Info),
    MenuPlacement = GetStageTipMenuPlacement()
  })
  if Qa.Btn_Click then
    Qa.Btn_Click.OnHovered:Clear()
    Qa.Btn_Click.OnUnHovered:Clear()
    Qa.Btn_Click.OnClicked:Clear()
    Qa.Btn_Click.OnCheckStateChanged:Clear()
    Qa.Btn_Click:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  Qa:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  rawset(TabItem, "_RankingStageTipQa", Qa)
  return Qa
end

function M:ShowRankingSeasonStageTip(TabItem)
  if not IsValid(self) or not IsValid(TabItem) then
    return
  end
  local TipText = self:GetRankingSeasonStageTipText(TabItem.Info)
  if not TipText then
    return
  end
  if self._RankingStageTipOwner and self._RankingStageTipOwner ~= TabItem then
    self:HideRankingSeasonStageTip(self._RankingStageTipOwner)
  end
  local Qa = self:EnsureRankingSeasonStageTipQa(TabItem)
  if not IsValid(Qa) or not Qa.OpenMenuAnchor then
    return
  end
  Qa.TextContent = TipText
  self._RankingStageTipOwner = TabItem
  Qa:OpenMenuAnchor()
  self:ApplyRankingSeasonStageTipStyle(Qa, TabItem)
end

function M:ApplyRankingSeasonStageTipStyle(Qa, TabItem)
  local function Apply()
    if not (IsValid(self) and IsValid(Qa)) or self._RankingStageTipOwner ~= TabItem then
      return false
    end
    local Tip = Qa.TipsDetail
    if not IsValid(Tip) then
      return false
    end
    if Tip.Bg and Tip.Bg.SetColorAndOpacity then
      Tip.Bg:SetColorAndOpacity(UE4.FLinearColor(0, 0, 0, 1))
    end
    if Tip.Text_Guide and Tip.Text_Guide.SetColorAndOpacity then
      local Color = FSlateColor()
      Color.SpecifiedColor.R = 1.0
      Color.SpecifiedColor.G = 1.0
      Color.SpecifiedColor.B = 1.0
      Color.SpecifiedColor.A = 1.0
      Tip.Text_Guide:SetColorAndOpacity(Color)
    end
    return true
  end
  
  if Apply() then
    return
  end
  self:AddDelayFrameFunc(function()
    Apply()
  end, 1, "RankingStageTipStyle")
end

function M:HideRankingSeasonStageTip(TabItem)
  if TabItem and self._RankingStageTipOwner ~= TabItem then
    return
  end
  local Owner = self._RankingStageTipOwner
  self._RankingStageTipOwner = nil
  local Qa = Owner and rawget(Owner, "_RankingStageTipQa")
  if IsValid(Qa) and Qa.CloseMenuAnchor then
    Qa:CloseMenuAnchor()
  end
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if "Gamepad_RightX" == InKeyName then
    local Target = not self.ActorController and self.PreviewScene and self.PreviewScene.Controller
    if self.IsShowActor and Target then
      local DeltaX = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 10
      Target:OnDragViewActor({X = DeltaX})
      return UIUtils.Handled
    end
    return UIUtils.Unhandled
  end
  return UIUtils.Unhandled
end

return M

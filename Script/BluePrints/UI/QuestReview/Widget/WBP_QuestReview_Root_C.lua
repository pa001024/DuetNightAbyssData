require("UnLua")
local UIUtils = require("Utils.UIUtils")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local SUBPAGE_MAIN = "QuestReviewMainPage"
local M = Class("BluePrints.UI.BP_UIState_C")

local function SameTabIds(CurTabs, NewTabs)
  if not CurTabs or #CurTabs ~= #NewTabs then
    return false
  end
  for Index = 1, #NewTabs do
    if CurTabs[Index].TabId ~= NewTabs[Index].TabId then
      return false
    end
  end
  return true
end

function M:PauseGame()
  if self.IsStopGame then
    return
  end
  self.IsStopGame = true
  self:UISetGamePaused(self.WidgetName, true)
end

function M:Construct()
  self.Tab = Widgets.Find(self, "Tab")
  local Host = self.Anchor
  local Main = self:CreateWidgetNew(SUBPAGE_MAIN)
  local MainSlot = Host:AddChildToOverlay(Main)
  MainSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  MainSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  Main:BindEventOnTabStyleRequested(self, self.OnTabStyleRequested)
  Main:BindEventOnCloseRequested(self, self.CloseWithAnimation)
  self.MainPageWidget = Main
  self:BindToAnimationFinished(self.Out, {
    self,
    self.Close
  })
  self.Tab:BindEventOnTabSelected(self, self.OnTabSelected)
  local InputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(InputModeSubsystem) then
    InputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
  end
end

function M:Destruct()
  self:UnbindAllFromAnimationFinished(self.Out)
  local InputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(InputModeSubsystem) then
    InputModeSubsystem.OnInputMethodChanged:Remove(self, self.RefreshOpInfoByInputDevice)
  end
  self.ClosedObj, self.ClosedFunc = nil, nil
  M.Super.Destruct(self)
end

function M:OnLoaded(Chapters, QuestId)
  M.Super.OnLoaded(self, Chapters, QuestId)
  self:PauseGame()
  self:PlayAnimation(self.In)
  self.MainPageWidget:Init(Chapters, QuestId)
  self.MainPageWidget:SwitchIn()
  local InputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(InputModeSubsystem) then
    self:RefreshOpInfoByInputDevice(InputModeSubsystem:GetCurrentInputType())
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  if self.MainPageWidget:HandleKeyDown(MyGeometry, InKeyEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if UIUtils.IsGamepadInput() then
    if self.Tab:Handle_KeyEventOnGamePad(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  elseif not UIUtils.IsMobileInput() and self.Tab:Handle_KeyEventOnPC(KeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  if self.MainPageWidget:HandleAnalogValueChanged(MyGeometry, InAnalogInputEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:BP_GetDesiredFocusTarget()
  local Main = self.MainPageWidget
  return Main:BP_GetDesiredFocusTarget() or Main
end

function M:OnTabSelected(TabWidget, TabData)
  local Chapter = TabData and TabData.Chapter
  if not Chapter then
    return
  end
  self.MainPageWidget:SwitchChapter(Chapter)
end

function M:OnTabStyleRequested(Style)
  local TabBar = self.Tab
  if TabBar.ConfigData and SameTabIds(TabBar.ConfigData.Tabs, Style.Tabs) then
    TabBar.ConfigData.BottomKeyInfo = Style.BottomKeyInfo
    if not UIUtils.IsMobileInput() then
      TabBar:FillWithBottomKeyInfoList(UIUtils.IsGamepadInput())
    end
    local CurTab = TabBar.Tabs and TabBar.Tabs[TabBar.CurrentTab or 0]
    if Style.SelectedTabId and (not CurTab or CurTab.TabId ~= Style.SelectedTabId) then
      TabBar:SelectTabById(Style.SelectedTabId)
    end
    return
  end
  TabBar:Init({
    TitleName = Style.TitleName,
    LeftKey = Style.LeftKey,
    RightKey = Style.RightKey,
    Tabs = Style.Tabs,
    DynamicNode = Style.DynamicNode,
    BottomKeyInfo = Style.BottomKeyInfo,
    StyleName = Style.StyleName,
    OwnerPanel = self,
    BackCallback = self.OnBottomBack
  })
  if Style.SelectedTabId then
    TabBar:SelectTabById(Style.SelectedTabId)
  end
  self.MainPageWidget:RestoreFocus()
end

function M:OnBottomBack()
  if self.MainPageWidget:OnBack() then
    return
  end
  self:CloseWithAnimation()
end

function M:RefreshOpInfoByInputDevice(CurInputDevice)
  if nil == CurInputDevice or CurInputDevice == ECommonInputType.Touch then
    return
  end
  if CurInputDevice == ECommonInputType.MouseAndKeyboard then
    self.MainPageWidget:InitKeyboardView()
    return
  end
  self.MainPageWidget:InitGamepadView()
end

function M:BindEventOnClosed(Obj, Func)
  self.ClosedObj, self.ClosedFunc = Obj, Func
end

function M:CloseWithAnimation()
  if self:IsAnimationPlaying(self.Out) then
    return
  end
  self:PlayAnimation(self.Out)
end

function M:Close()
  if self.bClosed then
    return
  end
  self.bClosed = true
  if self.ClosedFunc then
    self.ClosedFunc(self.ClosedObj)
  end
  M.Super.Close(self)
end

return M

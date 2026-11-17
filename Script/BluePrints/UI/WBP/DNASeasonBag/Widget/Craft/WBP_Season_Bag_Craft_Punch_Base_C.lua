require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs, pairs, string_format = ipairs, pairs, string.format
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Craft.WBP_Season_Bag_Craft_Base_C")
local PunchModeOrder = {
  SeasonBagCommon.PunchMode.Add,
  SeasonBagCommon.PunchMode.Inlay,
  SeasonBagCommon.PunchMode.Detach
}

local function SetButtonText(Widget, Text)
  if not IsValid(Widget) then
    return
  end
  if Widget.SetText then
    Widget:SetText(Text)
  else
    SeasonBagUI.SetText(SeasonBagUI.Get(Widget, "Text_Button"), Text)
  end
end

local function RefreshCurrency(Icon, Text, Costs)
  local Currency = SeasonBagUI.FindCurrency(Costs)
  if IsValid(Icon) then
    if Currency and Currency.Icon and Icon.Init then
      Icon:Init({
        Icon = Currency.Icon
      })
    end
    SeasonBagUI.Show(Icon, nil ~= Currency)
  end
  SeasonBagUI.SetText(Text, Currency and Currency.Need or "")
  SeasonBagUI.SetCurrencyTextColor(Text, Currency and Currency.bEnough)
end

local function RefreshModeButtons(Owner, View, SelectedMode)
  for _, Mode in ipairs(PunchModeOrder) do
    local bCanEnter = View.PunchModes and View.PunchModes[Mode] or false
    local Button = SeasonBagUI.Get(Owner, Mode)
    if IsValid(Button) then
      Button:ForbidBtn(not bCanEnter)
      Button:SetSelected(SelectedMode == Mode)
      if SelectedMode == Mode then
        Owner.FocusSlotSelectedWidget = Button
      end
    end
  end
end

local function GetUnavailableModeReason(View, Mode)
  if not View or not View.Equip then
    return SeasonBagCommon.Reason.EmptySlot
  end
  if View.bCrossSeason then
    return SeasonBagCommon.Reason.CrossSeasonRestricted
  end
  if Mode == SeasonBagCommon.PunchMode.Add then
    return SeasonBagCommon.Reason.LimitReached
  end
  if Mode == SeasonBagCommon.PunchMode.Inlay then
    return SeasonBagCommon.Reason.PunchInlayUnavailable
  end
  return SeasonBagCommon.Reason.PunchDetachUnavailable
end

local function GetInlayEquipSlotType(Equip)
  return Equip and Equip.EquipSlotType or nil
end

function M:BindControls()
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), GText("UI_EquipCraft_SocketTitle"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Empty"), GText("UI_EquipCraft_SocketDesc"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_AddTitle"), GText("UI_EquipCraft_MaterialNeeded"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_InlayTip"), GText("UI_EquipCraft_SocketDetachTip"))
  self.TypeSwitcher, self.TypePanels = SeasonBagUI.Get(self, "WS_Type"), {}
  if IsValid(self.TypeSwitcher) and self.TypeSwitcher.GetChildAt then
    for Index, Mode in ipairs(PunchModeOrder) do
      self.TypePanels[Mode] = self.TypeSwitcher:GetChildAt(Index - 1)
    end
  end
  local TabKeys = {
    Add = "UI_EquipCraft_SocketTabAdd",
    Inlay = "UI_EquipCraft_SocketTabInlay",
    Detach = "UI_EquipCraft_SocketTabRemove"
  }
  for Mode, TextKey in pairs(TabKeys) do
    local FixedMode = Mode
    local Button = SeasonBagUI.Get(self, FixedMode)
    SetButtonText(Button, GText(TextKey))
    Button:SetGamepadIconVisibility(false)
    SeasonBagUI.BindNamed(self, FixedMode, function()
      local View = self.CurrentView
      if not (View and View.PunchModes) or not View.PunchModes[FixedMode] then
        return self.OwnerPanel:ReportRequestResult(false, GetUnavailableModeReason(View, FixedMode))
      end
      return self.OwnerPanel:ReportRequestResult(SeasonBagController:SetCraftMode("PunchMode", FixedMode))
    end, nil, true)
  end
end

function M:RefreshContent(View, State)
  M.Super.RefreshContent(self, View, State)
  local Mode = State.PunchMode
  self.PunchMode = Mode
  SeasonBagUI.Switch(self.TypeSwitcher, self.TypePanels and self.TypePanels[Mode])
  RefreshModeButtons(self, View, Mode)
  local AddCosts = Mode == SeasonBagCommon.PunchMode.Add and View.Costs or {}
  SeasonBagUI.FillCosts(SeasonBagUI.Get(self, "List_AddMaterial"), AddCosts, self)
  if View.Equip and View.MaxSocketCount then
    local AddCountText = string_format(GText("UI_EquipCraft_SocketAddCount"), View.SocketCount, View.MaxSocketCount)
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Add"), AddCountText)
  else
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Add"), "")
  end
  RefreshCurrency(SeasonBagUI.Get(self, "Com_AddIcon"), SeasonBagUI.Get(self, "Text_AddNum"), View.Costs)
  RefreshCurrency(SeasonBagUI.Get(self, "Com_DetachIcon"), SeasonBagUI.Get(self, "Text_DetachNum"), View.Costs)
  local PreviewUids = State.InlayPreviewUids or {}
  local InlayEquipSlotType = GetInlayEquipSlotType(View.Equip)
  for Index = 1, 2 do
    local Socket = View.Equip and View.Equip.Sockets[Index]
    for _, Prefix in ipairs({"Inlay_", "Detach_"}) do
      local Widget = SeasonBagUI.Get(self, Prefix .. Index)
      if IsValid(Widget) and Widget.Init then
        local bSelected = Mode == SeasonBagCommon.PunchMode.Inlay and Socket and State.SocketIndex == Socket.SocketIndex
        local bPreviewTarget = Mode == SeasonBagCommon.PunchMode.Inlay and Socket and PreviewUids[Socket.SocketIndex] ~= nil
        local PreviewInlayItemUid = bPreviewTarget and PreviewUids[Socket.SocketIndex] or nil
        Widget:Init(self, Socket, "Detach_" == Prefix, bSelected, PreviewInlayItemUid, InlayEquipSlotType, self.BagTipsType)
        SeasonBagUI.Show(Widget, nil ~= Socket)
      end
    end
  end
end

function M:GetCurrentInlayGrooveItem()
  local SocketIndex = self.CurrentState and self.CurrentState.SocketIndex
  if not SocketIndex then
    return nil
  end
  for _, GrooveItem in ipairs(self.InlaySlots or {}) do
    if IsValid(GrooveItem) and GrooveItem.Socket and GrooveItem.Socket.SocketIndex == SocketIndex then
      return GrooveItem
    end
  end
end

function M:GetGamepadFocusTargetAfterSlotSelected(Slot)
  local State = self.CurrentState
  if Slot and not Slot.bEquip and Slot.ContainerType == SeasonBagCommon.ContainerType.Bag and Slot.ItemId and State and State.CraftType == SeasonBagCommon.CraftType.Punch and State.PunchMode == SeasonBagCommon.PunchMode.Inlay and SeasonBagUI.IsInlayResource(Slot.ItemId) then
    return self:GetCurrentInlayGrooveItem()
  end
  return M.Super.GetGamepadFocusTargetAfterSlotSelected(self, Slot)
end

function M:FocusInlayGrooveOnBack()
  local GrooveItem = self:GetCurrentInlayGrooveItem()
  if not IsValid(GrooveItem) then
    return false
  end
  GrooveItem:SetFocus()
  if self.OwnerPanel and self.OwnerPanel.NotifyActivePanelGamepadFocusTarget then
    self.OwnerPanel:NotifyActivePanelGamepadFocusTarget(GrooveItem)
  end
  return true
end

function M:GetEquipHintTextId(View, State)
  if State.PunchMode ~= SeasonBagCommon.PunchMode.Inlay then
    return nil
  end
  if not View.Equip then
    return "UI_EquipCraft_SocketPlaceHolder"
  end
  local PreviewUids = State.InlayPreviewUids or {}
  if next(PreviewUids) == nil then
    return "UI_EquipCraft_SocketInlayPlaceHolder"
  end
end

function M:CollectSlotWidgets(Prefix)
  local Targets = {}
  for Index = 1, 2 do
    local Widget = SeasonBagUI.Get(self, Prefix .. "_" .. Index)
    if IsValid(Widget) then
      Widget.bIsFocusable = true
      Targets[#Targets + 1] = Widget
    end
  end
  for Index, Widget in ipairs(Targets) do
    Widget:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
    Widget:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  end
  if Targets[2] then
    Targets[2]:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  end
  return Targets
end

function M:OnInitGamepadView()
  self.InlaySlots = self:CollectSlotWidgets("Inlay")
  self.DetachSlots = self:CollectSlotWidgets("Detach")
  self.PunchModeButtons = {}
  local Item = SeasonBagUI.Get(self, "Item")
  for _, Mode in ipairs(PunchModeOrder) do
    local Button = SeasonBagUI.Get(self, Mode)
    if IsValid(Button) then
      Button.bIsFocusable = true
      if Mode == SeasonBagCommon.PunchMode.Add then
        Button:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
      end
      Button:SetNavigationRuleExplicit(UE4.EUINavigation.UP, Item)
      table.insert(self.PunchModeButtons, Button)
    end
  end
end

function M:RefreshDefaultFocusWidget(Mode, ValidSlotWidgets)
  if not (self.SubContent and self.PunchModeButtons) or not UIUtils.HasAnyFocus(self.SubContent) then
    return
  end
  for Index, Widget in ipairs(self.PunchModeButtons) do
    if UIUtils.HasAnyFocus(Widget) then
      if Widget:IsBtnForbidden() then
        self.FocusSlotSelectedWidget:SetFocus()
      end
      return
    end
  end
  if Mode == SeasonBagCommon.PunchMode.Add then
    self.FocusSlotSelectedWidget:SetFocus()
    return
  end
  ValidSlotWidgets = ValidSlotWidgets or {}
  for Index, Widget in ipairs(self.InlaySlots) do
    if UIUtils.HasAnyFocus(Widget) then
      if Mode == SeasonBagCommon.PunchMode.Detach then
        local FocusWidget = ValidSlotWidgets[Index] or ValidSlotWidgets[1]
        if FocusWidget then
          FocusWidget:SetFocus()
        else
          self:InitGamepadFocusWidget()
        end
      end
      return
    end
  end
  for Index, Widget in ipairs(self.DetachSlots) do
    if UIUtils.HasAnyFocus(Widget) then
      if Mode == SeasonBagCommon.PunchMode.Inlay then
        local FocusWidget = ValidSlotWidgets[Index] or ValidSlotWidgets[1]
        if FocusWidget then
          FocusWidget:SetFocus()
        else
          self:InitGamepadFocusWidget()
        end
      end
      return
    end
  end
end

function M:OnRefreshGamepadView(CurInputType)
  local FocusPunchWidgets = self:ConfigureGamepadHorizontalNavigation(function(Index, Widget)
    local bIsFocusable = not Widget:IsBtnForbidden()
    Widget.bIsFocusable = bIsFocusable
    return bIsFocusable
  end, self.PunchModeButtons, nil, nil)
  self.FocusSlotSelectedWidget = self.FocusSlotSelectedWidget or FocusPunchWidgets[1]
  self:ConfigureGamepadItemRightNavigation(self.FocusSlotSelectedWidget)
  local View = self.CurrentView or {}
  local Sockets = View.Equip and View.Equip.Sockets or {}
  local Mode = self.PunchMode
  local ValidSlotWidgets
  if Mode == SeasonBagCommon.PunchMode.Detach then
    ValidSlotWidgets = self:ConfigureGamepadVerticalNavigation(function(Index, Widget)
      local Socket = Sockets[Index]
      return Socket and not Socket.bEmpty
    end, self.DetachSlots, FocusPunchWidgets, nil, self.PunchModeButtons[3])
  elseif Mode == SeasonBagCommon.PunchMode.Inlay then
    ValidSlotWidgets = self:ConfigureGamepadVerticalNavigation(function(Index, Widget)
      local Socket = Sockets[Index]
      return Socket and true or false
    end, self.InlaySlots, FocusPunchWidgets, nil, self.PunchModeButtons[2])
  elseif Mode == SeasonBagCommon.PunchMode.Add then
    self.PunchModeButtons[2]:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    self.PunchModeButtons[3]:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  end
  self:RefreshDefaultFocusWidget(Mode, ValidSlotWidgets)
end

function M:SetSelectedInlayItem(InlayItem)
  if not self.InlaySlots then
    return
  end
  for Index, Widget in ipairs(self.InlaySlots) do
    Widget:SetSelected(InlayItem == Widget)
  end
end

function M:Handle_KeyEventOnGamePad(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    for Index, Widget in ipairs(self.InlaySlots) do
      if Widget.PreviewInlayItemUid and UIUtils.HasAnyFocus(Widget) then
        Widget:OnCancelClick()
        return true
      end
    end
  end
  return M.Super.Handle_KeyEventOnGamePad(self, InKeyName)
end

return M

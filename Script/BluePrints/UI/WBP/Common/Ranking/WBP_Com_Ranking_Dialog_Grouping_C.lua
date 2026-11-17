require("UnLua")
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  self:Init(Params or {})
end

function M:OnLoaded(...)
  local Params = (...) or {}
  self:Init(Params)
end

function M:Init(Params)
  Params = Params or {}
  self.Params = Params
  if self.SubTab and Params.Tabs and #Params.Tabs > 0 then
    local LocalizedTabs = {}
    for _, Tab in ipairs(Params.Tabs) do
      local TabCopy = {}
      for Key, Value in pairs(Tab) do
        TabCopy[Key] = Value
      end
      if type(Tab.Text) == "string" and Tab.Text ~= "" and Tab.bTextResolved ~= true then
        TabCopy.Text = GText(Tab.Text)
      end
      table.insert(LocalizedTabs, TabCopy)
    end
    self.SubTab:Init({
      Tabs = LocalizedTabs,
      LeftKey = "Q",
      RightKey = "E",
      LeftGamePadKey = "LeftShoulder",
      RightGamePadKey = "RightShoulder",
      SoundFunc = function()
        AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_sort_tab", nil, nil)
      end
    })
    self.SubTab:BindEventOnTabSelected(self, self.OnGroupingTabSelected)
    self.SubTab:SelectTab(1)
  end
  self:RefreshCharList(Params.CharItems)
end

function M:OnGroupingTabSelected(TabWidget, TabInfo)
  local Cb = self.Params and self.Params.OnTabSelected
  if Cb then
    Cb(self, TabInfo)
  end
  self:FocusFirstChar()
end

function M:FocusFirstChar(Retry)
  local List = self.List_Char
  if not IsValid(List) then
    return
  end
  if nil == Retry then
    if self.AddTimer then
      self:RemoveTimer("RankingGroupFocusFirst")
      self:AddTimer(0.05, function()
        self:FocusFirstChar(1)
      end, false, 0, "RankingGroupFocusFirst", true)
      return
    end
    Retry = 1
  end
  local Entries = List.GetDisplayedEntryWidgets and List:GetDisplayedEntryWidgets() or nil
  local Count = Entries and Entries:Length() or 0
  if Count <= 0 then
    if Retry < 8 and self.AddTimer then
      self:RemoveTimer("RankingGroupFocusFirst")
      self:AddTimer(0.05, function()
        self:FocusFirstChar(Retry + 1)
      end, false, 0, "RankingGroupFocusFirst", true)
    end
    return
  end
  if List.SetFocusWithIndex then
    List:SetFocusWithIndex(0)
  elseif List.SetFocus then
    List:SetFocus()
  end
end

function M:RefreshCharList(CharItems)
  if not self.List_Char then
    return
  end
  self.List_Char:ClearListItems()
  for _, Item in ipairs(CharItems or {}) do
    if Item then
      self.List_Char:AddItem(Item)
    end
  end
  if self.AddTimer then
    self:RemoveTimer("CenterGroupCharList")
    self:AddTimer(0.1, function()
      self:CenterCharList()
    end, false, 0, "CenterGroupCharList", true)
    self:RemoveTimer("CenterGroupCharList2")
    self:AddTimer(0.3, function()
      self:CenterCharList()
    end, false, 0, "CenterGroupCharList2", true)
  end
end

function M:CenterCharList()
  local List = self.List_Char
  if not IsValid(List) then
    return
  end
  local ListSlot = UE4.UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(List)
  if not ListSlot then
    return
  end
  local Padding = ListSlot.Padding
  if not self.CharListBasePad then
    self.CharListBasePad = math.max(Padding.Left, Padding.Right)
  end
  local ItemCount = List:GetNumItems()
  local Entries = List:GetDisplayedEntryWidgets()
  if not (not (ItemCount <= 0) and Entries) or 0 == Entries:Length() then
    return
  end
  local FirstEntry = Entries:GetRef(1)
  local EntryWidth = FirstEntry and FirstEntry:GetDesiredSize().X or 0
  local ListWidth = UE4.USlateBlueprintLibrary.GetLocalSize(List:GetCachedGeometry()).X
  if EntryWidth <= 1 or ListWidth <= 1 then
    return
  end
  local Total = ItemCount * EntryWidth + (List.EntrySpacing or 0) * (ItemCount - 1)
  local Avail = ListWidth + Padding.Left + Padding.Right
  local Pad = self.CharListBasePad
  if Avail > Total + Pad * 2 then
    Pad = math.floor((Avail - Total) / 2)
  end
  if Padding.Left == Pad and Padding.Right == Pad then
    return
  end
  Padding.Left = Pad
  Padding.Right = Pad
  ListSlot:SetPadding(Padding)
end

function M:HandleDialogFocused()
  local List = self.List_Char
  if not IsValid(List) then
    return nil
  end
  local Entries = List.GetDisplayedEntryWidgets and List:GetDisplayedEntryWidgets() or nil
  if Entries and Entries:Length() > 0 then
    local FirstEntry = Entries:GetRef(1)
    if IsValid(FirstEntry) and FirstEntry.bIsFocusable ~= false then
      return FirstEntry
    end
  end
  return List
end

function M:InitGamepadView()
  self:FocusDefault()
end

function M:FocusDefault()
  local List = self.List_Char
  if not IsValid(List) then
    return
  end
  if List.SetIsLimitNavigationInside then
    List:SetIsLimitNavigationInside(true)
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  end
  self:FocusFirstChar()
end

function M:OnContentPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom or "Gamepad_FaceButton_Bottom" == InKeyName then
    return true
  end
  if self.SubTab and self.SubTab.Handle_KeyEventOnGamePad and self.SubTab:Handle_KeyEventOnGamePad(InKeyName) == true then
    return true
  end
  return false
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if self.SubTab and self.SubTab.Handle_KeyEventOnPC and self.SubTab:Handle_KeyEventOnPC(InKeyName) == true then
    return true
  end
  return false
end

function M:CloseSelf()
  if self.Owner and self.Owner.OnCloseBtnClicked then
    self.Owner:OnCloseBtnClicked()
  end
end

return M

require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs, pairs = ipairs, _ENV.pairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogNavBase_C")
M.PanelType = "Material"
local WheelStepPixels = 36

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.GroupOrder, self.GroupContents, self.bListBound = {}, {}, false
  self.NavGroupKey, self.NavFlatIndex = nil, nil
  self.TitleShortcutIndex = nil
end

function M:BindControls()
  local List = SeasonBagUI.Get(self, "List_Material")
  if IsValid(List) and not self.bListBound then
    self:StopNavigation(List)
    List.BP_OnEntryInitialized:Add(self, self.OnMaterialEntryInitialized)
    self.bListBound = true
  end
end

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return
  end
  self.NavGroupKey, self.NavFlatIndex = nil, nil
  self.GroupOrder, self.GroupContents = {}, {}
  List:ClearListItems()
  for Index, Group in ipairs(View.Groups or {}) do
    local Content = SeasonBagUI.Content({Group = Group, OwnerPanel = self})
    self.GroupOrder[Index] = Group.Key
    self.GroupContents[Group.Key] = Content
    List:AddItem(Content)
  end
end

function M:StopNavigation(Widget)
  if not IsValid(Widget) or not Widget.SetNavigationRuleBase then
    return
  end
  Widget:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
end

function M:RouteTitleNavigation(Button)
  if not IsValid(Button) or not Button.SetNavigationRuleCustom then
    return
  end
  Button:SetNavigationRuleCustom(EUINavigation.Up, {
    self,
    self.OnTitleNavigation
  })
  Button:SetNavigationRuleCustom(EUINavigation.Down, {
    self,
    self.OnTitleNavigation
  })
  Button:SetNavigationRuleCustom(EUINavigation.Left, {
    self,
    self.OnTitleNavigation
  })
  Button:SetNavigationRuleCustom(EUINavigation.Right, {
    self,
    self.OnTitleNavigation
  })
end

function M:OnTitleNavigation(Navigation)
  local Direction = SeasonBagUI.NavigationName(Navigation)
  if IsValid(self) and Direction then
    self:MoveNav(Direction)
  end
  return nil
end

function M:RefreshGamepadHints()
  local bGamepad = UIUtils.IsGamepadInput()
  local bEntry = bGamepad and self.bEntryFocused
  local bTitle = bGamepad and not bEntry and self.NavFlatIndex == nil and nil ~= self.NavGroupKey
  self:ShowGamepadCloseBtn(bEntry or bTitle)
  self:ShowDetailShortcut(bEntry and not self:IsCursorDetailsAccessFocused())
  local Category = bTitle and self:CategoryWidget(self.NavGroupKey)
  local bExpanded = Category and Category.bExpanded
  if bTitle and self.TitleShortcutIndex and self.bTitleHintExpanded == bExpanded then
    self:ShowGamepadShortcut(self.TitleShortcutIndex)
    return
  end
  if self.TitleShortcutIndex then
    self:HideGamepadShortcut(self.TitleShortcutIndex)
    self.TitleShortcutIndex = nil
  end
  if not bTitle then
    return
  end
  self.bTitleHintExpanded = bExpanded
  self.TitleShortcutIndex = self:ShowGamepadShortcutBtn({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
      }
    },
    Desc = GText(bExpanded and "UI_CTL_Fold" or "UI_CTL_Expand")
  })
end

function M:InitGamepadView()
  if self.NavGroupKey ~= nil then
    self:ApplyCursor()
  elseif self.GroupOrder and nil ~= self.GroupOrder[1] then
    self:SetCursor(self.GroupOrder[1], nil)
  end
  self:RefreshGamepadHints()
end

function M:ResetEntriesHover()
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return
  end
  for _, Category in pairs(List:GetDisplayedEntryWidgets()) do
    local Materials = SeasonBagUI.Get(Category, "List_Material")
    if IsValid(Materials) then
      for _, Entry in pairs(Materials:GetDisplayedEntryWidgets()) do
        if Entry.RefreshHover then
          Entry:RefreshHover(false)
        end
      end
    end
  end
end

function M:InitKeyboardView()
  self:ResetEntriesHover()
  self:RefreshGamepadHints()
end

function M:OnMaterialEntryInitialized(Content, Widget)
  if not IsValid(self) or not IsValid(Widget) then
    return
  end
  local Group = Content and Content.Group
  local Key = Group and Group.Key
  if not Key then
    return
  end
  if self.NavGroupKey == nil then
    if not UIUtils.IsGamepadInput() then
      return
    end
    self:SetCursor(Key, nil)
    return
  end
  if Key == self.NavGroupKey then
    self:ApplyCursor()
  end
end

function M:GroupIndex(GroupKey)
  for Index, Key in ipairs(self.GroupOrder or {}) do
    if Key == GroupKey then
      return Index
    end
  end
end

function M:CategoryWidget(GroupKey)
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return
  end
  for _, Entry in pairs(List:GetDisplayedEntryWidgets()) do
    if Entry.GroupKey == GroupKey then
      return Entry
    end
  end
end

function M:SetCursor(GroupKey, FlatIndex)
  self.NavGroupKey = GroupKey
  self.NavFlatIndex = FlatIndex
  self:ApplyCursor()
end

function M:ShouldScrollTitleToTop()
  return self.NavFlatIndex == nil and UIUtils.IsGamepadInput()
end

function M:ApplyCursor()
  local Key = self.NavGroupKey
  if not Key then
    return
  end
  local List = SeasonBagUI.Get(self, "List_Material")
  local Content = self.GroupContents and self.GroupContents[Key]
  local Widget = self:CategoryWidget(Key)
  if not Widget then
    if not Content or not IsValid(List) then
      return
    end
    if self:ShouldScrollTitleToTop() and List.ScrollItemIntoViewWithAnim then
      List:ScrollItemIntoViewWithAnim(Content, false, UE4.EDescendantScrollDestination.TopOrLeft)
    elseif List.BP_ScrollItemIntoView then
      List:BP_ScrollItemIntoView(Content)
    end
    return
  end
  local FlatIndex = self.NavFlatIndex
  if nil == FlatIndex or not Widget.bExpanded then
    self.NavFlatIndex = nil
    Widget:FocusTitle()
    if self:ShouldScrollTitleToTop() and Content and IsValid(List) and List.ScrollItemIntoViewWithAnim and not SeasonBagUI.EntryFullyInList(List, Widget) then
      List:ScrollItemIntoViewWithAnim(Content, false, UE4.EDescendantScrollDestination.TopOrLeft)
    end
    self:SetEntryFocused(false)
    return
  end
  Widget:FocusMaterialIndex(FlatIndex)
end

function M:MoveNav(Direction)
  local Key = self.NavGroupKey
  local Index = self:GroupIndex(Key)
  local Widget = Key and self:CategoryWidget(Key)
  if not Index or not Widget then
    return
  end
  local FlatIndex = self.NavFlatIndex
  if nil == FlatIndex then
    if "Down" == Direction then
      if Widget.bExpanded and Widget:HasMaterial() then
        self:SetCursor(Key, 1)
        return
      end
      local NextKey = self.GroupOrder[Index + 1]
      if NextKey then
        self:SetCursor(NextKey, nil)
      end
    elseif "Up" == Direction then
      local PrevKey = self.GroupOrder[Index - 1]
      if PrevKey then
        self:SetCursor(PrevKey, nil)
      end
    end
    return
  end
  local Info = Widget:MaterialInfo(FlatIndex)
  if not Info then
    return
  end
  local Columns = Info.Columns or 1
  local NextFlat
  if "Up" == Direction and Info.bFirstRow then
    self:SetCursor(Key, nil)
    return
  elseif "Up" == Direction then
    NextFlat = FlatIndex - Columns
  elseif "Down" == Direction and Info.bLastRow then
    local NextKey = self.GroupOrder[Index + 1]
    if NextKey then
      self:SetCursor(NextKey, nil)
    end
    return
  elseif "Down" == Direction then
    NextFlat = FlatIndex + Columns
  elseif "Left" == Direction and Info.Column > 0 then
    NextFlat = FlatIndex - 1
  elseif "Right" == Direction and Info.Column < Columns - 1 then
    NextFlat = FlatIndex + 1
  end
  if NextFlat and Widget:MaterialInfo(NextFlat) then
    self:SetCursor(Key, NextFlat)
  end
end

function M:HandleDialogKey(Event)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Keys = UIConst.GamePadKey
  if self.NavFlatIndex == nil then
    if Name == Keys.FaceButtonBottom then
      local Widget = self:CategoryWidget(self.NavGroupKey)
      if Widget and Widget.OnToggle then
        Widget:OnToggle()
      end
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    return nil
  end
  if Name == Keys.FaceButtonBottom then
    if not SeasonBagUI.IsRepeatKey(Event) then
      self:OpenCursorDetails()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Name == Keys.LeftThumb then
    local Entry = self:GetCursorEntry()
    if Entry and not SeasonBagUI.IsRepeatKey(Event) then
      Entry:ToggleDetails()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return nil
end

function M:GetCursorEntry()
  local Widget = self:CategoryWidget(self.NavGroupKey)
  local Content = Widget and Widget.MaterialContents and Widget.MaterialContents[self.NavFlatIndex]
  local List = Widget and SeasonBagUI.Get(Widget, "List_Material")
  if not Content or not IsValid(List) then
    return nil
  end
  for _, Entry in pairs(List:GetDisplayedEntryWidgets()) do
    if Entry.Content == Content and Entry.ToggleDetails then
      return Entry
    end
  end
  return nil
end

function M:GetCursorDetails()
  local Entry = self:GetCursorEntry()
  local Anchor = Entry and Entry.DetailsAnchor
  if not IsValid(Anchor) then
    return nil
  end
  local Details = Anchor.CommonItemDetails
  return IsValid(Details) and Details or nil
end

function M:GetFocusedJumpItem(Details)
  if not IsValid(Details) then
    return nil
  end
  local Method = Details.Method
  if not IsValid(Method) or not Method.GetAllChildren then
    return nil
  end
  local Children = Method:GetAllChildren()
  if not Children or not Children.ToTable then
    return nil
  end
  local FirstItem
  local Count = 0
  for _, Item in pairs(Children:ToTable()) do
    if Item and not Item.IsText and IsValid(Item.Btn_Click) then
      Count = Count + 1
      FirstItem = FirstItem or Item
      if Item.Btn_Click:HasKeyboardFocus() then
        return Item
      end
    end
  end
  if 1 == Count then
    return FirstItem
  end
  return nil
end

function M:HandleAccessJump()
  local Details = self:GetCursorDetails()
  if not IsValid(Details) then
    return false
  end
  local Item = self:GetFocusedJumpItem(Details)
  if Item and Item.ExecuteJump and Item.JumpFunc then
    Item:ExecuteJump()
    return true
  end
  return false
end

function M:CloseOpenDetails()
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return false
  end
  for _, Category in pairs(List:GetDisplayedEntryWidgets()) do
    local Materials = SeasonBagUI.Get(Category, "List_Material")
    if IsValid(Materials) then
      for _, Entry in pairs(Materials:GetDisplayedEntryWidgets()) do
        if Entry.CloseDetails and Entry:CloseDetails() then
          return true
        end
      end
    end
  end
  return false
end

function M:OnMouseWheel(MyGeometry, MouseEvent)
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Offset = List:GetScrollOffset()
  local Key = self.GroupOrder and self.GroupOrder[math.floor(Offset) + 1]
  local Widget = nil ~= Key and self:CategoryWidget(Key)
  local RowHeight = Widget and UE4.USlateBlueprintLibrary.GetLocalSize(Widget:GetCachedGeometry()).Y or 0
  if RowHeight <= 0 then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Pixels = -UE4.UKismetInputLibrary.PointerEvent_GetWheelDelta(MouseEvent) * WheelStepPixels
  List:SetScrollOffset(math.min(List:GetNumItems(), math.max(0, Offset + Pixels / RowHeight)))
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:Detach()
  local List = SeasonBagUI.Get(self, "List_Material")
  if self.bListBound and IsValid(List) then
    List.BP_OnEntryInitialized:Remove(self, self.OnMaterialEntryInitialized)
  end
  self.bListBound = false
  M.Super.Detach(self)
end

function M:Destruct()
  self:HideGamepadShortcut(self.TitleShortcutIndex)
  self.TitleShortcutIndex = nil
  M.Super.Destruct(self)
  self.GroupOrder, self.GroupContents = nil, nil
  self.NavGroupKey, self.NavFlatIndex = nil, nil
  self.bListBound = nil
end

return M

local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs, pairs, string_format, math_floor = ipairs, pairs, string.format, math.floor
local M = {}

function M.New(Widget, ListName, DelayOwner)
  return {
    Widget = Widget,
    List = SeasonBagUI.Get(Widget, ListName),
    Contents = {},
    PageIndex = nil,
    Revision = nil,
    DelayOwner = DelayOwner
  }
end

local function IsPositionSelected(Info, Selection)
  return nil ~= Selection and Selection.ContainerType == Info.ContainerType and Selection.PageIndex == Info.PageIndex and Selection.SlotIndex == Info.SlotIndex
end

function M.IsSelected(Info, State)
  if State.LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    if State.CraftType == SeasonBagCommon.CraftType.Sell then
      for _, Uid in ipairs(State.RecycleUids) do
        if Uid == Info.ItemUid then
          return true
        end
      end
      return false
    end
    return State.CraftSelection ~= nil and State.CraftSelection.ItemUid == Info.ItemUid
  end
  return IsPositionSelected(Info, State.Selection)
end

function M.UseCraftSelectTag(State)
  return State.LeftPanel == SeasonBagCommon.LeftPanel.Craft
end

function M.IsVisualSelected(Info, State, bShowSelection)
  return false ~= bShowSelection and nil ~= Info and IsPositionSelected(Info, State.Selection)
end

function M.ApplyContentSelection(Content, bSelected)
  if not Content then
    return
  end
  Content.IsSelect = true == bSelected
  local Widget = Content.SelfWidget
  if IsValid(Widget) and Widget.Content == Content and Widget.SetBagSelected then
    Widget:SetBagSelected(Content.IsSelect, true)
  end
end

function M.ForEachSelectionContent(Cache, State, Visitor)
  if not Cache then
    return
  end
  for _, Content in ipairs(Cache.Contents) do
    Visitor(Content, M.IsVisualSelected(Content.SeasonBagSlot, State))
  end
end

function M.IsInlayPreviewSelected(Info, State)
  if not (State.LeftPanel == SeasonBagCommon.LeftPanel.Craft and State.CraftType == SeasonBagCommon.CraftType.Punch and State.PunchMode == SeasonBagCommon.PunchMode.Inlay and Info) or Info.ContainerType ~= SeasonBagCommon.ContainerType.Bag or not Info.ItemUid then
    return false
  end
  for _, ItemUid in pairs(State.InlayPreviewUids or {}) do
    if ItemUid == Info.ItemUid then
      return true
    end
  end
  return false
end

local function HasAncientAffix(Info)
  for _, Affix in ipairs(Info and Info.Affixes or {}) do
    if Affix.bAncient then
      return true
    end
  end
  return false
end

local function SameSocketAppearance(Left, Right)
  Left = Left or {}
  Right = Right or {}
  if #Left ~= #Right then
    return false
  end
  for Index = 1, #Left do
    local SlotA = Left[Index]
    local SlotB = Right[Index]
    if SlotA.bEmpty ~= SlotB.bEmpty or SlotA.ItemUid ~= SlotB.ItemUid then
      return false
    end
  end
  return true
end

function M.SameSlotItem(Content, Info, bIgnorePage)
  local Slot = Content and Content.SeasonBagSlot
  if not Slot or not Info then
    return false
  end
  local bDifferentPage = not bIgnorePage and Slot.PageIndex ~= Info.PageIndex
  if Slot.ContainerType ~= Info.ContainerType or bDifferentPage or Slot.SlotIndex ~= Info.SlotIndex or Slot.ItemUid ~= Info.ItemUid or Slot.bEmpty ~= Info.bEmpty or Slot.bEquip ~= Info.bEquip or Slot.bCraftEmpty ~= Info.bCraftEmpty or Slot.ItemId ~= Info.ItemId or Slot.Count ~= Info.Count or Slot.Icon ~= Info.Icon or Slot.IconId ~= Info.IconId or Slot.UniqueEquipId ~= Info.UniqueEquipId or Slot.Rarity ~= Info.Rarity or Slot.EquipBaseScore ~= Info.EquipBaseScore or Slot.FinalMasterworkAffixIdIndex ~= Info.FinalMasterworkAffixIdIndex then
    return false
  end
  if HasAncientAffix(Slot) ~= HasAncientAffix(Info) then
    return false
  end
  return SameSocketAppearance(Slot.Sockets, Info.Sockets)
end

local function ReleaseContent(Content)
  if not Content then
    return
  end
  local Widget = Content.SelfWidget
  if IsValid(Widget) then
    local Event = Content.OnMouseButtonUpEvents
    if Event and Widget.ClearEventOnMouseButtonUp then
      Widget:ClearEventOnMouseButtonUp(Event.Obj)
    end
  end
  Content.OnMouseButtonUpEvents, Content.OnRightMouseButtonDownEvent, Content.ParentWidget = nil, nil, nil
end

local function VisibleSlotCount(List)
  local Manager = UIManager(List)
  if not (Manager and Manager.GetWidgetRenderSize and List.GetEntryWidth) or not List.GetEntryHeight then
    return nil
  end
  local Size = Manager:GetWidgetRenderSize(List)
  local EntryWidth = List:GetEntryWidth()
  local EntryHeight = List:GetEntryHeight()
  if not Size or (Size.X or 0) < 1 or (Size.Y or 0) < 1 or EntryWidth < 1 or EntryHeight < 1 then
    return nil
  end
  local Spacing = List.EntrySpacing or 0
  local Width = Size.X - (List.ScrollBarDesireSize or 0)
  if Width < 1 then
    return nil
  end
  local Columns = math_floor((Width + Spacing) / (EntryWidth + Spacing))
  local Rows = math_floor((Size.Y + Spacing) / (EntryHeight + Spacing))
  if Columns < 1 or Rows < 1 then
    return nil
  end
  return Columns * Rows
end

local function UpdateListScroll(List)
  if not (IsValid(List) and List.DisableScroll) or not List.SetAllowOverscroll then
    return true
  end
  local VisibleCount = VisibleSlotCount(List)
  if not VisibleCount then
    return false
  end
  local bFits = VisibleCount >= List:GetNumItems()
  List:DisableScroll(bFits)
  List:SetAllowOverscroll(not bFits)
  return true
end

local function RequestListScroll(Cache)
  if not Cache or Cache.bCleared or UpdateListScroll(Cache.List) then
    return
  end
  local DelayOwner = Cache.DelayOwner
  local Widget = Cache.Widget
  if not (DelayOwner and DelayOwner.AddDelayFrameFunc) or not IsValid(Widget) then
    return
  end
  local List = Cache.List
  DelayOwner:AddDelayFrameFunc(function()
    if Cache.bCleared or not IsValid(List) then
      return
    end
    UpdateListScroll(List)
  end, 2, "SeasonBagListScroll_" .. Widget:GetName())
end

function M.ApplyPrimaryCallback(Content, Owner, Callback, Info)
  if not Content then
    return
  end
  local Event = Callback and {
    Obj = Owner,
    Callback = Callback,
    Params = {Info}
  } or nil
  Content.OnMouseButtonUpEvents = Event
  if Content.SeasonBagFields then
    Content.SeasonBagFields.OnMouseButtonUpEvents = Event
  end
  local Widget = Content.SelfWidget
  if not IsValid(Widget) or Widget.Content ~= Content then
    return
  end
  if Widget.ClearEventOnMouseButtonUp then
    Widget:ClearEventOnMouseButtonUp(Owner)
  end
  Widget.OnMouseButtonUpEvents = Event
  if Event and Widget.BindEventOnMouseButtonUp then
    Widget:BindEventOnMouseButtonUp(Event.Obj, Event.Callback, Event.Params)
  end
end

function M.Refresh(Cache, View, State, Owner, Callback)
  if not Cache or not IsValid(Cache.List) then
    return
  end
  local Revision = SeasonBagController:GetModel().DataRevision
  local bUseCraftSelectTag = M.UseCraftSelectTag(State)
  for Index, Info in ipairs(View.Slots) do
    local bSelectTag = bUseCraftSelectTag and (M.IsSelected(Info, State) or M.IsInlayPreviewSelected(Info, State))
    local bVisualSelected = M.IsVisualSelected(Info, State)
    local Content = Cache.Contents[Index]
    local bSameAppearance = M.SameSlotItem(Content, Info, true)
    if not bSameAppearance then
      if Content then
        SeasonBagUI.ItemContent(Info, Owner, Callback, bVisualSelected, true, bSelectTag, State, Content)
        local Widget = Content.SelfWidget
        if IsValid(Widget) then
          Widget:Init(Content)
        end
      else
        local Fresh = SeasonBagUI.ItemContent(Info, Owner, Callback, bVisualSelected, true, bSelectTag, State)
        Cache.Contents[Index] = Fresh
        Cache.List:AddItem(Fresh)
      end
    else
      local bPageChanged = Content.SeasonBagSlot.PageIndex ~= Info.PageIndex
      local bShadow = SeasonBagUI.GetCraftItemDisabledReason(Info, State) ~= nil
      SeasonBagUI.UpdateItemContentState(Content, bSelectTag, bShadow, Info)
      if bPageChanged then
        SeasonBagUI.ItemContent(Info, Owner, Callback, bVisualSelected, true, bSelectTag, State, Content)
        M.ApplyPrimaryCallback(Content, Owner, Callback, Info)
      end
    end
  end
  for Index = #Cache.Contents, #View.Slots + 1, -1 do
    local Content = Cache.Contents[Index]
    ReleaseContent(Content)
    if Content then
      Cache.List:RemoveItem(Content)
    end
    Cache.Contents[Index] = nil
  end
  local Page = SeasonBagController:GetModel():GetPage(View.ContainerType, View.PageIndex)
  local Title = Page and SeasonBagUI.Text(Page.Name) or ""
  if View.ContainerType == SeasonBagCommon.ContainerType.Stash then
    Title = GText("UI_EquipCraft_TabWarehouse") .. tostring(View.PageIndex or "")
  end
  SeasonBagUI.SetText(SeasonBagUI.Get(Cache.Widget, "Text_Name"), Title)
  SeasonBagUI.SetText(SeasonBagUI.Get(Cache.Widget, "Text_Num"), View.bReady and string_format("%d/%d", View.Occupied, View.Capacity) or "")
  Cache.PageIndex, Cache.Revision = View.PageIndex, Revision
  RequestListScroll(Cache)
end

function M.Clear(Cache)
  if not Cache then
    return
  end
  Cache.bCleared = true
  for _, Content in ipairs(Cache.Contents) do
    ReleaseContent(Content)
  end
  if IsValid(Cache.List) then
    Cache.List:ClearListItems()
  end
  Cache.Contents = {}
end

return M

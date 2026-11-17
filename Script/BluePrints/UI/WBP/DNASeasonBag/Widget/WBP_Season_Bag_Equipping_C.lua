require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagListUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagListUI")
local CommonConst = require("CommonConst")
local ipairs, pairs = ipairs, _ENV.pairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local MainSlotNames = {
  "Equipment_1",
  "Equipment_2",
  "Equipment_3",
  "Equipment_4",
  "Equipment_5",
  "Equipment_6",
  "Equipment_7",
  "Equipment_8"
}
local AssistSlotNames = {
  {
    "Assist01_1",
    "Assist01_2",
    "Assist01_3",
    "Assist01_4"
  },
  {
    "Assist02_1",
    "Assist02_2",
    "Assist02_3",
    "Assist02_4"
  }
}
local NavigationColumns = {
  {
    "Equipment_1",
    "Equipment_2",
    "Equipment_3",
    "Equipment_4"
  },
  {
    "Equipment_5",
    "Equipment_6",
    "Equipment_7",
    "Equipment_8"
  },
  {
    "Assist01_1",
    "Assist01_2",
    "Assist01_3",
    "Assist01_4"
  },
  {
    "Assist02_1",
    "Assist02_2",
    "Assist02_3",
    "Assist02_4"
  }
}

local function ResolveSlotType(SlotIndex)
  for SlotType, Indexes in pairs(CommonConst.DNASeasonEquipRule) do
    for _, Index in ipairs(Indexes) do
      if Index == SlotIndex then
        return SlotType
      end
    end
  end
end

local function IsSelectionShown(State)
  return State.RightPanel == SeasonBagCommon.RightPanel.Equipping
end

function M:Initialize(Initializer)
  self.OwnerPanel, self.Contents, self.DragHighlightWidgets = nil, {}, {}
end

function M:Init(OwnerPanel)
  self:Detach()
  self.OwnerPanel = OwnerPanel
  self.BagTipsType = SeasonBagCommon.BagTipsType.Equipping
end

function M:Refresh(View, State)
  if State.RightPanel ~= SeasonBagCommon.RightPanel.Equipping then
    return
  end
  local Model = SeasonBagController:GetModel()
  local Revision = Model.DataRevision
  local bUseCraftSelectTag = SeasonBagListUI.UseCraftSelectTag(State)
  local MainView = Model:GetEquipmentView(false)
  local AssistView = Model:GetEquipmentView(true)
  self:FillSlots(MainView.Groups[1], MainSlotNames, State, bUseCraftSelectTag)
  self:FillSlots(AssistView.Groups[1], AssistSlotNames[1], State, bUseCraftSelectTag)
  self:FillSlots(AssistView.Groups[2], AssistSlotNames[2], State, bUseCraftSelectTag)
  self.Revision, self.bReady = Revision, Model:IsReady()
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Main"), GText("UI_SeasonBag_Equipping_MainRole"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Assist"), GText("UI_SeasonBag_Equipping_AssistPartner"))
end

function M:FillSlots(Slots, Names, State, bUseCraftSelectTag)
  local bShowSelection = IsSelectionShown(State)
  for Index, Name in ipairs(Names) do
    local Info = Slots and Slots[Index]
    local Widget = SeasonBagUI.Get(self, Name)
    if Info and IsValid(Widget) then
      local bSelectTag = bUseCraftSelectTag and bShowSelection and SeasonBagListUI.IsSelected(Info, State)
      local bVisualSelected = SeasonBagListUI.IsVisualSelected(Info, State, bShowSelection)
      local Content = self.Contents[Name]
      if not SeasonBagListUI.SameSlotItem(Content, Info) then
        Content = SeasonBagUI.ItemContent(Info, self, self.OnItemClicked, bVisualSelected, true, bSelectTag, State, Content)
        Content.bEquipPartEmpty = Info.bEmpty == true
        Content.EquipSlotType = Info.EquipSlotType or ResolveSlotType(Info.SlotIndex)
        self.Contents[Name] = Content
        if Widget.Init then
          Widget:Init(Content)
        end
      else
        SeasonBagUI.UpdateItemContentState(Content, bSelectTag, SeasonBagUI.GetCraftItemDisabledReason(Info, State) ~= nil, Info)
      end
    end
  end
end

function M:ForEachSelectionContent(State, Visitor)
  local bShowSelection = IsSelectionShown(State)
  for _, Content in pairs(self.Contents or {}) do
    Visitor(Content, SeasonBagListUI.IsVisualSelected(Content.SeasonBagSlot, State, bShowSelection))
  end
end

function M:OnItemClicked(Info)
  if self.OwnerPanel then
    return self.OwnerPanel:OnItemClicked(Info)
  end
end

function M:SetDragHighlight(Source)
  local Entries = {}
  for Name, Content in pairs(self.Contents or {}) do
    local Slot = Content and Content.SeasonBagSlot
    Entries[#Entries + 1] = {
      Widget = SeasonBagUI.Get(self, Name),
      SlotIndex = Slot and Slot.SlotIndex
    }
  end
  SeasonBagUI.HighlightEquipDropSlots(self, Source, Entries)
end

function M:ClearDragHighlight()
  SeasonBagUI.ClearEquipDropHighlight(self)
end

function M:Detach()
  self:ClearDragHighlight()
  for _, Content in pairs(self.Contents or {}) do
    Content.OnMouseButtonUpEvents, Content.OnRightMouseButtonDownEvent, Content.ParentWidget = nil, nil, nil
  end
  self.OwnerPanel, self.Contents, self.DragHighlightWidgets, self.BagTipsType = nil, {}, {}, nil
  self.Revision, self.bReady = nil, nil
end

function M:Destruct()
  self:Detach()
end

function M:BindLeftNavigationRuleCustom(Object, NavigationRuleCustom)
  SeasonBagUI.BindGridNavigation(self, NavigationColumns, UE4.EUINavigation.Left, Object, NavigationRuleCustom)
end

function M:BP_GetDesiredFocusTarget()
  return self:GetSlotWidgets()[1]
end

function M:GetSlotWidgets()
  local Widgets = {}
  for _, Names in ipairs({
    MainSlotNames,
    AssistSlotNames[1],
    AssistSlotNames[2]
  }) do
    for _, Name in ipairs(Names) do
      local Widget = SeasonBagUI.Get(self, Name)
      if IsValid(Widget) then
        Widgets[#Widgets + 1] = Widget
      end
    end
  end
  return Widgets
end

return M

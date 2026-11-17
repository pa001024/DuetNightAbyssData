require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagListUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagListUI")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local ipairs, type = ipairs, _ENV.type
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
M._components = {
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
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
  }
}
local EquipmentChangeContentDelay = 0.1
local EquipmentChangeContentTimerKey = "SeasonBagEquipmentChangeContent"
local StageProgressMaterialPath = "/Game/UI/WBP/Common/VX/Season/MI_Activity_Season_TalentTree_ExpProgress_%d.MI_Activity_Season_TalentTree_ExpProgress_%d"
local StageTextMaterialPath = "/Game/UI/WBP/Common/VX/Season/MI_Activity_Season_TalentTree_TextLevel_%d.MI_Activity_Season_TalentTree_TextLevel_%d"
local StageProgressMaterials, StageTextMaterials = {}, {}

local function GetStageMaterial(Cache, PathPattern, Stage)
  local Material = Cache[Stage]
  if not IsValid(Material) then
    Material = LoadObject(string.format(PathPattern, Stage, Stage))
    Cache[Stage] = Material
  end
  return IsValid(Material) and Material or nil
end

local function ApplyTextMaterial(Widget, Material)
  if not IsValid(Widget) then
    return
  end
  local Font = Widget.Font
  if not Font or Font.FontMaterial == Material then
    return
  end
  Font.FontMaterial = Material
  Widget:SetFont(Font)
end

local function IsSelectionShown(State)
  return State.RightPanel ~= SeasonBagCommon.RightPanel.Equipping
end

function M:Initialize(Initializer)
  self.OwnerPanel, self.Bindings, self.Contents, self.DragHighlightWidgets = nil, {}, {}, {}
  self.bAssistShown = false
  self.PendingEquipmentView, self.PendingEquipmentState = nil, nil
  self.AppliedStage = nil
end

function M:Init(OwnerPanel)
  self:Detach()
  self.OwnerPanel = OwnerPanel
  self.BagTipsType = SeasonBagCommon.BagTipsType.EquipmentPanel
  SeasonBagUI.BindNamed(self, "Btn_Detail", self.OnClickDetail, GText(SeasonBagCommon.TextMap.AttrInfo))
end

function M:ApplyEquipmentSlots(View, State)
  local bUseCraftSelectTag = SeasonBagListUI.UseCraftSelectTag(State)
  local bShowSelection = IsSelectionShown(State)
  local Index = 0
  for _, Group in ipairs(View.Groups) do
    for _, Info in ipairs(Group) do
      Index = Index + 1
      local Widget = SeasonBagUI.Get(self, "Equipment_" .. Index)
      local bSelectTag = bUseCraftSelectTag and bShowSelection and SeasonBagListUI.IsSelected(Info, State)
      local bVisualSelected = SeasonBagListUI.IsVisualSelected(Info, State, bShowSelection)
      local Content = self.Contents[Index]
      if not SeasonBagListUI.SameSlotItem(Content, Info) then
        Content = SeasonBagUI.ItemContent(Info, self, self.OnItemClicked, bVisualSelected, true, bSelectTag, State, Content)
        Content.bEquipPartEmpty = Info.bEmpty == true
        self.Contents[Index] = Content
        if IsValid(Widget) and Widget.Init then
          Widget:Init(Content)
        end
      else
        SeasonBagUI.UpdateItemContentState(Content, bSelectTag, SeasonBagUI.GetCraftItemDisabledReason(Info, State) ~= nil, Info)
      end
    end
  end
end

function M:ApplyPendingEquipmentChange()
  local View, State = self.PendingEquipmentView, self.PendingEquipmentState
  self.PendingEquipmentView, self.PendingEquipmentState = nil, nil
  if View and State then
    self:ApplyEquipmentSlots(View, State)
  end
end

function M:CancelPendingEquipmentChange(bApply)
  if self.RemoveTimer then
    self:RemoveTimer(EquipmentChangeContentTimerKey)
  end
  if bApply then
    self:ApplyPendingEquipmentChange()
    return
  end
  self.PendingEquipmentView, self.PendingEquipmentState = nil, nil
end

function M:PlayEquipmentChange(View, State, bAssist)
  self:CancelPendingEquipmentChange(true)
  self.PendingEquipmentView, self.PendingEquipmentState = View, State
  local Animation = bAssist and self.Phantom_In or self.Exp_In
  if IsValid(self.Exp_In) then
    self:StopAnimation(self.Exp_In)
  end
  if IsValid(self.Phantom_In) then
    self:StopAnimation(self.Phantom_In)
  end
  if IsValid(Animation) then
    self:PlayAnimation(Animation)
  end
  if not self.AddTimer then
    self:ApplyPendingEquipmentChange()
    return
  end
  self:AddTimer(EquipmentChangeContentDelay, function()
    if not IsValid(self) then
      return
    end
    self:ApplyPendingEquipmentChange()
  end, false, 0, EquipmentChangeContentTimerKey, true)
end

function M:Refresh(View, State, SeasonState)
  local bAssist = View.bAssist == true
  local Animation = bAssist and self.Phantom_In or self.Exp_In
  local bChange = bAssist ~= (true == self.bAssistShown) and IsValid(Animation)
  if bChange then
    self:PlayEquipmentChange(View, State, bAssist)
  elseif self.PendingEquipmentView then
    self.PendingEquipmentView, self.PendingEquipmentState = View, State
  else
    self:ApplyEquipmentSlots(View, State)
  end
  self.bAssistShown = bAssist
  local DetailButton = SeasonBagUI.Get(self, "Btn_Detail")
  if IsValid(DetailButton) and DetailButton.SetText then
    local DetailKey = bAssist and SeasonBagCommon.TextMap.EquipGain or SeasonBagCommon.TextMap.AttrInfo
    DetailButton:SetText(GText(DetailKey))
  end
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Phantom"), GText("UI_SeasonBag_PhantomEquip"))
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_Phantom"), bAssist)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_1"), GText("UI_SeasonBag_Tab_EquipGroup01"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_2"), GText("UI_SeasonBag_Tab_EquipGroup02"))
  self:RefreshSeasonState(SeasonState)
end

function M:ForEachSelectionContent(State, Visitor)
  local bShowSelection = IsSelectionShown(State)
  for _, Content in ipairs(self.Contents or {}) do
    Visitor(Content, SeasonBagListUI.IsVisualSelected(Content.SeasonBagSlot, State, bShowSelection))
  end
end

function M:ApplyStageMaterials(Stage)
  local bValidStage = 1 == Stage or 2 == Stage or 3 == Stage
  if not bValidStage or self.AppliedStage == Stage then
    return
  end
  local ProgressImage = SeasonBagUI.Get(self, "Progress_Exp")
  if not IsValid(ProgressImage) then
    return
  end
  local ProgressMaterial = GetStageMaterial(StageProgressMaterials, StageProgressMaterialPath, Stage)
  local TextMaterial = GetStageMaterial(StageTextMaterials, StageTextMaterialPath, Stage)
  if not ProgressMaterial or not TextMaterial then
    return
  end
  ProgressImage:SetBrushResourceObject(ProgressMaterial)
  ApplyTextMaterial(SeasonBagUI.Get(self, "Text_Level"), TextMaterial)
  ApplyTextMaterial(SeasonBagUI.Get(self, "Text_Phase"), TextMaterial)
  self.AppliedStage = Stage
end

function M:RefreshSeasonState(SeasonState)
  local Info = SeasonState or {}
  self:ApplyStageMaterials(Info.TopStage)
  local StageName = type(Info.StageName) == "string" and Info.StageName ~= "" and GText(Info.StageName) or ""
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Phase"), StageName)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Level"), Info.TopLevel)
  local ProgressImage = SeasonBagUI.Get(self, "Progress_Exp")
  if not IsValid(ProgressImage) then
    return
  end
  local Progress = Info.Progress
  local bReady = Info.bReady == true and "number" == type(Progress) and Progress >= 0 and Progress <= 1
  if not bReady then
    SeasonBagUI.Show(ProgressImage, false)
    return
  end
  local Material = ProgressImage:GetDynamicMaterial()
  if not IsValid(Material) then
    SeasonBagUI.Show(ProgressImage, false)
    return
  end
  Material:SetScalarParameterValue("Percent", Progress)
  SeasonBagUI.Show(ProgressImage, true)
end

function M:OnClickDetail()
  if self.OwnerPanel then
    self.OwnerPanel:OnClickAttribute()
  end
end

function M:OnItemClicked(Info)
  if self.OwnerPanel then
    return self.OwnerPanel:OnItemClicked(Info)
  end
end

function M:SetDragHighlight(Source)
  local Entries = {}
  for Index, Content in ipairs(self.Contents or {}) do
    local Slot = Content and Content.SeasonBagSlot
    Entries[#Entries + 1] = {
      Widget = SeasonBagUI.Get(self, "Equipment_" .. Index),
      SlotIndex = Slot and Slot.SlotIndex
    }
  end
  SeasonBagUI.HighlightEquipDropSlots(self, Source, Entries)
end

function M:ClearDragHighlight()
  SeasonBagUI.ClearEquipDropHighlight(self)
end

function M:Detach()
  self:CancelPendingEquipmentChange(false)
  self:ClearDragHighlight()
  SeasonBagUI.UnbindAll(self)
  for Index, Content in ipairs(self.Contents or {}) do
    local Widget = SeasonBagUI.Get(self, "Equipment_" .. Index)
    if IsValid(Widget) and Widget.ClearEventOnMouseButtonUp then
      Widget:ClearEventOnMouseButtonUp(self)
    end
    Content.OnMouseButtonUpEvents, Content.OnRightMouseButtonDownEvent, Content.ParentWidget = nil, nil, nil
  end
  self.OwnerPanel, self.Contents, self.DragHighlightWidgets, self.BagTipsType = nil, {}, {}, nil
  local bInPlaying = IsValid(self.In) and self:IsAnimationPlaying(self.In)
  if not bInPlaying then
    if IsValid(self.Phantom_In) and self:IsAnimationPlaying(self.Phantom_In) then
      self:StopAnimation(self.Phantom_In)
    end
    if IsValid(self.Exp_In) and self:IsAnimationPlaying(self.Exp_In) then
      self:StopAnimation(self.Exp_In)
    end
  end
  self.bAssistShown = false
  self.AppliedStage = nil
end

function M:BindRightNavigationRuleCustom(Object, NavigationRuleCustom)
  SeasonBagUI.BindGridNavigation(self, NavigationColumns, UE4.EUINavigation.Right, Object, NavigationRuleCustom)
end

function M:GetSlotWidgets()
  local Widgets = {}
  for _, Names in ipairs(NavigationColumns) do
    for _, Name in ipairs(Names) do
      local Widget = SeasonBagUI.Get(self, Name)
      if IsValid(Widget) then
        Widgets[#Widgets + 1] = Widget
      end
    end
  end
  return Widgets
end

function M:Destruct()
  self:Detach()
  self.Bindings = nil
  if M.Super and M.Super.Destruct then
    M.Super.Destruct(self)
  end
end

AssembleComponents(M)
return M

require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagInput")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local TitleClickSoundEvent = "event:/ui/common/click_mid"
local StateAnimNames = {
  "Normal",
  "Hover",
  "UnHover",
  "Press",
  "Click"
}

function M:Initialize(Initializer)
  self.Content, self.Bindings, self.bExpanded, self.GroupKey = nil, {}, true, nil
  self.MaterialContents, self.MaterialCount = {}, 0
  self.StateAnim, self.bStateBound = nil, false
end

function M:Construct()
  local List = SeasonBagUI.Get(self, "List_Material")
  if not IsValid(List) then
    return
  end
  List:SetAllowOverscroll(false)
  List:DisableScroll(true)
end

function M:HasMaterial()
  return (self.MaterialCount or 0) > 0
end

function M:OnListItemObjectSet(Content)
  SeasonBagUI.UnbindAll(self)
  local Group = Content.Group
  if self.GroupKey ~= Group.Key then
    self.bExpanded = true
  end
  self.Content, self.GroupKey = Content, Group.Key
  self.MaterialContents, self.MaterialCount = {}, 0
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), Group.Title or SeasonBagUI.Text(Group.TitleKey))
  SeasonBagUI.BindNamed(self, "Btn_Click", self.OnToggle)
  self:BindStateInput()
  local Dialog = Content.OwnerPanel
  Dialog:RouteTitleNavigation(SeasonBagUI.Get(self, "Btn_Click"))
  local List = SeasonBagUI.Get(self, "List_Material")
  if IsValid(List) then
    Dialog:StopNavigation(List)
    List:ClearListItems()
    local Sources = Group.Items or {}
    local Columns = 2
    local Total = #Sources
    if 1 == Total % 2 then
      Total = Total + 1
    end
    local LastRow = #Sources > 0 and math.floor((#Sources - 1) / Columns) or 0
    for Index = 1, Total do
      local Source = Sources[Index]
      local Info = {
        bEmpty = nil == Source,
        GroupKey = Group.Key,
        FlatIndex = Index,
        Columns = Columns
      }
      if Source then
        Info.ItemId, Info.Name, Info.NameKey = Source.ItemId, Source.Name, Source.NameKey
        Info.Effect, Info.EffectKey, Info.Count = Source.Effect, Source.EffectKey, Source.Count
        Info.bFirstRow = Index <= Columns
        Info.bLastRow = math.floor((Index - 1) / Columns) == LastRow
        Info.Column = (Index - 1) % Columns
        self.MaterialCount = self.MaterialCount + 1
      end
      local ItemContent = SeasonBagUI.Content({
        Info = Info,
        OwnerPanel = Content.OwnerPanel
      })
      self.MaterialContents[Index] = ItemContent
      List:AddItem(ItemContent)
    end
  end
  SeasonBagUI.Show(List, self.bExpanded)
  self:ApplyArrow(false)
  if Dialog.NavGroupKey == Group.Key then
    Dialog:ApplyCursor()
  end
end

function M:MaterialInfo(FlatIndex)
  local Content = self.MaterialContents and self.MaterialContents[FlatIndex]
  local Info = Content and Content.Info
  if not Info or Info.bEmpty then
    return
  end
  return Info
end

function M:FocusTitle()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if not IsValid(Button) then
    return
  end
  Button:SetFocus()
end

function M:FocusMaterialIndex(FlatIndex)
  local Content = self.MaterialContents and self.MaterialContents[FlatIndex]
  if Content and Content.Info and not Content.Info.bEmpty then
    SeasonBagUI.FocusListContent(SeasonBagUI.Get(self, "List_Material"), Content)
  end
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  return SeasonBagInput.PreviewKeyDown(self, MyGeometry, InKeyEvent) or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  return SeasonBagInput.AnalogValueChanged(self, MyGeometry, InAnalogInputEvent) or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnToggle()
  AudioManager(self):PlayUISound(self, TitleClickSoundEvent, nil, nil)
  local Dialog = self.Content and self.Content.OwnerPanel
  if self.bExpanded and IsValid(Dialog) and self:HasFocusedDescendants() then
    Dialog:SetCursor(self.GroupKey, nil)
  end
  self.bExpanded = not self.bExpanded
  if IsValid(Dialog) then
    Dialog:RefreshGamepadHints()
  end
  SeasonBagUI.Show(SeasonBagUI.Get(self, "List_Material"), self.bExpanded)
  self:ApplyArrow(true)
  self:PlayClickHold()
end

function M:BindStateInput()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if self.bStateBound or not IsValid(Button) then
    return
  end
  self.bStateBound = true
  Button.NormalAnimName = ""
  Button.HoverAnimName = ""
  Button.UnhoverAnimName = ""
  Button.PressAnimName = ""
  Button.ClickAnimName = ""
  Button.OnHovered:Add(self, self.OnBtnHovered)
  Button.OnUnhovered:Add(self, self.OnBtnUnhovered)
  Button.OnPressed:Add(self, self.OnBtnPressed)
  Button.OnReleased:Add(self, self.OnBtnReleased)
  if IsValid(self.UnHover) then
    self:BindToAnimationFinished(self.UnHover, {
      self,
      self.OnUnHoverAnimFinished
    })
  end
end

function M:PlayState(Name, bSnapEnd)
  self.StateAnim = Name
  local Animation = self[Name]
  for _, Other in ipairs(StateAnimNames) do
    local OtherAnimation = self[Other]
    if Other ~= Name and IsValid(OtherAnimation) and self:IsAnimationPlaying(OtherAnimation) then
      self:StopAnimation(OtherAnimation)
    end
  end
  if not IsValid(Animation) then
    return
  end
  if bSnapEnd then
    self:PlayAnimation(Animation, Animation:GetEndTime())
    return
  end
  self:PlayAnimation(Animation)
end

function M:PlayClickHold()
  if IsValid(self.Click) then
    self:UnbindAllFromAnimationFinished(self.Click)
    self:BindToAnimationFinished(self.Click, {
      self,
      self.OnClickAnimFinished
    })
  end
  self:PlayState("Click", false)
  if not IsValid(self.Click) then
    self.StateAnim = "Hover"
  end
end

function M:OnClickAnimFinished()
  if not IsValid(self) or self.StateAnim ~= "Click" or not IsValid(self.Click) then
    return
  end
  self:UnbindAllFromAnimationFinished(self.Click)
  self:PlayAnimation(self.Click, self.Click:GetEndTime())
  self.StateAnim = "Hover"
end

function M:OnUnHoverAnimFinished()
  if not IsValid(self) or self.StateAnim ~= "UnHover" then
    return
  end
  self:PlayState("Normal", false)
end

function M:OnBtnHovered()
  if self.StateAnim == "Normal" or self.StateAnim == "UnHover" or self.StateAnim == nil then
    self:PlayState("Hover", false)
  end
end

function M:OnBtnUnhovered()
  if self.StateAnim == "Hover" or self.StateAnim == "Press" or self.StateAnim == "Click" then
    self:PlayState("UnHover", false)
  end
end

function M:OnBtnPressed()
  self:PlayState("Press", false)
end

function M:OnBtnReleased()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if IsValid(Button) and Button:IsHovered() then
    return
  end
  self:PlayState("UnHover", false)
end

function M:ApplyArrow(bAnimate)
  local Animation = self.ArrowSwitch
  if not IsValid(Animation) then
    return
  end
  if not bAnimate then
    local Time = self.bExpanded and Animation:GetEndTime() or 0
    self:PlayAnimation(Animation, Time)
    return
  end
  if self.bExpanded then
    self:PlayAnimationForward(Animation)
    return
  end
  self:PlayAnimationReverse(Animation)
end

function M:Destruct()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if self.bStateBound and IsValid(Button) then
    Button.OnHovered:Remove(self, self.OnBtnHovered)
    Button.OnUnhovered:Remove(self, self.OnBtnUnhovered)
    Button.OnPressed:Remove(self, self.OnBtnPressed)
    Button.OnReleased:Remove(self, self.OnBtnReleased)
  end
  self.bStateBound = false
  if IsValid(self.UnHover) then
    self:UnbindAllFromAnimationFinished(self.UnHover)
  end
  if IsValid(self.Click) then
    self:UnbindAllFromAnimationFinished(self.Click)
  end
  SeasonBagUI.UnbindAll(self)
  self.Content, self.Bindings, self.bExpanded, self.GroupKey = nil, nil, nil, nil
  self.MaterialContents, self.MaterialCount = nil, nil
end

return M

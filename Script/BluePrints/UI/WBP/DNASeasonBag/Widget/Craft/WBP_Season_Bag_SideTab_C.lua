require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local StateAnimNames = {
  "Normal",
  "Hover",
  "UnHover",
  "Press",
  "Click"
}

function M:Initialize(Initializer)
  self.ClickOwner, self.ClickCallback, self.InnerButton = nil, nil, nil
  self.bSelected, self.StateAnim = false, nil
end

function M:BindEventOnClicked(Owner, Callback)
  self.ClickOwner, self.ClickCallback = Owner, Callback
  self:BindInnerButton()
end

function M:BindInnerButton()
  self:UnbindInnerButton()
  self.InnerButton = SeasonBagUI.Get(self, "Btn_Click")
  SeasonBagUI.BindClick(self.InnerButton, self, self.ExecuteClick)
  if IsValid(self.InnerButton) then
    self.InnerButton.OnHovered:Add(self, self.OnBtnHovered)
    self.InnerButton.OnUnhovered:Add(self, self.OnBtnUnhovered)
    self.InnerButton.OnPressed:Add(self, self.OnBtnPressed)
    self.InnerButton.OnReleased:Add(self, self.OnBtnReleased)
  end
  if IsValid(self.UnHover) then
    self:BindToAnimationFinished(self.UnHover, {
      self,
      self.OnUnHoverAnimFinished
    })
  end
end

function M:UnbindInnerButton()
  SeasonBagUI.UnbindClick(self.InnerButton, self, self.ExecuteClick)
  if IsValid(self.InnerButton) then
    self.InnerButton.OnHovered:Remove(self, self.OnBtnHovered)
    self.InnerButton.OnUnhovered:Remove(self, self.OnBtnUnhovered)
    self.InnerButton.OnPressed:Remove(self, self.OnBtnPressed)
    self.InnerButton.OnReleased:Remove(self, self.OnBtnReleased)
  end
  if IsValid(self.UnHover) then
    self:UnbindAllFromAnimationFinished(self.UnHover)
  end
end

function M:ExecuteClick()
  if self.ClickCallback then
    self.ClickCallback(self.ClickOwner)
  end
end

function M:UnBindEventOnClicked(Owner, Callback)
  if self.ClickOwner == Owner and self.ClickCallback == Callback then
    self.ClickOwner, self.ClickCallback = nil, nil
  end
end

function M:SetSelected(bSelected, bAnimate)
  self.bSelected = bSelected
  if bSelected then
    self:PlayState("Click", false)
    return
  end
  self:PlayState("Normal", not bAnimate)
end

function M:PlayState(Name, bSnapEnd)
  self.StateAnim = Name
  for _, Other in ipairs(StateAnimNames) do
    local OtherAnimation = self[Other]
    if Other ~= Name and IsValid(OtherAnimation) and self:IsAnimationPlaying(OtherAnimation) then
      self:StopAnimation(OtherAnimation)
    end
  end
  local Animation = self[Name]
  if not IsValid(Animation) then
    return
  end
  if bSnapEnd then
    self:PlayAnimation(Animation, Animation:GetEndTime())
    return
  end
  self:PlayAnimation(Animation)
end

function M:OnUnHoverAnimFinished()
  if not IsValid(self) or self.bSelected or self.StateAnim ~= "UnHover" then
    return
  end
  self:PlayState("Normal", false)
end

function M:OnBtnHovered()
  if self.bSelected then
    return
  end
  if self.StateAnim == nil or self.StateAnim == "Normal" or self.StateAnim == "UnHover" then
    self:PlayState("Hover", false)
  end
end

function M:OnBtnUnhovered()
  if self.bSelected then
    return
  end
  if self.StateAnim == "Hover" or self.StateAnim == "Press" then
    self:PlayState("UnHover", false)
  end
end

function M:OnBtnPressed()
  if self.bSelected then
    return
  end
  self:PlayState("Press", false)
end

function M:OnBtnReleased()
  if self.bSelected then
    return
  end
  local bHovered = IsValid(self.InnerButton) and self.InnerButton:IsHovered()
  self:PlayState(bHovered and "Hover" or "UnHover", false)
end

function M:OnMouseButtonUp(Geometry, Event)
  if UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(Event) ~= UE4.EKeys.LeftMouseButton then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if IsValid(self.InnerButton) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  self:ExecuteClick()
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:Destruct()
  self:UnbindInnerButton()
  self.ClickOwner, self.ClickCallback, self.InnerButton = nil, nil, nil
  self.bSelected, self.StateAnim = false, nil
end

return M

require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local LOCKED_TEXT_NUM_OPACITY = 0.6
local UNLOCKED_TEXT_NUM_OPACITY = 1.0
local STATE_ANIMATION_NAMES = {
  "Normal",
  "Hover",
  "UnHover",
  "Press",
  "Click"
}

function M:Initialize(Initializer)
  self.Content = nil
  self.Panel_Finish = nil
  self.Icon_Lock = nil
end

function M:Construct()
  if self.GetWidgetFromName then
    self.Panel_Finish = self:GetWidgetFromName("Panel_Finish")
    self.Icon_Lock = self:GetWidgetFromName("Icon_Lock")
    local PanelSelect = self:GetWidgetFromName("Panel_Select")
    self:SetNamedVisible(PanelSelect, false)
  end
  if not IsValid(self.Btn_Click) then
    return
  end
  self.Btn_Click.NormalAnimName = ""
  self.Btn_Click.HoverAnimName = ""
  self.Btn_Click.UnhoverAnimName = ""
  self.Btn_Click.PressAnimName = ""
  self.Btn_Click.ClickAnimName = ""
  self.Btn_Click.OnClicked:Add(self, self.OnClick)
  self.Btn_Click.OnHovered:Add(self, self.OnBtnHovered)
  self.Btn_Click.OnUnhovered:Add(self, self.OnBtnUnhovered)
  self.Btn_Click.OnPressed:Add(self, self.OnBtnPressed)
  self.Btn_Click.OnReleased:Add(self, self.OnBtnReleased)
end

function M:Destruct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Remove(self, self.OnClick)
    self.Btn_Click.OnHovered:Remove(self, self.OnBtnHovered)
    self.Btn_Click.OnUnhovered:Remove(self, self.OnBtnUnhovered)
    self.Btn_Click.OnPressed:Remove(self, self.OnBtnPressed)
    self.Btn_Click.OnReleased:Remove(self, self.OnBtnReleased)
  end
  if self.Content then
    self.Content.Entry = nil
  end
  self.Content = nil
end

function M:OnListItemObjectSet(Content)
  if self.Content and self.Content ~= Content then
    self.Content.Entry = nil
  end
  self.Content = Content
  if not Content then
    return
  end
  Content.Entry = self
  self:Refresh()
end

function M:Refresh()
  if not self.Content then
    return
  end
  if IsValid(self.Text_Num) then
    self.Text_Num:SetText(tostring(self.Content.Index or 0))
  end
  self:RefreshPhaseState(true)
  self:SetSelected(self.Content.IsSelected == true)
  local bShowLeft = false
  local bShowRight = false
  if UIUtils.IsMobileInput() then
    local bOdd = 1 == (self.Content.Index or 0) % 2
    bShowLeft = not bOdd
    bShowRight = bOdd
  end
  self:SetNamedVisible(self.Spacer_L, bShowLeft)
  self:SetNamedVisible(self.Spacer_R, bShowRight)
end

function M:RefreshPhaseState(bRefreshLock)
  if not self.Content then
    return
  end
  if bRefreshLock then
    self:ApplyLockVisualState(self.Content.IsUnlocked ~= true)
  end
  self:RefreshPhaseReddot()
  local bShowFinish = self.Content.IsUnlocked == true and true == self.Content.IsFinished
  self:SetNamedVisible(self.Panel_Finish, bShowFinish)
end

function M:IsPhaseSelected()
  return self.Content and self.Content.IsSelected == true
end

function M:StopStateAnimations(ExceptAnimationName)
  for _, AnimName in ipairs(STATE_ANIMATION_NAMES) do
    if AnimName ~= ExceptAnimationName then
      local Animation = self[AnimName]
      if IsValid(Animation) then
        self:StopAnimation(Animation)
      end
    end
  end
end

function M:PlayStateAnimation(AnimationName)
  local Animation = AnimationName and self[AnimationName]
  if not IsValid(Animation) then
    return
  end
  self:StopStateAnimations(AnimationName)
  self:PlayAnimation(Animation)
end

function M:StopLockAnimations()
  if IsValid(self.Lock) then
    self:StopAnimation(self.Lock)
  end
  if IsValid(self.Lock_Normal) then
    self:StopAnimation(self.Lock_Normal)
  end
end

function M:ApplyLockVisualState(bLocked)
  self:StopLockAnimations()
  if bLocked then
    self:SetNamedVisible(self.Panel_Finish, false)
    self:SetNamedVisible(self.Icon_Lock, true)
    if IsValid(self.Text_Num) and self.Text_Num.SetRenderOpacity then
      self.Text_Num:SetRenderOpacity(LOCKED_TEXT_NUM_OPACITY)
    end
  else
    self:SetNamedVisible(self.Icon_Lock, false)
    if IsValid(self.Text_Num) and self.Text_Num.SetRenderOpacity then
      self.Text_Num:SetRenderOpacity(UNLOCKED_TEXT_NUM_OPACITY)
    end
  end
end

function M:SetSelected(bSelected)
  if self.Content then
    self.Content.IsSelected = bSelected and true or false
  end
  if bSelected then
    self:PlayClickSelectAnimation()
    return
  end
  self:StopStateAnimations(nil)
  self:PlayStateAnimation("Normal")
end

function M:PlayClickSelectAnimation()
  if not IsValid(self.Click) then
    return
  end
  self:StopStateAnimations("Click")
  self:PlayAnimationForward(self.Click)
end

function M:OnBtnHovered()
  if self:IsPhaseSelected() then
    return
  end
  self:PlayStateAnimation("Hover")
end

function M:OnBtnUnhovered()
  if self:IsPhaseSelected() then
    return
  end
  self:PlayStateAnimation("Normal")
end

function M:OnBtnPressed()
  if self:IsPhaseSelected() then
    return
  end
  self:PlayStateAnimation("Press")
end

function M:OnBtnReleased()
  if self:IsPhaseSelected() then
    return
  end
  if IsValid(self.Press) then
    self:StopAnimation(self.Press)
  end
end

function M:BP_OnEntryReleased()
  if self.Content then
    self.Content.Entry = nil
  end
  self:StopLockAnimations()
  self:StopStateAnimations(nil)
  self:PlayStateAnimation("Normal")
  self.Content = nil
  self:EMShowReddot(false, EReddotType.Normal)
end

function M:RefreshPhaseReddot()
  if not self.Content or not self.Content.QuestPhaseId then
    self:EMShowReddot(false, EReddotType.Normal)
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  local bShow = Model:HasPhaseRewardToGet(self.Content.QuestPhaseId)
  self:EMShowReddot(true == bShow, EReddotType.Normal)
end

function M:SetNamedVisible(Widget, bVisible)
  if not IsValid(Widget) then
    return
  end
  Widget:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:OnClick()
  if not self.Content then
    return
  end
  local OwnerWidget = self.Content.OwnerWidget
  if not IsValid(OwnerWidget) then
    return
  end
  if OwnerWidget.PlayPhaseButtonSound then
    OwnerWidget:PlayPhaseButtonSound(self)
  end
  OwnerWidget:OnPhaseClicked(self.Content.QuestPhaseId)
end

return M

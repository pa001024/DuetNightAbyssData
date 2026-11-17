require("UnLua")
local M = Class("BluePrints.UI.UI_PC.Common.Common_Button.Common_Button_Text_PC")

function M:SetSelected(bSelected)
  if self:IsBtnForbidden() then
    return
  end
  self.bSelected = true == bSelected
  self:StopAllAnimations()
  self:PlayAnimation(self.bSelected and self.Click or self.Normal)
end

function M:PlayButtonReleaseButHoverAnim()
  if self.bSelected then
    return
  end
  M.Super.PlayButtonReleaseButHoverAnim(self)
end

function M:PlayButtonReleaseAndUnHoverAnim()
  if self.bSelected then
    return
  end
  M.Super.PlayButtonReleaseAndUnHoverAnim(self)
end

function M:OnBtnPressed()
  if self.bSelected then
    return
  end
  M.Super.OnBtnPressed(self)
end

function M:OnBtnHovered()
  if self.bSelected then
    self.IsHovering = true
    return
  end
  M.Super.OnBtnHovered(self)
end

function M:OnBtnUnhovered()
  if self.bSelected then
    self.IsHovering = false
    return
  end
  M.Super.OnBtnUnhovered(self)
end

function M:SetOwnerPanel(OwnerPanel)
  self.OwnerPanel = OwnerPanel
end

function M:OnFocusReceived(InFocusEvent)
  if self.OwnerPanel and self.OwnerPanel.OnItemAddedToFocusPath then
    self.OwnerPanel:OnItemAddedToFocusPath(self)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnFocusLost(InFocusEvent)
  if self.OwnerPanel and self.OwnerPanel.OnItemRemovedFromFocusPath then
    self.OwnerPanel:OnItemRemovedFromFocusPath(self)
  end
end

return M

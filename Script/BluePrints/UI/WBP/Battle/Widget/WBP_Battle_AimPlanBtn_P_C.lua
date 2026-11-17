require("UnLua")
local UIUtils = require("Utils.UIUtils")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Construct()
  self.bIsFocusable = true
  self.bIsDealWithVirtualAccept = true
end

function M:Init(Parent, PlanIndex, PlanData, PlanMapping)
  self.Parent = Parent
  self.PlanIndex = PlanIndex
  self.Text_Plan:SetText(GText(PlanData.TitleKey))
  if self.Text_PlanDesc then
    self.Text_PlanDesc:SetText(GText(PlanData.DescKey))
  end
  if self.New then
    self.New:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.List_Key:ClearListItems()
  for _, Row in ipairs(PlanData.KeyRows) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.TagKey = Row.TagKey
    Content.KeyTextKey = Row.KeyTextKey
    Content.KeyInfoList = {
      {
        Type = "Text",
        Text = PlanMapping and PlanMapping[Row.ActionName] or ""
      }
    }
    self.List_Key:AddItem(Content)
  end
  self.List_Key:RequestRefresh()
end

function M:OnAddedToFocusPath()
  if self.Parent and UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    self.Parent:SelectPlan(self.PlanIndex, self)
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  if self.Parent and self.Parent.OnPlanCardKeyDown then
    return self.Parent:OnPlanCardKeyDown(MyGeometry, InKeyEvent)
  end
  return UIUtils.Unhandled
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  if self.Parent and self.Parent.OnPlanCardKeyUp then
    return self.Parent:OnPlanCardKeyUp(MyGeometry, InKeyEvent)
  end
  return UIUtils.Unhandled
end

function M:OnRemovedFromFocusPath()
  if self.Parent and self.Parent.CancelGamepadConfirmLongPress then
    self.Parent:CancelGamepadConfirmLongPress()
  end
end

function M:SafePlayAnimation(Animation)
  local bInterruptedIn = self:IsAnimationPlaying(self.In)
  self:StopAllAnimations()
  if bInterruptedIn then
    EMUIAnimationSubsystem:SetWidgetAnimation(self, self.In)
  end
  self:PlayAnimation(Animation)
end

return M

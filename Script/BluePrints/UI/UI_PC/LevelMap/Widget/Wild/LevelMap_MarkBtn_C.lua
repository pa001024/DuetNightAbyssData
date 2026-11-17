require("UnLua")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Construct()
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
end

function M:OnAddedToFocusPath(MyGeometry, InFocusEvent)
  if self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
    self.Btn.OnClicked:Broadcast()
    self:PlayAnimation(self.Click)
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:OnRemovedFromFocusPath(MyGeometry, InFocusEvent)
  if self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
    self:PlayAnimation(self.Normal)
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.DPadUp or InKeyName == UIConst.GamePadKey.DPadDown or InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  return self.Parent:OnKeyDown(MyGeometry, InKeyEvent)
end

return M

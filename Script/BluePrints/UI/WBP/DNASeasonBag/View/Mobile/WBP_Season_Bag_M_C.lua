require("UnLua")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.View.WBP_Season_Bag_Base_C")

function M:IsPointerOnOpenBagTips(PointerEvent)
  local Active = self.ActiveBagTips
  if not Active then
    return false
  end
  local Position = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(PointerEvent)
  if IsValid(Active.SourceItem) and UE4.USlateBlueprintLibrary.IsUnderLocation(Active.SourceItem:GetCachedGeometry(), Position) then
    return true
  end
  if IsValid(Active.MainTips) and UE4.USlateBlueprintLibrary.IsUnderLocation(Active.MainTips:GetCachedGeometry(), Position) then
    return true
  end
  if IsValid(Active.EquippingTips) and UE4.USlateBlueprintLibrary.IsUnderLocation(Active.EquippingTips:GetCachedGeometry(), Position) then
    return true
  end
  return false
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if self:IsPointerOnOpenBagTips(MouseEvent) then
    if self.IsInUIMode then
      self:SetInputUIOnly(true)
    end
    self:SetFocus()
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return M.Super.OnMouseButtonDown(self, MyGeometry, MouseEvent)
end

function M:OnTouchStarted(MyGeometry, InTouchEvent)
  if self:IsPointerOnOpenBagTips(InTouchEvent) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return M.Super.OnTouchStarted(self, MyGeometry, InTouchEvent)
end

return M

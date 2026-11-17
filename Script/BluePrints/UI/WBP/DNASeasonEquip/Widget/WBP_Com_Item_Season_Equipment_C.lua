require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

local function Show(Widget, bShow, VisibleState)
  if IsValid(Widget) then
    VisibleState = VisibleState or UIConst.VisibilityOp.SelfHitTestInvisible
    Widget:SetVisibility(bShow and VisibleState or UIConst.VisibilityOp.Collapsed)
  end
end

function M:Clear()
  self.ViewModel = nil
  Show(self, false)
  Show(self.Panel_HighestStrength, false)
  Show(self.Icon_Primordial, false)
  Show(self.Icon_FinalForge, false)
  Show(self.Groove_1, false)
  Show(self.Groove_2, false)
end

function M:Refresh(ViewModel)
  if type(ViewModel) ~= "table" then
    self:Clear()
    return false
  end
  self.ViewModel = ViewModel
  Show(self, true)
  Show(self.Panel_HighestStrength, 10 == ViewModel.RarityId, UIConst.VisibilityOp.HitTestInvisible)
  Show(self.Icon_Primordial, ViewModel.HasAncient == true)
  Show(self.Icon_FinalForge, true == ViewModel.HasFinalMasterwork)
  local Rows = ViewModel.SocketRows or {}
  if self.Groove_1 and self.Groove_1.Init then
    self.Groove_1:Init(Rows[1])
  end
  if self.Groove_2 and self.Groove_2.Init then
    self.Groove_2:Init(Rows[2])
  end
  Show(self.Groove_1, nil ~= Rows[1])
  Show(self.Groove_2, nil ~= Rows[2])
  return true
end

function M:Init(ViewModel)
  return self:Refresh(ViewModel)
end

return M

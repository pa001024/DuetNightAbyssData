require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(Row)
  local Icon = Row and Row.Icon and LoadObject(Row.Icon) or nil
  self.Image_Gem:SetBrushResourceObject(Icon)
  self.Image_Gem:SetVisibility(Icon and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

return M

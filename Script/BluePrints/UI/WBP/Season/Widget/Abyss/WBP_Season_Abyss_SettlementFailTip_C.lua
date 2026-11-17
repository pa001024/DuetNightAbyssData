require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:OnListItemObjectSet(Content)
  self.Text_Tip:SetText(Content and Content.Tip or "")
end

return M

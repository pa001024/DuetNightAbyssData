require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:SetData(Data)
  Data = Data or {}
  self.Text_Desc:SetText(Data.Desc or "")
  self.Text_Num:SetText(Data.NumText or "")
end

return M

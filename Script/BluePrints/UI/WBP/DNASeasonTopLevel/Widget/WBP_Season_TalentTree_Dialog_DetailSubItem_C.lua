require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:OnListItemObjectSet(Content)
  local Row = Content and Content.Info or {}
  UI.SetText(self.Text_Name, UI.AttributeName(Row))
  local Value = Row.Value or Row.Description
  if Row.AttrConfig then
    Value = CommonUtils.AttrValueToString(Row.AttrConfig, Row.Value, Row.IsRate)
    if Row.Value > 0 then
      Value = "+" .. Value
    end
  end
  UI.SetText(self.Text_Detail, Value)
  UI.Show(self.BG, nil ~= Content and 0 == Content.Index % 2)
  UI.Show(self.Icon_Up, Row.Trend == "Up")
end

function M:BP_OnEntryReleased()
  self:OnListItemObjectSet(nil)
end

return M

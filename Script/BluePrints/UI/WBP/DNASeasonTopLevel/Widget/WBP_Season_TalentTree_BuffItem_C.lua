require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.Content = nil
end

function M:OnListItemObjectSet(Content)
  if self.Content and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = Content
  if Content then
    Content.Entry = self
  end
  local Info = Content and Content.Info or {}
  local Attr = Info.AttrConfig
  UI.SetIcon(self.Icon_Buff, Attr and Attr.IconPath)
  local Value
  if Attr and type(Info.Value) == "number" then
    Value = CommonUtils.AttrValueToString(Attr, Info.Value, Info.IsRate)
    if Info.Value > 0 then
      Value = "+" .. Value
    end
  end
  UI.SetText(self.Text_Num, Value)
  UI.Show(self.Line, nil ~= Content and Content.bLast ~= true)
end

function M:BP_OnEntryReleased()
  self:OnListItemObjectSet(nil)
end

function M:Destruct()
  self:OnListItemObjectSet(nil)
end

return M

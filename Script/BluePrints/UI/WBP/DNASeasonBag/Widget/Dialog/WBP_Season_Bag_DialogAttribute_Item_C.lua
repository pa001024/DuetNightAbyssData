require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:OnListItemObjectSet(Content)
  if Content and Content.bEmpty then
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Name"), "")
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Num"), "")
    return
  end
  local Attribute = Content.Attribute or {}
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Name"), Attribute.Name or SeasonBagUI.Text(Attribute.NameKey))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Num"), Attribute.Value)
end

return M

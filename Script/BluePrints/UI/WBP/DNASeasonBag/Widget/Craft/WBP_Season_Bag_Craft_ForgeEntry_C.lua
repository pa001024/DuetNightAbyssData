require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local DNASeasonAffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local SkillUtils = require("Utils.SkillUtils")
local ipairs, type, string_gsub = ipairs, type, string.gsub
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(Info)
  local Text = Info and Info.Description or ""
  if "" == Text and Info and Info.DescriptionKey then
    Text = SeasonBagUI.Text(Info.DescriptionKey)
    for Index, DescValue in ipairs(Info.DescriptionValues or {}) do
      if "string" == type(DescValue) then
        local CastTo
        Text, CastTo = SkillUtils.ReplaceAndChekDescValueCast(Text, Index)
        local Value = SkillUtils.CalcSkillDesc(DescValue, tonumber(Info.RollLevel) or 0, nil, true)
        local ValueText = DNASeasonAffixValueUtils.FormatDescValue(Value, CastTo)
        Text = string_gsub(Text, "#" .. Index, function()
          return (string_gsub(ValueText, "%%%%", "%%"))
        end)
      end
    end
  end
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text"), Text)
end

return M

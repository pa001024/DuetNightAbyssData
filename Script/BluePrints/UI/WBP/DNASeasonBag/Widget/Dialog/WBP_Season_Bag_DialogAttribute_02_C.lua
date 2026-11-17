require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(View, Owner)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Power"), GText("UI_SeasonBag_Power"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_PowerNum"), View.Power)
  local List = SeasonBagUI.Get(self, "List_Attribute")
  if IsValid(List) then
    List:ClearListItems()
    for _, Attribute in ipairs(View.Attributes or {}) do
      List:AddItem(SeasonBagUI.Content({Attribute = Attribute}))
    end
  end
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Build"), View.BuildName)
  local Builds = SeasonBagUI.Get(self, "BuildList")
  if IsValid(Builds) and Builds.Init then
    Builds:Init(View, Owner)
  end
end

function M:ScrollByGamepad(InAnalogInputEvent)
  local ScrollBox = SeasonBagUI.Get(self, "ScrollBox_Attribute")
  if IsValid(ScrollBox) then
    UIUtils.ScrollBoxByGamepad(ScrollBox, InAnalogInputEvent)
  end
end

return M

require("UnLua")
local CommonConst = require("CommonConst")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local END_SWITCH_ENDING = 0
local END_SWITCH_TRUE = 1
local END_SWITCH_FALSE = 2
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.WS_End = Widgets.Find(self, "WS_End")
  self:SetEndState(false)
end

function M:SetEndState(bAchieved, EndType)
  local Index = END_SWITCH_ENDING
  if bAchieved then
    if EndType == CommonConst.QuestEndType.True then
      Index = END_SWITCH_TRUE
    elseif EndType == CommonConst.QuestEndType.False then
      Index = END_SWITCH_FALSE
    end
  end
  self.WS_End:SetActiveWidgetIndex(Index)
end

return M

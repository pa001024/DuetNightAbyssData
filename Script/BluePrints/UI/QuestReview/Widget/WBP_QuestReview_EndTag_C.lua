require("UnLua")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local TextKey = {
  Unachieved = "UI_QuestReview_03"
}
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.EndImage = Widgets.Find(self, "EndImage")
end

function M:SetEndState(bAchieved, EndType, EndTitle)
  self.EndImage:SetEndState(bAchieved, EndType)
  self.Text_End:SetText(bAchieved and (EndTitle and GText(EndTitle) or "") or GText(TextKey.Unachieved))
end

return M

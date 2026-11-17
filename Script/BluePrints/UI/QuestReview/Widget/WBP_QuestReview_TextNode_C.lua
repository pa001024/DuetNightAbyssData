require("UnLua")
local CommonConst = require("CommonConst")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local MAT_TEXT_END = "/Game/UI/WBP/Common/VX/QuestReview/MI_QuestReview_TextNode_01.MI_QuestReview_TextNode_01"
local MAT_TEXT_NORMAL = "/Game/UI/WBP/Common/VX/QuestReview/MI_QuestReview_TextNode_02.MI_QuestReview_TextNode_02"
local M = Class("BluePrints.UI.QuestReview.Widget.QuestReviewNodeBase")

function M:Construct()
  self.Btn_Click = Widgets.Find(self, "Btn_Click")
  self.Light_Ing = Widgets.Find(self, "Light_Ing")
  self.Pattern = Widgets.Find(self, "Pattern")
  self.WS_Desc = Widgets.Find(self, "WS_Desc")
  self.WS_Icon = Widgets.Find(self, "WS_Icon")
  M.Super.Construct(self)
end

function M:RefreshNodeAppearance(Node, bLocked)
  self:RefreshDescSwitcher(bLocked)
  self:RefreshNodePattern(Node)
  self:SetWidgetVisible(self.Light_Ing, Node.State == CommonConst.QuestBacktrackNodeState.Doing)
end

function M:RefreshNodePattern(Node)
  local Material = LoadObject(Node.EndingId and MAT_TEXT_END or MAT_TEXT_NORMAL)
  if Material then
    self.Pattern:SetBrushFromMaterial(Material)
  end
end

return M

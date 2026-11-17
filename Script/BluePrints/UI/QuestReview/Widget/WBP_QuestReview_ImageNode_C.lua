require("UnLua")
local CommonConst = require("CommonConst")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local TextKey = {
  Ongoing = "UI_Entrust_Ongoing"
}
local BG_PAGE_NORMAL = 0
local BG_PAGE_TRUE_END = 1
local BG_PAGE_FALSE_END = 2
local MAT_NODE_END = "/Game/UI/WBP/Common/VX/QuestReview/MI_QuestReview_ImageNode_06.MI_QuestReview_ImageNode_06"
local MAT_NODE_NORMAL = "/Game/UI/WBP/Common/VX/QuestReview/MI_QuestReview_ImageNode_07.MI_QuestReview_ImageNode_07"

local function HasFinishedEver(Node)
  if not Node then
    return false
  end
  if Node.bEverFinished ~= nil then
    return Node.bEverFinished == true
  end
  return Node.Progress == CommonConst.QuestBacktrackNodeProgress.Finished
end

local M = Class("BluePrints.UI.QuestReview.Widget.QuestReviewNodeBase")

function M:Construct()
  self.Btn_Click = Widgets.Find(self, "Btn_Click")
  self.Image_Chapter = Widgets.Find(self, "Image_Chapter")
  self.Light_Ing = Widgets.Find(self, "Light_Ing")
  self.Panel_TextIng = Widgets.Find(self, "Panel_TextIng")
  self.Pattern = Widgets.Find(self, "Pattern")
  self.Tag_End = Widgets.Find(self, "Tag_End")
  self.WS_Bg = Widgets.Find(self, "WS_Bg")
  self.WS_Desc = Widgets.Find(self, "WS_Desc")
  self.WS_Icon = Widgets.Find(self, "WS_Icon")
  M.Super.Construct(self)
end

function M:RefreshNodeAppearance(Node, bLocked)
  self:RefreshNodeImage(Node)
  self:RefreshNodeExtras(Node, bLocked)
end

function M:RefreshNodeImage(Node)
  local Texture = Node.IconPath and LoadObject(Node.IconPath)
  if not Texture then
    return
  end
  self.Image_Chapter:SetBrushResourceObject(Texture)
end

function M:RefreshNodeExtras(Node, bLocked)
  local bIsEnding = Node.EndingId ~= nil
  local bEndingAchieved = bIsEnding and HasFinishedEver(Node)
  local bIsDoing = Node.State == CommonConst.QuestBacktrackNodeState.Doing
  self:SetWidgetVisible(self.Tag_End, bIsEnding)
  self:RefreshBgSwitcher(Node, bEndingAchieved)
  self:RefreshDescSwitcher(bLocked)
  self:RefreshEndTag(Node, bEndingAchieved)
  self:RefreshNodePattern(Node, bIsEnding)
  self:SetWidgetVisible(self.Panel_TextIng, bIsDoing)
  self:SetWidgetVisible(self.Light_Ing, bIsDoing)
  if bIsDoing then
    self.Text_Ing:SetText(GText(TextKey.Ongoing) .. "···")
  end
end

function M:RefreshBgSwitcher(Node, bEndingAchieved)
  local Index = BG_PAGE_NORMAL
  if bEndingAchieved then
    if Node.EndType == CommonConst.QuestEndType.True then
      Index = BG_PAGE_TRUE_END
    elseif Node.EndType == CommonConst.QuestEndType.False then
      Index = BG_PAGE_FALSE_END
    end
  end
  self.WS_Bg:SetActiveWidgetIndex(Index)
end

function M:RefreshEndTag(Node, bEndingAchieved)
  self.Tag_End:SetEndState(bEndingAchieved, Node.EndType, Node.EndTitle)
end

function M:RefreshNodePattern(Node, bIsEnding)
  local Material = LoadObject(bIsEnding and MAT_NODE_END or MAT_NODE_NORMAL)
  if Material then
    self.Pattern:SetBrushFromMaterial(Material)
  end
end

return M

require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local CharSlotNames = {
  "Slot_01",
  "Slot_02",
  "Slot_03",
  "Slot_04"
}

function M:Construct()
  if self.Head_Player and self.Head_Player.BindOnClickEvent then
    self.Head_Player:BindOnClickEvent(function()
      local Parent = self.Content and self.Content.ParentWidget
      if Parent and Parent.OpenMemberPersonInfo then
        Parent:OpenMemberPersonInfo(self.RankInfo)
      end
    end)
  end
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  local RankInfo = Content and Content.RankInfo or {}
  self.RankInfo = RankInfo
  if self.Head_Player then
    if RankInfo.HeadIconId then
      self.Head_Player:SetHeadIconById(RankInfo.HeadIconId)
      local HeadFrameId = RankInfo.HeadFrameId
      if not HeadFrameId or 0 == HeadFrameId then
        HeadFrameId = CommonConst.DefaultNoHeadFrame
      end
      if self.Head_Player.SetHeadFrame then
        self.Head_Player:SetHeadFrame(HeadFrameId)
      end
      self.Head_Player:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Head_Player:SetVisibility(UIConst.VisibilityOp.Hidden)
    end
  end
  if self.Text_Name then
    self.Text_Name:SetText(RankInfo.Nickname and tostring(RankInfo.Nickname) or "")
  end
  if self.Text_Level then
    self.Text_Level:SetText(RankInfo.Level and tostring(RankInfo.Level) or "")
  end
  self:RefreshTitle(RankInfo)
  local CharSlots, PhantomSlots = ComRankingUtils.GetSquadInfo(RankInfo)
  for Index, Name in ipairs(CharSlotNames) do
    local Slot = self[Name]
    if Slot and Slot.Init then
      Slot:Init(CharSlots[Index])
    end
  end
  self:RefreshPhantom(PhantomSlots)
end

function M:RefreshPhantom(PhantomSlots)
  if not self.WS_Phantom then
    return
  end
  local HasPhantom = PhantomSlots and nil ~= (PhantomSlots[1] or PhantomSlots[2])
  if not HasPhantom then
    self.WS_Phantom:SetActiveWidgetIndex(1)
    return
  end
  self.WS_Phantom:SetActiveWidgetIndex(0)
  if self.Text_Phantom then
    self.Text_Phantom:SetText(GText("UI_Shadow_Name"))
  end
end

function M:RefreshTitle(RankInfo)
  if not self.WS_Title then
    return
  end
  if self.Overlay_Title then
    self.Overlay_Title:ClearChildren()
  end
  local HasNoTitle = RankInfo.TitleBefore == nil and nil == RankInfo.TitleAfter
  local HasEmptyTitle = RankInfo.TitleBefore and RankInfo.TitleBefore < 0 and RankInfo.TitleAfter and RankInfo.TitleAfter < 0
  if HasNoTitle or HasEmptyTitle or not self.Overlay_Title then
    self.WS_Title:SetActiveWidgetIndex(1)
    return
  end
  self.WS_Title:SetActiveWidgetIndex(0)
  local TitleFrame = RankInfo.TitleFrame
  if not TitleFrame or TitleFrame < 0 then
    TitleFrame = 10001
  end
  local TitleFrameWidget = UIManager(self):LoadTitleFrameWidget(TitleFrame)
  if TitleFrameWidget then
    self.Overlay_Title:AddChildToOverlay(TitleFrameWidget)
    TitleFrameWidget:SetTitleContent(RankInfo.TitleBefore, RankInfo.TitleAfter)
  end
end

function M:BP_OnEntryReleased()
  self.Content = nil
  self.RankInfo = nil
end

return M

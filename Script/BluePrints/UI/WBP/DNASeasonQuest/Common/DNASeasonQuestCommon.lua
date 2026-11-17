local M = {}
M.UIName = "DNASeasonQuest"
M.PopupBuffDialog = 100444
M.Event = {
  OnSeasonReady = "OnSeasonReady",
  OnQuestChanged = "OnQuestChanged",
  OnPhaseUnlockChanged = "OnPhaseUnlockChanged",
  OnBuffChanged = "OnBuffChanged",
  OnBuffCostChanged = "OnBuffCostChanged",
  OnRemainTimeTick = "OnRemainTimeTick"
}
M.QuestSortWeight = {
  CanGetRecommend = 600,
  CanGetNormal = 500,
  UnfinishedRecommend = 400,
  UnfinishedNormal = 300,
  FinishedRecommend = 200,
  FinishedNormal = 100
}
M.QuestItemState = {
  Complete = 0,
  AlreadyReceived = 1,
  Ing = 2,
  Goto = 3,
  Lock = 4
}
M.DropBonusRateBase = 10000
M.QuestEntryInInterval = 0.015
M.RemainTimeTickInterval = 1
M.RemainTimeTimerKey = "DNASeasonQuestRemainTime"

function M.ApplyRewardGotMark(RewardList)
  if not IsValid(RewardList) or not RewardList.GetListItems then
    return
  end
  local ListItems = RewardList:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return
  end
  for _, ItemContent in ipairs(ListItems:ToTable()) do
    if ItemContent and ItemContent.bHasGot ~= true then
      ItemContent.bHasGot = true
      local Entry = ItemContent.SelfWidget
      if IsValid(Entry) and Entry.Content == ItemContent and Entry.SetIsGot then
        Entry:SetIsGot(true)
      end
    end
  end
end

return M

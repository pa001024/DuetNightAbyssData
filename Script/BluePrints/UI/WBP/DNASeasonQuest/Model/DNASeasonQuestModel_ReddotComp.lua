local ReddotManager = require("BluePrints.UI.Reddot.ReddotManager")
local Component = {}
local NodeEntry = "DNASeasonQuestEntry"
local NodeNew = "DNASeasonQuestNew"
local NodeReward = "DNASeasonQuestReward"
local NodeUpgrade = "DNASeasonQuestUpgrade"

function Component:EnsureReddotTree()
  if not ReddotManager.GetTreeNode(NodeNew) then
    ReddotManager.AddNodeEx(NodeNew, nil, Const.ReddotCacheType.UserCache, EReddotType.New)
  end
  if not ReddotManager.GetTreeNode(NodeReward) then
    ReddotManager.AddNodeEx(NodeReward, nil, Const.ReddotCacheType.NoneCache, EReddotType.Normal)
  end
  if not ReddotManager.GetTreeNode(NodeEntry) then
    ReddotManager.AddNodeEx(NodeEntry, {
      [NodeNew] = {},
      [NodeReward] = {}
    })
  end
  if not ReddotManager.GetTreeNode(NodeUpgrade) then
    ReddotManager.AddNodeEx(NodeUpgrade, nil, Const.ReddotCacheType.NoneCache, EReddotType.Normal)
  end
end

function Component:RefreshSeasonQuestNew()
  self:EnsureReddotTree()
  self:RefreshCurrentSeason()
  local Node = ReddotManager.GetTreeNode(NodeNew)
  if not Node or not Node.Cache then
    return
  end
  if Node.Count > 0 then
    ReddotManager.DecreaseLeafNodeCount(NodeNew, Node.Count, {
      EventId = self:GetEventId()
    })
  end
end

function Component:ClearSeasonQuestNew()
  self:EnsureReddotTree()
  self:RefreshCurrentSeason()
  local EventId = self:GetEventId()
  local Node = ReddotManager.GetTreeNode(NodeNew)
  if not (Node and Node.Cache) or not EventId then
    return
  end
  local Detail = Node.Cache.Detail or {}
  Node.Cache.Detail = Detail
  Detail[EventId] = true
  if Node.Count > 0 then
    ReddotManager.DecreaseLeafNodeCount(NodeNew, Node.Count, {EventId = EventId})
  end
end

function Component:RefreshQuestRewardReddot()
  self:EnsureReddotTree()
  self:RefreshCurrentSeason()
  local Node = ReddotManager.GetTreeNode(NodeReward)
  if not Node or not Node.Cache then
    return
  end
  if Node.Count > 0 then
    ReddotManager.ClearLeafNodeCount(NodeReward, true)
  end
  Node.Cache.Detail = {}
  if self:IsEventOpen() ~= true then
    return
  end
  for _, PhaseConfig in ipairs(self:GetPhaseList()) do
    local QuestPhaseId = PhaseConfig.QuestPhaseId
    local QuestIds = DataMgr.QuestPhaseId2QuestId and DataMgr.QuestPhaseId2QuestId[QuestPhaseId]
    if QuestIds then
      for _, QuestId in pairs(QuestIds) do
        if self:CanGetQuestReward(QuestPhaseId, QuestId) and Node.Cache.Detail[QuestId] ~= true then
          Node.Cache.Detail[QuestId] = true
          ReddotManager.IncreaseLeafNodeCount(NodeReward, 1, {QuestId = QuestId})
        end
      end
    end
  end
end

function Component:RefreshEntryReddots()
  self:RefreshSeasonQuestNew()
  self:RefreshQuestRewardReddot()
  self:RefreshUpgradeReddot()
end

function Component:RefreshUpgradeReddot()
  self:EnsureReddotTree()
  local Node = ReddotManager.GetTreeNode(NodeUpgrade)
  if not Node then
    return
  end
  local bShow = self:HasBuffCanUpgrade()
  if bShow and 0 == Node.Count then
    ReddotManager.IncreaseLeafNodeCount(NodeUpgrade, 1)
    return
  end
  if not bShow and Node.Count > 0 then
    ReddotManager.DecreaseLeafNodeCount(NodeUpgrade, Node.Count)
  end
end

return Component

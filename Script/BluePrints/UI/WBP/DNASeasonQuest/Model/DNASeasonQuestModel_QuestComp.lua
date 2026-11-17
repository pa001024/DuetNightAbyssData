local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local Component = {}

function Component:GetPhaseList()
  local PhaseList = {}
  local EventId = self:GetEventId()
  if not EventId then
    return PhaseList
  end
  for _, PhaseConfig in pairs(DataMgr.CommonQuestPhase or {}) do
    if PhaseConfig.EventId == EventId then
      table.insert(PhaseList, PhaseConfig)
    end
  end
  table.sort(PhaseList, function(Left, Right)
    return (Left.Index or 0) < (Right.Index or 0)
  end)
  return PhaseList
end

function Component:GetPrevPhaseId(QuestPhaseId)
  local PhaseConfig = DataMgr.CommonQuestPhase and DataMgr.CommonQuestPhase[QuestPhaseId]
  if not PhaseConfig then
    return nil
  end
  local CurIndex = PhaseConfig.Index or 0
  local PrevPhaseId, PrevIndex
  for _, OtherConfig in ipairs(self:GetPhaseList()) do
    local OtherIndex = OtherConfig.Index or 0
    if CurIndex > OtherIndex and (nil == PrevIndex or PrevIndex < OtherIndex) then
      PrevPhaseId = OtherConfig.QuestPhaseId
      PrevIndex = OtherIndex
    end
  end
  return PrevPhaseId
end

function Component:GetPhaseCoreQuestId(QuestPhaseId)
  local QuestMain = self:GetQuestMain()
  local PhaseCoreQuest = QuestMain and QuestMain.PhaseCoreQuest
  if not PhaseCoreQuest then
    return nil
  end
  return PhaseCoreQuest[QuestPhaseId]
end

function Component:GetQuestRuntime(QuestId)
  local Avatar = self:GetAvatar()
  local EventId = self:GetEventId()
  if not (Avatar and EventId) or not QuestId then
    return nil
  end
  local ActivityQuests = Avatar.CommonQuestActivity and Avatar.CommonQuestActivity[EventId]
  if not ActivityQuests then
    return nil
  end
  return ActivityQuests[QuestId]
end

function Component:IsPhaseUnlocked(QuestPhaseId)
  if not DataMgr.CommonQuestPhase or not DataMgr.CommonQuestPhase[QuestPhaseId] then
    return false
  end
  local PrevPhaseId = self:GetPrevPhaseId(QuestPhaseId)
  if not PrevPhaseId then
    return true
  end
  local CoreQuestId = self:GetPhaseCoreQuestId(PrevPhaseId)
  if not CoreQuestId then
    return false
  end
  local QuestRuntime = self:GetQuestRuntime(CoreQuestId)
  if not QuestRuntime then
    return false
  end
  return QuestRuntime.RewardsGot == true
end

function Component:GetDefaultPhaseId()
  local PhaseList = self:GetPhaseList()
  local DefaultPhaseId
  for _, PhaseConfig in ipairs(PhaseList) do
    if self:IsPhaseUnlocked(PhaseConfig.QuestPhaseId) then
      DefaultPhaseId = PhaseConfig.QuestPhaseId
    end
  end
  if DefaultPhaseId then
    return DefaultPhaseId
  end
  local FirstPhaseConfig = PhaseList[1]
  return FirstPhaseConfig and FirstPhaseConfig.QuestPhaseId
end

function Component:IsQuestFinished(QuestId)
  local QuestRuntime = self:GetQuestRuntime(QuestId)
  if not QuestRuntime then
    return false
  end
  local Target = QuestRuntime.Target
  if not Target or Target <= 0 then
    return false
  end
  return Target <= (QuestRuntime.Progress or 0)
end

function Component:CanGetQuestReward(QuestPhaseId, QuestId)
  if not self:IsPhaseUnlocked(QuestPhaseId) then
    return false
  end
  local QuestRuntime = self:GetQuestRuntime(QuestId)
  if not QuestRuntime or QuestRuntime.RewardsGot then
    return false
  end
  return self:IsQuestFinished(QuestId)
end

function Component:GetQuestSortWeight(QuestPhaseId, QuestId, QuestConfig)
  local bRecommend = QuestConfig and QuestConfig.IsRecommendQuest == true
  local Weight = DNASeasonQuestCommon.QuestSortWeight
  if self:CanGetQuestReward(QuestPhaseId, QuestId) then
    if bRecommend then
      return Weight.CanGetRecommend
    end
    return Weight.CanGetNormal
  end
  local QuestRuntime = self:GetQuestRuntime(QuestId)
  if QuestRuntime and QuestRuntime.RewardsGot then
    if bRecommend then
      return Weight.FinishedRecommend
    end
    return Weight.FinishedNormal
  end
  if bRecommend then
    return Weight.UnfinishedRecommend
  end
  return Weight.UnfinishedNormal
end

function Component:GetQuestList(QuestPhaseId)
  local QuestList = {}
  local QuestIds = DataMgr.QuestPhaseId2QuestId and DataMgr.QuestPhaseId2QuestId[QuestPhaseId]
  if not QuestIds then
    return QuestList
  end
  local CoreQuestId = self:GetPhaseCoreQuestId(QuestPhaseId)
  for _, QuestId in pairs(QuestIds) do
    local QuestConfig = DataMgr.CommonQuestDetail and DataMgr.CommonQuestDetail[QuestId]
    if QuestConfig then
      table.insert(QuestList, {
        QuestId = QuestId,
        Config = QuestConfig,
        Runtime = self:GetQuestRuntime(QuestId),
        IsCoreQuest = QuestId == CoreQuestId,
        CanGetReward = self:CanGetQuestReward(QuestPhaseId, QuestId),
        SortWeight = self:GetQuestSortWeight(QuestPhaseId, QuestId, QuestConfig)
      })
    end
  end
  table.sort(QuestList, function(Left, Right)
    if Left.SortWeight ~= Right.SortWeight then
      return Left.SortWeight > Right.SortWeight
    end
    return Left.QuestId < Right.QuestId
  end)
  return QuestList
end

function Component:HasPhaseRewardToGet(QuestPhaseId)
  local QuestIds = DataMgr.QuestPhaseId2QuestId and DataMgr.QuestPhaseId2QuestId[QuestPhaseId]
  if not QuestIds then
    return false
  end
  for _, QuestId in pairs(QuestIds) do
    if self:CanGetQuestReward(QuestPhaseId, QuestId) then
      return true
    end
  end
  return false
end

function Component:IsPhaseCoreQuestFinished(QuestPhaseId)
  local CoreQuestId = self:GetPhaseCoreQuestId(QuestPhaseId)
  if not CoreQuestId then
    return false
  end
  return self:IsQuestFinished(CoreQuestId)
end

function Component:GetQuestJumpId(QuestId)
  local QuestConfig = DataMgr.CommonQuestDetail and DataMgr.CommonQuestDetail[QuestId]
  return QuestConfig and QuestConfig.JumpUIId
end

return Component

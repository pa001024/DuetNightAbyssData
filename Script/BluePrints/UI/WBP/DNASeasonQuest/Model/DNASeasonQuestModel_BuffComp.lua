local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local Component = {}

function Component:GetBuffTypeList()
  local BuffTypeList = {}
  for BuffType, BuffTypeConfig in pairs(DataMgr.DNASeasonQuestBuffType or {}) do
    table.insert(BuffTypeList, {BuffType = BuffType, Config = BuffTypeConfig})
  end
  table.sort(BuffTypeList, function(Left, Right)
    return Left.BuffType < Right.BuffType
  end)
  return BuffTypeList
end

function Component:GetBuffLevel(BuffType)
  local Avatar = self:GetAvatar()
  if not Avatar or not BuffType then
    return 0
  end
  local BuffLevels = Avatar.DNASeason and Avatar.DNASeason.DNASeasonBuffLevels
  if not BuffLevels then
    return 0
  end
  return BuffLevels[BuffType] or 0
end

function Component:GetBuffUpdateByLevel(BuffType, BuffLevel)
  local SeasonId = self:GetSeasonId()
  if not (SeasonId and BuffType) or not BuffLevel then
    return nil
  end
  for _, BuffUpdate in pairs(DataMgr.DNASeasonQuestBuffUpdate or {}) do
    if BuffUpdate.DNASeasonId == SeasonId and BuffUpdate.DNASeasonBuffType == BuffType and BuffUpdate.DNASeasonBuffLevel == BuffLevel then
      return BuffUpdate
    end
  end
  return nil
end

function Component:GetMaxBuffLevel(BuffType)
  local SeasonId = self:GetSeasonId()
  if not SeasonId or not BuffType then
    return 0
  end
  local MaxLevel = 0
  for _, BuffUpdate in pairs(DataMgr.DNASeasonQuestBuffUpdate or {}) do
    if BuffUpdate.DNASeasonId == SeasonId and BuffUpdate.DNASeasonBuffType == BuffType then
      local BuffLevel = BuffUpdate.DNASeasonBuffLevel or 0
      if MaxLevel < BuffLevel then
        MaxLevel = BuffLevel
      end
    end
  end
  return MaxLevel
end

function Component:GetNextBuffUpdate(BuffType)
  return self:GetBuffUpdateByLevel(BuffType, self:GetBuffLevel(BuffType) + 1)
end

function Component:IsBuffTypeConfigured(BuffType)
  if self:GetBuffLevel(BuffType) > 0 then
    return true
  end
  return self:GetBuffUpdateByLevel(BuffType, 1) ~= nil
end

function Component:IsBuffMaxLevel(BuffType)
  if self:GetBuffLevel(BuffType) <= 0 then
    return false
  end
  return self:GetNextBuffUpdate(BuffType) == nil
end

function Component:GetNextBuffCost(BuffType)
  local Cost = {}
  local BuffUpdate = self:GetNextBuffUpdate(BuffType)
  if not BuffUpdate then
    return Cost
  end
  local ResourceIds = BuffUpdate.ResourceId or {}
  local ResourceNums = BuffUpdate.ResourceNum or {}
  for Index, ResourceId in pairs(ResourceIds) do
    local ResourceNum = ResourceNums[Index]
    if ResourceId and ResourceNum and ResourceNum > 0 then
      Cost[ResourceId] = (Cost[ResourceId] or 0) + ResourceNum
    end
  end
  return Cost
end

function Component:IsBuffUpgradeResourceId(ResourceId)
  if not ResourceId then
    return false
  end
  self:RefreshCurrentSeason()
  if not self:IsEventOpen() then
    return false
  end
  for _, BuffTypeInfo in ipairs(self:GetBuffTypeList()) do
    local Cost = self:GetNextBuffCost(BuffTypeInfo.BuffType)
    if Cost[ResourceId] then
      return true
    end
  end
  return false
end

function Component:GetResourceCount(ResourceId)
  local Avatar = self:GetAvatar()
  if not Avatar or not ResourceId then
    return 0
  end
  return Avatar:GetResourceNum(ResourceId) or 0
end

function Component:IsNextBuffCostEnough(BuffType)
  local Avatar = self:GetAvatar()
  if not Avatar then
    return false
  end
  local Cost = self:GetNextBuffCost(BuffType)
  if not next(Cost) then
    return false
  end
  return Avatar:CheckEnough(Cost) == true
end

function Component:HasBuffCanUpgrade()
  self:RefreshCurrentSeason()
  if not self:IsEventOpen() then
    return false
  end
  for _, BuffTypeInfo in ipairs(self:GetBuffTypeList()) do
    if self:IsNextBuffCostEnough(BuffTypeInfo.BuffType) then
      return true
    end
  end
  return false
end

function Component:GetBuffDropBonusRate(BuffType)
  local BuffLevel = self:GetBuffLevel(BuffType)
  if BuffLevel <= 0 then
    return 0
  end
  local BuffUpdate = self:GetBuffUpdateByLevel(BuffType, BuffLevel)
  if not BuffUpdate then
    return 0
  end
  return BuffUpdate.DNASeasonDropBonusRate or 0
end

function Component:GetTotalDropBonusRate()
  local TotalRate = 0
  for _, BuffTypeInfo in ipairs(self:GetBuffTypeList()) do
    TotalRate = TotalRate + self:GetBuffDropBonusRate(BuffTypeInfo.BuffType)
  end
  return TotalRate
end

function Component:ConvertRateToPercent(Rate)
  return (Rate or 0) * 100 / DNASeasonQuestCommon.DropBonusRateBase
end

return Component

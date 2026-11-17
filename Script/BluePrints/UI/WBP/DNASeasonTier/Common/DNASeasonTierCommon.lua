local ConditionUtils = require("BluePrints.Common.ConditionUtils")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local pairs = _ENV.pairs
local M = {}
M.UIName = "DNASeasonTier"

function M.GetTierConfig(TierId)
  if not TierId then
    return nil
  end
  return DataMgr.DNASeasonTier and DataMgr.DNASeasonTier[TierId] or nil
end

function M.GetTierDisplayName(TierId)
  return DNASeasonUtils.GetTierDisplayName(TierId)
end

M.TierLevelMax = 4

function M.GetTierLevel(TierId)
  if not TierId then
    return nil
  end
  local TierConfig = M.GetTierConfig(TierId)
  local TierLevel = type(TierConfig) == "table" and TierConfig.TierLevel or nil
  if type(TierLevel) ~= "number" or TierLevel < 1 then
    return 1
  end
  if TierLevel > M.TierLevelMax then
    return M.TierLevelMax
  end
  return TierLevel
end

function M.GetTierIdList()
  local TierIdList = {}
  local Source = DataMgr.DNASeasonTier or {}
  for TierId, TierConfig in pairs(Source) do
    if type(TierId) == "number" and type(TierConfig) == "table" then
      TierIdList[#TierIdList + 1] = TierId
    end
  end
  table.sort(TierIdList, function(Left, Right)
    return Left < Right
  end)
  return TierIdList
end

function M.IsTierLocked(TierId)
  local TierConfig = M.GetTierConfig(TierId)
  if type(TierConfig) ~= "table" then
    return true
  end
  local Avatar = GWorld and GWorld:GetAvatar() or nil
  return not ConditionUtils.CheckCondition(Avatar, TierConfig.UnlockCondition)
end

M.TierIconObjectPath = "/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_TierIcon_N%d.T_Season_TierIcon_N%d"
M.StarIconObjectPath = "/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_Tier_Star_N%d.T_Season_Tier_Star_N%d"
M.StarFromTierLevel = 2

function M.GetTierIconObjectPath(TierLevel)
  if type(TierLevel) ~= "number" or TierLevel < 1 or TierLevel > M.TierLevelMax then
    return nil
  end
  return string.format(M.TierIconObjectPath, TierLevel, TierLevel)
end

function M.GetStarIconObjectPath(TierLevel)
  if type(TierLevel) ~= "number" or TierLevel < M.StarFromTierLevel or TierLevel > M.TierLevelMax then
    return nil
  end
  return string.format(M.StarIconObjectPath, TierLevel, TierLevel)
end

function M.GetSeasonId(Avatar)
  if not Avatar then
    return nil
  end
  local SeasonId = Avatar.DNASeasonSeasonId
  if type(SeasonId) ~= "number" or SeasonId <= 0 then
    return nil
  end
  return SeasonId
end

return M

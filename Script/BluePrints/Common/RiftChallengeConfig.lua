local CommonConst = require("CommonConst")
local ChallengeType = CommonConst.DNARiftChallengeType
local ChallengeState = CommonConst.DNARiftChallengeState
local RiftChallengeConfig = {}

local function Log(...)
  if DebugPrint then
    DebugPrint(...)
  end
end

function RiftChallengeConfig.Parse(FloorConf)
  local Result = {}
  if not FloorConf then
    return Result
  end
  local ChallengeIds = FloorConf.ChallengeId
  if type(ChallengeIds) ~= "table" or #ChallengeIds <= 0 then
    return Result
  end
  local FloorId = FloorConf.FloorId or FloorConf.Id
  for _, ChallengeId in ipairs(ChallengeIds) do
    local Conf = DataMgr.RiftChallenge[ChallengeId]
    if not Conf then
      Log("RiftChallengeConfig: RiftChallenge 缺行", FloorId, ChallengeId)
    elseif Conf.ChallengeType == ChallengeType.Season then
      Log("RiftChallengeConfig: 赛季试炼暂未实现，跳过", FloorId, ChallengeId)
    elseif Conf.ChallengeType ~= ChallengeType.Survival and Conf.ChallengeType ~= ChallengeType.Speed then
      Log("RiftChallengeConfig: 未知试炼类型，跳过", FloorId, ChallengeId, Conf.ChallengeType)
    else
      Result[#Result + 1] = {
        ChallengeId = ChallengeId,
        ChallengeType = Conf.ChallengeType,
        Param = Conf.Param1 or 0,
        DropBonusId = Conf.DropBonusId,
        DropBonusRate = Conf.DropBonusRate
      }
    end
  end
  return Result
end

function RiftChallengeConfig.GetChallengeIds(FloorConf)
  local Ids = {}
  for _, Challenge in ipairs(RiftChallengeConfig.Parse(FloorConf)) do
    Ids[#Ids + 1] = Challenge.ChallengeId
  end
  return Ids
end

function RiftChallengeConfig.Judge(Challenge, Conditions)
  Conditions = Conditions or {}
  if Challenge.ChallengeType == ChallengeType.Speed then
    local PassedTime = Conditions.PassedTime
    if PassedTime and PassedTime > (Challenge.Param or 0) then
      return ChallengeState.Failed
    end
  elseif Challenge.ChallengeType == ChallengeType.Survival and (Conditions.DeathCount or 0) > (Challenge.Param or 0) then
    return ChallengeState.Failed
  end
  if Conditions.BossDead then
    return ChallengeState.Success
  end
  return ChallengeState.Pending
end

return RiftChallengeConfig

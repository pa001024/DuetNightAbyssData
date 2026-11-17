local CommonConst = require("CommonConst")
local DataUtils = {}

function DataUtils.IsSeasonDeputeDungeon(DungeonId)
  if nil == DungeonId then
    return false
  end
  local Commissions = DataMgr.DNASeasonCommissions
  return nil ~= Commissions and nil ~= Commissions[DungeonId]
end

function DataUtils.IsSeasonDungeon(DungeonId)
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  return nil ~= DungeonInfo and (DungeonInfo.DungeonType == CommonConst.DungeonType.Rift or DungeonInfo.DungeonType == CommonConst.DungeonType.NestBoss or DataUtils.IsSeasonDeputeDungeon(DungeonId))
end

function DataUtils.GetSeasonDungeonRuleConfig(DungeonId, RuleId, TierId)
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  if not DungeonInfo then
    return nil
  end
  local Rule = {}
  if nil ~= RuleId and 0 ~= RuleId then
    local Rules = DataMgr.CommissionsTierRule[RuleId]
    Rule = Rules and Rules[TierId]
    if not Rule then
      return nil
    end
  end
  return {
    DungeonReward = Rule.DungeonReward,
    DungeonRewardView = Rule.DungeonRewardView,
    DropReward = Rule.DropReward,
    BoxReward = Rule.BoxReward
  }
end

return DataUtils

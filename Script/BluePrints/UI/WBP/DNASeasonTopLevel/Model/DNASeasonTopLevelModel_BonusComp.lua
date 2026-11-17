local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local Data = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelData")
local Component = {}

function Component:GetBonusSections()
  local State, Config, Index, Reason = self:GetContext()
  local Result = {
    bReady = nil == Reason,
    Reason = Reason,
    Sections = {}
  }
  if Reason then
    return Result
  end
  for _, StageId in ipairs(Index.StageIds) do
    local Section = {
      StageId = StageId,
      Nodes = {}
    }
    for _, NodeId in ipairs(Index.ByStage[StageId]) do
      local Info = self:GetTalentInfo(NodeId)
      if not Info.bReady then
        Result.bReady, Result.Reason = false, Info.Reason
      elseif Info.bActivated then
        local Bonuses, BonusReason = Data.ReadBonusInfo(self:GetAvatar(), State, Config, NodeId)
        table.insert(Section.Nodes, {
          NodeId = NodeId,
          Kind = Info.Config.Kind,
          Level = Info.Level,
          Bonuses = Bonuses,
          bReady = nil ~= Bonuses,
          Reason = BonusReason
        })
        if nil == Bonuses then
          Result.bReady = false
          Result.Reason = BonusReason or Common.Reason.BonusContractPending
        end
      end
    end
    table.sort(Section.Nodes, function(A, B)
      local Left, Right = Common.NodeSortWeight[A.Kind], Common.NodeSortWeight[B.Kind]
      if Left ~= Right then
        return Left > Right
      end
      return A.NodeId < B.NodeId
    end)
    table.insert(Result.Sections, Section)
  end
  local Harmony, HarmonyReason = Data.ReadHarmonyInfo(self:GetAvatar(), State, Config)
  Result.Harmony = Harmony
  if nil == Harmony then
    Result.bReady = false
    Result.Reason = HarmonyReason or Common.Reason.BonusContractPending
  end
  return Result
end

return Component

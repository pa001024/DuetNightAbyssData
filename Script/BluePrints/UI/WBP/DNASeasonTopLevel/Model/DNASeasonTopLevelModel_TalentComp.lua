local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local Component = {}

local function ReadLevel(State, NodeId)
  local Level = State.TalentLevels[NodeId]
  if nil == Level then
    return 0
  end
  return Level
end

local function PreviousStageReason(State, Config, Index, StageId)
  if 1 == StageId then
    return nil
  end
  local Ids = Index.ByStage[StageId - 1]
  if not Ids or 0 == #Ids then
    return Common.Reason.InvalidConfig
  end
  for _, Id in ipairs(Ids) do
    local Level = ReadLevel(State, Id)
    if not Common.IsNonNegativeInteger(Level) or Level > Config.Talents[Id].MaxLevel then
      return Common.Reason.TalentStateMissing
    end
    if 0 == Level then
      return Common.Reason.PreviousStageIncomplete
    end
  end
end

function Component:GetTalentOperationRule(bAdvanced, CurrentLevel, ConfigMaxLevel)
  if type(bAdvanced) ~= "boolean" or type(CurrentLevel) ~= "number" or 0 ~= CurrentLevel % 1 or CurrentLevel < 0 then
    return nil, Common.Reason.InvalidTalentState
  end
  local MaxLevel = ConfigMaxLevel or bAdvanced and Common.AdvancedMaxLevel or 1
  if CurrentLevel > MaxLevel then
    return nil, Common.Reason.InvalidTalentState
  end
  if CurrentLevel == MaxLevel then
    return nil, Common.Reason.MaxLevel
  end
  if 0 == CurrentLevel then
    return {
      Operation = Common.Operation.Activate,
      TargetLevel = 1
    }
  end
  local TargetLevel = CurrentLevel + 1
  return {
    Operation = Common.Operation.Upgrade,
    TargetLevel = TargetLevel
  }
end

function Component:BuildTalentIndex(Config)
  if type(Config.Stages) ~= "table" or "table" ~= type(Config.Talents) then
    return nil, Common.Reason.InvalidConfig
  end
  local Index = {
    StageIds = {},
    ByStage = {},
    Parents = {}
  }
  local Degree, Children, NodeCount = {}, {}, 0
  for Id, Stage in pairs(Config.Stages) do
    if not Common.IsNonNegativeInteger(Id) or 0 == Id or type(Stage) ~= "table" or Stage.StageId ~= Id then
      return nil, Common.Reason.InvalidConfig
    end
    table.insert(Index.StageIds, Id)
    Index.ByStage[Id] = {}
  end
  for Id, Node in pairs(Config.Talents) do
    if not (Common.IsNonNegativeInteger(Id) and 0 ~= Id and type(Node) == "table" and Node.NodeId == Id and Index.ByStage[Node.StageId] and Common.NodeSortWeight[Node.Kind]) or "table" ~= type(Node.NextNodeIds) then
      return nil, Common.Reason.InvalidConfig
    end
    if not Common.IsNonNegativeInteger(Node.MaxLevel) or 0 == Node.MaxLevel or Node.Kind ~= Common.NodeKind.Advanced and 1 ~= Node.MaxLevel then
      return nil, Common.Reason.InvalidConfig
    end
    table.insert(Index.ByStage[Node.StageId], Id)
    Index.Parents[Id], Children[Id], Degree[Id] = {}, {}, 0
    NodeCount = NodeCount + 1
  end
  for Id, Node in pairs(Config.Talents) do
    local Seen, Count = {}, 0
    for Position, ChildId in pairs(Node.NextNodeIds) do
      if not (Common.IsNonNegativeInteger(Position) and not (Position < 1) and not (Position > #Node.NextNodeIds) and Config.Talents[ChildId]) or Seen[ChildId] then
        return nil, Common.Reason.InvalidConfig
      end
      Count = Count + 1
      Seen[ChildId] = true
      table.insert(Children[Id], ChildId)
      table.insert(Index.Parents[ChildId], Id)
      Degree[ChildId] = Degree[ChildId] + 1
    end
    if Count ~= #Node.NextNodeIds then
      return nil, Common.Reason.InvalidConfig
    end
  end
  local Queue, Visited = {}, 0
  for Id, Value in pairs(Degree) do
    if 0 == Value then
      table.insert(Queue, Id)
    end
  end
  local Cursor = 1
  while Cursor <= #Queue do
    local Id = Queue[Cursor]
    Cursor, Visited = Cursor + 1, Visited + 1
    for _, ChildId in ipairs(Children[Id]) do
      Degree[ChildId] = Degree[ChildId] - 1
      if 0 == Degree[ChildId] then
        table.insert(Queue, ChildId)
      end
    end
  end
  if Visited ~= NodeCount then
    return nil, Common.Reason.InvalidConfig
  end
  table.sort(Index.StageIds)
  for _, Ids in pairs(Index.ByStage) do
    table.sort(Ids)
  end
  for _, Ids in pairs(Index.Parents) do
    table.sort(Ids)
  end
  return Index
end

function Component:GetStageInfo(StageId)
  local State, Config, Index, Reason = self:GetContext()
  if Reason then
    return {
      bReady = false,
      Reason = Reason,
      StageId = StageId
    }
  end
  local Ids = Index.ByStage[StageId]
  if not Ids then
    return {
      bReady = false,
      Reason = Common.Reason.UnknownStage,
      StageId = StageId
    }
  end
  local ActiveCount, bComplete = 0, true
  for _, Id in ipairs(Ids) do
    local Level = ReadLevel(State, Id)
    local MaxLevel = Config.Talents[Id].MaxLevel
    if not Common.IsNonNegativeInteger(Level) or Level > MaxLevel then
      bComplete = false
    elseif Level > 0 then
      ActiveCount = ActiveCount + 1
    end
  end
  local Access, AccessReason
  if not Common.IsNonNegativeInteger(State.StageId) or 0 == State.StageId then
    AccessReason = Common.Reason.StageContractPending
  elseif StageId > State.StageId then
    Access, AccessReason = false, Common.Reason.StageLocked
  else
    AccessReason = PreviousStageReason(State, Config, Index, StageId)
    Access = nil == AccessReason
  end
  return {
    bReady = bComplete,
    Reason = not bComplete and Common.Reason.TalentStateMissing or nil,
    StageId = StageId,
    Config = Config.Stages[StageId],
    NodeIds = {
      table.unpack(Ids)
    },
    TotalCount = #Ids,
    ActiveCount = bComplete and ActiveCount or nil,
    bCanEnter = Access,
    AccessReason = AccessReason
  }
end

function Component:GetTalentInfo(NodeId)
  local State, Config, Index, Reason = self:GetContext()
  if Reason then
    return {
      bReady = false,
      Reason = Reason,
      NodeId = NodeId
    }
  end
  local Node = Config.Talents[NodeId]
  if not Node then
    return {
      bReady = false,
      Reason = Common.Reason.UnknownNode,
      NodeId = NodeId
    }
  end
  local Level = ReadLevel(State, NodeId)
  local bAdvanced = Node.Kind == Common.NodeKind.Advanced
  local MaxLevel = Node.MaxLevel
  if not Common.IsNonNegativeInteger(Level) or Level > MaxLevel then
    return {
      bReady = false,
      Reason = Common.Reason.TalentStateMissing,
      NodeId = NodeId,
      Config = Node
    }
  end
  local Rule, RuleReason = self:GetTalentOperationRule(bAdvanced, Level, MaxLevel)
  if Rule then
    local Costs = Config.UpgradeCosts and Config.UpgradeCosts[NodeId]
    local Cost
    if Rule.Operation == Common.Operation.Activate then
      Cost = Node.ActivationCost
    else
      Cost = Costs and Costs[Rule.TargetLevel]
    end
    Rule.MaterialType = Cost and Cost.MaterialType
  end
  return {
    bReady = true,
    SeasonId = State.SeasonId,
    NodeId = NodeId,
    Config = Node,
    Level = Level,
    bActivated = Level > 0,
    MaxLevel = MaxLevel,
    Rule = Rule,
    RuleReason = RuleReason,
    ParentIds = {
      table.unpack(Index.Parents[NodeId])
    }
  }
end

function Component:CheckTalentOperation(NodeId, Operation, ResourceInfo)
  local Info = self:GetTalentInfo(NodeId)
  local Result = {
    bAllowed = false,
    NodeId = NodeId,
    Operation = Operation,
    Reasons = {}
  }
  
  local function Block(Reason)
    for _, Existing in ipairs(Result.Reasons) do
      if Existing == Reason then
        return
      end
    end
    table.insert(Result.Reasons, Reason)
  end
  
  if not Info.bReady then
    Result.Reason = Info.Reason
    Block(Info.Reason)
    return Result
  end
  Result.SeasonId, Result.CurrentLevel = Info.SeasonId, Info.Level
  if Info.SeasonId == nil then
    Block(Common.Reason.StateContractPending)
  end
  if not Info.Rule then
    Result.Reason = Info.RuleReason
    Block(Info.RuleReason)
    return Result
  end
  if Operation ~= Info.Rule.Operation then
    Result.Reason = Common.Reason.InvalidOperation
    Block(Result.Reason)
    return Result
  end
  Result.TargetLevel, Result.MaterialType = Info.Rule.TargetLevel, Info.Rule.MaterialType
  local State, Config, Index = self:GetContext()
  if not Common.IsNonNegativeInteger(State.StageId) or 0 == State.StageId then
    Block(Common.Reason.StageContractPending)
  elseif Info.Config.StageId > State.StageId then
    Block(Common.Reason.StageLocked)
  end
  if Operation == Common.Operation.Activate then
    local PreviousReason = PreviousStageReason(State, Config, Index, Info.Config.StageId)
    if PreviousReason then
      Block(PreviousReason)
    end
    for _, ParentId in ipairs(Info.ParentIds) do
      local Parent = self:GetTalentInfo(ParentId)
      if not Parent.bReady then
        Block(Common.Reason.TalentStateMissing)
      elseif not Parent.bActivated then
        Block(Common.Reason.PrerequisiteLocked)
      end
    end
    local Cost = Info.Config.ActivationCost
    if Cost and Cost.MaterialType == Result.MaterialType and Common.IsNonNegativeInteger(Cost.Count) and Cost.Count > 0 then
      Result.CostCount = Cost.Count
    else
      Block(Common.Reason.CostConfigMissing)
    end
  else
    local Rows = Config.UpgradeCosts and Config.UpgradeCosts[NodeId]
    local Cost = Rows and Rows[Result.TargetLevel]
    if Cost and Cost.MaterialType == Result.MaterialType and Common.IsNonNegativeInteger(Cost.Count) and Cost.Count > 0 then
      Result.CostCount = Cost.Count
    else
      Block(Common.Reason.CostConfigMissing)
    end
  end
  if nil ~= Result.MaterialType then
    local Resources = ResourceInfo or self:GetResourceInfo()
    local Resource = Resources.ByType[Result.MaterialType]
    if not Resource or not Resource.bReady then
      Block(Common.Reason.ResourceContractPending)
    elseif Result.CostCount and Resource.Count < Result.CostCount then
      Block(Common.Reason.InsufficientMaterials)
    end
  end
  Result.bAllowed = 0 == #Result.Reasons
  Result.Reason = 1 == #Result.Reasons and Result.Reasons[1] or not Result.bAllowed and Common.Reason.OperationBlocked or nil
  return Result
end

function Component:GetTreeInfo(StageId)
  local State, Config, Index, Reason = self:GetContext()
  local Result = {
    bReady = false,
    Reason = Reason,
    SeasonId = State and State.SeasonId,
    StageId = StageId,
    Nodes = {},
    Edges = {}
  }
  if Reason then
    return Result
  end
  local Ids = Index.ByStage[StageId]
  if not Ids then
    Result.Reason = Common.Reason.UnknownStage
    return Result
  end
  
  local function Finite(Value)
    return type(Value) == "number" and Value == Value and math.abs(Value) < math.huge
  end
  
  local bCanEnter = self:GetStageInfo(StageId).bCanEnter == true
  local Resources = self:GetResourceInfo()
  for _, NodeId in ipairs(Ids) do
    local Info = self:GetTalentInfo(NodeId)
    local Layout = Config.Talents[NodeId].UI
    if not (Info.bReady and type(Layout) == "table" and Finite(Layout.X) and Finite(Layout.Y)) or Layout.Style ~= "L" and Layout.Style ~= "S" then
      Result.Nodes, Result.Edges = {}, {}
      Result.Reason = Info.Reason or Common.Reason.LayoutUnavailable
      return Result
    end
    local Check = bCanEnter and Info.Rule and self:CheckTalentOperation(NodeId, Info.Rule.Operation, Resources)
    local bAllowed = Check and true == Check.bAllowed
    table.insert(Result.Nodes, {
      NodeId = NodeId,
      X = Layout.X,
      Y = Layout.Y,
      Style = Layout.Style,
      Icon = Layout.Icon,
      bActivated = Info.bActivated,
      Level = Info.Level,
      MaxLevel = Info.MaxLevel,
      BlockReasons = Check and Check.Reasons or {},
      bCanActivate = bAllowed and Info.Rule.Operation == Common.Operation.Activate or false,
      bCanUpgrade = bAllowed and Info.Rule.Operation == Common.Operation.Upgrade or false
    })
    for _, NextId in ipairs(Config.Talents[NodeId].NextNodeIds) do
      if Config.Talents[NextId].StageId == StageId then
        local NextInfo = self:GetTalentInfo(NextId)
        local Points = Layout.Connections and Layout.Connections[NextId]
        table.insert(Result.Edges, {
          FromId = NodeId,
          ToId = NextId,
          FromPoint = Points and Points.FromPoint,
          ToPoint = Points and Points.ToPoint,
          bActivated = Info.bActivated and NextInfo.bReady and NextInfo.bActivated
        })
      end
    end
  end
  Result.bReady, Result.Reason = true, nil
  return Result
end

function Component:GetTalentReminders()
  local Stages = self:GetStageList()
  local Result = {
    bReady = Stages.bReady and Stages.SeasonId ~= nil,
    SeasonId = Stages.SeasonId,
    Reason = Stages.Reason,
    NodeIds = {},
    Count = 0
  }
  if not Result.bReady then
    return Result
  end
  for _, Stage in ipairs(Stages.Items) do
    if Stage.bCanEnter == true then
      local Tree = self:GetTreeInfo(Stage.StageId)
      if Tree.bReady then
        for _, Node in ipairs(Tree.Nodes) do
          if Node.bCanActivate then
            Result.NodeIds[Node.NodeId] = true
            Result.Count = Result.Count + 1
          end
        end
      end
    end
  end
  return Result
end

return Component

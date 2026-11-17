require("DataMgr")

local function GetReviewDataList()
  local ReviewDataList = {}
  for _, ReviewData in pairs(DataMgr.QuestReview or {}) do
    if ReviewData then
      table.insert(ReviewDataList, ReviewData)
    end
  end
  table.sort(ReviewDataList, function(A, B)
    return A.QuestReviewId < B.QuestReviewId
  end)
  return ReviewDataList
end

local function GetNextQuestIds(STLQuest)
  local NextIds = STLQuest.nextQuestIds
  if nil ~= NextIds then
    local Ids = {}
    for _, NextId in pairs(NextIds) do
      table.insert(Ids, NextId)
    end
    return Ids
  end
  if STLQuest.nextQuestId then
    return {
      STLQuest.nextQuestId
    }
  end
  return {}
end

local function GetNextBacktrackQuestIds(QuestId, STLQuests)
  local ReachedIds = {}
  local Visited = {}
  
  local function Visit(Id)
    if Visited[Id] then
      return
    end
    Visited[Id] = true
    local STLQuest = STLQuests[Id]
    if not STLQuest then
      return
    end
    if STLQuest.IsBacktrack then
      ReachedIds[Id] = true
      return
    end
    for _, NextId in ipairs(GetNextQuestIds(STLQuest)) do
      Visit(NextId)
    end
  end
  
  local StartQuest = STLQuests[QuestId]
  if StartQuest then
    for _, NextId in ipairs(GetNextQuestIds(StartQuest)) do
      Visit(NextId)
    end
  end
  local QuestIds = {}
  for Id in pairs(ReachedIds) do
    table.insert(QuestIds, Id)
  end
  table.sort(QuestIds)
  return QuestIds
end

local function GetChainQuestState(QuestChainId)
  local Avatar = GWorld:GetAvatar()
  local QuestChains = Avatar and Avatar.QuestChains
  return QuestChains and QuestChains[QuestChainId] or nil
end

local function GetBacktrackData(QuestChainId)
  local Avatar = GWorld:GetAvatar()
  local QuestBacktracks = Avatar and Avatar.QuestBacktracks
  return QuestBacktracks and QuestBacktracks[QuestChainId] or nil
end

local function GetBacktrackNode(BacktrackData, QuestId)
  local Nodes = BacktrackData and BacktrackData.Nodes
  if not Nodes then
    return nil
  end
  if Nodes.Get then
    return Nodes:Get(QuestId)
  end
  return Nodes[QuestId]
end

local function IsQuestComplete(QuestChain, QuestId)
  local CompleteList = QuestChain and QuestChain.CompleteQuestId
  if not CompleteList or not CompleteList.HasValue then
    return false
  end
  return CompleteList:HasValue(QuestId) == true
end

local function HasFinishedEver(BacktrackNode, QuestChain, QuestId)
  if BacktrackNode then
    return BacktrackNode.IsFinished == true
  end
  return IsQuestComplete(QuestChain, QuestId)
end

local function HasRewardClaimed(BacktrackData, BacktrackNode, EndType, bEverFinished)
  if bEverFinished then
    return true
  end
  if BacktrackNode and BacktrackNode.FalseEndClaimReward == true and EndType == CommonConst.QuestEndType.False then
    return true
  end
  if BacktrackData and true == BacktrackData.IsFinishTrueEnd and EndType == CommonConst.QuestEndType.True then
    return true
  end
  return false
end

local function GetNodeProgress(QuestChain, BacktrackNode, QuestId)
  local bComplete = IsQuestComplete(QuestChain, QuestId)
  local bDoing = nil ~= QuestChain and QuestChain.DoingQuestId == QuestId and QuestChain.State ~= CommonConst.QuestChainState.finish
  local bUnlocked = BacktrackNode and BacktrackNode.IsUnlock == true or bComplete or bDoing
  local bFinished = BacktrackNode and true == BacktrackNode.IsFinished or bComplete
  local Progress = CommonConst.QuestBacktrackNodeProgress.Locked
  if bFinished then
    Progress = CommonConst.QuestBacktrackNodeProgress.Finished
  elseif bUnlocked then
    Progress = CommonConst.QuestBacktrackNodeProgress.Unlocked
  end
  local NodeState = CommonConst.QuestBacktrackNodeState.NoneStart
  if bComplete then
    NodeState = CommonConst.QuestBacktrackNodeState.Finish
  elseif bDoing then
    NodeState = CommonConst.QuestBacktrackNodeState.Doing
  end
  return Progress, NodeState
end

local function GetChainState(QuestChain)
  if not QuestChain then
    return CommonConst.QuestBacktrackState.NoneStart
  end
  if QuestChain.State == CommonConst.QuestChainState.finish then
    return CommonConst.QuestBacktrackState.Finish
  end
  if QuestChain.State == CommonConst.QuestChainState.doing then
    return CommonConst.QuestBacktrackState.Doing
  end
  return CommonConst.QuestBacktrackState.NoneStart
end

local function BuildNode(QuestId, STLQuest, STLQuests, QuestChain, BacktrackData)
  local EndingId = STLQuest.EndingId
  if 0 == EndingId then
    EndingId = nil
  end
  local EndRow = EndingId and DataMgr.QuestEnd[EndingId] or nil
  local EndType = EndRow and EndRow.EndType or nil
  local RewardIds = {}
  local EndRewardId = EndRow and EndRow.EndRewardId
  if EndRewardId and 0 ~= EndRewardId then
    RewardIds[1] = EndRewardId
  end
  local BacktrackNode = GetBacktrackNode(BacktrackData, QuestId)
  local bEverFinished = HasFinishedEver(BacktrackNode, QuestChain, QuestId) or IsQuestComplete(QuestChain, QuestId)
  local Progress, NodeState = GetNodeProgress(QuestChain, BacktrackNode, QuestId)
  return {
    QuestId = QuestId,
    State = NodeState,
    Progress = Progress,
    bEverFinished = bEverFinished,
    bRewardClaimed = HasRewardClaimed(BacktrackData, BacktrackNode, EndType, bEverFinished),
    NameText = STLQuest.BacktrackName,
    DescText = STLQuest.BacktrackDescription,
    IconPath = STLQuest.BacktrackImageFilePath,
    DetailText = STLQuest.QuestDeatil,
    EndingId = EndingId,
    EndType = EndType,
    EndTitle = EndRow and EndRow.EndTitle or nil,
    RewardIds = RewardIds,
    NextQuestIds = GetNextBacktrackQuestIds(QuestId, STLQuests)
  }
end

local function BuildNodes(QuestChainId, QuestChain, BacktrackData)
  local STLChain = DataMgr.STLExportQuestChain[QuestChainId]
  local STLQuests = STLChain and STLChain.Quests or {}
  local Nodes = {}
  for QuestId, STLQuest in pairs(STLQuests) do
    if STLQuest.IsBacktrack then
      table.insert(Nodes, BuildNode(QuestId, STLQuest, STLQuests, QuestChain, BacktrackData))
    end
  end
  table.sort(Nodes, function(A, B)
    return A.QuestId < B.QuestId
  end)
  return Nodes
end

local function BuildLines(Nodes)
  local NodeById = {}
  for _, Node in ipairs(Nodes) do
    NodeById[Node.QuestId] = Node
  end
  local Lines = {}
  for _, Node in ipairs(Nodes) do
    for _, NextId in ipairs(Node.NextQuestIds or {}) do
      local Child = NodeById[NextId]
      if Child then
        table.insert(Lines, {
          FromId = Node.QuestId,
          ToId = NextId,
          From = Node,
          To = Child,
          IsUnlock = Child.Progress ~= CommonConst.QuestBacktrackNodeProgress.Locked
        })
      end
    end
  end
  return Lines
end

local function HasChainTrueEnd(Nodes)
  for _, Node in ipairs(Nodes) do
    if Node.EndType == CommonConst.QuestEndType.True and Node.bEverFinished == true then
      return true
    end
  end
  return false
end

local function BuildChain(QuestChainId)
  local QuestChain = GetChainQuestState(QuestChainId)
  local BacktrackData = GetBacktrackData(QuestChainId)
  local Nodes = BuildNodes(QuestChainId, QuestChain, BacktrackData)
  return {
    QuestChainId = QuestChainId,
    State = GetChainState(QuestChain),
    bFinishedTrueEnd = HasChainTrueEnd(Nodes),
    Nodes = Nodes,
    Lines = BuildLines(Nodes)
  }
end

local function BuildChains(ReviewData)
  local Chains = {}
  for _, QuestChainId in ipairs(ReviewData.QuestchainId or {}) do
    table.insert(Chains, BuildChain(QuestChainId))
  end
  return Chains
end

local function CountEndings(Chains)
  local TotalEndingCount, FinishedEndingCount = 0, 0
  for _, Chain in ipairs(Chains) do
    for _, Node in ipairs(Chain.Nodes) do
      if Node.EndingId ~= nil then
        TotalEndingCount = TotalEndingCount + 1
        if Node.bEverFinished then
          FinishedEndingCount = FinishedEndingCount + 1
        end
      end
    end
  end
  return TotalEndingCount, FinishedEndingCount
end

local function CountTrueEndChains(Chains)
  local FinishedTrueEndChainCount = 0
  for _, Chain in ipairs(Chains) do
    if Chain.bFinishedTrueEnd then
      FinishedTrueEndChainCount = FinishedTrueEndChainCount + 1
    end
  end
  return #Chains, FinishedTrueEndChainCount
end

local M = {}

function M:GetQuestReviewData()
  local QuestReviews = {}
  for _, ReviewData in ipairs(GetReviewDataList()) do
    local Chains = BuildChains(ReviewData)
    local TotalEndingCount, FinishedEndingCount = CountEndings(Chains)
    local TotalChainCount, FinishedTrueEndChainCount = CountTrueEndChains(Chains)
    table.insert(QuestReviews, {
      QuestReviewId = ReviewData.QuestReviewId,
      NameText = ReviewData.CantoName,
      DescText = ReviewData.QuestReviewName,
      IconPath = ReviewData.IconPath,
      BackgroundPath = ReviewData.BackgroundPath,
      FinishedEndingCount = FinishedEndingCount,
      TotalEndingCount = TotalEndingCount,
      FinishedTrueEndChainCount = FinishedTrueEndChainCount,
      TotalChainCount = TotalChainCount,
      Chains = Chains
    })
  end
  return QuestReviews
end

function M:FindChapterByQuestId(QuestReviews, QuestId)
  local Target = tonumber(QuestId) or QuestId
  if not Target then
    return nil
  end
  for _, Chapter in ipairs(QuestReviews or {}) do
    for _, Chain in ipairs(Chapter.Chains or {}) do
      for _, Node in ipairs(Chain.Nodes or {}) do
        if Node.QuestId == Target then
          return Chapter
        end
      end
    end
  end
  return nil
end

function M:IsNodeLocked(Node)
  return nil ~= Node and Node.Progress == CommonConst.QuestBacktrackNodeProgress.Locked
end

function M:BuildChainGraph(Nodes, Lines)
  local NodeById = {}
  for _, Node in ipairs(Nodes) do
    NodeById[Node.QuestId] = Node
  end
  local Children, Parents, Edges = {}, {}, {}
  local Seen = {}
  for _, Node in ipairs(Nodes) do
    Children[Node.QuestId] = Children[Node.QuestId] or {}
    Parents[Node.QuestId] = Parents[Node.QuestId] or {}
  end
  
  local function AddEdge(Node, Child, Line)
    if not (Node and Child) or Child == Node then
      return
    end
    if not Children[Node.QuestId] or not Parents[Child.QuestId] then
      return
    end
    local Key = tostring(Node.QuestId) .. ">" .. tostring(Child.QuestId)
    if Seen[Key] then
      return
    end
    Seen[Key] = true
    table.insert(Children[Node.QuestId], Child)
    table.insert(Parents[Child.QuestId], Node)
    table.insert(Edges, {
      From = Node,
      To = Child,
      Line = Line
    })
  end
  
  if Lines and #Lines > 0 then
    for _, Line in ipairs(Lines) do
      AddEdge(Line.From or NodeById[Line.FromId], Line.To or NodeById[Line.ToId], Line)
    end
  else
    for _, Node in ipairs(Nodes) do
      for _, NextId in ipairs(Node.NextQuestIds or {}) do
        AddEdge(Node, NodeById[NextId])
      end
    end
  end
  for _, List in pairs(Children) do
    table.sort(List, function(A, B)
      return A.QuestId < B.QuestId
    end)
  end
  for _, List in pairs(Parents) do
    table.sort(List, function(A, B)
      return A.QuestId < B.QuestId
    end)
  end
  table.sort(Edges, function(A, B)
    if A.From.QuestId ~= B.From.QuestId then
      return A.From.QuestId < B.From.QuestId
    end
    return A.To.QuestId < B.To.QuestId
  end)
  return NodeById, Children, Parents, Edges
end

function M:SnapshotChainBeforeRedo(Chain)
  if not Chain or not not Chain.PreRedoSnapshot then
    return
  end
  local Nodes = {}
  for _, Node in ipairs(Chain.Nodes or {}) do
    Nodes[Node.QuestId] = {
      State = Node.State,
      Progress = Node.Progress,
      EverFinished = Node.bEverFinished,
      RewardClaimed = Node.bRewardClaimed
    }
  end
  Chain.PreRedoSnapshot = {
    ChainState = Chain.State,
    Nodes = Nodes
  }
end

function M:RestoreChainSnapshot(Chain)
  local Snapshot = Chain and Chain.PreRedoSnapshot
  if not Snapshot then
    return false
  end
  for _, Node in ipairs(Chain.Nodes or {}) do
    local Saved = Snapshot.Nodes[Node.QuestId]
    if Saved then
      Node.State = Saved.State
      Node.Progress = Saved.Progress
      Node.bEverFinished = Saved.EverFinished
      Node.bRewardClaimed = Saved.RewardClaimed
    end
  end
  Chain.State = Snapshot.ChainState or CommonConst.QuestBacktrackState.Finish
  Chain.PreRedoSnapshot = nil
  return true
end

function M:MarkChainAfterRedo(Chain, Target)
  local Nodes = Chain and Chain.Nodes or {}
  if not Target or not Target.QuestId then
    return
  end
  if Chain and not Chain.PreRedoSnapshot then
    M:SnapshotChainBeforeRedo(Chain)
  end
  local NodeState = CommonConst.QuestBacktrackNodeState
  local NodeProgress = CommonConst.QuestBacktrackNodeProgress
  local _, Children, Parents = M:BuildChainGraph(Nodes, Chain and Chain.Lines)
  
  local function Collect(Adj)
    local Seen, Queue = {
      [Target.QuestId] = true
    }, {Target}
    local Head = 1
    while Head <= #Queue do
      local Cur = Queue[Head]
      Head = Head + 1
      for _, Next in ipairs(Adj[Cur.QuestId] or {}) do
        if not Seen[Next.QuestId] then
          Seen[Next.QuestId] = true
          table.insert(Queue, Next)
        end
      end
    end
    return Seen
  end
  
  local Descendants = Collect(Children)
  local Ancestors = Collect(Parents)
  local TargetId = Target.QuestId
  for _, Node in ipairs(Nodes) do
    if Node.QuestId == TargetId then
      Node.State = NodeState.Doing
    elseif Ancestors[Node.QuestId] then
      if not M:IsNodeLocked(Node) then
        Node.State = NodeState.Finish
        Node.Progress = NodeProgress.Finished
        Node.bEverFinished = true
        Node.bRewardClaimed = true
      end
    elseif Descendants[Node.QuestId] then
      Node.State = NodeState.NoneStart
    elseif Node.State == NodeState.Doing then
      Node.State = NodeState.Finish
      Node.Progress = NodeProgress.Finished
    end
  end
  if Chain then
    Chain.State = CommonConst.QuestBacktrackState.Doing
  end
end

function M:MarkChainAfterGiveUp(Chain)
  if not Chain then
    return
  end
  if M:RestoreChainSnapshot(Chain) then
    return
  end
  local NodeState = CommonConst.QuestBacktrackNodeState
  local NodeProgress = CommonConst.QuestBacktrackNodeProgress
  for _, Node in ipairs(Chain.Nodes or {}) do
    if not M:IsNodeLocked(Node) then
      Node.State = NodeState.Finish
      if Node.Progress == NodeProgress.Finished then
        Node.bEverFinished = true
        Node.bRewardClaimed = true
      end
    end
  end
  Chain.State = CommonConst.QuestBacktrackState.Finish
end

return M

local abs, max, min = math.abs, math.max, math.min
local ipairs, pairs, type = ipairs, pairs, _ENV.type
local M = {}

function M.Measure(Nodes)
  local MinX, MinY, MaxX, MaxY = 0, 0, 0, 0
  for Index, Node in ipairs(Nodes) do
    if 1 == Index then
      MinX, MaxX, MinY, MaxY = Node.X, Node.X, Node.Y, Node.Y
    end
    MinX, MaxX, MinY, MaxY = min(MinX, Node.X), max(MaxX, Node.X), min(MinY, Node.Y), max(MaxY, Node.Y)
  end
  return {
    X = 100 - MinX,
    Y = 100 - MinY,
    Width = MaxX - MinX + 200,
    Height = MaxY - MinY + 200
  }
end

function M.SameLayout(A, B, AssetsA, AssetsB)
  if not (A and B) or A.SeasonId ~= B.SeasonId or A.StageId ~= B.StageId or AssetsA ~= AssetsB or #A.Nodes ~= #B.Nodes or #A.Edges ~= #B.Edges then
    return false
  end
  for Index, Node in ipairs(A.Nodes) do
    local Other = B.Nodes[Index]
    if Node.NodeId ~= Other.NodeId or Node.X ~= Other.X or Node.Y ~= Other.Y or Node.Style ~= Other.Style then
      return false
    end
  end
  for Index, Edge in ipairs(A.Edges) do
    local Other = B.Edges[Index]
    if Edge.FromId ~= Other.FromId or Edge.ToId ~= Other.ToId or Edge.FromPoint ~= Other.FromPoint or Edge.ToPoint ~= Other.ToPoint then
      return false
    end
  end
  return true
end

function M.FindNeighbor(Nodes, SelectedId, DX, DY)
  local Current
  for _, Node in ipairs(Nodes) do
    if Node.NodeId == SelectedId then
      Current = Node
      break
    end
  end
  if not Current then
    return nil
  end
  local BestId, BestScore
  for _, Node in ipairs(Nodes) do
    local X, Y = Node.X - Current.X, Node.Y - Current.Y
    local Forward, Side = X * DX + Y * DY, abs(X * DY - Y * DX)
    if Forward > 0 then
      local Score = Forward * Forward + Side * Side
      if not BestScore or BestScore > Score or Score == BestScore and BestId > Node.NodeId then
        BestId, BestScore = Node.NodeId, Score
      end
    end
  end
  return BestId
end

function M.EndpointNames(From, To)
  if To.X >= From.X then
    return "RM", "LM"
  end
  return "LM", "RM"
end

function M.FindDefault(Nodes, Model)
  local Best, BestPriority
  for _, Node in ipairs(Nodes) do
    local Info = Model:GetTalentInfo(Node.NodeId)
    local Priority = 1
    if Info.bReady and Info.bActivated then
      Priority = 2
    elseif Info.bReady and Info.Rule then
      local Check = Model:CheckTalentOperation(Node.NodeId, Info.Rule.Operation)
      if Check.bAllowed then
        Priority = 4
      elseif Check.Reason == "InsufficientMaterials" then
        Priority = 3
      end
    end
    local Earlier = Best and (Node.X < Best.X or Node.X == Best.X and (Node.Y < Best.Y or Node.Y == Best.Y and (Node.Style == "S" and Best.Style ~= "S" or Node.Style == Best.Style and Node.NodeId < Best.NodeId)))
    if not Best or BestPriority < Priority or Priority == BestPriority and Earlier then
      Best, BestPriority = Node, Priority
    end
  end
  return Best and Best.NodeId
end

return M

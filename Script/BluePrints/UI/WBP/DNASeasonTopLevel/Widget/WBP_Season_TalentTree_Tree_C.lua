require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local Layout = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelLayout")
local ipairs, pairs, abs = ipairs, pairs, math.abs
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C",
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
})

function M:Initialize(Initializer)
  self.PageOwner, self.Info, self.Assets, self.SelectedId = nil, nil, nil, nil
  self.Nodes, self.Lines = {}, {}
  self.LayoutGeneration, self.PendingLayout, self.LayoutStartedAt = 0, nil, nil
  self.BaseTranslationX, self.BaseTranslationY = nil, nil
  self.LastFeedbackKey = nil
end

function M:Clear()
  for _, Node in pairs(self.Nodes) do
    if IsValid(Node) then
      Node:CancelOperationFeedback()
    end
  end
  self.LastFeedbackKey = nil
  self:RemoveTimer("SeasonTreeLayout")
  self.LayoutStartedAt = nil
  self.LayoutGeneration = self.LayoutGeneration + 1
  self.PendingLayout, self.Info, self.Assets, self.SelectedId = nil, nil, nil, nil
  self.Nodes, self.Lines = {}, {}
  self.Main:ClearChildren()
  self.Line:ClearChildren()
  self.Select:ClearChildren()
end

function M:ApplyVerticalOffset()
  if self.BaseTranslationX == nil then
    local Translation = self.RenderTransform and self.RenderTransform.Translation
    self.BaseTranslationX = Translation and Translation.X or 0
    self.BaseTranslationY = Translation and Translation.Y or 0
  end
  local Ok, Constants = pcall(function()
    return DataMgr and DataMgr.DNASeasonGlobalConstant
  end)
  local Row = Ok and Constants and Constants.TalentTreeVerticalOffset
  local Offset = Row and Row.ConstantValue
  if type(Offset) ~= "number" or Offset ~= Offset or Offset == math.huge or Offset == -math.huge then
    Offset = 0
  end
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    local MobileRow = Ok and Constants and Constants.TalentTreeMobileVerticalOffset
    local MobileOffset = MobileRow and MobileRow.ConstantValue
    if type(MobileOffset) == "number" and MobileOffset == MobileOffset and MobileOffset ~= math.huge and MobileOffset ~= -math.huge then
      Offset = Offset + MobileOffset
    end
  end
  self:SetRenderTranslation(FVector2D(self.BaseTranslationX, self.BaseTranslationY + Offset))
end

function M:Refresh(Info, Owner, Assets)
  self.PageOwner = Owner
  if not (Info and Info.bReady and Assets and Assets.Nodes) or not Assets.Line then
    self:Clear()
    return
  end
  self:ApplyVerticalOffset()
  if Layout.SameLayout(self.Info, Info, self.Assets, Assets) then
    self.Info = Info
    for _, Node in ipairs(Info.Nodes) do
      self.Nodes[Node.NodeId]:Refresh(Node)
    end
    self:RefreshLines()
    return
  end
  self:Clear()
  self.Info, self.Assets = Info, Assets
  local Bounds = Layout.Measure(Info.Nodes)
  for _, Panel in ipairs({
    self.Main,
    self.Line,
    self.Select
  }) do
    local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Panel)
    Slot:SetAutoSize(false)
    Slot:SetAnchors(FAnchors())
    Slot:SetAlignment(FVector2D(0, 0))
    Slot:SetPosition(FVector2D(0, 0))
    Slot:SetSize(FVector2D(Bounds.Width, Bounds.Height))
  end
  UI.Show(self.Line, true)
  UI.Show(self.Select, true)
  for _, Node in ipairs(Info.Nodes) do
    local Widget = UI.Create(self, Assets.Nodes[Node.Style])
    if not IsValid(Widget) then
      self:Clear()
      return
    end
    local Slot = self.Main:AddChildToCanvas(Widget)
    Slot:SetAlignment(FVector2D(0.5, 0.5))
    Slot:SetPosition(FVector2D(Node.X + Bounds.X, Node.Y + Bounds.Y))
    local Size = Node.Style == "L" and 110 or 65
    Slot:SetSize(FVector2D(Size, Size))
    Widget:Init(Node, self)
    self.Nodes[Node.NodeId] = Widget
  end
  self:BuildLines()
  self.PendingLayout = self.LayoutGeneration
  self.LayoutStartedAt = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  self:ForceLayoutPrepass()
  local Generation = self.LayoutGeneration
  self:AddTimer(0.02, function()
    self:TryCompleteLayout(Generation)
  end, true, 0, "SeasonTreeLayout", true)
end

function M:TryCompleteLayout(Generation)
  if self.PendingLayout ~= Generation or self.LayoutGeneration ~= Generation then
    return
  end
  if UE4.UGameplayStatics.GetRealTimeSeconds(self) - self.LayoutStartedAt > 5 then
    self:RemoveTimer("SeasonTreeLayout")
    self.PendingLayout, self.LayoutStartedAt = nil, nil
    return
  end
  for _, Panel in ipairs({
    self.Main,
    self.Line
  }) do
    local Size = UE4.USlateBlueprintLibrary.GetLocalSize(Panel:GetCachedGeometry())
    local Expected = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Panel):GetSize()
    if Size.X <= 0 or Size.Y <= 0 or abs(Size.X - Expected.X) > 0.5 or abs(Size.Y - Expected.Y) > 0.5 then
      return
    end
  end
  self:RemoveTimer("SeasonTreeLayout")
  self.PendingLayout, self.LayoutStartedAt = nil, nil
  if IsValid(self.PageOwner) then
    self.PageOwner:OnTreeLayoutReady(self.LayoutGeneration)
  end
end

function M:BuildLines()
  local ById = {}
  for _, Node in ipairs(self.Info.Nodes) do
    ById[Node.NodeId] = Node
  end
  for _, Edge in ipairs(self.Info.Edges) do
    local From, To = self.Nodes[Edge.FromId], self.Nodes[Edge.ToId]
    local FromName, ToName = Layout.EndpointNames(ById[Edge.FromId], ById[Edge.ToId], Edge)
    local Start, Finish = From:GetEndpoint(FromName), To:GetEndpoint(ToName)
    if Start and Finish then
      local Line = UI.Create(self, self.Assets.Line)
      if IsValid(Line) then
        self.Line:AddChildToCanvas(Line)
        Line:SetEndpoints(Start, Finish)
        self.Lines[Edge.FromId .. ":" .. Edge.ToId] = Line
      end
    end
  end
  self:RefreshLines()
end

function M:RefreshLines()
  for _, Edge in ipairs(self.Info.Edges) do
    local Line = self.Lines[Edge.FromId .. ":" .. Edge.ToId]
    if IsValid(Line) then
      Line:SetActivated(Edge.bActivated)
    end
  end
end

function M:PlayOperationFeedback(Result, RequestedAt)
  if not self.Info or self.Info.SeasonId ~= Result.SeasonId then
    return
  end
  local Node = self.Nodes[Result.NodeId]
  if not IsValid(Node) then
    return
  end
  local Key = table.concat({
    tostring(Result.SessionId),
    tostring(Result.SeasonId),
    tostring(Result.NodeId),
    tostring(Result.TargetLevel)
  }, ":")
  if self.LastFeedbackKey == Key then
    return
  end
  self.LastFeedbackKey = Key
  Node:PlayOperationFeedback(Result.Operation, RequestedAt)
  if Result.Operation == "Activate" then
    for _, Edge in ipairs(self.Info.Edges) do
      if Edge.bActivated and (Edge.FromId == Result.NodeId or Edge.ToId == Result.NodeId) then
        local Line = self.Lines[Edge.FromId .. ":" .. Edge.ToId]
        if IsValid(Line) then
          Line:PlayUnlock()
        end
      end
    end
  end
end

function M:SetSelected(NodeId)
  self.SelectedId = NodeId
  for Id, Node in pairs(self.Nodes) do
    Node:SetSelected(Id == NodeId)
  end
end

function M:OnNodeClicked(NodeId)
  if IsValid(self.PageOwner) then
    self.PageOwner:OnNodeClicked(NodeId)
  end
end

function M:Navigate(DX, DY)
  if not self.Info then
    return false
  end
  local Id = Layout.FindNeighbor(self.Info.Nodes, self.SelectedId, DX, DY)
  if not Id then
    return false
  end
  if IsValid(self.PageOwner) then
    self.PageOwner:FocusNode(Id)
  end
  return true
end

function M:Destruct()
  self:Clear()
  self:CleanTimer()
  self.PageOwner = nil
  self.BaseTranslationX, self.BaseTranslationY = nil, nil
  self.LastFeedbackKey = nil
end

return M

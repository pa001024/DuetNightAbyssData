require("UnLua")
local UIUtils = require("Utils.UIUtils")
local CommonConst = require("CommonConst")
local QuestReviewDataManager = require("BluePrints.Managers.QuestReviewDataManager")
local ErrorCode = require("BluePrints.Client.ErrorCode")
local QRLog = require("BluePrints.UI.QuestReview.Widget.QuestReviewLog")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local TextKey = {
  PopupTitle = "UI_COMMONPOP_TITLE_100010",
  PopupCancel = "UI_PATCH_CANCEL",
  PopupEnsure = "UI_PATCH_ENSURE",
  PopupTipKeep = "UI_QuestReview_10",
  PopupTipLost = "UI_QuestReview_11",
  NodeLocked = "UI_QuestReview_08",
  Check = "UI_Controller_Check",
  Move = "UI_CTL_Move",
  Zoom = "UI_CTL_ZoomInOut",
  Back = "UI_BACK",
  BacktrackConfirm = "UI_QuestReview_05",
  StopConfirm = "UI_QuestReview_07"
}
local MIN_ZOOM = 0.5
local MAX_ZOOM = 2.0
local DEFAULT_ZOOM = 1.0
local ZOOM_CLICK_STEP = 0.02
local ZOOM_SLIDER_SCALE = 100
local NODE_GAP_X = 120
local NODE_GAP_Y = 60
local PANEL_PAD = 60
local CHAIN_GAP_Y = 240
local LOCATE_MARGIN_X = 60
local GAMEPAD_FOCUS_MARGIN_X = 120
local GAMEPAD_FOCUS_MARGIN_Y = 120
local STICK_DEADZONE = 0.35
local TRIGGER_DEADZONE = 0.12
local POPUP_CONFIRM_COMMON = 100413
local NODE_TILE_CLASS_SMALL = "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_TextNode"
local NODE_TILE_CLASS_BIG = "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_ImageNode"
local LINE_TILE_CLASSES = {
  "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_NodeLine_01",
  "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_NodeLine_02",
  "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_NodeLine_03"
}
local LINE_TILE_CLASSES_SMALL = {
  "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_NodeLine_02",
  "/Game/UI/WBP/QuestReview/Widget/WBP_QuestReview_NodeLine_03"
}

local function FilterVisibleNodes(Nodes, Children, Parents)
  local function Collect(Roots)
    local Keep, Queue, Head = {}, {}, 1
    
    for _, Node in ipairs(Roots) do
      Queue[#Queue + 1] = Node
    end
    while Head <= #Queue do
      local Node = Queue[Head]
      Head = Head + 1
      if not Keep[Node.QuestId] then
        Keep[Node.QuestId] = true
        if not QuestReviewDataManager:IsNodeLocked(Node) then
          for _, Child in ipairs(Children[Node.QuestId] or {}) do
            if not Keep[Child.QuestId] then
              Queue[#Queue + 1] = Child
            end
          end
        end
      end
    end
    return Keep
  end
  
  local Roots = {}
  for _, Node in ipairs(Nodes) do
    if 0 == #(Parents[Node.QuestId] or {}) then
      Roots[#Roots + 1] = Node
    end
  end
  local Keep
  if #Roots > 0 then
    Keep = Collect(Roots)
  else
    local Unlocked = {}
    for _, Node in ipairs(Nodes) do
      if not QuestReviewDataManager:IsNodeLocked(Node) then
        Unlocked[#Unlocked + 1] = Node
      end
    end
    if #Unlocked > 0 then
      Keep = Collect(Unlocked)
    elseif Nodes[1] then
      Keep = {
        [Nodes[1].QuestId] = true
      }
    else
      Keep = {}
    end
  end
  local Visible = {}
  for _, Node in ipairs(Nodes) do
    if Keep[Node.QuestId] then
      Visible[#Visible + 1] = Node
    end
  end
  return Visible
end

local function ComputeDepths(Nodes, Children, Parents)
  local Depth, Remaining = {}, {}
  local Queue = {}
  for _, Node in ipairs(Nodes) do
    local Id = Node.QuestId
    Depth[Id] = 0
    Remaining[Id] = #(Parents[Id] or {})
    if 0 == Remaining[Id] then
      table.insert(Queue, Id)
    end
  end
  local Cursor = 1
  local MaxDepth = 0
  while Cursor <= #Queue do
    local Id = Queue[Cursor]
    Cursor = Cursor + 1
    if MaxDepth < Depth[Id] then
      MaxDepth = Depth[Id]
    end
    for _, Child in ipairs(Children[Id] or {}) do
      if Depth[Id] + 1 > Depth[Child.QuestId] then
        Depth[Child.QuestId] = Depth[Id] + 1
      end
      Remaining[Child.QuestId] = Remaining[Child.QuestId] - 1
      if 0 == Remaining[Child.QuestId] then
        table.insert(Queue, Child.QuestId)
      end
    end
  end
  local bHasCycle = false
  for _, Node in ipairs(Nodes) do
    if Remaining[Node.QuestId] > 0 then
      bHasCycle = true
      Depth[Node.QuestId] = MaxDepth + 1
    end
  end
  if bHasCycle then
    MaxDepth = MaxDepth + 1
  end
  return Depth, MaxDepth
end

local function AssignRowCoords(Nodes, Children, Parents, Depth)
  local RowY = {}
  local NextSlot = 0
  local Visiting = {}
  local CycleEdges = {}
  
  local function SeparateColumn(Ids)
    table.sort(Ids, function(A, B)
      if RowY[A] ~= RowY[B] then
        return RowY[A] < RowY[B]
      end
      return tostring(A) < tostring(B)
    end)
    local Prev
    for _, Id in ipairs(Ids) do
      if Prev and RowY[Id] < Prev + 1 then
        RowY[Id] = Prev + 1
      end
      Prev = RowY[Id]
    end
  end
  
  local function Place(Id)
    if RowY[Id] then
      return
    end
    Visiting[Id] = true
    local MinY, MaxY
    for _, Child in ipairs(Children[Id] or {}) do
      if Visiting[Child.QuestId] then
        local Skipped = CycleEdges[Id]
        if not Skipped then
          Skipped = {}
          CycleEdges[Id] = Skipped
        end
        Skipped[Child.QuestId] = true
      else
        Place(Child.QuestId)
        local Y = RowY[Child.QuestId] or 0
        if not MinY or MinY > Y then
          MinY = Y
        end
        if not MaxY or MaxY < Y then
          MaxY = Y
        end
      end
    end
    Visiting[Id] = nil
    if MinY then
      RowY[Id] = (MinY + MaxY) / 2
    else
      RowY[Id] = NextSlot
      NextSlot = NextSlot + 1
    end
  end
  
  for _, Node in ipairs(Nodes) do
    if 0 == #(Parents[Node.QuestId] or {}) then
      Place(Node.QuestId)
    end
  end
  for _, Node in ipairs(Nodes) do
    if not RowY[Node.QuestId] then
      Place(Node.QuestId)
    end
  end
  local Columns = {}
  for _, Node in ipairs(Nodes) do
    local Col = Depth and Depth[Node.QuestId] or 0
    local Ids = Columns[Col]
    if not Ids then
      Ids = {}
      Columns[Col] = Ids
    end
    Ids[#Ids + 1] = Node.QuestId
  end
  local ColList = {}
  for Col in pairs(Columns) do
    ColList[#ColList + 1] = Col
  end
  table.sort(ColList, function(A, B)
    return B < A
  end)
  for _, Col in ipairs(ColList) do
    local Ids = Columns[Col]
    for _, Id in ipairs(Ids) do
      local MinY, MaxY
      local Skipped = CycleEdges[Id]
      for _, Child in ipairs(Children[Id] or {}) do
        if not Skipped or not Skipped[Child.QuestId] then
          local Y = RowY[Child.QuestId]
          if Y then
            if not MinY or MinY > Y then
              MinY = Y
            end
            if not MaxY or MaxY < Y then
              MaxY = Y
            end
          end
        end
      end
      if MinY then
        RowY[Id] = (MinY + MaxY) / 2
      end
    end
    SeparateColumn(Ids)
  end
  local Recentered = {}
  for Index = #ColList, 1, -1 do
    local Ids = Columns[ColList[Index]]
    if Ids then
      for _, Id in ipairs(Ids) do
        local ParentList = Parents[Id]
        if ParentList and #ParentList >= 2 then
          local Sum, Valid = 0, 0
          for _, Parent in ipairs(ParentList) do
            local Y = RowY[Parent.QuestId]
            if Y then
              Sum = Sum + Y
              Valid = Valid + 1
            end
          end
          if Valid > 0 then
            local NewY = Sum / Valid
            if math.abs(NewY - (RowY[Id] or 0)) > 1.0E-6 then
              Recentered[#Recentered + 1] = Id
            end
            RowY[Id] = NewY
          end
        end
      end
    end
  end
  for _, Id in ipairs(Recentered) do
    local Cursor = Id
    local Seen = {
      [Id] = true
    }
    while true do
      local ChildList = Children[Cursor]
      if not ChildList or 1 ~= #ChildList then
        break
      end
      local Child = ChildList[1]
      if Seen[Child.QuestId] or 1 ~= #(Parents[Child.QuestId] or {}) then
        break
      end
      Seen[Child.QuestId] = true
      RowY[Child.QuestId] = RowY[Cursor]
      Cursor = Child.QuestId
    end
  end
  for _, Col in ipairs(ColList) do
    SeparateColumn(Columns[Col])
  end
  return RowY
end

local function GetNodeMetrics(Layout, NodeClass)
  return Layout and Layout.Metrics[NodeClass]
end

local function ComputeLineGeometry(ParentCX, ParentCY, ParentRight, ChildCX, ChildCY, ChildLeft)
  local AX, AY = ParentCX + ParentRight.X, ParentCY + ParentRight.Y
  local BX, BY = ChildCX + ChildLeft.X, ChildCY + ChildLeft.Y
  local DeltaX, DeltaY = BX - AX, BY - AY
  return math.sqrt(DeltaX * DeltaX + DeltaY * DeltaY), math.deg(math.atan(DeltaY, DeltaX)), AX, AY, BX, BY
end

local function PickLineClass(ParentClass, ChildClass)
  if ParentClass == NODE_TILE_CLASS_SMALL and ChildClass == NODE_TILE_CLASS_SMALL then
    return LINE_TILE_CLASSES_SMALL[math.random(1, #LINE_TILE_CLASSES_SMALL)]
  end
  return LINE_TILE_CLASSES[math.random(1, #LINE_TILE_CLASSES)]
end

local function ResolveNodeClass(Node)
  return Node and Node.IconPath and NODE_TILE_CLASS_BIG or NODE_TILE_CLASS_SMALL
end

local function ReserveCrossLanes(Nodes, Children, Depth, RowCoords, Layout)
  local SmallHalfH = GetNodeMetrics(Layout, NODE_TILE_CLASS_SMALL).HalfH
  local Lanes = {}
  for _, Node in ipairs(Nodes) do
    for _, Child in ipairs(Children[Node.QuestId] or {}) do
      local D0 = Depth[Node.QuestId] or 0
      local D1 = Depth[Child.QuestId] or 0
      if D1 - D0 >= 2 then
        Lanes[#Lanes + 1] = {
          From = Node.QuestId,
          To = Child.QuestId,
          D0 = D0,
          D1 = D1
        }
      end
    end
  end
  if 0 == #Lanes then
    return
  end
  local ByCol, HalfH, PortLY, PortRY = {}, {}, {}, {}
  for _, Node in ipairs(Nodes) do
    local Col = Depth[Node.QuestId] or 0
    ByCol[Col] = ByCol[Col] or {}
    ByCol[Col][#ByCol[Col] + 1] = Node
    local Metrics = GetNodeMetrics(Layout, ResolveNodeClass(Node))
    HalfH[Node.QuestId] = Metrics.HalfH
    PortLY[Node.QuestId] = Metrics.Left.Y or 0
    PortRY[Node.QuestId] = Metrics.Right.Y or 0
  end
  for _, E in ipairs(Lanes) do
    local Y0 = (RowCoords[E.From] or 0) * Layout.RowPitch + (PortRY[E.From] or 0)
    local Y1 = (RowCoords[E.To] or 0) * Layout.RowPitch + (PortLY[E.To] or 0)
    E.Rows = {}
    for Col = E.D0 + 1, E.D1 - 1 do
      local T = (Col - E.D0) / (E.D1 - E.D0)
      E.Rows[Col] = math.floor((Y0 + (Y1 - Y0) * T) / Layout.RowPitch + 0.5)
    end
  end
  for _ = 1, 8 do
    local Moved = false
    for _, E in ipairs(Lanes) do
      for Col = E.D0 + 1, E.D1 - 1 do
        local Row = E.Rows[Col]
        for _, Node in ipairs(ByCol[Col] or {}) do
          local Id = Node.QuestId
          if Id ~= E.From and Id ~= E.To then
            local Cur = RowCoords[Id] or 0
            local Need = (HalfH[Id] + SmallHalfH) / Layout.RowPitch
            if Need > math.abs(Cur - Row) then
              local Step = math.max(1, math.ceil(Need))
              if Cur > Row + 1.0E-6 then
                RowCoords[Id] = Row + Step
              elseif Row - Step >= 0 then
                RowCoords[Id] = Row - Step
              else
                RowCoords[Id] = Row + Step
              end
              Moved = true
            end
          end
        end
      end
    end
    for _, List in pairs(ByCol) do
      table.sort(List, function(A, B)
        local YA, YB = RowCoords[A.QuestId] or 0, RowCoords[B.QuestId] or 0
        if YA ~= YB then
          return YA < YB
        end
        return A.QuestId < B.QuestId
      end)
      for Index = 2, #List do
        local Prev, Cur = List[Index - 1], List[Index]
        local Gap = (HalfH[Prev.QuestId] + HalfH[Cur.QuestId] + NODE_GAP_Y) / Layout.RowPitch
        local MinY = (RowCoords[Prev.QuestId] or 0) + Gap
        if MinY > (RowCoords[Cur.QuestId] or 0) then
          RowCoords[Cur.QuestId] = MinY
          Moved = true
        end
      end
    end
    if not Moved then
      break
    end
  end
end

local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.Detail = Widgets.Find(self, "Detail")
  self.Image_Chapter = Widgets.Find(self, "Image_Chapter")
  self.Slider_Zoom = Widgets.Find(self, "Slider_Zoom")
  self.TreeWidgets = {}
  self.NodeItems = {}
  self.NodePool = {}
  self.LinePool = {}
  self.ContentOrigin = {X = 0, Y = 0}
  self.ViewportZoom = DEFAULT_ZOOM
  self:BindToAnimationFinished(self.Out, {
    self,
    self.HideSelf
  })
  self:BindToAnimationFinished(self.In, {
    self,
    self.OnInAnimationFinished
  })
end

function M:Destruct()
  self:ClearTreeWidgets()
  self:UnbindAllFromAnimationFinished(self.In)
  self:UnbindAllFromAnimationFinished(self.Out)
end

function M:Tick(MyGeometry, InDeltaTime)
  if not self.bTickLogged then
    self.bTickLogged = true
    QRLog("QR", "Tick 首帧 待建 %s 可见 %s", tostring(self.bBuildPending), tostring(self:GetVisibility()))
  end
  if self.bBuildPending then
    self:RefreshTree(self.bBuildKeepView, true)
  end
  if self.bNavRebuildPending then
    self.bNavRebuildPending = false
    self:BuildNodeNavigation()
    self:RefreshSliderNavRules()
  end
  self:EnsureViewLocated()
  self:ApplyPendingNodeFocus()
end

function M:OnInAnimationFinished()
  self:SetRenderTransform(UE4.FWidgetTransform())
  self:EnsureViewLocated()
  local Probe = self.LineProbe
  if Probe and IsValid(Probe.Widget) then
    self.LineProbe = nil
    local Tile = Probe.Tile
    local PW, CW = Tile.ParentTile and Tile.ParentTile.Widget, Tile.ChildTile and Tile.ChildTile.Widget
    local PS = IsValid(PW) and PW:GetDesiredSize()
    local CS = IsValid(CW) and CW:GetDesiredSize()
    local LGeo = Probe.Widget:GetCachedGeometry()
    local LSize = Probe.Widget:GetDesiredSize()
    local PM = self.Layout.Metrics[Tile.ParentClass]
    local CM = self.Layout.Metrics[Tile.ChildClass]
    local PAbs = PS and PS.X > 0 and UE4.USlateBlueprintLibrary.LocalToAbsolute(PW:GetCachedGeometry(), UE4.FVector2D(PS.X, PS.Y * 0.5 + (PM.Right.Y or 0)))
    local CAbs = CS and CS.X > 0 and UE4.USlateBlueprintLibrary.LocalToAbsolute(CW:GetCachedGeometry(), UE4.FVector2D(0, CS.Y * 0.5 + (CM.Left.Y or 0)))
    local LAbs = LGeo and LSize.X > 0 and UE4.USlateBlueprintLibrary.LocalToAbsolute(LGeo, UE4.FVector2D(0, LSize.Y * 0.5))
    local RAbs = LGeo and LSize.X > 0 and UE4.USlateBlueprintLibrary.LocalToAbsolute(LGeo, UE4.FVector2D(LSize.X, LSize.Y * 0.5))
    
    local function Delta(A, B)
      if not A or not B then
        return "无几何"
      end
      return string.format("%.1f,%.1f", A.X - B.X, A.Y - B.Y)
    end
    
    QRLog("QR", "线实测 %s 父端差 %s 子端差 %s", Probe.ClassPath:match("([^/]+)$"), Delta(LAbs, PAbs), Delta(RAbs, CAbs))
  end
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if not self.bLoggedPointer then
    self.bLoggedPointer = true
    QRLog("QR", "命中 收到鼠标按下")
  end
  local Pos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
  if IsValid(self.NodePopup) and self.bNodePopupOpen and not self.bNodePopupClosing and self.NodePopup:IsPointInBody(Pos) then
    self.bDragging = false
    self.DragButtonKey = nil
    self.bDragMoved = false
    self.bClosePopupOnUp = false
    return UIUtils.Handled
  end
  local HitItem = self:HitTestNode(Pos)
  self.bClosePopupOnUp = IsValid(self.NodePopup) and self.bNodePopupOpen and not self.bNodePopupClosing and not HitItem
  if HitItem then
    self:EnsureViewLocated()
    self.bDragging = false
    self.DragButtonKey = nil
    self.bClosePopupOnUp = false
    return UIUtils.Handled
  end
  self:EnsureViewLocated()
  self.bDragging = true
  self.bDragMoved = false
  self.DragButtonKey = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  self.DragLastPosX = Pos.X
  self.DragLastPosY = Pos.Y
  return UIUtils.Handled
end

function M:OnMouseMove(MyGeometry, MouseEvent)
  self:EnsureViewLocated()
  if not self.bDragging then
    return UIUtils.Unhandled
  end
  if not UE4.UKismetInputLibrary.PointerEvent_IsTouchEvent(MouseEvent) then
    local DragKey = self.DragButtonKey
    if not DragKey or not UE4.UKismetInputLibrary.PointerEvent_IsMouseButtonDown(MouseEvent, DragKey) then
      self.bDragging = false
      return UIUtils.Unhandled
    end
  end
  local Pos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
  local LastX, LastY = self.DragLastPosX, self.DragLastPosY
  self.DragLastPosX = Pos.X
  self.DragLastPosY = Pos.Y
  local LastLocal = UE4.USlateBlueprintLibrary.AbsoluteToLocal(MyGeometry, UE4.FVector2D(LastX, LastY))
  local CurLocal = UE4.USlateBlueprintLibrary.AbsoluteToLocal(MyGeometry, UE4.FVector2D(Pos.X, Pos.Y))
  local DeltaX, DeltaY = CurLocal.X - LastLocal.X, CurLocal.Y - LastLocal.Y
  if 0 == DeltaX and 0 == DeltaY then
    return UIUtils.Unhandled
  end
  local Origin = self.ContentOrigin
  self:SetPanOffset(Origin.X + DeltaX, Origin.Y + DeltaY)
  self.bDragMoved = true
  self.bUserAdjustedView = true
  if not self:HasMouseCapture() then
    return UE4.UWidgetBlueprintLibrary.CaptureMouse(UIUtils.Handled, self)
  end
  return UIUtils.Handled
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  local WasDragging = self.bDragging
  local bWasClick = not self.bDragMoved
  self.bDragging = false
  self.DragButtonKey = nil
  self.bDragMoved = false
  if WasDragging then
    QRLog("QR", "拖动结束 原点 %.0f,%.0f 缩放 %.2f", self.ContentOrigin.X, self.ContentOrigin.Y, self.ViewportZoom)
  end
  if self.bClosePopupOnUp then
    self.bClosePopupOnUp = false
    if bWasClick then
      self:CloseNodePopup()
    end
  end
  if not self:HasMouseCapture() then
    return UIUtils.Unhandled
  end
  return UE4.UWidgetBlueprintLibrary.ReleaseMouseCapture(UIUtils.Unhandled)
end

function M:OnMouseWheel(MyGeometry, MouseEvent)
  self:EnsureViewLocated()
  local WheelDelta = UE4.UKismetInputLibrary.PointerEvent_GetWheelDelta(MouseEvent)
  if not self.bLoggedWheel then
    self.bLoggedWheel = true
    QRLog("QR", "命中 收到滚轮 delta %s", tostring(WheelDelta))
  end
  if not WheelDelta or 0 == WheelDelta then
    return UIUtils.Unhandled
  end
  local AnchorX, AnchorY
  local Pos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
  if Pos and IsValid(self.NodePopup) and self.bNodePopupOpen and not self.bNodePopupClosing and self.NodePopup:IsPointInBody(Pos) then
    return UIUtils.Unhandled
  end
  if Pos then
    local Local = UE4.USlateBlueprintLibrary.AbsoluteToLocal(MyGeometry, Pos)
    AnchorX, AnchorY = Local.X, Local.Y
  end
  self:ZoomAtAnchor((self.ViewportZoom or DEFAULT_ZOOM) + ZOOM_CLICK_STEP * WheelDelta, AnchorX, AnchorY)
  self.bUserAdjustedView = true
  return UIUtils.Handled
end

function M:BP_GetDesiredFocusTarget()
  local Widget = self.FocusedNodeWidget
  if IsValid(Widget) and self:IsNodeReadyForFocus(Widget) then
    return self:GetNodeFocusTarget(Widget) or Widget
  end
  return self
end

function M:Init(Chapter, QuestId)
  Chapter = Chapter or {}
  self.ChapterData = Chapter
  self.Chains = Chapter.Chains or {}
  self.InitialQuestId = tonumber(QuestId) or QuestId
  self.EntryFocusQuestId = self.InitialQuestId
  self.FocusTile = nil
  self.bNeedEntryFocus = true
  if UIUtils.IsGamepadInput() then
    self.bGamepadMode = true
  end
  self.GamepadFocusTile = nil
  self.FocusedNodeWidget = nil
  self.PendingFocusTile = nil
  self:InitContentView()
  self:InitZoomSlider()
  self:RefreshChapterHeader()
  self:RefreshTree()
  self:InitDetailSidebar()
end

function M:SwitchIn()
  self:StopAnimation(self.Out)
  self:SetVisibility(UIConst.VisibilityOp.Visible)
  QRLog("QR", "进场 可见 %d 待建 %s", self:GetVisibility(), tostring(self.bBuildPending))
  self:PlayAnimation(self.In)
  if self.bBuildPending then
    self:RefreshTree(self.bBuildKeepView)
  end
  if UIUtils.IsGamepadInput() then
    self:InitGamepadView()
  else
    self:InitKeyboardView()
  end
  self:EnsureViewLocated()
  self:NotifyTabStyleRequested()
end

function M:SwitchOut()
  self:StopAnimation(self.In)
  self:StopAnalogZoom()
  self:RemoveNodePopup()
  self.PendingFocusTile = nil
  self:PlayAnimation(self.Out)
end

function M:EnsureTileMetrics()
  if self.Layout and self.LineSizes then
    return true
  end
  local Panel = self.TreePanel
  if not IsValid(Panel) then
    QRLog("QR", "树面板无效")
    return false
  end
  local Cards = {NODE_TILE_CLASS_SMALL, NODE_TILE_CLASS_BIG}
  if not self.ProbeWidgets then
    self.ProbeWidgets = {}
    Panel:SetVisibility(UIConst.VisibilityOp.Visible)
    local Paths = {NODE_TILE_CLASS_SMALL, NODE_TILE_CLASS_BIG}
    for _, ClassPath in ipairs(LINE_TILE_CLASSES) do
      Paths[#Paths + 1] = ClassPath
    end
    local Count = 0
    for _, ClassPath in ipairs(Paths) do
      local WidgetClass = LoadClass(ClassPath)
      local Widget = WidgetClass and UE4.UWidgetBlueprintLibrary.Create(self, WidgetClass)
      if IsValid(Widget) then
        Panel:AddChildToOverlay(Widget)
        Widget:SetRenderOpacity(0)
        self.ProbeWidgets[ClassPath] = Widget
        Count = Count + 1
      end
    end
    Panel:ForceLayoutPrepass()
    QRLog("QR", "探针就绪 %d/%d 强制排版后测量", Count, #Paths)
  end
  
  local function ProbeSize(ClassPath)
    local Widget = self.ProbeWidgets[ClassPath]
    if not IsValid(Widget) then
      self.ProbeWidgets = nil
      return nil
    end
    local Size = Widget:GetDesiredSize()
    if Size and (Size.X or 0) > 0 and (Size.Y or 0) > 0 then
      return Size, Widget
    end
    return nil
  end
  
  local Metrics = {}
  for _, ClassPath in ipairs(Cards) do
    local Size, Widget = ProbeSize(ClassPath)
    if not Size then
      QRLog("QR", "探针等不到几何 %s", ClassPath)
      return false
    end
    local Left = Widget:GetPortOffsetLeft()
    local Right = Widget:GetPortOffsetRight()
    if not Left or not Right then
      QRLog("QR", "探针读不到端口 %s L=%s R=%s", ClassPath, tostring(Left), tostring(Right))
      return false
    end
    Metrics[ClassPath] = {
      HalfW = Size.X * 0.5,
      HalfH = Size.Y * 0.5,
      Left = Left,
      Right = Right
    }
  end
  local LineSizes = {}
  for _, ClassPath in ipairs(LINE_TILE_CLASSES) do
    local Size = ProbeSize(ClassPath)
    if not Size then
      QRLog("QR", "线探针等不到几何 %s", ClassPath)
      return false
    end
    LineSizes[ClassPath] = {
      W = Size.X,
      H = Size.Y
    }
  end
  for _, Widget in pairs(self.ProbeWidgets) do
    if IsValid(Widget) then
      Widget:RemoveFromParent()
    end
  end
  self.ProbeWidgets = nil
  self.LineSizes = LineSizes
  local Small, Big = Metrics[NODE_TILE_CLASS_SMALL], Metrics[NODE_TILE_CLASS_BIG]
  local HalfW = math.max(Small.HalfW, Big.HalfW)
  local HalfH = math.max(Small.HalfH, Big.HalfH)
  self.Layout = {
    Metrics = Metrics,
    OriginX = HalfW + PANEL_PAD,
    OriginY = HalfH + PANEL_PAD,
    PitchX = HalfW * 2 + NODE_GAP_X,
    RowPitch = HalfH * 2 + NODE_GAP_Y
  }
  QRLog("QR", "卡片实测 小卡 %.1fx%.1f 端口 L=(%.1f,%.1f) R=(%.1f,%.1f)；大卡 %.1fx%.1f 端口 L=(%.1f,%.1f) R=(%.1f,%.1f)", Small.HalfW * 2, Small.HalfH * 2, Small.Left.X, Small.Left.Y, Small.Right.X, Small.Right.Y, Big.HalfW * 2, Big.HalfH * 2, Big.Left.X, Big.Left.Y, Big.Right.X, Big.Right.Y)
  for _, ClassPath in ipairs(LINE_TILE_CLASSES) do
    local Size = LineSizes[ClassPath]
    QRLog("QR", "线贴图实测 %s %.1fx%.1f", ClassPath:match("NodeLine_(%d+)") or ClassPath, Size.W, Size.H)
  end
  return true
end

function M:RefreshTree(bKeepView, bDeferred)
  QRLog("QR", "刷新树 链 %d 补建 %s", #(self.Chains or {}), tostring(bDeferred))
  self.bBuildKeepView = bKeepView and true or false
  self.bBuildPending = false
  if not self:EnsureTileMetrics() then
    self.bBuildPending = true
    return
  end
  local KeepX = self.ContentOrigin and self.ContentOrigin.X or 0
  local KeepY = self.ContentOrigin and self.ContentOrigin.Y or 0
  local KeepTile = self.GamepadFocusTile
  local KeepFocusId = KeepTile and KeepTile.Node and KeepTile.Node.QuestId
  if not bKeepView then
    self:CloseNodePopup()
  end
  self:RecycleTreeWidgets()
  local Result = self:BuildTreeTiles(self.Chains)
  self.TreeResult = Result
  local CanvasW, CanvasH = self:FitTreePanel(Result)
  local LineCount = 0
  for _, Tile in ipairs(Result.Tiles) do
    if "Node" ~= Tile.TileType then
      LineCount = LineCount + 1
    end
  end
  QRLog("QR", "建树 节点 %d 连线 %d 内容 %.0fx%.0f 画布 %.0fx%.0f", Result.NodeCount, LineCount, Result.MaxX - Result.MinX, Result.MaxY - Result.MinY, CanvasW or -1, CanvasH or -1)
  local ViewGeo = self.WidgetTree.RootWidget:GetCachedGeometry()
  local ViewAbs = ViewGeo and UE4.USlateBlueprintLibrary.LocalToAbsolute(ViewGeo, UE4.FVector2D(0, 0))
  local ViewSize = ViewGeo and UE4.USlateBlueprintLibrary.GetLocalSize(ViewGeo)
  QRLog("QR", "视口 绝对 %.0f,%.0f 尺寸 %s 原点 %.0f,%.0f 缩放 %.2f", ViewAbs and ViewAbs.X or -1, ViewAbs and ViewAbs.Y or -1, ViewSize and string.format("%.0fx%.0f", ViewSize.X, ViewSize.Y) or "无", self.ContentOrigin.X, self.ContentOrigin.Y, self.ViewportZoom)
  local ClassCache = {}
  for _, Tile in ipairs(Result.Tiles) do
    local bNode = "Node" == Tile.TileType
    local Widget = self:TakePooledWidget(Tile.ClassPath, bNode)
    if not IsValid(Widget) then
      local WidgetClass = ClassCache[Tile.ClassPath]
      if nil == WidgetClass then
        WidgetClass = LoadClass(Tile.ClassPath) or false
        ClassCache[Tile.ClassPath] = WidgetClass
      end
      if WidgetClass then
        Widget = UE4.UWidgetBlueprintLibrary.Create(self, WidgetClass)
        if IsValid(Widget) then
          self.TreePanel:AddChildToOverlay(Widget)
        else
          QRLog("QR", "创建控件失败 %s", Tile.ClassPath)
        end
      else
        QRLog("QR", "类加载失败 %s", Tile.ClassPath)
      end
    end
    if IsValid(Widget) then
      if bNode then
        self:InitNodeWidget(Widget, Tile)
      else
        self:InitLineWidget(Widget, Tile)
      end
      self.TreeWidgets[#self.TreeWidgets + 1] = {
        Widget = Widget,
        ClassPath = Tile.ClassPath,
        bNode = bNode,
        Tile = Tile
      }
    end
  end
  self.TreePanel:ForceLayoutPrepass()
  local CardItem, LineItem
  for _, Item in ipairs(self.TreeWidgets) do
    if Item.bNode then
      if not CardItem then
        CardItem = Item
      end
    else
      LineItem = LineItem or Item
    end
  end
  if CardItem then
    local Size = CardItem.Widget:GetDesiredSize()
    local M = self.Layout.Metrics[CardItem.ClassPath]
    QRLog("QR", "抽查卡 %s 期望 %.0fx%.0f 实际 %.0fx%.0f 中心 %.0f,%.0f 平移 %.0f,%.0f", CardItem.ClassPath:match("([^/]+)$"), M.HalfW * 2, M.HalfH * 2, Size.X, Size.Y, CardItem.Tile.CenterX, CardItem.Tile.CenterY, CardItem.Tile.CenterX - M.HalfW, CardItem.Tile.CenterY - M.HalfH)
  end
  if LineItem then
    local Size = LineItem.Widget:GetDesiredSize()
    local T = LineItem.Widget.RenderTransform
    local Tile = LineItem.Tile
    local PM = self.Layout.Metrics[Tile.ParentClass]
    local CM = self.Layout.Metrics[Tile.ChildClass]
    QRLog("QR", "抽查线 %s 端口 父右 %.0f,%.0f 子左 %.0f,%.0f 长 %.0f 角 %.1f 贴图 %.0fx%.0f", LineItem.ClassPath:match("([^/]+)$"), Tile.ParentCX + PM.Right.X, Tile.ParentCY + PM.Right.Y, Tile.ChildCX + CM.Left.X, Tile.ChildCY + CM.Left.Y, Tile.Length, Tile.Angle, Size.X, Size.Y)
    QRLog("QR", "线变换 %s 平移 %.1f,%.1f 缩放 %.2f 角 %.1f 期望角 %.1f", LineItem.ClassPath:match("([^/]+)$"), T.Translation.X, T.Translation.Y, T.Scale.X, LineItem.Widget:GetRenderTransformAngle(), Tile.Angle)
    self.LineProbe = LineItem
  end
  self:BuildNodeNavigation()
  self.bNavRebuildPending = true
  if self.bGamepadMode then
    local FocusTile = KeepFocusId and self:FindTileByQuestId(KeepFocusId)
    self:RequestNodeFocus(FocusTile or self:GetDefaultFocusTile() or self:GetAnyNodeTile())
  end
  if bDeferred then
    self:ApplyFocusNode()
  end
  if bKeepView then
    self.bLocatePending = false
    self:SetPanOffset(KeepX, KeepY)
    if Result.NodeCount > 0 then
      self:ApplyContentTransform()
    end
    return
  end
  local FocusTile = self:GetDefaultFocusTile()
  self.FocusTile = FocusTile
  if FocusTile then
    if self.bGamepadMode then
      self:RequestNodeFocus(FocusTile)
    end
    self:LocateToInitialPosition(FocusTile.CenterX, FocusTile.CenterY, FocusTile.HalfW)
  else
    self.bLocatePending = false
    self.LocateTargetX = nil
    self.ViewportZoom = DEFAULT_ZOOM
    self:SetPanOffset(0, 0)
  end
end

function M:OpenNodePopup(Node, Chain)
  local Popup = self:EnsureNodePopupRef()
  if not Popup then
    return
  end
  self.PopupNode = Node
  self.PopupChain = Chain
  self.bNodePopupOpen = true
  self.bNodePopupClosing = false
  QRLog("QRBacktrack", "开侧栏 节点表=%s 节点=%s 链表=%s 链=%s 侧栏表=%s", tostring(Node), tostring(Node and Node.QuestId), tostring(Chain), tostring(Chain and Chain.QuestChainId), tostring(Popup))
  Popup:Init(Node, Chain)
  self:NotifyTabStyleRequested()
end

function M:CloseNodePopup()
  local Popup = self.NodePopup
  if not IsValid(Popup) or not self.bNodePopupOpen then
    self.bNodePopupOpen = false
    self.bNodePopupClosing = false
    return
  end
  if Popup.IsShown and not Popup:IsShown() then
    self.bNodePopupOpen = false
    self.bNodePopupClosing = false
    return
  end
  self.bNodePopupClosing = true
  Popup:Close()
  self:NotifyTabStyleRequested()
end

function M:ApplyFocusNode()
  local QuestId = self.InitialQuestId
  if not QuestId or self.bBuildPending then
    return
  end
  
  local function Finish()
    self.InitialQuestId = nil
    self.FocusTile = nil
  end
  
  local Tile = self:FindTileByQuestId(QuestId)
  if not Tile then
    Finish()
    return
  end
  if QuestReviewDataManager:IsNodeLocked(Tile.Node) then
    Finish()
    return
  end
  self:OnTreeNodeClicked(Tile.Node, Tile.Chain)
  Finish()
end

function M:InitGamepadView()
  self.bGamepadMode = true
  local Tile
  if self.bNeedEntryFocus then
    self.bNeedEntryFocus = false
    Tile = self:GetDefaultFocusTile()
  else
    Tile = self:GetViewportFirstTile() or self:GetDefaultFocusTile()
  end
  Tile = Tile or self:GetAnyNodeTile()
  if Tile and self:FocusNodeTile(Tile) and self:IsNodeFocused() then
    return
  end
  self.bIsFocusable = true
  self:SetFocus()
end

function M:InitKeyboardView()
  self.bGamepadMode = false
  self.GamepadFocusTile = nil
  self.FocusedNodeWidget = nil
  self.PendingFocusTile = nil
  self:StopAnalogZoom()
  self.bIsFocusable = true
  self:SetFocus()
end

function M:RestoreFocus()
  if not self.bGamepadMode then
    self.bIsFocusable = true
    self:SetFocus()
    return
  end
  self:EnsureGamepadNodeFocus()
end

function M:BindEventOnBack(Obj, Func)
  self.BackPressedObj = Obj
  self.BackPressedFunc = Func
end

function M:BindEventOnTabStyleRequested(Obj, Func)
  self.TabStyleObj = Obj
  self.TabStyleFunc = Func
end

function M:NotifyTabStyleRequested()
  local Func = self.TabStyleFunc
  if not Func then
    return
  end
  local Popup = self.NodePopup
  local ActionText = GText(TextKey.Check)
  if self:IsPopupVisible() and IsValid(Popup) then
    ActionText = Popup:GetGamepadActionText() or ""
  end
  local ActionKeyInfo
  if "" ~= ActionText then
    ActionKeyInfo = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom,
        Owner = self
      }
    }
  end
  Func(self.TabStyleObj, {
    BottomKeyInfo = {
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.LeftThumbNormal,
            Owner = self
          }
        },
        Desc = GText(TextKey.Move)
      },
      {GamePadInfoList = ActionKeyInfo, Desc = ActionText},
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "RV",
            Owner = self
          }
        },
        Desc = GText(TextKey.Zoom)
      },
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.OnBack,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
            Owner = self
          }
        },
        Desc = GText(TextKey.Back)
      }
    }
  })
end

function M:GetAnyNodeTile()
  for _, Item in ipairs(self.NodeItems or {}) do
    if Item.Tile and Item.Tile.Node then
      return Item.Tile
    end
  end
  return nil
end

function M:GetDefaultFocusTile()
  local Result = self.TreeResult
  if not Result then
    return nil
  end
  local EntryTile = self:FindTileByQuestId(self.InitialQuestId or self.EntryFocusQuestId)
  if EntryTile then
    return EntryTile
  end
  local FirstTile, DoingTile, LocateTile
  for _, Tile in ipairs(Result.Tiles or {}) do
    if Tile.TileType == "Node" and Tile.Node then
      FirstTile = FirstTile or Tile
      if not LocateTile and Tile.CenterX == Result.LocateX and Tile.CenterY == Result.LocateY then
        LocateTile = Tile
      end
      if not DoingTile and Tile.Node.State == CommonConst.QuestBacktrackNodeState.Doing then
        DoingTile = Tile
      end
    end
  end
  return DoingTile or LocateTile or FirstTile
end

function M:GetViewportFirstTile()
  local View = self:GetViewSize()
  local Result = self.TreeResult
  if not View or not Result then
    return nil
  end
  local Zoom = self.ViewportZoom or DEFAULT_ZOOM
  local Origin = self.ContentOrigin or {X = 0, Y = 0}
  local ViewW = View.X or 0
  local ViewH = View.Y or 0
  if ViewW <= 0 or ViewH <= 0 then
    return nil
  end
  local Best
  for _, Tile in ipairs(Result.Tiles or {}) do
    if Tile.TileType == "Node" and Tile.Node then
      local ScreenX = (Origin.X or 0) + (Tile.CenterX or 0) * Zoom
      local ScreenY = (Origin.Y or 0) + (Tile.CenterY or 0) * Zoom
      if ScreenX >= 0 and ViewW >= ScreenX and ScreenY >= 0 and ViewH >= ScreenY and (not Best or (Tile.CenterY or 0) < (Best.CenterY or 0) - 1 or math.abs((Tile.CenterY or 0) - (Best.CenterY or 0)) <= 1 and (Tile.CenterX or 0) < (Best.CenterX or 0)) then
        Best = Tile
      end
    end
  end
  return Best
end

function M:GetNodeFocusTarget(Widget)
  if not IsValid(Widget) then
    return nil
  end
  local Button = Widget:GetFocusTarget()
  return IsValid(Button) and Button or Widget
end

function M:IsNodeReadyForFocus(Widget)
  if not IsValid(Widget) then
    return false
  end
  local Target = self:GetNodeFocusTarget(Widget)
  if not IsValid(Target) then
    return false
  end
  if Target == Widget then
    return Widget.bIsFocusable == true
  end
  return true
end

function M:GetNodeWidgetByTile(Tile)
  if not Tile then
    return nil
  end
  for _, Item in ipairs(self.NodeItems) do
    if Item.Tile == Tile and IsValid(Item.Widget) then
      return Item.Widget
    end
  end
  return nil
end

function M:SetSlateFocus(Widget)
  if not IsValid(Widget) then
    return
  end
  local Target = self:GetNodeFocusTarget(Widget)
  if not IsValid(Target) then
    return
  end
  Target:SetFocus()
  if Target ~= Widget and not Target:HasAnyUserFocus() then
    Widget.bIsFocusable = true
    Widget:SetFocus()
  end
end

function M:FocusNodeTile(Tile, bSkipScroll)
  local QuestId = Tile and Tile.Node and Tile.Node.QuestId
  local PrevId = self.GamepadFocusTile and self.GamepadFocusTile.Node and self.GamepadFocusTile.Node.QuestId
  self.GamepadFocusTile = Tile
  if PrevId ~= QuestId then
    self:NotifyTabStyleRequested()
  end
  local Widget = self:GetNodeWidgetByTile(Tile)
  if not IsValid(Widget) then
    self.PendingFocusTile = Tile
    return false
  end
  local Target = self:GetNodeFocusTarget(Widget)
  Widget.bIsFocusable = Target == Widget
  if IsValid(Target) and Target ~= Widget then
    Target.IsFocusable = true
  end
  local Prev = self.FocusedNodeWidget
  if IsValid(Prev) and Prev ~= Widget then
    Prev:SetGamepadFocused(false)
  end
  self.FocusedNodeWidget = Widget
  self:RefreshSliderNavRules()
  if not self:IsNodeReadyForFocus(Widget) then
    self.PendingFocusTile = Tile
    return false
  end
  if not bSkipScroll then
    self:EnsureTileVisible(Tile)
  end
  self:SetSlateFocus(Widget)
  if self:IsNodeFocused() then
    Widget:SetGamepadFocused(true)
    return true
  end
  self.PendingFocusTile = Tile
  return false
end

function M:IsNodeFocused()
  local Widget = self.FocusedNodeWidget
  if not IsValid(Widget) then
    return false
  end
  local Target = self:GetNodeFocusTarget(Widget) or Widget
  if Target:HasAnyUserFocus() then
    return true
  end
  if Target ~= Widget then
    return Widget:HasAnyUserFocus() == true
  end
  return false
end

function M:RequestNodeFocus(Tile)
  if not self.bGamepadMode then
    return
  end
  self.PendingFocusTile = Tile
end

function M:ApplyPendingNodeFocus()
  local Tile = self.PendingFocusTile
  if not Tile or not self.bGamepadMode then
    return false
  end
  local Widget = self:GetNodeWidgetByTile(Tile)
  if not self:IsNodeReadyForFocus(Widget) then
    return false
  end
  self.PendingFocusTile = nil
  return self:FocusNodeTile(Tile, true)
end

function M:EnsureGamepadNodeFocus()
  if not self.bGamepadMode then
    return false
  end
  if self:IsNodeFocused() then
    self.PendingFocusTile = nil
    return true
  end
  local FocusTile = self.GamepadFocusTile
  local FocusId = FocusTile and FocusTile.Node and FocusTile.Node.QuestId
  local Tile = FocusId and self:FindTileByQuestId(FocusId) or self:GetDefaultFocusTile() or self:GetAnyNodeTile()
  if not Tile then
    self.PendingFocusTile = nil
    self.bIsFocusable = true
    self:SetFocus()
    return false
  end
  self:RequestNodeFocus(Tile)
  return true
end

function M:BuildNodeNavigation()
  local Nav = EUINavigation
  local Rule = EUINavigationRule
  if not Nav or not Rule then
    return
  end
  local Directions = {
    {
      Nav.Left,
      -1,
      0
    },
    {
      Nav.Right,
      1,
      0
    },
    {
      Nav.Up,
      0,
      -1
    },
    {
      Nav.Down,
      0,
      1
    }
  }
  for _, Item in ipairs(self.NodeItems or {}) do
    local Tile = Item.Tile
    local Widget = Item.Widget
    if Tile and IsValid(Widget) then
      local function ApplyRule(NavWidget, ResolveTarget)
        if not IsValid(NavWidget) then
          return
        end
        for _, Dir in ipairs(Directions) do
          local Target = self:FindNeighborTile(Tile, Dir[2], Dir[3])
          local TargetNav = Target and ResolveTarget(self:GetNodeWidgetByTile(Target))
          if IsValid(TargetNav) then
            NavWidget:SetNavigationRuleExplicit(Dir[1], TargetNav)
          else
            NavWidget:SetNavigationRuleBase(Dir[1], Rule.Stop)
          end
        end
      end
      
      local Button = self:GetNodeFocusTarget(Widget)
      ApplyRule(Button, function(TargetWidget)
        return self:GetNodeFocusTarget(TargetWidget)
      end)
      if Button ~= Widget then
        ApplyRule(Widget, function(TargetWidget)
          return TargetWidget
        end)
      end
    end
  end
end

function M:FindNeighborTile(Current, DirX, DirY)
  local Best, BestScore
  for _, Item in ipairs(self.NodeItems or {}) do
    local Tile = Item.Tile
    if Tile ~= Current and Tile.Node then
      local DX = (Tile.CenterX or 0) - (Current.CenterX or 0)
      local DY = (Tile.CenterY or 0) - (Current.CenterY or 0)
      local Forward = DX * DirX + DY * DirY
      if Forward > 1 then
        local Lateral = math.abs(DX * -DirY + DY * DirX)
        local Score = Forward + Lateral * 2
        if not BestScore or BestScore > Score then
          Best, BestScore = Tile, Score
        end
      end
    end
  end
  return Best
end

function M:OnNodeFocusChanged(NodeWidget, bFocused)
  if not IsValid(NodeWidget) then
    return
  end
  if not bFocused then
    if self.FocusedNodeWidget == NodeWidget then
      self.FocusedNodeWidget = nil
    end
    return
  end
  self.FocusedNodeWidget = NodeWidget
  local Tile = NodeWidget.Node and self:FindTileByQuestId(NodeWidget.Node.QuestId)
  if Tile then
    self.GamepadFocusTile = Tile
    self:EnsureTileVisible(Tile)
    self:SyncPopupToFocus(Tile)
  end
end

function M:SyncPopupToFocus(Tile)
  if not Tile.Node or not self:IsPopupVisible() then
    return
  end
  local PopupNode = self.PopupNode
  if PopupNode and PopupNode.QuestId == Tile.Node.QuestId then
    return
  end
  self:RefreshOpenPopup(Tile.Node, Tile.Chain)
end

function M:HandleAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent))
  local AxisName
  if "Gamepad_RightY" == KeyName then
    AxisName = "RightY"
  elseif "Gamepad_RightTriggerAxis" == KeyName then
    AxisName = "RightTrigger"
  elseif "Gamepad_LeftTriggerAxis" == KeyName then
    AxisName = "LeftTrigger"
  else
    return false
  end
  self:HandleAnalogZoom(AxisName, UE4.UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) or 0)
  return true
end

function M:HandleAnalogZoom(AxisName, Value)
  if not self.bGamepadMode then
    self:StopAnalogZoom()
    return false
  end
  Value = Value or 0
  local Dir = 0
  if "RightY" == AxisName then
    if Value >= STICK_DEADZONE then
      Dir = 1
    elseif Value <= -STICK_DEADZONE then
      Dir = -1
    end
  elseif Value >= TRIGGER_DEADZONE then
    Dir = "RightTrigger" == AxisName and 1 or -1
  end
  if Dir == (self.ZoomAxisDir or 0) then
    return 0 ~= Dir
  end
  local Slider = self.Slider_Zoom
  if not Slider or not Slider.OnAddKeyDown then
    return false
  end
  self:StopAnalogZoom()
  if 0 ~= Dir then
    self.ZoomAxisDir = Dir
    if Dir > 0 then
      Slider:OnAddKeyDown()
    else
      Slider:OnMinusKeyDown()
    end
  end
  return 0 ~= Dir
end

function M:StopAnalogZoom()
  local Dir = self.ZoomAxisDir or 0
  self.ZoomAxisDir = 0
  if 0 == Dir then
    return
  end
  local Slider = self.Slider_Zoom
  if not Slider then
    return
  end
  if Dir > 0 and Slider.OnAddKeyUp then
    Slider:OnAddKeyUp()
  elseif Dir < 0 and Slider.OnMinusKeyUp then
    Slider:OnMinusKeyUp()
  end
end

function M:EnsureTileVisible(Tile)
  local View = self:GetViewSize()
  if not View or not Tile then
    return
  end
  local Zoom = self.ViewportZoom or DEFAULT_ZOOM
  local Origin = self.ContentOrigin
  local HalfW = (Tile.HalfW or 0) * Zoom
  local HalfH = (Tile.HalfH or 0) * Zoom
  local ScreenX = Origin.X + (Tile.CenterX or 0) * Zoom
  local ScreenY = Origin.Y + (Tile.CenterY or 0) * Zoom
  local NewX, NewY = Origin.X, Origin.Y
  if ScreenX - HalfW < GAMEPAD_FOCUS_MARGIN_X then
    NewX = NewX + (GAMEPAD_FOCUS_MARGIN_X - (ScreenX - HalfW))
  elseif ScreenX + HalfW > (View.X or 0) - GAMEPAD_FOCUS_MARGIN_X then
    NewX = NewX - (ScreenX + HalfW - ((View.X or 0) - GAMEPAD_FOCUS_MARGIN_X))
  end
  if ScreenY - HalfH < GAMEPAD_FOCUS_MARGIN_Y then
    NewY = NewY + (GAMEPAD_FOCUS_MARGIN_Y - (ScreenY - HalfH))
  elseif ScreenY + HalfH > (View.Y or 0) - GAMEPAD_FOCUS_MARGIN_Y then
    NewY = NewY - (ScreenY + HalfH - ((View.Y or 0) - GAMEPAD_FOCUS_MARGIN_Y))
  end
  if NewX ~= Origin.X or NewY ~= Origin.Y then
    self:SetPanOffset(NewX, NewY)
  end
end

function M:IsPopupVisible()
  local Popup = self.NodePopup
  if not IsValid(Popup) or not self.bNodePopupOpen then
    return false
  end
  if self.bNodePopupClosing then
    return false
  end
  if Popup.IsShown and not Popup:IsShown() then
    return false
  end
  return true
end

function M:OnBack()
  if self:IsPopupVisible() then
    self:CloseNodePopup()
    if self.bGamepadMode and not self:IsNodeFocused() then
      self:RequestNodeFocus(self.GamepadFocusTile or self:GetDefaultFocusTile())
    end
    return true
  end
  if not self.BackPressedFunc then
    return false
  end
  self.BackPressedFunc(self.BackPressedObj)
  return true
end

function M:HandleKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if not self.bGamepadMode and UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    self:InitGamepadView()
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    local Widget = self.FocusedNodeWidget
    if not IsValid(Widget) then
      self:RequestNodeFocus(self:GetDefaultFocusTile() or self:GetAnyNodeTile())
      Widget = self.FocusedNodeWidget
    end
    if IsValid(Widget) and Widget.Node then
      self:OnTreeNodeClicked(Widget.Node, Widget.Chain)
      return true
    end
  end
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if InKeyName ~= UIConst.GamePadKey.FaceButtonRight then
      return false
    end
  elseif "Escape" ~= InKeyName then
    return false
  end
  return self:OnBack()
end

function M:HideSelf()
  if self:IsAnimationPlaying(self.In) then
    return
  end
  self:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:RefreshChapterHeader()
  local Info = self.ChapterData
  if not Info then
    return
  end
  self.Text_Title:SetText(Info.NameText and GText(Info.NameText) or "")
  self.Text_Desc:SetText(Info.DescText and GText(Info.DescText) or "")
  self.Text_Num:SetText(tostring(Info.FinishedEndingCount or 0))
  self.Text_Total:SetText(tostring(Info.TotalEndingCount or 0))
  local Image = self.Image_Chapter
  local Texture = Info.IconPath and LoadObject(Info.IconPath)
  if not Image or not Texture then
    return
  end
  Image:SetBrushResourceObject(Texture)
end

function M:InitContentView()
  if self.bContentViewInitialized then
    return
  end
  self.WidgetTree.RootWidget:SetClipping(UE4.EWidgetClipping.ClipToBounds)
  self.TreePanel:SetRenderTransformPivot(UE4.FVector2D(0, 0))
  self.ContentOrigin = {X = 0, Y = 0}
  self.ViewportZoom = DEFAULT_ZOOM
  self.bContentViewInitialized = true
end

function M:TakePooledWidget(ClassPath, bNode)
  local Pool = bNode and self.NodePool or self.LinePool
  if not Pool or not ClassPath then
    return nil
  end
  local Bucket = Pool[ClassPath]
  while Bucket and #Bucket > 0 do
    local Widget = table.remove(Bucket, 1)
    if IsValid(Widget) then
      Widget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      return Widget
    end
  end
  return nil
end

function M:ReturnPooledWidget(Widget, ClassPath, bNode)
  if not IsValid(Widget) then
    return
  end
  if bNode then
    Widget:UnbindEventOnClicked()
    Widget:SetGamepadFocused(false)
  end
  Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
  if not ClassPath then
    Widget:RemoveFromParent()
    return
  end
  local Pool = bNode and self.NodePool or self.LinePool
  if not Pool then
    Widget:RemoveFromParent()
    return
  end
  local Bucket = Pool[ClassPath]
  if not Bucket then
    Bucket = {}
    Pool[ClassPath] = Bucket
  end
  Bucket[#Bucket + 1] = Widget
end

function M:RecycleTreeWidgets()
  self.FocusedNodeWidget = nil
  self.PendingFocusTile = nil
  self.GamepadFocusTile = nil
  self.LineProbe = nil
  if self.HasFocusedDescendants and self:HasFocusedDescendants() then
    self.bIsFocusable = true
    self:SetFocus()
  end
  for _, Item in ipairs(self.TreeWidgets or {}) do
    if IsValid(Item.Widget) then
      self:ReturnPooledWidget(Item.Widget, Item.ClassPath, Item.bNode)
    end
  end
  self.TreeWidgets = {}
  self.NodeItems = {}
end

function M:ClearTreeWidgets()
  for _, Item in ipairs(self.TreeWidgets or {}) do
    if IsValid(Item.Widget) then
      if Item.Widget.UnbindEventOnClicked then
        Item.Widget:UnbindEventOnClicked()
      end
      if Item.Widget.UnbindEventOnFocused then
        Item.Widget:UnbindEventOnFocused()
      end
      Item.Widget:RemoveFromParent()
    end
  end
  for _, Pool in ipairs({
    self.NodePool or {},
    self.LinePool or {}
  }) do
    for _, Bucket in pairs(Pool) do
      for _, Widget in ipairs(Bucket) do
        if IsValid(Widget) then
          Widget:RemoveFromParent()
        end
      end
    end
  end
  self.NodePool = {}
  self.LinePool = {}
  self.TreeWidgets = {}
  self.NodeItems = {}
  self.GamepadFocusTile = nil
  self.FocusedNodeWidget = nil
  self.PendingFocusTile = nil
end

function M:HitTestNode(Pos)
  if not Pos then
    return nil
  end
  for _, Item in ipairs(self.NodeItems or {}) do
    local Widget = Item.Widget
    local Geo = IsValid(Widget) and Widget:GetCachedGeometry()
    local Size = Geo and UE4.USlateBlueprintLibrary.GetLocalSize(Geo)
    if Size and (Size.X or 0) > 0 then
      local Local = UE4.USlateBlueprintLibrary.AbsoluteToLocal(Geo, Pos)
      if Local and Local.X >= 0 and Local.Y >= 0 and Local.X <= Size.X and Local.Y <= Size.Y then
        return Item
      end
    end
  end
  return nil
end

function M:ApplyContentTransform()
  local Zoom = self.ViewportZoom or DEFAULT_ZOOM
  local Origin = self.ContentOrigin
  local Transform = UE4.FWidgetTransform()
  Transform.Translation = UE4.FVector2D(Origin.X, Origin.Y)
  Transform.Scale = UE4.FVector2D(Zoom, Zoom)
  self.TreePanel:SetRenderTransform(Transform)
end

function M:ZoomAtAnchor(NewZoom, AnchorX, AnchorY)
  local Zoom = math.min(math.max(NewZoom or DEFAULT_ZOOM, MIN_ZOOM), MAX_ZOOM)
  local OldZoom = self.ViewportZoom
  local View = self:GetViewSize()
  if View and OldZoom and OldZoom > 0 and math.abs(Zoom - OldZoom) > 1.0E-4 then
    local Ratio = Zoom / OldZoom
    local AX = AnchorX or View.X * 0.5
    local AY = AnchorY or View.Y * 0.5
    local Origin = self.ContentOrigin
    self.ContentOrigin = {
      X = AX - (AX - Origin.X) * Ratio,
      Y = AY - (AY - Origin.Y) * Ratio
    }
  end
  self.ViewportZoom = Zoom
  self:ClampPan()
  self:ApplyContentTransform()
  self.bIsSyncingZoomToSlider = true
  local Slider = self.Slider_Zoom
  if Slider and Slider.RefreshCurInputNumber then
    Slider:RefreshCurInputNumber(Zoom * ZOOM_SLIDER_SCALE)
  end
  self.bIsSyncingZoomToSlider = false
  QRLog("QR", "缩放 %.2f 锚 %s,%s 原点 %.0f,%.0f", Zoom, tostring(AnchorX), tostring(AnchorY), self.ContentOrigin.X, self.ContentOrigin.Y)
end

function M:SetPanOffset(OriginX, OriginY)
  local Origin = self.ContentOrigin
  Origin.X = OriginX or 0
  Origin.Y = OriginY or 0
  self:ClampPan()
  self:ApplyContentTransform()
end

function M:ClampPan()
  local Result = self.TreeResult
  if not Result or Result.NodeCount <= 0 then
    return
  end
  local View = self:GetViewSize()
  if not View then
    return
  end
  local Zoom = self.ViewportZoom or DEFAULT_ZOOM
  local Origin = self.ContentOrigin
  local Margin = LOCATE_MARGIN_X
  
  local function ClampAxis(OriginValue, ViewSize, Lo, Hi)
    local A = ViewSize - Hi * Zoom - Margin
    local B = -Lo * Zoom + Margin
    return math.min(math.max(OriginValue, math.min(A, B)), math.max(A, B))
  end
  
  Origin.X = ClampAxis(Origin.X, View.X, Result.MinX or 0, Result.MaxX or 0)
  Origin.Y = ClampAxis(Origin.Y, View.Y, Result.MinY or 0, Result.MaxY or 0)
end

function M:GetViewSize()
  local Size = UE4.USlateBlueprintLibrary.GetLocalSize(self.WidgetTree.RootWidget:GetCachedGeometry())
  if (Size.X or 0) > 0 and (Size.Y or 0) > 0 then
    return Size
  end
  return nil
end

function M:BuildTreeTiles(Details)
  local Tiles = {}
  local LocateX, LocateY
  local Layout = self.Layout
  local BaseY = Layout.OriginY
  local NodeCount = 0
  local MinX, MaxX, MinY, MaxY = 0, 0, 0, 0
  local bHasBounds = false
  
  local function ExpandBounds(X0, Y0, X1, Y1)
    if X1 < X0 then
      X0, X1 = X1, X0
    end
    if Y1 < Y0 then
      Y0, Y1 = Y1, Y0
    end
    if not bHasBounds then
      MinX, MaxX, MinY, MaxY = X0, X1, Y0, Y1
      bHasBounds = true
    else
      if X0 < MinX then
        MinX = X0
      end
      if X1 > MaxX then
        MaxX = X1
      end
      if Y0 < MinY then
        MinY = Y0
      end
      if Y1 > MaxY then
        MaxY = Y1
      end
    end
  end
  
  for _, Chain in ipairs(Details or {}) do
    local AllNodes = Chain.Nodes or {}
    if #AllNodes > 0 then
      local _, AllChildren, AllParents = QuestReviewDataManager:BuildChainGraph(AllNodes, Chain.Lines)
      local Nodes = FilterVisibleNodes(AllNodes, AllChildren, AllParents)
      local _, Children, Parents, Edges = QuestReviewDataManager:BuildChainGraph(Nodes, Chain.Lines)
      local Depth = ComputeDepths(Nodes, Children, Parents)
      local RowCoords = AssignRowCoords(Nodes, Children, Parents, Depth)
      ReserveCrossLanes(Nodes, Children, Depth, RowCoords, Layout)
      
      local function ColCenter(D)
        return Layout.OriginX + D * Layout.PitchX
      end
      
      local function RowCenter(R)
        return R * Layout.RowPitch
      end
      
      local ChainLocateX, ChainLocateY, ChainLocateD, ChainLocateR
      local NodeTiles = {}
      for _, Node in ipairs(Nodes) do
        local D = Depth[Node.QuestId] or 0
        local R = RowCoords[Node.QuestId] or 0
        local CenterX = ColCenter(D)
        local CenterY = BaseY + RowCenter(R)
        local NodeClass = ResolveNodeClass(Node)
        local Metrics = GetNodeMetrics(Layout, NodeClass)
        local HalfW, HalfH = Metrics.HalfW, Metrics.HalfH
        local Tile = {
          TileType = "Node",
          ClassPath = NodeClass,
          Node = Node,
          Chain = Chain,
          CenterX = CenterX,
          CenterY = CenterY,
          HalfW = HalfW,
          HalfH = HalfH
        }
        table.insert(Tiles, Tile)
        NodeTiles[Node.QuestId] = Tile
        NodeCount = NodeCount + 1
        ExpandBounds(CenterX - HalfW, CenterY - HalfH, CenterX + HalfW, CenterY + HalfH)
        if not ChainLocateX or ChainLocateD > D or D == ChainLocateD and ChainLocateR > R then
          ChainLocateX, ChainLocateY = CenterX, CenterY
          ChainLocateD, ChainLocateR = D, R
        end
      end
      if not LocateX and ChainLocateX then
        LocateX, LocateY = ChainLocateX, ChainLocateY
      end
      for _, Edge in ipairs(Edges) do
        local Node, Child = Edge.From, Edge.To
        local ParentCX = ColCenter(Depth[Node.QuestId] or 0)
        local ParentCY = BaseY + RowCenter(RowCoords[Node.QuestId] or 0)
        local ParentClass = ResolveNodeClass(Node)
        local ChildCX = ColCenter(Depth[Child.QuestId] or 0)
        local ChildCY = BaseY + RowCenter(RowCoords[Child.QuestId] or 0)
        local ChildClass = ResolveNodeClass(Child)
        local ParentM = GetNodeMetrics(Layout, ParentClass)
        local ChildM = GetNodeMetrics(Layout, ChildClass)
        local bLineUnlock = not QuestReviewDataManager:IsNodeLocked(Child)
        if Edge.Line and Edge.Line.IsUnlock ~= nil then
          bLineUnlock = Edge.Line.IsUnlock
        end
        local Length, Angle, AX, AY, BX, BY = ComputeLineGeometry(ParentCX, ParentCY, ParentM.Right, ChildCX, ChildCY, ChildM.Left)
        table.insert(Tiles, {
          TileType = "Line",
          ClassPath = PickLineClass(ParentClass, ChildClass),
          Node = Node,
          ChildNode = Child,
          Chain = Chain,
          ParentTile = NodeTiles[Node.QuestId],
          ChildTile = NodeTiles[Child.QuestId],
          ParentCX = ParentCX,
          ParentCY = ParentCY,
          ParentClass = ParentClass,
          ChildCX = ChildCX,
          ChildCY = ChildCY,
          ChildClass = ChildClass,
          Angle = Angle,
          Length = Length,
          AX = AX,
          AY = AY,
          BX = BX,
          BY = BY,
          LineState = bLineUnlock and CommonConst.QuestBacktrackLineState.Unlocked or CommonConst.QuestBacktrackLineState.Locked
        })
        ExpandBounds(AX, AY, BX, BY)
      end
      local ChainMaxY = 0
      for _, Node in ipairs(Nodes) do
        local R = RowCoords[Node.QuestId] or 0
        if ChainMaxY < R then
          ChainMaxY = R
        end
      end
      if #Nodes > 0 then
        BaseY = BaseY + ChainMaxY * Layout.RowPitch + Layout.RowPitch + CHAIN_GAP_Y
      end
    end
  end
  return {
    Tiles = Tiles,
    LocateX = LocateX,
    LocateY = LocateY,
    MinX = MinX,
    MaxX = MaxX,
    MinY = MinY,
    MaxY = MaxY,
    NodeCount = NodeCount
  }
end

function M:FitTreePanel(Result)
  if not Result or (Result.NodeCount or 0) <= 0 then
    return nil
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.TreePanel)
  if not Slot then
    return nil
  end
  local Width = (Result.MaxX or 0) + PANEL_PAD
  local Height = (Result.MaxY or 0) + PANEL_PAD
  Slot:SetAutoSize(false)
  Slot:SetSize(UE4.FVector2D(Width, Height))
  return Width, Height
end

function M:FindTileByQuestId(QuestId)
  local Target = tonumber(QuestId) or QuestId
  local Result = self.TreeResult
  if not Target or not Result then
    return nil
  end
  for _, Tile in ipairs(Result.Tiles or {}) do
    if Tile.TileType == "Node" and Tile.Node and Tile.Node.QuestId == Target then
      return Tile
    end
  end
  return nil
end

function M:LocateToInitialPosition(CenterX, CenterY, HalfW)
  local View = self:GetViewSize()
  local Metrics = self.Layout and GetNodeMetrics(self.Layout, NODE_TILE_CLASS_SMALL)
  HalfW = HalfW or Metrics and Metrics.HalfW or 0
  self.LocateTargetX = CenterX
  self.LocateTargetY = CenterY
  self.LocateTargetHalfW = HalfW
  self.LocateViewW = View and View.X or 0
  self.LocateViewH = View and View.Y or 0
  self.bLocatePending = true
  self.bUserAdjustedView = false
  if not View then
    QRLog("QR", "定位跳过 树页无尺寸 目标 %.0f,%.0f", CenterX or -1, CenterY or -1)
    return
  end
  self:ZoomAtAnchor(DEFAULT_ZOOM)
  local Zoom = self.ViewportZoom or DEFAULT_ZOOM
  local Origin = self.ContentOrigin
  Origin.X = LOCATE_MARGIN_X - (CenterX - HalfW) * Zoom
  Origin.Y = View.Y * 0.5 - CenterY * Zoom
  self:ClampPan()
  self:ApplyContentTransform()
  QRLog("QR", "定位 目标 %.0f,%.0f 视口 %.0fx%.0f 原点 %.0f,%.0f 缩放 %.2f", CenterX, CenterY, View.X, View.Y, Origin.X, Origin.Y, Zoom)
end

function M:EnsureViewLocated()
  if not self.bLocatePending or self.bUserAdjustedView then
    return
  end
  local View = self:GetViewSize()
  if not View then
    return
  end
  if math.abs((View.X or 0) - (self.LocateViewW or 0)) < 0.5 and math.abs((View.Y or 0) - (self.LocateViewH or 0)) < 0.5 then
    return
  end
  self:LocateToInitialPosition(self.LocateTargetX, self.LocateTargetY, self.LocateTargetHalfW)
end

function M:InitNodeWidget(Widget, Tile)
  local Metrics = self.Layout.Metrics[Tile.ClassPath]
  Tile.Widget = Widget
  if not Widget:PinSize(Metrics.HalfW * 2, Metrics.HalfH * 2) and not self.bLoggedPinFail then
    self.bLoggedPinFail = true
    QRLog("QR", "钉尺寸失败 卡片里没有 Main 的 Canvas 槽 %s", Tile.ClassPath)
  end
  Widget:SetRenderTranslation(UE4.FVector2D(Tile.CenterX - Metrics.HalfW, Tile.CenterY - Metrics.HalfH))
  Widget:Init(Tile.Node, Tile.Chain)
  if Widget.BindEventOnClicked then
    Widget:BindEventOnClicked(self, self.OnTreeNodeClicked)
  end
  if Widget.BindEventOnFocused then
    Widget:BindEventOnFocused(self, self.OnNodeFocusChanged)
  end
  if Tile.Node then
    self.NodeItems[#self.NodeItems + 1] = {Widget = Widget, Tile = Tile}
  end
end

function M:InitLineWidget(Widget, Tile)
  local Size = self.LineSizes and self.LineSizes[Tile.ClassPath]
  if not Size or Size.W <= 0 or Size.H <= 0 then
    return
  end
  Widget:SetRenderTranslation(UE4.FVector2D((Tile.AX + Tile.BX) * 0.5 - Size.W * 0.5, (Tile.AY + Tile.BY) * 0.5 - Size.H * 0.5))
  Widget:Init(Tile.Length, Tile.LineState, Tile.Angle, Size.W)
end

function M:OnTreeNodeClicked(Node, Chain)
  if not Node then
    return
  end
  if UIUtils.IsGamepadInput() and self:IsPopupVisible() then
    local Popup = self.NodePopup
    if IsValid(Popup) and Popup.Node and Popup.Node.QuestId == Node.QuestId then
      Popup:ActivateGamepadAction()
      return
    end
  end
  if QuestReviewDataManager:IsNodeLocked(Node) then
    local UIManager = UIManager(self)
    if UIManager then
      UIManager:ShowUITip(UIConst.Tip_CommonToast, GText(TextKey.NodeLocked), 2)
    end
    return
  end
  self:OpenNodePopup(Node, Chain)
end

function M:EnsureNodePopupRef()
  local Popup = self.NodePopup
  if IsValid(Popup) then
    return Popup
  end
  Popup = self.Detail
  if not IsValid(Popup) then
    return nil
  end
  self.NodePopup = Popup
  Popup.Slot:SetZOrder(1000)
  Popup:BindEventOnReview(self, self.OnPopupReviewClicked)
  Popup:BindEventOnStop(self, self.OnPopupStopClicked)
  Popup:BindEventOnClosed(self, self.OnPopupClosed)
  return Popup
end

function M:InitDetailSidebar()
  local Popup = self:EnsureNodePopupRef()
  if not Popup then
    return
  end
  self.bNodePopupOpen = false
  self.bNodePopupClosing = false
  if Popup.HideNow then
    Popup:HideNow(true)
  elseif Popup.SetVisibility then
    Popup:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RemoveNodePopup()
  self.bNodePopupOpen = false
  self.bNodePopupClosing = false
  self.PopupNode = nil
  if IsValid(self.NodePopup) then
    self.NodePopup:HideNow()
  end
end

function M:OnPopupClosed()
  local Popup = self.NodePopup
  if IsValid(Popup) and Popup.IsShown and Popup:IsShown() then
    return
  end
  self.bNodePopupOpen = false
  self.bNodePopupClosing = false
  self.PopupNode = nil
  self:NotifyTabStyleRequested()
end

function M:ShowBacktrackConfirm(LongText, RightCallback, TipText)
  if self.bBacktrackConfirmOpen then
    return
  end
  self.bBacktrackConfirmOpen = true
  local Params = {
    Title = TextKey.PopupTitle,
    LongText = LongText,
    ShortText = LongText,
    bTextCenter = true,
    NoButtonText = TextKey.PopupCancel,
    YesButtonText = TextKey.PopupEnsure,
    RightCallbackFunction = RightCallback,
    Tips = {TipText},
    OnCloseCallbackObj = self,
    OnCloseCallbackFunction = function(Obj)
      if IsValid(Obj) then
        Obj.bBacktrackConfirmOpen = false
      end
    end
  }
  local UIManager = UIManager(self)
  if UIManager and UIManager.ShowCommonPopupUI then
    local Dialog = UIManager:ShowCommonPopupUI(POPUP_CONFIRM_COMMON, Params, self)
    QRLog("QRBacktrack", "弹确认弹窗 PopupId=%s 有返回=%s", tostring(POPUP_CONFIRM_COMMON), tostring(nil ~= Dialog))
    if not Dialog then
      self.bBacktrackConfirmOpen = false
    end
  else
    self.bBacktrackConfirmOpen = false
    QRLog("QRBacktrack", "弹确认弹窗失败：UIManager 不可用")
  end
end

function M:ResolvePopupTarget(Node, Chain)
  if Node and Node.QuestId then
    return Node, Chain or self.PopupChain
  end
  QRLog("QRBacktrack", "侧栏拷贝为空，回退到打开记录 节点=%s 链=%s", tostring(self.PopupNode and self.PopupNode.QuestId), tostring(self.PopupChain and self.PopupChain.QuestChainId))
  return self.PopupNode, Chain or self.PopupChain
end

function M:OnPopupReviewClicked(Obj, Node, Chain)
  QRLog("QRBacktrack", "点回溯 节点表=%s 节点=%s 链表=%s 链=%s", tostring(Node), tostring(Node and Node.QuestId), tostring(Chain), tostring(Chain and Chain.QuestChainId))
  Node, Chain = self:ResolvePopupTarget(Node, Chain)
  local DoingNode = self:FindDoingNode(Chain, Node)
  QRLog("QRBacktrack", "点回溯 进行中节点=%s", tostring(DoingNode and DoingNode.QuestId))
  if DoingNode then
    self:ShowBacktrackConfirm(string.format(GText(TextKey.BacktrackConfirm), self:GetNodeDisplayName(Node), self:GetNodeDisplayName(DoingNode)), function()
      QRLog("QRBacktrack", "确认回溯 节点表=%s 节点=%s", tostring(Node), tostring(Node and Node.QuestId))
      self:DoReview(Node, Chain)
    end, TextKey.PopupTipKeep)
    return
  end
  self:DoReview(Node, Chain)
end

function M:OnPopupStopClicked(Obj, Node, Chain)
  QRLog("QRBacktrack", "点终止回溯 Node=%s 链=%s", tostring(Node and Node.QuestId), tostring(Chain and Chain.QuestChainId))
  Node, Chain = self:ResolvePopupTarget(Node, Chain)
  self:ShowBacktrackConfirm(string.format(GText(TextKey.StopConfirm), self:GetNodeDisplayName(Node)), function()
    QRLog("QRBacktrack", "确认终止回溯 Node=%s", tostring(Node and Node.QuestId))
    self:DoStopReview(Node, Chain)
  end, TextKey.PopupTipLost)
end

function M:AcquireBacktrackRequest(Kind)
  if self.bBacktrackRequesting then
    return false, 0
  end
  self.BacktrackRequestSeq = (self.BacktrackRequestSeq or 0) + 1
  local ReqId = self.BacktrackRequestSeq
  self.bBacktrackRequesting = true
  self.BacktrackRequestKind = Kind
  self.BacktrackRequestId = ReqId
  return true, ReqId
end

function M:ClearBacktrackRequest(ReqId)
  if nil ~= ReqId and ReqId ~= self.BacktrackRequestId then
    return
  end
  self.bBacktrackRequesting = false
  self.BacktrackRequestKind = nil
  self.BacktrackRequestId = nil
  self:SetPopupRequesting(false)
end

function M:DoReview(Node, Chain)
  if not Node or not Node.QuestId then
    QRLog("QRBacktrack", "回溯中止：Node 无效")
    return
  end
  local Avatar = GWorld and GWorld:GetAvatar()
  if not Avatar then
    QRLog("QRBacktrack", "回溯中止：无 Avatar，只走本地表现")
    self:ApplyReviewLocal(Node, Chain)
    return
  end
  local Acquired, ReqId = self:AcquireBacktrackRequest("Redo")
  if not Acquired then
    QRLog("QRBacktrack", "回溯中止：上一次请求（%s）还没回来", tostring(self.BacktrackRequestKind))
    return
  end
  QRLog("QRBacktrack", "发回溯请求 QuestId=%s 链=%s", tostring(Node.QuestId), tostring(Chain and Chain.QuestChainId))
  self:SetPopupRequesting(true)
  
  local function OnRedoRet(Ret, QuestId)
    if not IsValid(self) then
      return
    end
    if ReqId ~= self.BacktrackRequestId then
      return
    end
    self:ClearBacktrackRequest(ReqId)
    QRLog("QRBacktrack", "回溯回包 QuestId=%s Ret=%s", tostring(QuestId), tostring(Ret))
    if not ErrorCode:Check(Ret) then
      return
    end
    self:ApplyReviewLocal(Node, Chain)
  end
  
  Avatar:RedoQuestBacktrack(Node.QuestId, OnRedoRet)
end

function M:DoStopReview(Node, Chain)
  local QuestChainId = Chain and Chain.QuestChainId
  local Avatar = GWorld and GWorld:GetAvatar()
  if not Avatar or not QuestChainId then
    QRLog("QRBacktrack", "终止回溯中止：无 Avatar 或缺链 ID ChainId=%s", tostring(QuestChainId))
    self:ApplyStopLocal(Node, Chain)
    return
  end
  local Acquired, ReqId = self:AcquireBacktrackRequest("GiveUp")
  if not Acquired then
    QRLog("QRBacktrack", "终止回溯中止：上一次请求（%s）还没回来", tostring(self.BacktrackRequestKind))
    return
  end
  QRLog("QRBacktrack", "发终止回溯请求 链=%s", tostring(QuestChainId))
  
  local function OnGiveUpRet(Ret, Id)
    if not IsValid(self) then
      return
    end
    if ReqId ~= self.BacktrackRequestId then
      return
    end
    self:ClearBacktrackRequest(ReqId)
    QRLog("QRBacktrack", "终止回溯回包 链=%s Ret=%s", tostring(Id), tostring(Ret))
    if not ErrorCode:Check(Ret) then
      return
    end
    self:ApplyStopLocal(Node, Chain)
  end
  
  Avatar:GiveUpQuestBacktrack(QuestChainId, OnGiveUpRet)
end

function M:ApplyReviewLocal(Node, Chain)
  QuestReviewDataManager:MarkChainAfterRedo(Chain, Node)
  self:RefreshTree(true)
  self:RefreshOpenPopup(Node, Chain)
  local Avatar = GWorld and GWorld:GetAvatar()
  if Avatar and Avatar.SetQuestTracking and Chain and Chain.QuestChainId then
    Avatar:SetQuestTracking(Chain.QuestChainId)
  end
  self:OpenTrackMap(Chain)
end

function M:OpenTrackMap(Chain)
  local UIManager = UIManager(self)
  if not UIManager or not UIManager.LoadUINew then
    QRLog("QRBacktrack", "跳图 中止：UIManager 不可用")
    return
  end
  local Map = UIManager:LoadUINew("LevelMapMain", true)
  if not IsValid(Map) then
    QRLog("QRBacktrack", "跳图 中止：LevelMapMain 无效")
    return
  end
  local QuestChainId = Chain and Chain.QuestChainId
  local RealMap = Map.RealWildMap
  QRLog("QRBacktrack", "跳图 地图=%s 链=%s RealWildMap=%s 有定位=%s", tostring(Map), tostring(QuestChainId), tostring(RealMap), tostring(nil ~= RealMap and nil ~= RealMap.ChangeRegionForSmartIndicator))
  if not (QuestChainId and IsValid(RealMap)) or not RealMap.ChangeRegionForSmartIndicator then
    QRLog("QRBacktrack", "跳图 中止：缺链 ID 或 RealWildMap 不能定位")
    return
  end
  local Avatar = GWorld and GWorld:GetAvatar()
  local QuestChain = Avatar and Avatar.QuestChains and Avatar.QuestChains[QuestChainId]
  local TargetSubRegionId = 0
  if MissionIndicatorManager and MissionIndicatorManager.GetTargetTaskSubRegionId then
    TargetSubRegionId = MissionIndicatorManager:GetTargetTaskSubRegionId(QuestChainId, QuestChain and QuestChain.DoingQuestId) or 0
  end
  QRLog("QRBacktrack", "跳图 目标区域=%s 进行中任务=%s", tostring(TargetSubRegionId), tostring(QuestChain and QuestChain.DoingQuestId))
  RealMap:ChangeRegionForSmartIndicator(TargetSubRegionId, QuestChainId)
end

function M:SetPopupRequesting(bRequesting)
  local Popup = self.NodePopup
  if IsValid(Popup) then
    Popup:SetRequesting(bRequesting)
  end
end

function M:ApplyStopLocal(Node, Chain)
  QuestReviewDataManager:MarkChainAfterGiveUp(Chain)
  self:RefreshTree(true)
  self:RefreshOpenPopup(Node, Chain)
end

function M:RefreshOpenPopup(Node, Chain)
  local Popup = self.NodePopup
  if not (self.bNodePopupOpen and IsValid(Popup)) or not Popup.RefreshPopupInfo then
    return
  end
  if not Node or not Node.QuestId then
    QRLog("QRBacktrack", "刷新侧栏 目标为空，保持当前=%s", tostring(Popup.Node and Popup.Node.QuestId))
    return
  end
  local Tile = Node and self:FindTileByQuestId(Node.QuestId)
  if Tile then
    Node = Tile.Node or Node
    Chain = Tile.Chain or Chain
  end
  self.PopupNode = Node
  Popup.Node = Node
  if Chain then
    Popup.Chain = Chain
  end
  Popup:RefreshPopupInfo()
  self:NotifyTabStyleRequested()
end

function M:FindDoingNode(Chain, Node)
  local Doing = CommonConst.QuestBacktrackNodeState.Doing
  for _, Other in ipairs(Chain and Chain.Nodes or {}) do
    if Other ~= Node and Other.State == Doing then
      return Other
    end
  end
  for _, OtherChain in ipairs(self.Chains or {}) do
    if OtherChain ~= Chain then
      for _, Other in ipairs(OtherChain.Nodes or {}) do
        if Other.State == Doing then
          return Other
        end
      end
    end
  end
  return nil
end

function M:GetNodeDisplayName(Node)
  if not Node then
    return ""
  end
  local Name = GText(Node.NameText) or ""
  return "" ~= Name and Name or tostring(Node.QuestId)
end

function M:InitZoomSlider()
  if self.bZoomSliderInited then
    return
  end
  local Slider = self.Slider_Zoom
  if not Slider or not Slider.Init then
    return
  end
  self.bZoomSliderInited = true
  Slider:Init({
    InitValue = DEFAULT_ZOOM * ZOOM_SLIDER_SCALE,
    MinValue = MIN_ZOOM * ZOOM_SLIDER_SCALE,
    MaxValue = MAX_ZOOM * ZOOM_SLIDER_SCALE,
    ClickInterval = ZOOM_CLICK_STEP * ZOOM_SLIDER_SCALE,
    MinusBtnCallback = self.OnZoomSliderValueChanged,
    AddBtnCallback = self.OnZoomSliderValueChanged,
    SliderChangeCallback = self.OnZoomSliderValueChanged,
    OwnerPanel = self,
    ForbidGamePadLTRTKey = false,
    ForbidGamePadRSKey = false
  })
  self:ForbidSliderFocus(Slider)
end

function M:ForbidSliderFocus(Slider)
  if not IsValid(Slider) then
    return
  end
  Slider.bIsFocusable = false
  self.SliderFocusWidgets = {
    Slider,
    Slider.Slider,
    Slider.Slider_Controller
  }
  self:RefreshSliderNavRules()
end

function M:RefreshSliderNavRules()
  local Widgets = self.SliderFocusWidgets
  if not Widgets then
    return
  end
  local Tile = self.GamepadFocusTile
  local Widget = Tile and self:GetNodeWidgetByTile(Tile)
  local Target = IsValid(Widget) and self:GetNodeFocusTarget(Widget) or nil
  for _, Slider in ipairs(Widgets) do
    if IsValid(Slider) then
      if IsValid(Target) then
        Slider:SetNavigationRuleExplicit(UE4.EUINavigation.Left, Target)
        Slider:SetNavigationRuleExplicit(UE4.EUINavigation.Right, Target)
        Slider:SetNavigationRuleExplicit(UE4.EUINavigation.Up, Target)
        Slider:SetNavigationRuleExplicit(UE4.EUINavigation.Down, Target)
      else
        Slider:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Escape)
        Slider:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Escape)
        Slider:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Escape)
        Slider:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Escape)
      end
    end
  end
end

function M:OnZoomSliderValueChanged(CurrentSliderValue)
  if self.bIsSyncingZoomToSlider then
    return
  end
  self.bUserAdjustedView = true
  self:ZoomAtAnchor(CurrentSliderValue / ZOOM_SLIDER_SCALE)
end

return M

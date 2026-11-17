require("UnLua")
local CommonConst = require("CommonConst")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local TextKey = {
  LockedName = "UI_QuestReview_01"
}
local ICON_PAGE = {
  Locked = 0,
  Normal = 1,
  Doing = 2,
  Finished = 3
}
local PORT_NAME_LEFT = "Node_L"
local PORT_NAME_RIGHT = "Node_R"
local DESC_INDEX_NORMAL = 0
local DESC_INDEX_LOCKED = 1

local function ResolveIconKey(Node)
  local NodeState = CommonConst.QuestBacktrackNodeState
  if not Node or Node.Progress == CommonConst.QuestBacktrackNodeProgress.Locked then
    return "Locked"
  end
  if Node.State == NodeState.Doing then
    return "Doing"
  end
  if Node.State == NodeState.Finish or Node.Progress == CommonConst.QuestBacktrackNodeProgress.Finished then
    return "Finished"
  end
  return "Normal"
end

local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.Node = nil
  self.Chain = nil
  self.ClickedObj = nil
  self.ClickedFunc = nil
  self.FocusedObj = nil
  self.FocusedFunc = nil
  self.bFocused = false
  self:BindOwnClick()
  self.bIsFocusable = false
  self.Btn_Click.IsFocusable = true
end

function M:Destruct()
  self:UnbindOwnClick()
  self.Node = nil
  self.Chain = nil
  self.ClickedObj = nil
  self.ClickedFunc = nil
  self.FocusedObj = nil
  self.FocusedFunc = nil
  self.bFocused = false
end

function M:Init(Node, Chain)
  self.Node = Node
  self.Chain = Chain
  self:RefreshNodeInfo()
end

function M:BindEventOnClicked(Obj, Func)
  self.ClickedObj = Obj
  self.ClickedFunc = Func
end

function M:BindEventOnFocused(Obj, Func)
  self.FocusedObj = Obj
  self.FocusedFunc = Func
end

function M:UnbindEventOnClicked()
  self.ClickedObj = nil
  self.ClickedFunc = nil
end

function M:RefreshNodeInfo()
  local Node = self.Node
  if not Node then
    return
  end
  self:ApplyIconPage()
  local bLocked = Node.Progress == CommonConst.QuestBacktrackNodeProgress.Locked
  if bLocked then
    self.Text_Name:SetText(GText(TextKey.LockedName) or "")
  else
    local Name = GText(Node.NameText) or ""
    self.Text_Name:SetText("" ~= Name and Name or tostring(Node.QuestId))
  end
  if not bLocked then
    self.Text_Desc:SetText(GText(Node.DescText) or "")
  end
  self:RefreshNodeAppearance(Node, bLocked)
end

function M:RefreshDescSwitcher(bLocked)
  self.WS_Desc:SetActiveWidgetIndex(bLocked and DESC_INDEX_LOCKED or DESC_INDEX_NORMAL)
end

function M:SetWidgetVisible(Widget, bVisible)
  if Widget then
    Widget:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:ApplyIconPage()
  self.WS_Icon:SetActiveWidgetIndex(ICON_PAGE[ResolveIconKey(self.Node)])
end

function M:GetFocusTarget()
  return self.Btn_Click
end

function M:BindOwnClick()
  local Button = self.Btn_Click
  Button.OnClicked:Add(self, self.OnOwnClick)
  Button.OnHovered:Add(self, self.OnOwnHover)
  Button.OnUnhovered:Add(self, self.OnOwnUnhover)
end

function M:UnbindOwnClick()
  local Button = self.Btn_Click
  Button.OnClicked:Remove(self, self.OnOwnClick)
  Button.OnHovered:Remove(self, self.OnOwnHover)
  Button.OnUnhovered:Remove(self, self.OnOwnUnhover)
end

function M:OnOwnClick()
  if self.ClickedFunc then
    self.ClickedFunc(self.ClickedObj, self.Node, self.Chain)
  end
end

function M:OnOwnHover()
  if self.Hover then
    self:PlayAnimation(self.Hover)
  end
end

function M:OnOwnUnhover()
  if self.bFocused then
    return
  end
  if self.Unhover then
    self:PlayAnimation(self.Unhover)
  end
end

function M:SetGamepadFocused(bFocused)
  bFocused = bFocused and true or false
  if self.bFocused == bFocused then
    return
  end
  self.bFocused = bFocused
  if bFocused then
    self:OnOwnHover()
  else
    self:OnOwnUnhover()
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  self:SetGamepadFocused(true)
  if self.FocusedFunc then
    self.FocusedFunc(self.FocusedObj, self, true)
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  self:SetGamepadFocused(false)
  if self.FocusedFunc then
    self.FocusedFunc(self.FocusedObj, self, false)
  end
end

function M:PinSize(Width, Height)
  if not Width or not Height then
    return false
  end
  local Main = self.Main
  if not IsValid(Main) then
    Main = Widgets.Find(self, "Main")
    self.Main = Main
  end
  local Slot = Main and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Main)
  if not Slot then
    return false
  end
  Slot:SetAutoSize(false)
  Slot:SetSize(UE4.FVector2D(Width, Height))
  return true
end

function M:GetPortOffsetLeft()
  return self:GetPortOffset(PORT_NAME_LEFT)
end

function M:GetPortOffsetRight()
  return self:GetPortOffset(PORT_NAME_RIGHT)
end

function M:GetPortOffset(PortName)
  local Port = self[PortName]
  if not IsValid(Port) then
    return nil, false
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Port)
  if not Slot then
    return nil, false
  end
  local Size = self:GetDesiredSize()
  if not Size or (Size.X or 0) <= 0 or (Size.Y or 0) <= 0 then
    return nil, true
  end
  local Anchors = Slot:GetAnchors()
  local Pos = Slot:GetPosition()
  return {
    X = (Anchors.Minimum.X - 0.5) * Size.X + Pos.X,
    Y = (Anchors.Minimum.Y - 0.5) * Size.Y + Pos.Y
  }, true
end

return M

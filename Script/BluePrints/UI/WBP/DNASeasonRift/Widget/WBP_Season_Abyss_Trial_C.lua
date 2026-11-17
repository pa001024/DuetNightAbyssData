require("UnLua")
local UIUtils = require("Utils.UIUtils")
local GText = _ENV.GText
local string_format = string.format
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.Content = nil
  self.bInteractionFocused = false
  self.bInteractionHovered = false
  self.InteractionState = nil
  self.InteractionAnimation = nil
end

function M:FindTextPageIndex()
  if not self.WS_Type or not self.Text_Name then
    return -1
  end
  local Node = self.Text_Name
  for _ = 1, 12 do
    local OkParent, Parent = pcall(function()
      return Node:GetParent()
    end)
    if not OkParent or not Parent then
      return -1
    end
    if Parent == self.WS_Type then
      local OkIdx, Idx = pcall(function()
        return self.WS_Type:GetChildIndex(Node)
      end)
      if OkIdx and type(Idx) == "number" then
        return Idx
      end
      return -2
    end
    Node = Parent
  end
  return -1
end

function M:OnListItemObjectSet(Content)
  self:ClearInteractionState()
  self:PlayInteractionState("Normal")
  self.Content = Content
  if not Content then
    DebugPrint("[RiftDetail][Trial] OnListItemObjectSet 收到 nil Content")
    return
  end
  local NumPages = -1
  if self.WS_Type and self.WS_Type.GetNumWidgets then
    local Ok, N = pcall(function()
      return self.WS_Type:GetNumWidgets()
    end)
    NumPages = Ok and N or -2
  end
  local TextPage = self:FindTextPageIndex()
  local bEmpty = Content.IsEmpty or not Content.Icon and not Content.DetailTitle
  if self.WS_Type then
    local WantIndex
    if Content.Icon then
      WantIndex = 0
    elseif TextPage >= 0 then
      WantIndex = TextPage
    else
      WantIndex = nil
    end
    if WantIndex and NumPages > 0 and WantIndex > NumPages - 1 then
      WantIndex = NumPages - 1
    end
    if WantIndex then
      self.WS_Type:SetActiveWidgetIndex(WantIndex)
    end
  end
  if self.Icon_Trial then
    if Content.Icon then
      local Icon = LoadObject(Content.Icon)
      if Icon then
        self.Icon_Trial:SetBrushResourceObject(Icon)
      else
        DebugPrint(string_format("[RiftDetail][Trial] 图标加载失败 Icon=%s", tostring(Content.Icon)))
      end
    end
    self.Icon_Trial:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Text_Name then
    self.Text_Name:SetText(Content.Title or "")
    self.Text_Name:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Text_Trial then
    self.Text_Trial:SetText(Content.DetailTitle or "")
    self.Text_Trial:SetVisibility(bEmpty and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Text_Desc then
    self.Text_Desc:SetText(Content.DetailDesc or "")
    self.Text_Desc:SetVisibility(Content.DetailDesc and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:PlayInteractionState(State)
  if self.InteractionState == State then
    return
  end
  local PreviousAnimation = self.InteractionAnimation
  self.InteractionState = State
  self.InteractionAnimation = nil
  if IsValid(PreviousAnimation) then
    self:StopAnimation(PreviousAnimation)
  end
  local Animation = self[State]
  if IsValid(Animation) then
    self.InteractionAnimation = Animation
    self:PlayAnimation(Animation)
  end
end

function M:RefreshInteractionState()
  local bGamepad = UIUtils.IsGamepadInput()
  local bHover = bGamepad and self.bInteractionFocused or not bGamepad and self.bInteractionHovered
  if bHover then
    self:PlayInteractionState("Hover")
  elseif "Hover" == self.InteractionState then
    self:PlayInteractionState("UnHover")
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  self.bInteractionFocused = true
  self:RefreshInteractionState()
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  self.bInteractionFocused = false
  self:RefreshInteractionState()
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  if UIUtils.IsGamepadInput() then
    return
  end
  self.bInteractionHovered = true
  self:RefreshInteractionState()
end

function M:OnMouseLeave(MouseEvent)
  self.bInteractionHovered = false
  self:RefreshInteractionState()
end

function M:ClearInteractionState()
  local Animation = self.InteractionAnimation
  self.InteractionAnimation = nil
  self.InteractionState = nil
  self.bInteractionFocused = false
  self.bInteractionHovered = false
  if IsValid(Animation) then
    self:StopAnimation(Animation)
  end
end

function M:BP_OnEntryReleased()
  self:ClearInteractionState()
  self.Content = nil
end

function M:Destruct()
  self:ClearInteractionState()
  self.Content = nil
  self.bInteractionFocused = nil
  self.bInteractionHovered = nil
end

return M

require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local ipairs = _ENV.ipairs
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local UpgradeClickInterval = 0.35

local function FindChild(Panel, Name)
  if not IsValid(Panel) then
    return nil
  end
  for Index = 0, Panel:GetChildrenCount() - 1 do
    local Child = Panel:GetChildAt(Index)
    if Child:GetName() == Name then
      return Child
    end
  end
end

function M:Initialize(Initializer)
  self.NodeInfo, self.TreeOwner, self.bActivated = nil, nil, nil
  self.BaseStateName, self.bReminding, self.FeedbackAnimation = nil, false, nil
  self.FeedbackCallback, self.FeedbackGeneration = nil, 0
  self.LastUpgradeClickAt = nil
  self.IconResource, self.bSelected, self.ButtonAnimationNames = nil, nil, nil
end

function M:EMAfterInitialize()
  M.Super.EMAfterInitialize(self)
  self.ButtonAnimationNames = {
    NormalAnimName = self.Btn_Click.NormalAnimName,
    HoverAnimName = self.Btn_Click.HoverAnimName,
    UnhoverAnimName = self.Btn_Click.UnhoverAnimName,
    PressAnimName = self.Btn_Click.PressAnimName
  }
  self.Btn_Click.ClickAnimName = "None"
end

function M:Construct()
  self.Btn_Click.OnClicked:Add(self, self.OnClicked)
  self.Btn_Click.OnHovered:Add(self, self.OnHovered)
  self.bIsFocusable = true
  self:SetIsDealWithVirtualAccept(true)
  local Main = self.Image_Icon:GetParent()
  for _, Name in ipairs({
    "SelectLight_1",
    "SelectLight_2",
    "VX_Wave",
    "VX_RemindGlow_7",
    "Image_Select"
  }) do
    local Effect = FindChild(Main, Name)
    if IsValid(Effect) and Effect:GetVisibility() ~= UIConst.VisibilityOp.Collapsed then
      Effect:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    end
  end
end

function M:Init(Info, TreeOwner)
  self.NodeInfo, self.TreeOwner = Info, TreeOwner
  self:Refresh(Info)
end

function M:GetBaseState(Info)
  if Info.bActivated then
    if Info.Style == "L" and Info.Level < Info.MaxLevel then
      return "Half_Normal"
    end
    return "Max_Normal"
  end
  if Info.bCanActivate then
    return Info.Style == "L" and "None_Normal" or "Diasable_Normal"
  end
  local bShortage = false
  for _, Reason in ipairs(Info.BlockReasons or {}) do
    if Reason == Common.Reason.PrerequisiteLocked or Reason == Common.Reason.StageLocked or Reason == Common.Reason.PreviousStageIncomplete then
      return "Lock_Normal"
    end
    if Reason == Common.Reason.InsufficientMaterials then
      bShortage = true
    end
  end
  return bShortage and "Diasable_Normal" or "Lock_Normal"
end

local function StopBaseAnimation(self)
  local Animation = self.BaseStateName and self[self.BaseStateName]
  self.BaseStateName = nil
  if IsValid(Animation) then
    self:StopAnimation(Animation)
  end
end

local function ResetReminder(self)
  if not self.bReminding then
    return
  end
  self.bReminding = false
  if IsValid(self.Remind) then
    self:StopAnimation(self.Remind)
  end
  if IsValid(self.Remind_Normal) then
    self:PlayAnimation(self.Remind_Normal, 0, 1, UE4.EUMGSequencePlayMode.Forward, 1, false)
    self:FlushAnimations()
    self:StopAnimation(self.Remind_Normal)
  end
  StopBaseAnimation(self)
end

function M:ApplyNodeState()
  local Info = self.NodeInfo
  if not Info or IsValid(self.FeedbackAnimation) then
    return
  end
  local Name = self:GetBaseState(Info)
  local bRemind = not Info.bActivated and Info.bCanActivate == true
  if self.bReminding and not bRemind then
    ResetReminder(self)
  end
  if Name ~= self.BaseStateName then
    StopBaseAnimation(self)
    self.BaseStateName = Name
    local Animation = Name and self[Name]
    if IsValid(Animation) then
      self:PlayAnimation(Animation, 0, 1, UE4.EUMGSequencePlayMode.Forward, 1, false)
    end
  end
  self.bReminding = bRemind
  if bRemind and IsValid(self.Remind) and not self:IsAnimationPlaying(self.Remind) then
    self:PlayAnimation(self.Remind, 0, 0)
  end
end

function M:Refresh(Info)
  self.NodeInfo, self.bActivated = Info, Info.bActivated
  if self.IconResource == nil or self.IconResource ~= Info.Icon then
    UI.SetMaterialIcon(self.Image_Icon, Info.Icon)
    self.IconResource = Info.Icon
  end
  self:ApplyNodeState()
end

function M:PlayOperationFeedback(Operation, RequestedAt)
  local Animation
  if Operation == Common.Operation.Activate then
    Animation = self.UnLock
  elseif Operation == Common.Operation.Upgrade and self.NodeInfo and self.NodeInfo.Style == "L" then
    Animation = self.LevelUp
    local ClickAt = RequestedAt or UE4.UGameplayStatics.GetRealTimeSeconds(self)
    local PreviousClickAt = self.LastUpgradeClickAt
    self.LastUpgradeClickAt = ClickAt
    if PreviousClickAt and ClickAt - PreviousClickAt < UpgradeClickInterval then
      return
    end
    if IsValid(self.FeedbackAnimation) then
      return
    end
  end
  if not IsValid(Animation) then
    return
  end
  self:CancelOperationFeedback()
  StopBaseAnimation(self)
  ResetReminder(self)
  self.FeedbackAnimation = Animation
  local Generation = self.FeedbackGeneration
  
  function self.FeedbackCallback(Widget)
    if Widget.FeedbackGeneration == Generation and Widget.FeedbackAnimation == Animation then
      Widget:OnOperationFeedbackFinished()
    end
  end
  
  self:BindToAnimationFinished(Animation, {
    self,
    self.FeedbackCallback
  })
  self:PlayAnimation(Animation, 0, 1, UE4.EUMGSequencePlayMode.Forward, 1, false)
end

function M:CancelOperationFeedback()
  self.FeedbackGeneration = (self.FeedbackGeneration or 0) + 1
  local Animation, Callback = self.FeedbackAnimation, self.FeedbackCallback
  self.FeedbackAnimation, self.FeedbackCallback = nil, nil
  if IsValid(Animation) then
    if Callback then
      self:UnbindFromAnimationFinished(Animation, {self, Callback})
    end
    self:StopAnimation(Animation)
    local Effect
    if Animation == self.UnLock and IsValid(self.Image_Icon) then
      Effect = FindChild(self.Image_Icon:GetParent(), "FX_Niagara")
    elseif Animation == self.LevelUp then
      Effect = self.NiagaraSystemWidget_68
    end
    if IsValid(Effect) then
      Effect:SetAutoActivate(false)
    end
  end
end

function M:OnOperationFeedbackFinished()
  if not IsValid(self.FeedbackAnimation) then
    return
  end
  self:CancelOperationFeedback()
  self:ApplyNodeState()
  if not self.bSelected and IsValid(self.Normal) then
    self:PlayAnimation(self.Normal)
  end
end

function M:SetSelected(bSelected)
  if self.bSelected == bSelected then
    return
  end
  local bWasSelected = self.bSelected == true
  self.bSelected = bSelected
  for Field, Name in pairs(self.ButtonAnimationNames or {}) do
    self.Btn_Click[Field] = bSelected and "None" or Name
  end
  if bSelected then
    for _, Name in ipairs({
      "Normal",
      "Hover",
      "UnHover",
      "Press"
    }) do
      local Animation = self[Name]
      if IsValid(Animation) then
        self:StopAnimation(Animation)
      end
    end
    if IsValid(self.Click) then
      self:PlayAnimation(self.Click, 0, 1, UE4.EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif bWasSelected then
    if IsValid(self.Click) then
      self:StopAnimation(self.Click)
    end
    if IsValid(self.Normal) then
      self:PlayAnimation(self.Normal)
    end
  end
end

function M:OnHovered()
  local Page = IsValid(self.TreeOwner) and self.TreeOwner.PageOwner
  if IsValid(Page) and not Page.bGamepad and self.NodeInfo then
    Page.LastHoveredNodeId = self.NodeInfo.NodeId
  end
end

function M:OnPreviewKeyDown(Geometry, Event)
  local Page = IsValid(self.TreeOwner) and self.TreeOwner.PageOwner
  if IsValid(Page) then
    return Page:HandleSeasonPreviewKeyDown(Geometry, Event)
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:OnAnalogValueChanged(Geometry, Event)
  local Page = IsValid(self.TreeOwner) and self.TreeOwner.PageOwner
  if IsValid(Page) then
    return Page:HandleSeasonAnalogValueChanged(Geometry, Event)
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:OnClicked()
  if IsValid(self.TreeOwner) and self.NodeInfo then
    self.TreeOwner:OnNodeClicked(self.NodeInfo.NodeId)
  end
end

function M:GetEndpoint(Name)
  local Point, Main = self["Node_" .. Name], self.Image_Icon:GetParent()
  if not IsValid(Point) or not IsValid(Main) then
    return nil
  end
  local PointSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Point)
  local MainSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Main)
  local Position = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self):GetPosition()
  local Size, Offset, Alignment = MainSlot:GetSize(), MainSlot:GetPosition(), MainSlot:GetAlignment()
  local Anchor, PointPosition = PointSlot:GetAnchors().Minimum, PointSlot:GetPosition()
  local PointSize, PointAlignment = PointSlot:GetSize(), PointSlot:GetAlignment()
  return FVector2D(Position.X + Offset.X + (Anchor.X - Alignment.X) * Size.X + PointPosition.X - PointAlignment.X * PointSize.X, Position.Y + Offset.Y + (Anchor.Y - Alignment.Y) * Size.Y + PointPosition.Y - PointAlignment.Y * PointSize.Y)
end

function M:Destruct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Remove(self, self.OnClicked)
    self.Btn_Click.OnHovered:Remove(self, self.OnHovered)
  end
  self:CancelOperationFeedback()
  if IsValid(self.Remind) then
    self:StopAnimation(self.Remind)
  end
  if IsValid(self.Remind_Normal) then
    self:StopAnimation(self.Remind_Normal)
  end
  StopBaseAnimation(self)
  self.LastUpgradeClickAt = nil
  self.BaseStateName, self.bReminding, self.IconResource, self.bSelected, self.ButtonAnimationNames = nil, nil, nil, nil, nil
  self.NodeInfo, self.TreeOwner, self.bActivated = nil, nil, nil
end

return M

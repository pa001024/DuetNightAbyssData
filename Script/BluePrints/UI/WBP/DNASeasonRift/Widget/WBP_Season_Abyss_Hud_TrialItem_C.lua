require("UnLua")
local CommonConst = require("CommonConst")
local ChallengeState = CommonConst.DNARiftChallengeState
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.Data = nil
  self.LastState = nil
  self.bFolded = false
  self.bFoldApplied = false
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  self:SetData(Content)
end

function M:SetData(Data)
  if not Data then
    return
  end
  self.Data = Data
  self:RenderTexts(Data)
  self:RenderIcon(Data.IconPath)
  self:RenderFolded(Data.bFolded == true)
  self:RenderState(Data.State)
end

function M:StopFoldAnimations(Except)
  if self.Fold and self.Fold ~= Except then
    self:StopAnimation(self.Fold)
  end
  if self.Expand and self.Expand ~= Except then
    self:StopAnimation(self.Expand)
  end
end

function M:RenderTexts(Data)
  if self.Text_Target then
    self.Text_Target:SetText(Data.Text_Target or "")
  end
  if self.Text_Progress then
    self.Text_Progress:SetText(Data.Text_Progress or "")
  end
  if self.Text_Complete then
    self.Text_Complete:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Text_Reward then
    local RewardText = Data.Text_Reward or ""
    self.Text_Reward:SetText(RewardText)
    local bShowReward = "" ~= RewardText and Data.bFolded ~= true
    self.Text_Reward:SetVisibility(bShowReward and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:RenderIcon(IconPath)
  if not self.Icon_Challenge then
    return
  end
  if not IconPath or "" == IconPath then
    self.Icon_Challenge:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local Icon = LoadObject(IconPath)
  if Icon then
    self.Icon_Challenge:SetBrushResourceObject(Icon)
    self.Icon_Challenge:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    DebugPrint("Error RiftTrialItem:RenderIcon 图标加载失败", IconPath)
    self.Icon_Challenge:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RenderState(State)
  if not State then
    return
  end
  local bSuccess = State == ChallengeState.Success
  local bFailed = State == ChallengeState.Failed
  if not bSuccess and not bFailed then
    if self.Icon_Finish then
      self.Icon_Finish:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if self.VX_FinishGlow1 then
      self.VX_FinishGlow1:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if self.Icon_Fail then
      self.Icon_Fail:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if self.LastState ~= State then
    if bSuccess and self.Finish then
      self:PlayAnimation(self.Finish)
    elseif bFailed and self.Fail then
      self:PlayAnimation(self.Fail)
    end
    self.LastState = State
  end
end

function M:RenderFolded(bFolded)
  if self.bFoldApplied and self.bFolded == bFolded then
    return
  end
  local bFirstApply = not self.bFoldApplied
  self.bFolded = bFolded
  self.bFoldApplied = true
  if bFirstApply then
    local NormalAnim = bFolded and self.Fold_Normal or self.Expand_Normal
    self:StopFoldAnimations()
    if NormalAnim then
      self:PlayAnimation(NormalAnim)
    end
    return
  end
  if bFolded then
    self:StopFoldAnimations(self.Fold)
    if self.Fold then
      self:PlayAnimation(self.Fold)
    end
  else
    self:StopFoldAnimations(self.Expand)
    if self.Expand then
      self:PlayAnimation(self.Expand)
    end
  end
end

function M:ResetDisplay()
  self.Data = nil
  self.LastState = nil
  self.bFolded = false
  self.bFoldApplied = false
  if self.Text_Target then
    self.Text_Target:SetText("")
  end
  if self.Text_Progress then
    self.Text_Progress:SetText("")
  end
  if self.Text_Complete then
    self.Text_Complete:SetText("")
    self.Text_Complete:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Text_Reward then
    self.Text_Reward:SetText("")
    self.Text_Reward:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Icon_Challenge then
    self.Icon_Challenge:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Icon_Finish then
    self.Icon_Finish:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.VX_FinishGlow1 then
    self.VX_FinishGlow1:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Icon_Fail then
    self.Icon_Fail:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.StopAllAnimations then
    self:StopAllAnimations()
  end
end

function M:BP_OnEntryReleased()
  self:ResetDisplay()
end

function M:Destruct()
  self:ResetDisplay()
end

return M

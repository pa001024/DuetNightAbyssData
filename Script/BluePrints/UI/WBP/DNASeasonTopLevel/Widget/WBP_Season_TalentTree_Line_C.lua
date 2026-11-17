require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:SetEndpoints(Start, Finish)
  local X, Y = Finish.X - Start.X, Finish.Y - Start.Y
  local Length = math.sqrt(X * X + Y * Y)
  UI.Show(self, Length > 0)
  if Length <= 0 then
    return
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
  Slot:SetAlignment(FVector2D(0, 0.5))
  Slot:SetPosition(Start)
  Slot:SetSize(FVector2D(Length, 28))
  self:SetRenderTransformPivot(FVector2D(0, 0.5))
  self:SetRenderTransformAngle(math.deg(math.atan(Y, X)))
end

function M:Initialize(Initializer)
  self.bActivated = nil
end

function M:SetActivated(bActivated)
  bActivated = true == bActivated
  if self.bActivated == bActivated then
    return
  end
  self.bActivated = bActivated
  if IsValid(self.Unlock) then
    self:UnbindAllFromAnimationFinished(self.Unlock)
  end
  for _, Animation in ipairs({
    self.Normal,
    self.Unlock,
    self.Unlock_Loop
  }) do
    if IsValid(Animation) then
      self:StopAnimation(Animation)
    end
  end
  self:ApplyActiveState()
end

function M:PlayUnlock()
  if not self.bActivated or not IsValid(self.Unlock) then
    return
  end
  for _, Animation in ipairs({
    self.Normal,
    self.Unlock_Loop
  }) do
    if IsValid(Animation) then
      self:StopAnimation(Animation)
    end
  end
  self:UnbindAllFromAnimationFinished(self.Unlock)
  self:StopAnimation(self.Unlock)
  self:BindToAnimationFinished(self.Unlock, {
    self,
    self.OnUnlockFinished
  })
  self:PlayAnimation(self.Unlock)
end

function M:ApplyActiveState()
  local Animation = self.bActivated and self.Unlock_Loop or self.Normal
  if IsValid(Animation) then
    self:PlayAnimation(Animation, 0, 1)
  end
end

function M:OnUnlockFinished()
  self:UnbindAllFromAnimationFinished(self.Unlock)
  if self.bActivated then
    self:ApplyActiveState()
  end
end

function M:Destruct()
  if IsValid(self.Unlock) then
    self:UnbindAllFromAnimationFinished(self.Unlock)
  end
  self.bActivated = nil
end

return M

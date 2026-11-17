require("UnLua")
local CommonConst = require("CommonConst")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.WS_Line = Widgets.Find(self, "WS_Line")
end

function M:Init(Length, LineState, Angle, NativeW)
  self:ApplyTransform(Length, Angle, NativeW)
  self.WS_Line:SetActiveWidgetIndex(LineState or CommonConst.QuestBacktrackLineState.Unlocked)
  self:PlayRandomLoop()
end

function M:PlayRandomLoop()
  if self.bLoopStarted then
    return
  end
  self.bLoopStarted = true
  local Loops = {}
  for _, Anim in ipairs({
    self.Loop1,
    self.Loop2,
    self.Loop3
  }) do
    if Anim then
      Loops[#Loops + 1] = Anim
    end
  end
  if #Loops > 0 then
    self:PlayAnimation(Loops[math.random(#Loops)], 0, 0)
  end
end

function M:ApplyTransform(Length, Angle, NativeW)
  if not (not ((Length or 0) <= 0) and NativeW) or NativeW <= 0 then
    return
  end
  self:SetRenderScale(UE4.FVector2D(Length / NativeW, 1))
  self:SetRenderTransformPivot(UE4.FVector2D(0.5, 0.5))
  self:SetRenderTransformAngle(Angle or 0)
end

return M

require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:PrepareForActivityEntryOut()
  if self.In and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  if self.Out and self:IsAnimationPlaying(self.Out) then
    self:StopAnimation(self.Out)
  end
end

function M:Destruct()
  self:PrepareForActivityEntryOut()
end

return M

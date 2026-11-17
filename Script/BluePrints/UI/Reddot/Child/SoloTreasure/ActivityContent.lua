local SoloTreasurePermanentDataModel = require("BluePrints.UI.UI_PC.SoloTreasure.SoloTreasurePermanentDataModel")
local SourceNodeName = "Permanent_SoloTreasureMain"
local M = Class("BluePrints.UI.Reddot.ReddotTreeNode")

function M:InitNodeCache()
  self.Cache.Count = 0
  ReddotManager.AddListenerEx(SourceNodeName, self, self.RefreshContent)
  EventManager:AddEvent(EventID.OnLoginSuccess, self, self.RefreshContent)
  EventManager:AddEvent(EventID.ConditionComplete, self, self.RefreshContent)
  EventManager:AddEvent(EventID.OnSystemUnlockEnding, self, self.RefreshContent)
end

function M:RefreshContent()
  local Count = 0
  local RdType = self.Conf.Type or EReddotType.Normal
  if SoloTreasurePermanentDataModel:IsPlaySubtabUnlocked() then
    local SourceNode = ReddotManager.GetTreeNode(SourceNodeName)
    if SourceNode then
      Count = SourceNode.Count
      RdType = SourceNode.ReddotType or RdType
    end
  end
  local OldCount = self.Count
  local OldRdType = self.ReddotType
  self.ReddotType = RdType
  if Count > OldCount then
    self:IncreaseCount(Count - OldCount)
  elseif Count < OldCount then
    self:DecreaseCount(OldCount - Count)
  end
  if OldRdType ~= RdType then
    self:UpdateRdType()
    ReddotManager.TryInvokeEvent(self, OldCount, true)
  end
end

function M:OnDisposeNode()
  ReddotManager.RemoveListener(SourceNodeName, self)
  EventManager:RemoveEvent(EventID.OnLoginSuccess, self)
  EventManager:RemoveEvent(EventID.ConditionComplete, self)
  EventManager:RemoveEvent(EventID.OnSystemUnlockEnding, self)
end

return M

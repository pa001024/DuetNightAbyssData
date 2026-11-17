local DNASeasonItemUtils = require("Utils.DNASeasonItemUtils")
local Component = {}

function Component:IsDNASeasonItemResource(ResourceId)
  return DNASeasonItemUtils.IsDNASeasonItemResource(ResourceId)
end

function Component:GetDNASeasonResourceNum(ResourceId)
  local ItemModule = self.DNASeason and self.DNASeason.DNASeasonItemModule
  if not ItemModule then
    return 0
  end
  return ItemModule:GetDNASeasonResourceItemCount(ResourceId) or 0
end

function Component:NotifyDNASeasonResourcesChanged()
  local ItemModule = self.DNASeason and self.DNASeason.DNASeasonItemModule
  local NewCounts = ItemModule and ItemModule:GetDNASeasonResourceItemCounts() or {}
  local OldCounts = self.DNASeasonResourceCounts or {}
  self.DNASeasonResourceCounts = NewCounts
  for ResourceId, Count in pairs(NewCounts) do
    if OldCounts[ResourceId] ~= Count then
      EventManager:FireEvent(EventID.OnResourcesChanged, ResourceId)
    end
  end
  for ResourceId in pairs(OldCounts) do
    if nil == NewCounts[ResourceId] then
      EventManager:FireEvent(EventID.OnResourcesChanged, ResourceId)
    end
  end
end

function Component:_OnPropChangeDNASeason(Keys)
  self:NotifyDNASeasonResourcesChanged()
end

function Component:_OnPropChangeDNASeasonSeasonId(Keys)
  self:NotifyDNASeasonResourcesChanged()
end

return Component

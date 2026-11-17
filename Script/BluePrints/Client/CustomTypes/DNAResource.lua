local Class = _G.TypeClass
local BaseTypes = require("BluePrints.Client.CustomTypes.BaseTypes")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNAResourceSlot = Class("DNAResourceSlot", CustomTypes.CustomAttr)
DNAResourceSlot.__Props__ = {
  SlotId = prop.prop("Int", "client"),
  ResourceId = prop.prop("Int", "client"),
  Count = prop.prop("Int", "client"),
  MaxStack = prop.getter("Data", "MaxStack"),
  AutoUse = prop.getter("Data", "AutoUse"),
  UseEffectType = prop.getter("Data", "UseEffectType"),
  UseParam = prop.getter("Data", "UseParam")
}

function DNAResourceSlot:Init(SlotId, ResourceId, Count)
  self.SlotId = SlotId
  self.ResourceId = ResourceId
  self.Count = Count
end

function DNAResourceSlot:Data()
  return DataMgr.DNAResource[self.ResourceId]
end

FormatProperties(DNAResourceSlot)
local DNAResourceSlotDict = Class("DNAResourceSlotDict", CustomTypes.CustomDict)
DNAResourceSlotDict.KeyType = BaseTypes.Int
DNAResourceSlotDict.ValueType = DNAResourceSlot

function DNAResourceSlotDict:NewDNAResourceSlot(SlotId, ResourceId, Count)
  return DNAResourceSlot(SlotId, ResourceId, Count)
end

function DNAResourceSlotDict:GetDNAResourceSlot(SlotId)
  return self[SlotId]
end

return {DNAResourceSlot = DNAResourceSlot, DNAResourceSlotDict = DNAResourceSlotDict}

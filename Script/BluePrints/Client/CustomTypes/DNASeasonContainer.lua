local Class = _G.TypeClass
local BaseTypes = require("BluePrints.Client.CustomTypes.BaseTypes")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNASeasonSlotDict = Class("DNASeasonSlotDict", CustomTypes.Int2ObjIdDict)

function DNASeasonSlotDict:UsePathBubbleReplicated()
  return true
end

local DNASeasonItemContainer = Class("DNASeasonItemContainer", CustomTypes.CustomAttr)
DNASeasonItemContainer.__Props__ = {
  SlotList = prop.prop("DNASeasonSlotDict", "client save", {})
}

function DNASeasonItemContainer:UpdateItemSlot(SlotIndex, ItemUid)
  if ItemUid then
    self.SlotList:AddValue(SlotIndex, ItemUid)
  else
    self.SlotList:RemoveValue(SlotIndex, ItemUid)
  end
  return true
end

function DNASeasonItemContainer:GetItemSlot(Slot)
  return self.SlotList[Slot]
end

function DNASeasonItemContainer:ForeachSlot(Func)
  for Slot, ItemUid in pairs(self.SlotList) do
    Func(Slot, ItemUid)
  end
end

function DNASeasonItemContainer:FindOneSlot(Func)
  for Slot, ItemUid in pairs(self.SlotList) do
    if Func(Slot, ItemUid) then
      return Slot, ItemUid
    end
  end
end

FormatProperties(DNASeasonItemContainer)

function DNASeasonItemContainer:UsePathBubbleReplicated()
  return true
end

local DNASeasonContainerDict = Class("DNASeasonContainerDict", CustomTypes.CustomDict)
DNASeasonContainerDict.KeyType = BaseTypes.Int
DNASeasonContainerDict.ValueType = DNASeasonItemContainer

function DNASeasonContainerDict:_SetCollectionValueOwnerInfo(Key, Value)
  CustomTypes.CustomDict._SetCollectionValueOwnerInfo(self, Key, Value)
  local Owner = rawget(self, "__Owner")
  local Prop = rawget(self, "__Prop")
  if Owner and Prop and type(Value) == "table" then
    CustomTypes.CustomAttr.SetOwnerInfo(Value, Owner, Prop)
  end
end

return {
  DNASeasonSlotDict = DNASeasonSlotDict,
  DNASeasonItemContainer = DNASeasonItemContainer,
  DNASeasonContainerDict = DNASeasonContainerDict
}

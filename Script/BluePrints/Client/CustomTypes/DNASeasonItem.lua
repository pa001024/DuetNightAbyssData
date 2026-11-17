local Class = _G.TypeClass
local BaseTypes = require("BluePrints.Client.CustomTypes.BaseTypes")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNASeasonItem = Class("DNASeasonItem", CustomTypes.CustomAttr)
DNASeasonItem.__Props__ = {
  ItemUid = prop.prop("ObjId", "client save"),
  ItemId = prop.prop("Int", "client save", -1),
  Count = prop.prop("Int", "client save", 1)
}

function DNASeasonItem:UsePathBubbleReplicated()
  return true
end

function DNASeasonItem:IsEquip()
  return false
end

function DNASeasonItem:GetDNASeasonBagPage()
  local tabDNASeasonResource = DataMgr.DNASeasonResource[self.ItemId]
  return nil ~= tabDNASeasonResource and tabDNASeasonResource.BagTabId
end

function DNASeasonItem:IsContainerSlotValid(ContainerType, PageIndex, Slot)
  if ContainerType == CommonConst.DNASeasonItemContainerType.Equip then
    return false
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Bag then
    return PageIndex == self:GetDNASeasonBagPage()
  end
  return true
end

FormatProperties(DNASeasonItem)
local DNASeasonItemDict = Class("DNASeasonItemDict", CustomTypes.CustomDict)
DNASeasonItemDict.KeyType = BaseTypes.ObjId
DNASeasonItemDict.ValueType = DNASeasonItem

function DNASeasonItemDict:UsePathBubbleReplicated()
  return true
end

return {DNASeasonItem = DNASeasonItem, DNASeasonItemDict = DNASeasonItemDict}

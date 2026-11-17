local Class = _G.TypeClass
local BaseTypes = require("BluePrints.Client.CustomTypes.BaseTypes")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNASeasonEquipAffix = Class("DNASeasonEquipAffix", CustomTypes.CustomAttr)
DNASeasonEquipAffix.__Props__ = {
  AffixId = prop.prop("Int", "client save", -1),
  RollLevel = prop.prop("Int", "client save", 0),
  IsAncient = prop.prop("Bool", "client save", false)
}

function DNASeasonEquipAffix:Init(AffixId, RollLevel, IsAncient)
  self.AffixId = AffixId or -1
  self.RollLevel = RollLevel or 0
  self.IsAncient = IsAncient or false
end

FormatProperties(DNASeasonEquipAffix)
local DNASeasonEquipAffixList = Class("DNASeasonEquipAffixList", CustomTypes.CustomList)
DNASeasonEquipAffixList.ValueType = DNASeasonEquipAffix
local DNASeasonEquip = Class("DNASeasonEquip", CustomTypes.CustomAttr)
DNASeasonEquip.__Props__ = {
  ItemUid = prop.prop("ObjId", "client save"),
  EquipGenerateGroupId = prop.prop("Int", "client save", -1),
  EquipSlotType = prop.prop("Int", "client save", -1),
  RarityId = prop.prop("Int", "client save", -1),
  SeasonId = prop.prop("Int", "client save", -1),
  EquipBaseScore = prop.prop("Int", "client save", -1),
  NameId = prop.prop("Int", "client save", -1),
  IconId = prop.prop("Int", "client save", -1),
  Affixes = prop.prop("DNASeasonEquipAffixList", "client save", {}),
  BaseAffixIdIndex = prop.prop("Int", "client save", -1),
  TemperingAffixIdIndex = prop.prop("Int", "client save", -1),
  EnchantAffixIdIndex = prop.prop("Int", "client save", -1),
  FinalMasterworkAffixIdIndex = prop.prop("Int", "client save", -1),
  UniqueEquipId = prop.prop("Int", "client save", -1),
  Sockets = prop.prop("ObjectIdList", "client save", {}),
  MasterworkLevel = prop.prop("Int", "client save", 0),
  TemperingCount = prop.prop("Int", "client save", 0),
  EnchantCount = prop.prop("Int", "client save", 0),
  IsFavorite = prop.prop("Bool", "client save", false)
}

function DNASeasonEquip:IsEquip()
  return true
end

function DNASeasonEquip:GetDNASeasonBagPage()
  if self.EquipSlotType > 0 and self.EquipSlotType <= CommonConst.DNASeasonEquipSlotType.Ring then
    return 1
  end
  return 2
end

function DNASeasonEquip:IsContainerSlotValid(ContainerType, PageIndex, Slot)
  if ContainerType == CommonConst.DNASeasonItemContainerType.Equip then
    return CommonUtils.HasValue(CommonConst.DNASeasonEquipRule[self.EquipSlotType], Slot) == true
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Bag then
    return PageIndex == self:GetDNASeasonBagPage()
  end
  return true
end

function DNASeasonEquip:GetAffixIdByIndex(AffixIndex)
  local Affix = self.Affixes[AffixIndex]
  local AffixId = Affix and Affix.AffixId
  return type(AffixId) == "number" and AffixId > 0 and AffixId or -1
end

function DNASeasonEquip:GetBaseAffixId()
  return self:GetAffixIdByIndex(self.BaseAffixIdIndex)
end

function DNASeasonEquip:GetTemperingAffixId()
  return self:GetAffixIdByIndex(self.TemperingAffixIdIndex)
end

function DNASeasonEquip:GetEnchantAffixId()
  return self:GetAffixIdByIndex(self.EnchantAffixIdIndex)
end

function DNASeasonEquip:GetFinalMasterworkAffixId()
  return self:GetAffixIdByIndex(self.FinalMasterworkAffixIdIndex)
end

function DNASeasonEquip:UpdateAffixData(AffixData, ConditionFunc)
  for i = 1, self.Affixes:Length() do
    if ConditionFunc and ConditionFunc(self.Affixes[i].AffixId) then
      self.Affixes[i]:Init(AffixData.AffixId, AffixData.RollLevel, AffixData.IsAncient)
      return true
    end
  end
  return false
end

function DNASeasonEquip:BattleDump(ItemModule)
  local EquipDumpInfo = self:all_dump(self)
  local SocketList = {}
  for i = 1, self.Sockets:Length() do
    local InlayUid = self.Sockets[i]
    if nil ~= InlayUid and "" ~= InlayUid then
      local InlayItem = ItemModule and ItemModule:GetDNASeasonItem(InlayUid)
      if InlayItem then
        SocketList[#SocketList + 1] = InlayItem.ItemId
      end
    end
  end
  EquipDumpInfo.Sockets = SocketList
  return EquipDumpInfo
end

function DNASeasonEquip:SerializeFrom(EquipData)
  assert(type(EquipData) == "table", "DNASeasonEquip:SerializeFrom EquipData must be table")
  self.EquipGenerateGroupId = EquipData.EquipGenerateGroupId or -1
  self.EquipSlotType = EquipData.EquipSlotType or -1
  self.RarityId = EquipData.RarityId or -1
  self.EquipBaseScore = EquipData.EquipBaseScore or -1
  self.UniqueEquipId = EquipData.UniqueEquipId or -1
  self.NameId = EquipData.EquipNameId or -1
  self.IconId = EquipData.EquipIconId or -1
  self.BaseAffixIdIndex = -1
  self.TemperingAffixIdIndex = -1
  self.EnchantAffixIdIndex = -1
  self.FinalMasterworkAffixIdIndex = -1
  self.MasterworkLevel = 0
  self.TemperingCount = 0
  self.EnchantCount = 0
  self.IsFavorite = false
  self.Affixes:Clear()
  self.BaseAffixIdIndex = 1
  self.Affixes:Append(DNASeasonEquipAffix(EquipData.BaseAffix.AffixId, EquipData.BaseAffix.RollLevel, EquipData.BaseAffix.IsAncient))
  for i = 1, #EquipData.RandomAffixList do
    self.Affixes:Append(DNASeasonEquipAffix(EquipData.RandomAffixList[i].AffixId, EquipData.RandomAffixList[i].RollLevel, EquipData.RandomAffixList[i].IsAncient))
  end
  if self.UniqueEquipId > 0 then
    local UniqueEquipInfo = DataMgr.DNASeasonUniqueEquip[self.UniqueEquipId]
    assert(nil ~= UniqueEquipInfo and nil ~= UniqueEquipInfo.UniqueAffixId, "DNASeasonEquip:SerializeFrom unique config missing: " .. tostring(self.UniqueEquipId))
    assert(type(EquipData.UniqueAffix) == "number", "DNASeasonEquip:SerializeFrom unique affix RollLevel missing: " .. tostring(self.UniqueEquipId))
    self.Affixes:Append(DNASeasonEquipAffix(UniqueEquipInfo.UniqueAffixId, EquipData.UniqueAffix, false))
  end
  self.Sockets:Clear()
  local SocketNum = math.max(0, math.floor(tonumber(EquipData.SocketNum) or 0))
  for _ = 1, SocketNum do
    self.Sockets:Append("")
  end
end

FormatProperties(DNASeasonEquip)

function DNASeasonEquip:GetDNASeasonEquipAffixIdList()
  local AffixIdList = {}
  for Index = 1, self.Affixes:Length() do
    local Affix = self.Affixes[Index]
    local AffixId = Affix and Affix.AffixId
    AffixIdList[Index] = type(AffixId) == "number" and AffixId > 0 and AffixId or -1
  end
  return AffixIdList
end

local DNASeasonEquipDict = Class("DNASeasonEquipDict", CustomTypes.CustomDict)
DNASeasonEquipDict.KeyType = BaseTypes.ObjId
DNASeasonEquipDict.ValueType = DNASeasonEquip

function DNASeasonEquipDict:UsePathBubbleReplicated()
  return true
end

local DNASeasonEquipFilter = Class("DNASeasonEquipFilter", CustomTypes.CustomAttr)
DNASeasonEquipFilter.__Props__ = {
  RarityId = prop.prop("Int", "client save", 0),
  AncientAffixCount = prop.prop("Int", "client save", 0),
  EquipPower = prop.prop("Int", "client save", 0)
}
FormatProperties(DNASeasonEquipFilter)
return {
  DNASeasonEquipAffix = DNASeasonEquipAffix,
  DNASeasonEquipAffixList = DNASeasonEquipAffixList,
  DNASeasonEquip = DNASeasonEquip,
  DNASeasonEquipDict = DNASeasonEquipDict,
  DNASeasonEquipFilter = DNASeasonEquipFilter
}

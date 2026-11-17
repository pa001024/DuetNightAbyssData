local Class = _G.TypeClass
local CommonConst = require("CommonConst")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local ItemTypes = require("BluePrints.Client.CustomTypes.DNASeasonItem")
local ContainerTypes = require("BluePrints.Client.CustomTypes.DNASeasonContainer")
local EquipTypes = require("BluePrints.Client.CustomTypes.DNASeasonEquip")
local DNASeasonItemUtils = require("Utils.DNASeasonItemUtils")
local DNASeasonItemContainerType = CommonConst.DNASeasonItemContainerType

local function IsValidItemUid(ItemUid)
  return nil ~= ItemUid and "" ~= ItemUid
end

local function IsInteger(Value)
  return type(Value) == "number" and math.type(Value) == "integer"
end

local function GetContainerKey(ContainerType, PageIndex, SlotIndex)
  return string.format("%s:%s:%s", tostring(ContainerType), tostring(PageIndex), tostring(SlotIndex))
end

local DNASeasonItemModule = Class("DNASeasonItemModule", CustomTypes.CustomAttr)
DNASeasonItemModule.__Props__ = {
  OwnItemList = prop.prop("DNASeasonItemDict", "client save"),
  OwnEquipList = prop.prop("DNASeasonEquipDict", "client save"),
  Equip = prop.prop("DNASeasonItemContainer", "client save"),
  BagContainers = prop.prop("DNASeasonContainerDict", "client save", {}),
  StashContainers = prop.prop("DNASeasonContainerDict", "client save", {}),
  StashUnlockPage = prop.prop("IntList", "client save", {}),
  TemporaryBag = prop.prop("ObjectIdList", "client save", {}),
  EquipFilter = prop.prop("DNASeasonEquipFilter", "client save")
}
FormatProperties(DNASeasonItemModule)

function DNASeasonItemModule:UsePathBubbleReplicated()
  return true
end

function DNASeasonItemModule:IsStashPageUnlocked(PageIndex)
  local StashTab = DataMgr.DNASeasonStashTab[PageIndex]
  if nil == StashTab then
    return false
  end
  return nil == StashTab.UnlockResource or self.StashUnlockPage:HasValue(PageIndex)
end

function DNASeasonItemModule:GetContainer(ContainerType, PageIndex)
  if ContainerType == DNASeasonItemContainerType.Equip then
    return self.Equip
  end
  if ContainerType == DNASeasonItemContainerType.Bag then
    return self.BagContainers and self.BagContainers[PageIndex]
  end
  if ContainerType == DNASeasonItemContainerType.Stash then
    return self.StashContainers and self.StashContainers[PageIndex]
  end
  return nil
end

function DNASeasonItemModule:GetDNASeasonAsset(ItemUid)
  return (not self.OwnEquipList or not self.OwnEquipList[ItemUid]) and self.OwnItemList and self.OwnItemList[ItemUid]
end

function DNASeasonItemModule:GetDNASeasonItem(ItemUid)
  return self.OwnItemList and self.OwnItemList[ItemUid]
end

function DNASeasonItemModule:GetDNASeasonEquip(ItemUid)
  return self.OwnEquipList and self.OwnEquipList[ItemUid]
end

function DNASeasonItemModule:ForeachAsset(Callback)
  if type(Callback) ~= "function" then
    return
  end
  for ItemUid, Item in pairs(self.OwnItemList or {}) do
    Callback(Item, ItemUid)
  end
  for ItemUid, Item in pairs(self.OwnEquipList or {}) do
    Callback(Item, ItemUid)
  end
end

function DNASeasonItemModule:InvalidateLocationIndex()
  DNASeasonItemUtils.InvalidateAssetLocationIndex(self)
end

function DNASeasonItemModule:RebuildLocationIndex()
  return DNASeasonItemUtils.RebuildAssetLocationIndex(self)
end

function DNASeasonItemModule:GetDNASeasonAssetLocations(ItemUid)
  return DNASeasonItemUtils.GetDNASeasonAssetLocations(self, ItemUid)
end

function DNASeasonItemModule:ValidateReferences()
  return DNASeasonItemUtils.ValidateReferences(self)
end

function DNASeasonItemModule:RepairReferences()
  return DNASeasonItemUtils.RepairReferences(self)
end

function DNASeasonItemModule:UpdateAsset(Item)
  if Item:IsEquip() then
    self.OwnEquipList:AddValue(Item.ItemUid, Item)
  else
    self.OwnItemList:AddValue(Item.ItemUid, Item)
  end
end

function DNASeasonItemModule:AddAsset(Item)
  if not Item or not IsValidItemUid(Item.ItemUid) then
    return false
  end
  if self:GetDNASeasonAsset(Item.ItemUid) ~= nil then
    return false
  end
  local OwnerList = Item:IsEquip() and self.OwnEquipList or self.OwnItemList
  if not OwnerList then
    return false
  end
  OwnerList:AddValue(Item.ItemUid, Item)
  return self:GetDNASeasonAsset(Item.ItemUid) ~= nil
end

function DNASeasonItemModule:ApplyContainerChanges(Changes)
  if type(Changes) ~= "table" or 0 == #Changes then
    return false
  end
  local Entries = {}
  local ChangedKeys = {}
  local TargetItemUids = {}
  for _, Change in ipairs(Changes) do
    if not (type(Change) == "table" and IsInteger(Change.ContainerType) and IsInteger(Change.PageIndex) and IsInteger(Change.SlotIndex)) or Change.SlotIndex <= 0 then
      return false
    end
    local Key = GetContainerKey(Change.ContainerType, Change.PageIndex, Change.SlotIndex)
    if ChangedKeys[Key] then
      return false
    end
    ChangedKeys[Key] = true
    local Container = self:GetContainer(Change.ContainerType, Change.PageIndex)
    local ExistingItemUid = Container and Container:GetItemSlot(Change.SlotIndex)
    if IsValidItemUid(Change.ItemUid) then
      if self:GetDNASeasonAsset(Change.ItemUid) == nil then
        return false
      end
      if TargetItemUids[Change.ItemUid] then
        return false
      end
      TargetItemUids[Change.ItemUid] = true
    end
    Entries[#Entries + 1] = {
      Change = Change,
      Container = Container,
      ExistingItemUid = ExistingItemUid
    }
  end
  for _, Entry in ipairs(Entries) do
    local ItemUid = Entry.Change.ItemUid
    if IsValidItemUid(ItemUid) then
      for _, Location in ipairs(self:GetDNASeasonAssetLocations(ItemUid)) do
        local LocationKey = GetContainerKey(Location.ContainerType, Location.PageIndex, Location.SlotIndex)
        if not ChangedKeys[LocationKey] then
          return false
        end
      end
    end
  end
  local CreatedContainers = {}
  for _, Entry in ipairs(Entries) do
    if not Entry.Container then
      Entry.Container = self:NewContainer(Entry.Change.ContainerType, Entry.Change.PageIndex)
      if not Entry.Container then
        for _, Created in ipairs(CreatedContainers) do
          Created.Dict:RemoveValue(Created.PageIndex)
        end
        return false
      end
      CreatedContainers[#CreatedContainers + 1] = {
        Dict = Entry.Change.ContainerType == DNASeasonItemContainerType.Bag and self.BagContainers or self.StashContainers,
        PageIndex = Entry.Change.PageIndex
      }
    end
  end
  
  local function Rollback()
    for _, Entry in ipairs(Entries) do
      Entry.Container:UpdateItemSlot(Entry.Change.SlotIndex, Entry.ExistingItemUid)
    end
    for _, Created in ipairs(CreatedContainers) do
      Created.Dict:RemoveValue(Created.PageIndex)
    end
  end
  
  for _, Entry in ipairs(Entries) do
    if true ~= Entry.Container:UpdateItemSlot(Entry.Change.SlotIndex, nil) then
      Rollback()
      return false
    end
  end
  for _, Entry in ipairs(Entries) do
    local ItemUid = Entry.Change.ItemUid
    if IsValidItemUid(ItemUid) and true ~= Entry.Container:UpdateItemSlot(Entry.Change.SlotIndex, ItemUid) then
      Rollback()
      return false
    end
  end
  self:InvalidateLocationIndex()
  return true
end

function DNASeasonItemModule:SetContainerSlot(ContainerType, PageIndex, SlotIndex, ItemUid)
  return self:ApplyContainerChanges({
    {
      ContainerType = ContainerType,
      PageIndex = PageIndex,
      SlotIndex = SlotIndex,
      ItemUid = ItemUid
    }
  })
end

function DNASeasonItemModule:RemoveAsset(ItemUid)
  local Asset = self:GetDNASeasonAsset(ItemUid)
  if nil == Asset then
    return false
  end
  local Locations = self:GetDNASeasonAssetLocations(ItemUid)
  if #Locations > 0 then
    local Changes = {}
    for _, Location in ipairs(Locations) do
      Changes[#Changes + 1] = {
        ContainerType = Location.ContainerType,
        PageIndex = Location.PageIndex,
        SlotIndex = Location.SlotIndex,
        ItemUid = nil
      }
    end
    if not self:ApplyContainerChanges(Changes) then
      return false
    end
  end
  for Index = self.TemporaryBag:Length(), 1, -1 do
    if self.TemporaryBag:Get(Index) == ItemUid then
      self.TemporaryBag:RemoveByIndex(Index)
    end
  end
  if self.TemporaryBag and self.TemporaryBag:HasValue(ItemUid) then
    return false
  end
  local OwnerList = Asset:IsEquip() and self.OwnEquipList or self.OwnItemList
  if OwnerList and OwnerList[ItemUid] then
    OwnerList:RemoveValue(ItemUid)
  end
  return self:GetDNASeasonAsset(ItemUid) == nil
end

function DNASeasonItemModule:GetDNASeasonResourceItemCount(ItemId)
  local tabDNASeasonResource = DataMgr.DNASeasonResource[ItemId]
  if nil == tabDNASeasonResource or nil == tabDNASeasonResource.BagTabId then
    return 0
  end
  local TotalCount = 0
  local Container = self:GetContainer(DNASeasonItemContainerType.Bag, tabDNASeasonResource.BagTabId)
  if Container then
    Container:ForeachSlot(function(_, ItemUid)
      local DNASeasonItem = self:GetDNASeasonItem(ItemUid)
      if DNASeasonItem and DNASeasonItem.ItemId == ItemId then
        TotalCount = TotalCount + DNASeasonItem.Count
      end
    end)
  end
  return TotalCount
end

function DNASeasonItemModule:GetDNASeasonResourceItemCounts()
  local Counts = {}
  local SeasonResources = DataMgr.DNASeasonResource or {}
  for PageIndex, Container in pairs(self.BagContainers or {}) do
    Container:ForeachSlot(function(_, ItemUid)
      local DNASeasonItem = self:GetDNASeasonItem(ItemUid)
      local SeasonResource = DNASeasonItem and SeasonResources[DNASeasonItem.ItemId]
      if SeasonResource and SeasonResource.BagTabId == PageIndex then
        Counts[DNASeasonItem.ItemId] = (Counts[DNASeasonItem.ItemId] or 0) + DNASeasonItem.Count
      end
    end)
  end
  return Counts
end

function DNASeasonItemModule:GetFirstFreeContainerSlot(ContainerType, PageIndex)
  local MaxSize = DNASeasonItemUtils.GetContainerMaxSize(ContainerType, PageIndex)
  local Container = self:GetContainer(ContainerType, PageIndex)
  for Slot = 1, MaxSize do
    if nil == Container or nil == Container:GetItemSlot(Slot) then
      return Slot
    end
  end
  return -1
end

function DNASeasonItemModule:GetDNASeasonBagFreeSlotCount(PageIndex)
  local tabDNASeasonBagTab = DataMgr.DNASeasonBagTab[PageIndex]
  if nil == tabDNASeasonBagTab then
    return 0
  end
  local Container = self:GetContainer(DNASeasonItemContainerType.Bag, PageIndex)
  local OccupiedCount = 0
  if Container then
    Container:ForeachSlot(function(_, ItemUid)
      if nil ~= ItemUid then
        OccupiedCount = OccupiedCount + 1
      end
    end)
  end
  return tabDNASeasonBagTab.MaxItemNum - OccupiedCount
end

function DNASeasonItemModule:GetDNASeasonAssetBySlot(ContainerType, PageIndex, SlotIndex)
  local Container = self:GetContainer(ContainerType, PageIndex)
  local ItemUid = Container and Container:GetItemSlot(SlotIndex)
  if not ItemUid then
    return nil
  end
  return self:GetDNASeasonAsset(ItemUid)
end

function DNASeasonItemModule:NewEquip()
  return EquipTypes.DNASeasonEquip()
end

function DNASeasonItemModule:NewItem()
  return ItemTypes.DNASeasonItem()
end

function DNASeasonItemModule:NewContainer(ContainerType, PageIndex)
  local Container = self:GetContainer(ContainerType, PageIndex)
  if Container then
    return Container
  end
  if not IsInteger(PageIndex) or PageIndex < 0 then
    return nil
  end
  local NewContainer = ContainerTypes.DNASeasonItemContainer()
  if ContainerType == DNASeasonItemContainerType.Bag then
    self.BagContainers:AddValue(PageIndex, NewContainer)
    return self.BagContainers:Get(PageIndex)
  end
  if ContainerType == DNASeasonItemContainerType.Stash then
    self.StashContainers:AddValue(PageIndex, NewContainer)
    return self.StashContainers:Get(PageIndex)
  end
  return nil
end

return {DNASeasonItemModule = DNASeasonItemModule}

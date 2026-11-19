local CommonConst = require("CommonConst")
local DNASeasonItemUtils = {}

function DNASeasonItemUtils.GetCurrentDNASeasonId(Avatar)
  local Season = Avatar and Avatar.DNASeason
  local SeasonId = Avatar and Avatar.DNASeasonSeasonId or Season and (Season.DNASeasonSeasonId or Season.SeasonId)
  return type(SeasonId) == "number" and SeasonId > 0 and SeasonId or nil
end

function DNASeasonItemUtils.IsCrossSeasonEquip(Avatar, Equip)
  local CurrentSeasonId = DNASeasonItemUtils.GetCurrentDNASeasonId(Avatar)
  return nil ~= CurrentSeasonId and nil ~= Equip and type(Equip.SeasonId) == "number" and Equip.SeasonId > 0 and Equip.SeasonId ~= CurrentSeasonId
end

local function GetItemModule(Avatar)
  return Avatar and Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
end

function DNASeasonItemUtils.RandomDNASeasonEquipAffixRollLevel(AffixId, EquipBaseScore, EquipGenerateGroupId)
  if nil == AffixId or type(EquipBaseScore) ~= "number" or math.type(EquipBaseScore) ~= "integer" then
    return
  end
  local tabDNASeasonEquipAffix = DataMgr.DNASeasonEquipAffix[AffixId]
  if nil == tabDNASeasonEquipAffix then
    return
  end
  local PlanId = tabDNASeasonEquipAffix.PlanId
  if type(PlanId) ~= "number" or math.type(PlanId) ~= "integer" or PlanId <= 0 then
    return
  end
  local tabDNASeasonAffixLevel
  for _, AffixLevelConfig in pairs(DataMgr.DNASeasonAffixLevel or {}) do
    if type(AffixLevelConfig) == "table" and AffixLevelConfig.Power == EquipBaseScore then
      tabDNASeasonAffixLevel = AffixLevelConfig
      break
    end
  end
  if nil == tabDNASeasonAffixLevel then
    return
  end
  local MinValueLevel = tabDNASeasonAffixLevel.MinValueLevel
  local MaxValueLevel = tabDNASeasonAffixLevel.MaxValueLevel
  if type(MinValueLevel) == "table" then
    MinValueLevel = MinValueLevel[PlanId]
  end
  if type(MaxValueLevel) == "table" then
    MaxValueLevel = MaxValueLevel[PlanId]
  end
  if type(MinValueLevel) ~= "number" or type(MaxValueLevel) ~= "number" or math.type(MinValueLevel) ~= "integer" or math.type(MaxValueLevel) ~= "integer" or MinValueLevel <= 0 or MinValueLevel > MaxValueLevel then
    return
  end
  local RollLevel = math.random(MinValueLevel, MaxValueLevel)
  local IsAncient = false
  local tabDNASeasonEquipGenerateGroup = EquipGenerateGroupId and DataMgr.DNASeasonEquipGenerateGroup[EquipGenerateGroupId]
  if tabDNASeasonEquipGenerateGroup then
    local EquipPowerTierId = DNASeasonItemUtils.GetDNASeasonEquipTierId(EquipBaseScore)
    local tabDNASeasonEquipPowerTier = DataMgr.DNASeasonEquipPowerTier[EquipPowerTierId]
    if tabDNASeasonEquipPowerTier and tabDNASeasonEquipPowerTier.SPAffixGet then
      IsAncient = math.random() < (tabDNASeasonEquipGenerateGroup.SPAffixProbability or 0)
    end
  end
  return {
    AffixId = AffixId,
    RollLevel = RollLevel,
    IsAncient = IsAncient
  }
end

function DNASeasonItemUtils.InvalidateAssetLocationIndex(ItemModule)
  ItemModule.AssetLocationIndex = nil
end

function DNASeasonItemUtils.RebuildAssetLocationIndex(ItemModule)
  local Index = {}
  
  local function Collect(ContainerType, PageIndex, Container)
    if not Container then
      return
    end
    Container:ForeachSlot(function(SlotIndex, ItemUid)
      if nil ~= ItemUid and "" ~= ItemUid then
        Index[ItemUid] = Index[ItemUid] or {}
        Index[ItemUid][#Index[ItemUid] + 1] = {
          ContainerType = ContainerType,
          PageIndex = PageIndex,
          SlotIndex = SlotIndex
        }
      end
    end)
  end
  
  Collect(CommonConst.DNASeasonItemContainerType.Equip, 0, ItemModule.Equip)
  for PageIndex, Container in pairs(ItemModule.BagContainers or {}) do
    Collect(CommonConst.DNASeasonItemContainerType.Bag, PageIndex, Container)
  end
  for PageIndex, Container in pairs(ItemModule.StashContainers or {}) do
    Collect(CommonConst.DNASeasonItemContainerType.Stash, PageIndex, Container)
  end
  ItemModule.AssetLocationIndex = Index
  return Index
end

function DNASeasonItemUtils.GetDNASeasonAssetLocations(ItemModule, ItemUid)
  if nil == ItemUid or "" == ItemUid then
    return {}
  end
  local Index = ItemModule.AssetLocationIndex or DNASeasonItemUtils.RebuildAssetLocationIndex(ItemModule)
  return Index[ItemUid] or {}
end

local function GetDNASeasonItemContainerKey(ContainerType, PageIndex, SlotIndex)
  return string.format("%s:%s:%s", tostring(ContainerType), tostring(PageIndex), tostring(SlotIndex))
end

function DNASeasonItemUtils.ValidateReferences(ItemModule)
  local Errors = {}
  local Seen = {}
  
  local function AddError(Kind, ItemUid, Detail)
    Errors[#Errors + 1] = {
      Kind = Kind,
      ItemUid = ItemUid,
      Detail = Detail
    }
  end
  
  local function CheckReference(ItemUid, Reference)
    if nil == ItemUid or "" == ItemUid then
      return
    end
    local Asset = ItemModule:GetDNASeasonAsset(ItemUid)
    if nil == Asset then
      AddError("MissingOwner", ItemUid, Reference)
      return
    end
    if Seen[ItemUid] then
      AddError("DuplicateReference", ItemUid, Reference)
      return
    end
    Seen[ItemUid] = Reference
  end
  
  local OwnerSeen = {}
  for ItemUid in pairs(ItemModule.OwnItemList or {}) do
    OwnerSeen[ItemUid] = "Item"
  end
  for ItemUid in pairs(ItemModule.OwnEquipList or {}) do
    if OwnerSeen[ItemUid] then
      AddError("DuplicateOwner", ItemUid, OwnerSeen[ItemUid] .. "/Equip")
    else
      OwnerSeen[ItemUid] = "Equip"
    end
  end
  
  local function CheckContainer(ContainerType, PageIndex, Container)
    if not Container then
      return
    end
    Container:ForeachSlot(function(SlotIndex, ItemUid)
      if ContainerType == CommonConst.DNASeasonItemContainerType.Equip and ItemModule:GetDNASeasonEquip(ItemUid) == nil then
        AddError("InvalidEquipReference", ItemUid, GetDNASeasonItemContainerKey(ContainerType, PageIndex, SlotIndex))
        return
      end
      CheckReference(ItemUid, GetDNASeasonItemContainerKey(ContainerType, PageIndex, SlotIndex))
    end)
  end
  
  CheckContainer(CommonConst.DNASeasonItemContainerType.Equip, 0, ItemModule.Equip)
  for PageIndex, Container in pairs(ItemModule.BagContainers or {}) do
    CheckContainer(CommonConst.DNASeasonItemContainerType.Bag, PageIndex, Container)
  end
  for PageIndex, Container in pairs(ItemModule.StashContainers or {}) do
    CheckContainer(CommonConst.DNASeasonItemContainerType.Stash, PageIndex, Container)
  end
  for Index, ItemUid in ipairs(ItemModule.TemporaryBag or {}) do
    CheckReference(ItemUid, string.format("TemporaryBag:%s", tostring(Index)))
  end
  return 0 == #Errors, Errors
end

function DNASeasonItemUtils.RepairReferences(ItemModule)
  local Changes = {}
  local Seen = {}
  
  local function CheckContainer(ContainerType, PageIndex, Container)
    if not Container then
      return
    end
    Container:ForeachSlot(function(SlotIndex, ItemUid)
      local Valid = ItemModule:GetDNASeasonAsset(ItemUid) ~= nil
      if ContainerType == CommonConst.DNASeasonItemContainerType.Equip then
        Valid = nil ~= ItemModule:GetDNASeasonEquip(ItemUid)
      end
      if Valid and not Seen[ItemUid] then
        Seen[ItemUid] = true
        return
      end
      Changes[#Changes + 1] = {
        ContainerType = ContainerType,
        PageIndex = PageIndex,
        SlotIndex = SlotIndex,
        ItemUid = nil
      }
    end)
  end
  
  CheckContainer(CommonConst.DNASeasonItemContainerType.Equip, 0, ItemModule.Equip)
  for PageIndex, Container in pairs(ItemModule.BagContainers or {}) do
    CheckContainer(CommonConst.DNASeasonItemContainerType.Bag, PageIndex, Container)
  end
  for PageIndex, Container in pairs(ItemModule.StashContainers or {}) do
    CheckContainer(CommonConst.DNASeasonItemContainerType.Stash, PageIndex, Container)
  end
  if #Changes > 0 and not ItemModule:ApplyContainerChanges(Changes) then
    return false
  end
  for Index = ItemModule.TemporaryBag:Length(), 1, -1 do
    local ItemUid = ItemModule.TemporaryBag:Get(Index)
    if ItemModule:GetDNASeasonAsset(ItemUid) == nil or Seen[ItemUid] then
      ItemModule.TemporaryBag:RemoveByIndex(Index)
    else
      Seen[ItemUid] = true
    end
  end
  return DNASeasonItemUtils.ValidateReferences(ItemModule)
end

function DNASeasonItemUtils.GetItemContainerSlot(Avatar, ItemUid, ContainerFilter)
  local ItemModule = GetItemModule(Avatar)
  if nil == ItemModule then
    return
  end
  for _, Location in ipairs(ItemModule:GetDNASeasonAssetLocations(ItemUid)) do
    if nil == ContainerFilter or Location.ContainerType == ContainerFilter then
      return Location.ContainerType, Location.PageIndex, Location.SlotIndex
    end
  end
  return nil
end

function DNASeasonItemUtils.GetFirstFreeContainerSlot(Avatar, ContainerType, PageIndex)
  local ItemModule = GetItemModule(Avatar)
  if nil == ItemModule then
    return -1
  end
  return ItemModule:GetFirstFreeContainerSlot(ContainerType, PageIndex)
end

function DNASeasonItemUtils.IsValidPagedPosition(Avatar, ContainerType, PageIndex, SlotIndex)
  local ItemModule = GetItemModule(Avatar)
  if nil == ItemModule or type(PageIndex) ~= "number" or type(SlotIndex) ~= "number" or math.type(PageIndex) ~= "integer" or math.type(SlotIndex) ~= "integer" or SlotIndex < 1 then
    return false
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Equip then
    return CommonUtils.HasValue(CommonConst.DNASeasonEquipSlotIndex, SlotIndex)
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Bag then
    local tabDNASeasonBagTab = DataMgr.DNASeasonBagTab[PageIndex]
    return nil ~= tabDNASeasonBagTab and SlotIndex >= 1 and SlotIndex <= tabDNASeasonBagTab.MaxItemNum
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Stash then
    local tabDNASeasonStashTab = DataMgr.DNASeasonStashTab[PageIndex]
    return nil ~= tabDNASeasonStashTab and SlotIndex >= 1 and SlotIndex <= tabDNASeasonStashTab.MaxItemNum and ItemModule:IsStashPageUnlocked(PageIndex)
  end
  return false
end

function DNASeasonItemUtils.GetContainerMaxSize(ContainerType, PageIndex)
  if ContainerType == CommonConst.DNASeasonItemContainerType.Bag then
    local tabDNASeasonBagTab = DataMgr.DNASeasonBagTab[PageIndex]
    if tabDNASeasonBagTab then
      return tabDNASeasonBagTab.MaxItemNum
    end
  end
  if ContainerType == CommonConst.DNASeasonItemContainerType.Stash then
    local tabDNASeasonStashTab = DataMgr.DNASeasonStashTab[PageIndex]
    if tabDNASeasonStashTab then
      return tabDNASeasonStashTab.MaxItemNum
    end
  end
  return 0
end

function DNASeasonItemUtils.IsDNASeasonItemResource(ResourceId)
  local SeasonResource = DataMgr.DNASeasonResource and DataMgr.DNASeasonResource[ResourceId]
  return nil ~= SeasonResource and nil ~= SeasonResource.BagTabId
end

function DNASeasonItemUtils.CheckAddItemList(Avatar, ItemList)
  local ItemModule = Avatar and Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
  if not ItemModule or type(ItemList) ~= "table" then
    return false
  end
  local BagOccupiedByPage = {}
  local ExistItemIdsByPage = {}
  local NeedByBagPage = {}
  
  local function GetBagPageState(PageIndex)
    if nil ~= BagOccupiedByPage[PageIndex] then
      return BagOccupiedByPage[PageIndex], ExistItemIdsByPage[PageIndex]
    end
    local Occupied = 0
    local ExistItemIds = {}
    local Container = ItemModule:GetContainer(CommonConst.DNASeasonItemContainerType.Bag, PageIndex)
    if Container then
      Container:ForeachSlot(function(_, ItemUid)
        if nil ~= ItemUid then
          Occupied = Occupied + 1
          local Item = ItemModule:GetDNASeasonItem(ItemUid)
          if Item and nil ~= Item.ItemId then
            ExistItemIds[Item.ItemId] = true
          end
        end
      end)
    end
    BagOccupiedByPage[PageIndex] = Occupied
    ExistItemIdsByPage[PageIndex] = ExistItemIds
    return Occupied, ExistItemIds
  end
  
  for ItemId in pairs(ItemList) do
    local ResourceConfig = DataMgr and DataMgr.DNASeasonResource and DataMgr.DNASeasonResource[ItemId]
    local PageIndex = ResourceConfig and ResourceConfig.BagTabId
    if nil ~= PageIndex then
      local _, ExistItemIds = GetBagPageState(PageIndex)
      if not ExistItemIds[ItemId] then
        NeedByBagPage[PageIndex] = (NeedByBagPage[PageIndex] or 0) + 1
        ExistItemIds[ItemId] = true
      end
    end
  end
  for PageIndex, NeedSlotCount in pairs(NeedByBagPage) do
    local BagSize = DNASeasonItemUtils.GetContainerMaxSize(CommonConst.DNASeasonItemContainerType.Bag, PageIndex)
    local BagOccupied = BagOccupiedByPage[PageIndex] or 0
    if BagSize < BagOccupied + NeedSlotCount then
      return false
    end
  end
  return true
end

function DNASeasonItemUtils.CheckAddItemListWithTemporaryBag(Avatar, ItemList)
  local ItemModule = GetItemModule(Avatar)
  if not ItemModule or type(ItemList) ~= "table" or not ItemModule.TemporaryBag then
    return false
  end
  local TempBagConfig = DataMgr and DataMgr.DNASeasonGlobalConstant and DataMgr.DNASeasonGlobalConstant.DNASeasonTempBagMaxslot
  local TemporaryBagCapacity = TempBagConfig and TempBagConfig.ConstantValue
  if type(TemporaryBagCapacity) ~= "number" or TemporaryBagCapacity <= 0 then
    return false
  end
  local TemporaryBag = ItemModule.TemporaryBag
  local TemporaryBagCount = type(TemporaryBag.Length) == "function" and TemporaryBag:Length() or #TemporaryBag
  local TemporaryItemIds = {}
  for Index = 1, TemporaryBagCount do
    local ItemUid = "function" == type(TemporaryBag.Get) and TemporaryBag:Get(Index) or TemporaryBag[Index]
    local Item = ItemUid and ItemModule:GetDNASeasonItem(ItemUid)
    if Item and Item.ItemId ~= nil then
      TemporaryItemIds[Item.ItemId] = true
    end
  end
  local BagFreeSlots, BagItemIds, TemporaryNewCount = {}, {}, 0
  for ItemId in pairs(ItemList) do
    local ResourceConfig = DataMgr and DataMgr.DNASeasonResource and DataMgr.DNASeasonResource[ItemId]
    local PageIndex = ResourceConfig and ResourceConfig.BagTabId
    if type(PageIndex) ~= "number" then
      return false
    end
    if nil == BagFreeSlots[PageIndex] then
      BagFreeSlots[PageIndex] = ItemModule:GetDNASeasonBagFreeSlotCount(PageIndex)
      BagItemIds[PageIndex] = {}
      local Container = ItemModule:GetContainer(CommonConst.DNASeasonItemContainerType.Bag, PageIndex)
      if Container then
        Container:ForeachSlot(function(_, ItemUid)
          local Item = ItemUid and ItemModule:GetDNASeasonItem(ItemUid)
          if Item and Item.ItemId ~= nil then
            BagItemIds[PageIndex][Item.ItemId] = true
          end
        end)
      end
    end
    if not BagItemIds[PageIndex][ItemId] then
      if BagFreeSlots[PageIndex] > 0 then
        BagFreeSlots[PageIndex] = BagFreeSlots[PageIndex] - 1
        BagItemIds[PageIndex][ItemId] = true
      elseif not TemporaryItemIds[ItemId] then
        if TemporaryBagCapacity <= TemporaryBagCount + TemporaryNewCount then
          return false
        end
        TemporaryItemIds[ItemId] = true
        TemporaryNewCount = TemporaryNewCount + 1
      end
    end
  end
  return true
end

function DNASeasonItemUtils.GetDNASeasonEquipTierId(EquipBaseScore)
  if type(EquipBaseScore) ~= "number" or EquipBaseScore ~= math.floor(EquipBaseScore) then
    return -1
  end
  for _, PowerTier in pairs(DataMgr.DNASeasonEquipPowerTier or {}) do
    if type(PowerTier) == "table" and "number" == type(PowerTier.MinPower) and "number" == type(PowerTier.MaxPower) and "number" == type(PowerTier.TierId) and EquipBaseScore >= PowerTier.MinPower and EquipBaseScore <= PowerTier.MaxPower then
      return PowerTier.TierId
    end
  end
  return -1
end

function DNASeasonItemUtils.GetDNASeasonEquipBreakdownConfig(RarityId, EquipBaseScore)
  local TierId = DNASeasonItemUtils.GetDNASeasonEquipTierId(EquipBaseScore)
  if nil == TierId or TierId < 0 then
    return nil, TierId
  end
  local RarityConfig = DataMgr.DNASeasonEquipBreakdown and DataMgr.DNASeasonEquipBreakdown[RarityId]
  if type(RarityConfig) ~= "table" then
    return nil, TierId
  end
  return RarityConfig[TierId], TierId
end

function DNASeasonItemUtils.GetDNASeasonInlayBreakdownConfig(DNASeasonResourceId)
  if type(DNASeasonResourceId) ~= "number" or math.type(DNASeasonResourceId) ~= "integer" or DNASeasonResourceId <= 0 then
    return nil
  end
  local ResourceConfig = DataMgr.DNASeasonResource and DataMgr.DNASeasonResource[DNASeasonResourceId]
  if type(ResourceConfig) ~= "table" or ResourceConfig.InlayType == nil then
    return nil
  end
  for _, BreakdownConfig in pairs(DataMgr.DNASeasonInlayBreakdown or {}) do
    if type(BreakdownConfig) == "table" and BreakdownConfig.DNASeasonResource == DNASeasonResourceId then
      return BreakdownConfig
    end
  end
  return nil
end

function DNASeasonItemUtils.GetDNASeasonEquipAffixPool(AffixPoolId, ExistingAffixIdList, ExcludeAffixId)
  local AffixPool = {}
  local AffixConfigs = (DataMgr or {}).DNASeasonEquipAffix
  if type(AffixConfigs) ~= "table" then
    return AffixPool
  end
  local ExistingRexclusionAffixIds = {}
  if type(ExistingAffixIdList) == "table" then
    for _, ExistingAffixId in ipairs(ExistingAffixIdList) do
      if nil ~= ExistingAffixId and -1 ~= ExistingAffixId and ExistingAffixId ~= ExcludeAffixId then
        local ExistingAffixConfig = AffixConfigs[ExistingAffixId]
        local RexclusionAffixId = ExistingAffixConfig and ExistingAffixConfig.RexclusionAffixId
        if type(RexclusionAffixId) == "table" then
          for _, RexclusionId in pairs(RexclusionAffixId) do
            ExistingRexclusionAffixIds[RexclusionId] = true
          end
        elseif nil ~= RexclusionAffixId then
          ExistingRexclusionAffixIds[RexclusionAffixId] = true
        end
      end
    end
  end
  for AffixId, AffixConfig in pairs(AffixConfigs) do
    if type(AffixConfig) == "table" and AffixConfig.AffixPoolId == AffixPoolId then
      local IsRexclusion = false
      local RexclusionAffixId = AffixConfig.RexclusionAffixId
      if type(RexclusionAffixId) == "table" then
        for _, RexclusionId in pairs(RexclusionAffixId) do
          if ExistingRexclusionAffixIds[RexclusionId] then
            IsRexclusion = true
            break
          end
        end
      elseif nil ~= RexclusionAffixId then
        IsRexclusion = true == ExistingRexclusionAffixIds[RexclusionAffixId]
      end
      local CandidateAffixId = AffixConfig.AffixId or AffixId
      if not IsRexclusion and CandidateAffixId ~= ExcludeAffixId then
        table.insert(AffixPool, CandidateAffixId)
      end
    end
  end
  table.sort(AffixPool)
  return AffixPool
end

function DNASeasonItemUtils.CalcDNASeasonEquipCraftCost(CraftType, Times)
  if not CommonUtils.HasValue(CommonConst.DNASeasonEquipCraftType, CraftType) then
    assert(false, "Invalid CraftType = " .. tostring(CraftType) .. " debug.traceback()" .. debug.traceback())
  end
  local CraftConfig = DataMgr.DNASeasonEquipCraft[CraftType]
  if not CraftConfig then
    return {}
  end
  local TotalCost = {}
  for Index, ItemId in ipairs(CraftConfig.CostItemId or {}) do
    local ItemCount = CraftConfig.CostItemCount[Index]
    TotalCost[ItemId] = (TotalCost[ItemId] or 0) + ItemCount
  end
  local CostPriceId = CraftConfig.CostPriceId
  if CostPriceId then
    TotalCost[CostPriceId] = (TotalCost[CostPriceId] or 0) + CraftConfig.CostPriceCount
  end
  if CraftType == CommonConst.DNASeasonEquipCraftType.Enchant then
    for Key, CostNum in pairs(TotalCost) do
      local EnchantGrowthMaxCount = CraftConfig.EnchantGrowthMaxCount or 1
      local EnchantGrowthFactor = CraftConfig.EnchantGrowthFactor or 0
      local GrowthCount = math.min(math.max(Times - 1, 0), EnchantGrowthMaxCount)
      CostNum = CostNum * (1 + GrowthCount * EnchantGrowthFactor)
      TotalCost[Key] = math.ceil(CostNum)
    end
  end
  return TotalCost
end

return DNASeasonItemUtils

local TimeUtils = require("Utils.TimeUtils")
local EItemType = {
  [0] = "Char",
  [1] = "Weapon",
  [2] = "Skin",
  [3] = "WeaponSkin",
  [4] = "CharAccessory",
  [5] = "WeaponAccessory",
  [6] = "Resource",
  [7] = "HeadFrame",
  [8] = "HeadSculpture",
  [9] = "Background"
}
local ItemUtils = {}

function ItemUtils:IsServerCreate(ItemId)
  local ItemInfo = DataMgr.Drop[ItemId]
  return ItemInfo.CreateMode == "server"
end

function ItemUtils:AddItemsToTarget(Target, Items)
  if type(Target) ~= "table" or type(Items) ~= "table" then
    return
  end
  for ItemId, Count in pairs(Items) do
    if Target[ItemId] then
      Target[ItemId] = Target[ItemId] + Count
    else
      Target[ItemId] = Count
    end
  end
end

function ItemUtils:AddItemToTarget(Target, Id, Count)
  if type(Target) ~= "table" or type(Count) ~= "number" then
    return
  end
  if Target[Id] then
    Target[Id] = Target[Id] + Count
  else
    Target[Id] = Count
  end
end

function ItemUtils:GetDraftName(ItemId)
  local DraftInfo = DataMgr.Draft[ItemId]
  local ProductType = DraftInfo.ProductType
  local ProductId = DraftInfo.ProductId
  local ProductData = DataMgr[ProductType][ProductId]
  local Name = GText("UI_FORGING_BLUEPRINT") .. GText(ProductData[ProductType .. "Name"] or ProductData.Name)
  return Name
end

local function IsNilOrEmpty(InStr)
  return nil == InStr or "" == InStr
end

function ItemUtils:GetDropName(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return ""
  end
  if "Walnut" == TableName then
    local WalnutName = DataMgr.Walnut[ItemId].Name
    return GText(WalnutName)
  end
  local Name = TableName .. "Name"
  local ItemName = GText(ItemData[Name] or ItemData.Name)
  if IsNilOrEmpty(ItemName) then
    return ItemData[Name]
  end
  return ItemName
end

function ItemUtils.GetItemType(ItemTypeId)
  return EItemType[ItemTypeId]
end

function ItemUtils.GetItemName(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return nil
  end
  if not ItemData.Name then
    if "Weapon" == TableName then
      return ItemData.WeaponName
    elseif "Resource" == TableName then
      return ItemData.ResourceName
    elseif "Skin" == TableName then
      return ItemData.SkinName
    else
      DebugPrint("Tianyi@ 找不到Name字段, TableName = ", TableName)
      return nil
    end
  else
    return ItemData.Name
  end
end

function ItemUtils.GetItemIcon(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return
  end
  local IconPath = ItemData.Icon
  assert(IconPath, "ItemUtils.GetItemIcon IconPath is nil, ItemId = " .. ItemId .. ", TableName = " .. TableName)
  if IconPath and not string.find(IconPath, "/Game/") then
    IconPath = "/Game/" .. IconPath
  end
  if "Walnut" == TableName then
    IconPath = DataMgr.Walnut[ItemId].Icon
  end
  return LoadObject(IconPath)
end

function ItemUtils.GetItemIconPath(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return
  end
  local IconPath = ItemData.Icon
  if IconPath and not string.find(IconPath, "/Game/") then
    IconPath = "/Game/" .. IconPath
  end
  if "HeadSculpture" == TableName and not IconPath then
    IconPath = DataMgr.HeadSculpture[ItemId].DynamicPath
  end
  if "HeadFrame" == TableName and not IconPath then
    IconPath = DataMgr.HeadFrame[ItemId].DynamicPath
  end
  if "Walnut" == TableName then
    IconPath = DataMgr.Walnut[ItemId].Icon
  end
  if "Mount" == TableName then
    IconPath = DataMgr.Mount[ItemId].ResourceIcon
  end
  return IconPath
end

function ItemUtils.GetItemRarity(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return 0
  end
  return ItemData.Rarity or ItemData[TableName .. "Rarity"] or 0
end

function ItemUtils.GetItemDescribe(ItemId, TableName)
  local ItemData = DataMgr[TableName][ItemId]
  if not ItemData then
    return ""
  end
  return GText(ItemData.Description or ItemData[TableName .. "Describe"])
end

function ItemUtils.GetWalnutItemPercent(WalnutItemId)
  DebugPrint("GetWalnutItemPercent WalnutItemId", WalnutItemId)
  local WalnutData = DataMgr.Walnut[WalnutItemId]
  local RewardLv = WalnutData.RewardLv
  local GoldMaxIndex = RewardLv[1]
  local SilverMaxIndex = GoldMaxIndex + RewardLv[2]
  local BronzeMaxIndex = SilverMaxIndex + RewardLv[3]
  local GoldTotal, SilverTotal, BronzeTotal = 0, 0, 0
  local Total = 0
  for i = 1, BronzeMaxIndex do
    local CurrentParam = WalnutData.Param[i]
    Total = Total + CurrentParam
    if i <= GoldMaxIndex then
      GoldTotal = GoldTotal + CurrentParam
    elseif i <= SilverMaxIndex then
      SilverTotal = SilverTotal + CurrentParam
    else
      BronzeTotal = BronzeTotal + CurrentParam
    end
  end
  return GoldTotal / Total, SilverTotal / Total, BronzeTotal / Total
end

function ItemUtils.GetItemLimitedInfo(ResourceId, Type)
  local Res
  Type = Type or "Resource"
  local TypeData = DataMgr.LimitedTimeResource[Type]
  if not TypeData or not TypeData[ResourceId] then
    return Res
  end
  local LimitedInfoLst = CommonUtils.DeepCopy(TypeData[ResourceId])
  table.sort(LimitedInfoLst, function(a, b)
    return a.EndTime < b.EndTime
  end)
  local CurrentTime = TimeUtils.NowTime()
  for _, LimitedInfo in ipairs(LimitedInfoLst) do
    if CurrentTime < LimitedInfo.EndTime then
      Res = LimitedInfo
      break
    end
  end
  return Res
end

function ItemUtils.GetWalnutNumberIconPath(Number)
  return Const.WalnutNumberIconPath[Number + 1]
end

function ItemUtils.CheckResourceObsolete(ResourceId)
  if not ResourceId then
    return false
  end
  local bObsolete = false
  local ErrorMsg = ""
  local DataMgrResource = DataMgr.Resource[ResourceId]
  if not DataMgrResource then
    ErrorMsg = string.format("lgc@[ItemUtils] 检测到旧版失效道具，ResourceId: %s，该道具已从配表中移除", tostring(ResourceId))
    bObsolete = true
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar and DataMgrResource then
    local Resource = Avatar.Resources[ResourceId] or nil
    if Resource and Resource.ResourceName ~= DataMgrResource.ResourceName then
      ErrorMsg = string.format("lgc@[ItemUtils] 检测到旧版失效道具，ResourceId: %s，该道具资源名已被更改，请检查道具是否与配表道具相同", tostring(ResourceId))
      bObsolete = true
    end
  end
  if bObsolete then
    GWorld.logger.errorlog(ErrorMsg)
    ScreenPrint(ErrorMsg)
  end
  return bObsolete
end

function ItemUtils.CheckGestureItemResourceNeedDisplay(ResourceId)
  if not ResourceId then
    return false
  end
  local ResourceInfo = DataMgr.Resource[ResourceId]
  if ResourceInfo and ResourceInfo.ResourceSType and ResourceInfo.ResourceSType == "GestureItem" and ResourceInfo.DisplayPath then
    return true
  end
  return false
end

function ItemUtils.CheckGestureSkinNeedDisplay(SkinId)
  if not SkinId then
    return false
  end
  local SkinInfo = DataMgr.Skin[SkinId]
  if SkinInfo and SkinInfo.CommonSkinSettingId == nil then
    return true
  end
  return false
end

function ItemUtils.GetItemNum(Id, ItemType)
  local Num = 0
  if not Id then
    return Num
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return Num
  end
  if "Char" == ItemType then
    local CharsInfo = Avatar.Chars or {}
    for _, Char in pairs(CharsInfo) do
      if Char.CharId == Id then
        Num = 1
        break
      end
    end
  elseif "Weapon" == ItemType then
    local WeaponsInfo = Avatar.Weapons or {}
    for _, Weapon in pairs(WeaponsInfo) do
      if Weapon.WeaponId == Id then
        Num = 1
        break
      end
    end
  elseif "Skin" == ItemType then
    local CommonCharsInfo = Avatar.CommonChars or {}
    for _, CommonChar in pairs(CommonCharsInfo) do
      local OwnedSkins = CommonChar.OwnedSkins or {}
      if OwnedSkins[Id] then
        Num = 1
        break
      end
    end
    if 0 == Num then
      local OtherCharSkinsInfo = Avatar.OtherCharSkins or {}
      for _, OtherCharSkins in pairs(OtherCharSkinsInfo) do
        for _, SkinId in pairs(OtherCharSkins) do
          if SkinId == Id then
            Num = 1
            break
          end
        end
      end
    end
  elseif "WeaponSkin" == ItemType then
    local OwnedWeaponSkinsInfo = Avatar.OwnedWeaponSkins or {}
    if OwnedWeaponSkinsInfo[Id] then
      Num = 1
    end
  elseif "CharAccessory" == ItemType then
    local CharAccessorysInfo = Avatar.CharAccessorys or {}
    for _, CharAccessoryId in pairs(CharAccessorysInfo) do
      if CharAccessoryId == Id then
        Num = 1
        break
      end
    end
  elseif "WeaponAccessory" == ItemType then
    local WeaponAccessorysInfo = Avatar.WeaponAccessorys or {}
    for _, WeaponAccessoryId in pairs(WeaponAccessorysInfo) do
      if WeaponAccessoryId == Id then
        Num = 1
        break
      end
    end
  elseif "Resource" == ItemType then
    Num = Avatar:GetResourceNum(Id)
  elseif "HeadFrame" == ItemType then
    local HeadFrameListInfo = Avatar.HeadFrameList or {}
    for _, FrameId in pairs(HeadFrameListInfo) do
      if FrameId == Id then
        Num = 1
        break
      end
    end
  elseif "HeadSculpture" == ItemType then
    local HeadIconListInfo = Avatar.HeadIconList or {}
    for _, HeadId in pairs(HeadIconListInfo) do
      if HeadId == Id then
        Num = 1
        break
      end
    end
  end
  return Num
end

function ItemUtils.HasBackground(BackgroundId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local ownedBgIds = Avatar.BackgroundList or {}
  for _, bgId in pairs(ownedBgIds) do
    if bgId == BackgroundId then
      return true
    end
  end
  return false
end

local GreatProductCache

local function GetGreatProductCache()
  if not GreatProductCache then
    GreatProductCache = {
      WholeTypes = {},
      PartialIds = {}
    }
    for _, Product in pairs(DataMgr.GreatProduct) do
      local Type = Product.GreatProductType
      local Ids = Product.GreatProductTypeId
      if Ids and #Ids > 0 then
        local IdMap = GreatProductCache.PartialIds[Type] or {}
        for _, Id in ipairs(Ids) do
          IdMap[Id] = true
        end
        GreatProductCache.PartialIds[Type] = IdMap
      else
        GreatProductCache.WholeTypes[Type] = true
      end
    end
  end
  return GreatProductCache
end

function ItemUtils.IsGreatProduct(TableName, ItemId)
  local Cache = GetGreatProductCache()
  if Cache.WholeTypes[TableName] then
    return true
  end
  local IdMap = Cache.PartialIds[TableName]
  return nil ~= IdMap and true == IdMap[ItemId]
end

function ItemUtils.TrySendTaskbarReward(TableName, ItemId, Count, AdditionalParam)
  if "RandomEquip" == TableName then
    return ItemUtils.TrySendSeasonEquipTaskbarReward(AdditionalParam, Count)
  end
  if not ItemUtils.IsGreatProduct(TableName, ItemId) then
    return false
  end
  local ItemName = ItemUtils:GetDropName(ItemId, TableName)
  if IsNilOrEmpty(ItemName) then
    return false
  end
  local ItemRarity = ItemUtils.GetItemRarity(ItemId, TableName)
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarReward(ItemName, ItemRarity, Count or 1, ItemId)
  end)
  if not bOk then
    DebugPrint("SendTaskbarReward failed:", Err)
  end
  return bOk
end

function ItemUtils.TrySendSeasonEquipTaskbarReward(AdditionalParam, Count)
  local DropInstance = AdditionalParam and AdditionalParam.DropInstance
  local EquipData = DropInstance and DropInstance.Data
  if not EquipData then
    return false
  end
  local RarityConf = EquipData.RarityId and DataMgr.DNASeasonEquipRarity[EquipData.RarityId]
  local ShowRarityId = RarityConf and RarityConf.ShowRarityId
  if 10 ~= ShowRarityId then
    return false
  end
  local UniqueEquipId = EquipData.UniqueEquipId
  local EquipConf = UniqueEquipId and DataMgr.DNASeasonUniqueEquip[UniqueEquipId]
  local EquipName = EquipConf and EquipConf.EquipName
  if IsNilOrEmpty(EquipName) then
    DebugPrint("TrySendSeasonEquipTaskbarReward: 赛季唯一装备名称未配置，UniqueEquipId=", tostring(UniqueEquipId))
    return false
  end
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarReward(GText(EquipName), ShowRarityId, Count or 1, UniqueEquipId)
  end)
  if not bOk then
    DebugPrint("SendTaskbarReward failed:", Err)
  end
  return bOk
end

return ItemUtils

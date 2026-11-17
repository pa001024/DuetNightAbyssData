local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonItemUtils = require("Utils.DNASeasonItemUtils")
local pairs, ipairs, type, table_sort = pairs, ipairs, type, table.sort
local M = {}

function M.GetItemModule(Avatar)
  local Season = Avatar and Avatar.DNASeason
  return Season and Season.DNASeasonItemModule
end

function M.GetPages(ContainerType)
  if ContainerType ~= SeasonBagCommon.ContainerType.Bag and ContainerType ~= SeasonBagCommon.ContainerType.Stash then
    return {}
  end
  local Rows = ContainerType == SeasonBagCommon.ContainerType.Bag and DataMgr.DNASeasonBagTab or DataMgr.DNASeasonStashTab
  local Pages = {}
  for Id, Config in pairs(Rows or {}) do
    if "number" == type(Id) and "table" == type(Config) then
      Pages[#Pages + 1] = {
        PageIndex = Id,
        Name = Config.Name,
        Icon = Config.Icon,
        Capacity = Config.MaxItemNum or 0,
        UnlockResource = Config.UnlockResource
      }
    end
  end
  table_sort(Pages, function(A, B)
    return A.PageIndex < B.PageIndex
  end)
  return Pages
end

function M.GetAsset(Avatar, ContainerType, PageIndex, SlotIndex)
  local Module = M.GetItemModule(Avatar)
  local Container = Module and Module:GetContainer(ContainerType, PageIndex)
  local Uid = Container and Container:GetItemSlot(SlotIndex)
  return Uid and Module:GetDNASeasonAsset(Uid), Uid
end

function M.GetAffixes(Asset)
  local Result = {}
  for Index, Affix in ipairs(Asset.Affixes or {}) do
    local Config = (DataMgr.DNASeasonEquipAffix or {})[Affix.AffixId]
    Result[#Result + 1] = {
      SlotIndex = Index,
      AffixId = Affix.AffixId,
      RollLevel = Affix.RollLevel,
      bAncient = Affix.IsAncient == true,
      DescriptionKey = Config and Config.AffixDes,
      DescriptionValues = Config and Config.DescValues,
      bResolved = nil ~= Config
    }
  end
  return Result
end

function M.GetAssetPresentation(Asset, Avatar)
  if not Asset then
    return {}
  end
  if Asset:IsEquip() then
    local NameConfig = (DataMgr.DNASeasonEquipName or {})[Asset.NameId]
    local IconConfig = (DataMgr.DNASeasonEquipIcon or {})[Asset.IconId]
    local Info = {
      NameKey = NameConfig and NameConfig.EquipName,
      BaseNameKey = IconConfig and IconConfig.EquipBaseName,
      IconId = Asset.IconId,
      Rarity = Asset.RarityId,
      bEquip = true,
      bLocked = true == Asset.IsFavorite,
      EquipSlotType = Asset.EquipSlotType,
      EquipBaseScore = Asset.EquipBaseScore,
      UniqueEquipId = Asset.UniqueEquipId,
      MasterworkLevel = Asset.MasterworkLevel,
      TemperingCount = Asset.TemperingCount,
      EnchantCount = Asset.EnchantCount,
      BaseAffixIdIndex = Asset.BaseAffixIdIndex,
      TemperingAffixIdIndex = Asset.TemperingAffixIdIndex,
      EnchantAffixIdIndex = Asset.EnchantAffixIdIndex,
      FinalMasterworkAffixIdIndex = Asset.FinalMasterworkAffixIdIndex,
      SeasonId = Asset.SeasonId,
      bCrossSeason = SeasonItemUtils.IsCrossSeasonEquip(Avatar, Asset),
      Affixes = M.GetAffixes(Asset),
      Sockets = {}
    }
    for Index, Uid in ipairs(Asset.Sockets or {}) do
      Info.Sockets[#Info.Sockets + 1] = {
        SocketIndex = Index,
        ItemUid = "" ~= Uid and Uid or nil,
        bEmpty = "" == Uid
      }
    end
    return Info
  end
  local Config = (DataMgr.Resource or {})[Asset.ItemId]
  local SeasonResource = (DataMgr.DNASeasonResource or {})[Asset.ItemId]
  return {
    NameKey = Config and Config.ResourceName,
    Icon = Config and Config.Icon,
    Rarity = Config and Config.Rarity,
    Count = Asset.Count,
    ItemId = Asset.ItemId,
    bEquip = false,
    bInlay = nil ~= SeasonResource and nil ~= SeasonResource.InlayType
  }
end

return M

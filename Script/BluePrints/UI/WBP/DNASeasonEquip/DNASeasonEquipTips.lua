local M = {}
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local SeasonEquipPreview = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipPreview")
local SeasonItemUtils = require("Utils.DNASeasonItemUtils")
local EquipSlotNames = {
  [1] = "UI_DNASeasonEquip_Slot_Head",
  [2] = "UI_DNASeasonEquip_Slot_Chest",
  [3] = "UI_DNASeasonEquip_Slot_Hands",
  [4] = "UI_DNASeasonEquip_Slot_Feet",
  [5] = "UI_DNASeasonEquip_Slot_Waist",
  [6] = "UI_DNASeasonEquip_Slot_Necklace",
  [7] = "UI_DNASeasonEquip_Slot_Ring",
  [8] = "UI_DNASeasonEquip_Slot_Amulet",
  [9] = "UI_DNASeasonEquip_Slot_CrystalBall",
  [10] = "UI_DNASeasonEquip_Slot_SpellBook",
  [11] = "UI_DNASeasonEquip_Slot_Shield"
}

local function GetItemModule(Avatar)
  return Avatar and Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
end

local function IsValidUid(ItemUid)
  return nil ~= ItemUid and "" ~= ItemUid
end

local function GetText(TextKey)
  if type(TextKey) ~= "string" or "" == TextKey then
    return ""
  end
  return GText(TextKey)
end

local function FormatText(TextKey, ...)
  return string.format(GetText(TextKey), ...)
end

local function GetListLength(List)
  if nil == List then
    return 0
  end
  if type(List.Length) == "function" then
    return List:Length()
  end
  return #List
end

local function GetListValue(List, Index)
  return List and List[Index]
end

local function ResolveEquipSlotName(Equip)
  local TextKey = EquipSlotNames[Equip.EquipSlotType]
  if TextKey then
    return GetText(TextKey)
  end
  return FormatText("UI_DNASeasonEquip_Slot_Unknown", tostring(Equip.EquipSlotType or "?"))
end

local function ResolvePowerTier(Power)
  if type(Power) ~= "number" or Power < 0 then
    return nil
  end
  for _, TierInfo in pairs(DataMgr.DNASeasonEquipPowerTier or {}) do
    if Power >= TierInfo.MinPower and Power <= TierInfo.MaxPower then
      return TierInfo
    end
  end
  return nil
end

local function ResolveLocationText(ItemModule, ItemUid)
  if not ItemModule then
    return ""
  end
  for _, Location in ipairs(ItemModule:GetDNASeasonAssetLocations(ItemUid)) do
    if Location.ContainerType == CommonConst.DNASeasonItemContainerType.Equip then
      return GetText("UI_DNASeasonEquip_Location_Equipped")
    end
  end
  return ""
end

local function ResolveLongDescribe(Equip)
  local UniqueInfo = Equip.UniqueEquipId and DataMgr.DNASeasonUniqueEquip[Equip.UniqueEquipId]
  local NameInfo = Equip.NameId and DataMgr.DNASeasonEquipName[Equip.NameId]
  return GetText(UniqueInfo and (UniqueInfo.LongDescribe or UniqueInfo.EquipDesc or UniqueInfo.IpDes) or NameInfo and (NameInfo.LongDescribe or NameInfo.EquipDesc))
end

local function ResolveSellInfo(Equip, TierInfo, bCrossSeason)
  local BreakdownByRarity = DataMgr.DNASeasonEquipBreakdown and DataMgr.DNASeasonEquipBreakdown[Equip.RarityId]
  local Breakdown = TierInfo and BreakdownByRarity and BreakdownByRarity[TierInfo.TierId]
  if not Breakdown then
    return "", ""
  end
  local Price = Breakdown.Price or Breakdown.SellPrice
  if type(Price) ~= "number" or Price < 0 then
    return "", ""
  end
  local PriceId = Breakdown.PriceId or Breakdown.SellPriceId
  local Resource = PriceId and DataMgr.Resource and DataMgr.Resource[PriceId]
  if bCrossSeason then
    Price = 0
  end
  return tostring(Price), Resource and Resource.Icon or ""
end

local function ResolveMaxMasterworkCount()
  local CraftType = CommonConst and CommonConst.DNASeasonEquipCraftType
  local MasterworkCraftId = CraftType and CraftType.Masterwork or 1
  local Config = DataMgr.DNASeasonEquipCraft and DataMgr.DNASeasonEquipCraft[MasterworkCraftId]
  local MaxCount = Config and tonumber(Config.MaxCount)
  return MaxCount and MaxCount > 0 and MaxCount or nil
end

local function WrapRichText(Tag, Text)
  if type(Text) ~= "string" or "" == Text then
    return Text or ""
  end
  local OpenTag = "<" .. Tag .. ">"
  if Text:sub(1, #OpenTag) == OpenTag and Text:sub(-3) == "</>" then
    return Text
  end
  return OpenTag .. Text .. "</>"
end

local function ResolveCrossSeasonReduce(Equip, bCrossSeason, bBase, bUnique)
  if not bCrossSeason or bUnique then
    return 1
  end
  local Config = (DataMgr.DNASeasonEquipConstant or {})[Equip.SeasonId]
  local Reduce = Config and (bBase and Config.BaseAffixReduce or Config.RandomAffixReduce)
  return type(Reduce) == "number" and Reduce >= 0 and Reduce or 1
end

local function ApplyDisplayReduce(ResolvedAffix, Reduce)
  if not ResolvedAffix or 1 == Reduce or ResolvedAffix.Result == nil then
    return ResolvedAffix
  end
  local Result = ResolvedAffix.Result or {}
  local ReducedResult = {}
  for Key, Value in pairs(Result) do
    ReducedResult[Key] = Value
  end
  for _, Key in ipairs({
    "Value",
    "Base",
    "Refined"
  }) do
    if type(ReducedResult[Key]) == "number" then
      ReducedResult[Key] = ReducedResult[Key] * Reduce
    end
  end
  local Reduced = {}
  for Key, Value in pairs(ResolvedAffix) do
    Reduced[Key] = Value
  end
  Reduced.Result = ReducedResult
  return Reduced
end

local function ResolveAffixText(Equip, Affix, AffixIndex, bBase, bAncient, Reduce, AffixRange, bUnique)
  local ResolveEquip, ResolveAffix = Equip, Affix
  if bBase then
    ResolveEquip = {
      MasterworkLevel = Equip.MasterworkLevel
    }
    ResolveAffix = {
      AffixId = Affix.AffixId,
      RollLevel = Affix.RollLevel,
      IsAncient = false,
      bAncient = false
    }
  end
  local bForceWhite = bBase or bAncient
  local EquipAffix, Err = AffixValueUtils.ResolveEquipmentAffix(ResolveEquip, ResolveAffix, AffixIndex)
  EquipAffix = ApplyDisplayReduce(EquipAffix, Reduce)
  if EquipAffix then
    local Result = EquipAffix.Result or {}
    if bForceWhite then
      return WrapRichText("Default", AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix, nil, AffixRange, bUnique))
    end
    local ValueTag = Result.Value == Result.Base and "Default" or "Gold"
    return AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix, function(ValueText)
      return WrapRichText(ValueTag, ValueText)
    end, AffixRange, bUnique)
  end
  if "MissingAffixConfig" == Err then
    return "Affix " .. tostring(Affix and Affix.AffixId) .. " Missing Config"
  end
  return "Affix " .. tostring(Affix and Affix.AffixId) .. " Invalid: " .. tostring(Err)
end

local function FormatSocketRowsForTips(ItemModule, Equip, SocketRows, SocketReduce)
  for _, SocketRow in ipairs(SocketRows or {}) do
    if ItemModule and SocketRow.bOccupied and IsValidUid(SocketRow.InlayItemUid) then
      local InlayItem = ItemModule:GetDNASeasonItem(SocketRow.InlayItemUid)
      local InlayAffix = InlayItem and AffixValueUtils.ResolveInlayAffix(InlayItem.ItemId, Equip.EquipSlotType)
      SocketRow.Text = WrapRichText("Title", AffixValueUtils.FormatInlayEffectText(ApplyDisplayReduce(InlayAffix, SocketReduce)))
    else
      SocketRow.Text = WrapRichText("EmptyGroove", SocketRow.Text)
    end
  end
  return SocketRows
end

local function ResolveRollRange(Equip, Affix, AffixIndex, Reduce)
  local AffixRange = AffixValueUtils.ResolveEquipmentAffixInstancePowerRange(Equip, Affix, AffixIndex)
  if AffixRange and 1 ~= Reduce then
    AffixRange.MinValue = AffixRange.MinValue * Reduce
    AffixRange.MaxValue = AffixRange.MaxValue * Reduce
  end
  return AffixRange
end

local function FormatRollRange(AffixRange)
  return AffixValueUtils.FormatEquipmentAffixRangeValueText(AffixRange)
end

local function BuildAffixRow(Equip, Affix, AffixIndex, bCrossSeason)
  local AffixId = Affix and (tonumber(Affix.AffixId) or Affix.AffixId)
  local AffixConfig = AffixId and DataMgr.DNASeasonEquipAffix[AffixId]
  local bBase = AffixIndex == Equip.BaseAffixIdIndex
  local UniqueAffixId = Equip.UniqueEquipId and DataMgr.DNASeasonUniqueEquip[Equip.UniqueEquipId] and DataMgr.DNASeasonUniqueEquip[Equip.UniqueEquipId].UniqueAffixId
  local bUnique = AffixId == UniqueAffixId
  local bAncient = not bBase and Affix.IsAncient == true
  local bDisabled = bCrossSeason and bUnique
  local Reduce = ResolveCrossSeasonReduce(Equip, bCrossSeason, bBase, bUnique)
  local AffixRange = not (bBase or bUnique or bAncient) and ResolveRollRange(Equip, Affix, AffixIndex, Reduce) or nil
  local Text = ResolveAffixText(Equip, Affix, AffixIndex, bBase, bAncient, Reduce, AffixRange, bUnique)
  local bFinalMasterwork = not bBase and AffixIndex == Equip.FinalMasterworkAffixIdIndex
  local bTempering = not bBase and AffixIndex == Equip.TemperingAffixIdIndex
  local bEnchant = not bBase and AffixIndex == Equip.EnchantAffixIdIndex
  local bHasForgeMark = bAncient or bFinalMasterwork or bTempering or bEnchant
  local PointStyle
  if bBase then
    PointStyle = nil
  elseif bHasForgeMark then
    PointStyle = 1
  elseif bUnique then
    PointStyle = 2
  else
    PointStyle = 0
  end
  local SourceType = bBase and "Base" or bUnique and "Unique" or bTempering and "Tempering" or bEnchant and "Enchant" or "Random"
  local RangeText = FormatRollRange(AffixRange)
  if "" ~= RangeText then
    Text = Text .. "  " .. RangeText
  end
  return {
    Text = Text,
    RowKind = "Affix",
    SourceType = SourceType,
    PointStyle = PointStyle,
    bHasForgeMark = bHasForgeMark,
    bAncient = bAncient,
    bFinalMasterwork = bFinalMasterwork,
    bTempering = bTempering,
    bEnchant = bEnchant,
    bBase = bBase,
    bUnique = bUnique,
    bDisabled = bDisabled,
    CrossSeasonReduce = Reduce,
    AffixId = AffixId,
    AffixIndex = AffixIndex,
    RollLevel = Affix.RollLevel,
    RangeText = RangeText
  }
end

local function BuildAffixRows(Equip, bCrossSeason)
  local Rows, AncientRows = {}, {}
  for Index = 1, GetListLength(Equip.Affixes) do
    local Row = BuildAffixRow(Equip, GetListValue(Equip.Affixes, Index), Index, bCrossSeason)
    if Row then
      Rows[#Rows + 1] = Row
      if Row.bAncient then
        AncientRows[#AncientRows + 1] = Row
      end
    end
  end
  return Rows, AncientRows
end

function M.Build(Avatar, ItemUid)
  if not IsValidUid(ItemUid) then
    return nil, "InvalidItemUid"
  end
  local ItemModule = GetItemModule(Avatar)
  local Equip = ItemModule and ItemModule:GetDNASeasonEquip(ItemUid)
  local bPreview = false
  if not Equip then
    Equip = SeasonEquipPreview.Get(ItemUid)
    if not Equip then
      return nil, "EquipNotFound"
    end
    bPreview = true
    ItemModule = nil
  end
  local CurrentSeasonId = SeasonItemUtils.GetCurrentDNASeasonId(Avatar)
  local bCrossSeason = SeasonItemUtils.IsCrossSeasonEquip(Avatar, Equip)
  local AffixRows, AncientRows = BuildAffixRows(Equip, bCrossSeason)
  local IconView = EquipItem.BuildIconView(ItemModule, Equip, ItemUid, GetText)
  local SocketReduce = ResolveCrossSeasonReduce(Equip, bCrossSeason, false, false)
  local SocketRows = FormatSocketRowsForTips(ItemModule, Equip, IconView.SocketRows, SocketReduce)
  local SlotName = ResolveEquipSlotName(Equip)
  local TierInfo = ResolvePowerTier(Equip.EquipBaseScore)
  local Name = EquipItem.GetEquipDisplayName(Equip)
  local bUniqueEquip = Equip.UniqueEquipId and DataMgr.DNASeasonUniqueEquip[Equip.UniqueEquipId] ~= nil
  local SeasonText = FormatText(bUniqueEquip and "UI_DNASeasonEquip_SeasonUniqupeEquip" or "UI_DNASeasonEquip_Season", SlotName)
  local PowerText = ""
  if Equip.EquipBaseScore and Equip.EquipBaseScore >= 0 then
    PowerText = FormatText("UI_DNASeasonEquip_Power_Default", Equip.EquipBaseScore)
  end
  local MasterworkLevel = tonumber(Equip.MasterworkLevel) or 0
  local MasterworkText = ""
  if MasterworkLevel > 0 then
    local MaxMasterworkCount = ResolveMaxMasterworkCount()
    MasterworkText = MaxMasterworkCount and FormatText("UI_DNASeasonEquip_Masterwork", MasterworkLevel, MaxMasterworkCount) or tostring(MasterworkLevel)
  end
  local LongDescribe = ResolveLongDescribe(Equip)
  local NeedText = bCrossSeason and GetText("UI_DNASeasonEquip_CrossSeason") or ""
  local CostText, CostIcon = "", ""
  if not bPreview then
    CostText, CostIcon = ResolveSellInfo(Equip, TierInfo, bCrossSeason)
  end
  local ViewModel = {
    ItemUid = not bPreview and ItemUid or nil,
    bPreview = bPreview,
    Name = Name,
    SeasonText = SeasonText,
    Icon = IconView.Icon,
    PowerText = PowerText,
    RarityId = Equip.RarityId,
    SlotName = SlotName,
    TierInfo = TierInfo,
    CostText = CostText,
    CostIcon = CostIcon,
    NeedText = NeedText,
    LongDescribe = LongDescribe,
    CurrentSeasonId = CurrentSeasonId,
    bCrossSeason = bCrossSeason,
    AffixRows = AffixRows,
    AncientRows = AncientRows,
    SocketRows = SocketRows,
    MasterworkLevel = MasterworkLevel,
    MasterworkText = MasterworkText,
    LocationText = ResolveLocationText(ItemModule, ItemUid),
    IsFavorite = Equip.IsFavorite == true,
    HasAncient = IconView.HasAncient,
    HasFinalMasterwork = IconView.HasFinalMasterwork,
    IsHighestPower = IconView.IsHighestPower
  }
  return ViewModel
end

function M.IsFavorite(Avatar, ItemUid)
  local ItemModule = IsValidUid(ItemUid) and GetItemModule(Avatar)
  local Equip = ItemModule and ItemModule:GetDNASeasonEquip(ItemUid)
  if not Equip then
    return nil
  end
  return Equip.IsFavorite == true
end

return M

local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagData = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagData")
local SeasonItemUtils = require("Utils.DNASeasonItemUtils")
local CommonConst = require("CommonConst")
local pairs, ipairs, type, math_floor, table_sort = pairs, ipairs, type, math.floor, table.sort
local M = {}

function M.GetResourceCount(Model, ItemId)
  local Module, Avatar = Model:GetItemModule(), Model:GetAvatar()
  if not Module then
    return nil
  end
  if Avatar and Avatar.GetResourceNum then
    return Avatar:GetResourceNum(ItemId)
  end
end

function M.IsCostConfigReady(Config, bEnchant)
  if not Config then
    return false
  end
  local ItemIds, ItemCounts = Config.CostItemId, Config.CostItemCount
  if nil ~= ItemIds or nil ~= ItemCounts then
    if "table" ~= type(ItemIds) or "table" ~= type(ItemCounts) then
      return false
    end
    local ItemIdCount, ItemCountCount, MaxIndex = 0, 0, 0
    for Index, Id in pairs(ItemIds) do
      local Count = ItemCounts[Index]
      if "number" ~= type(Index) or Index <= 0 or Index ~= math_floor(Index) or "number" ~= type(Id) or Id <= 0 or "number" ~= type(Count) or Count < 0 then
        return false
      end
      ItemIdCount = ItemIdCount + 1
      if Index > MaxIndex then
        MaxIndex = Index
      end
    end
    for Index in pairs(ItemCounts) do
      if "number" ~= type(Index) or Index <= 0 or Index ~= math_floor(Index) or nil == ItemIds[Index] then
        return false
      end
      ItemCountCount = ItemCountCount + 1
    end
    if ItemIdCount ~= ItemCountCount or MaxIndex ~= ItemIdCount then
      return false
    end
  end
  local PriceId, PriceCount = Config.CostPriceId, Config.CostPriceCount
  if (nil ~= PriceId or nil ~= PriceCount) and ("number" ~= type(PriceId) or PriceId <= 0 or "number" ~= type(PriceCount) or PriceCount < 0) then
    return false
  end
  if bEnchant then
    if nil ~= Config.EnchantGrowthMaxCount and "number" ~= type(Config.EnchantGrowthMaxCount) then
      return false
    end
    if nil ~= Config.EnchantGrowthFactor and "number" ~= type(Config.EnchantGrowthFactor) then
      return false
    end
  end
  return true
end

function M.GetCosts(Model, CraftId, Times, Multiplier)
  local Config = (DataMgr.DNASeasonEquipCraft or {})[CraftId]
  if not M.IsCostConfigReady(Config, CraftId == CommonConst.DNASeasonEquipCraftType.Enchant) then
    return {}, SeasonBagCommon.Reason.ConfigMissing
  end
  local Costs, Reason = {}
  for Id, Need in pairs(SeasonItemUtils.CalcDNASeasonEquipCraftCost(CraftId, Times)) do
    Need = Need * (Multiplier or 1)
    local Owned = M.GetResourceCount(Model, Id)
    local ConfigResource = (DataMgr.Resource or {})[Id]
    Costs[#Costs + 1] = {
      ItemId = Id,
      Need = Need,
      Owned = Owned,
      Count = Need,
      bEnough = nil ~= Owned and Need <= Owned,
      NameKey = ConfigResource and ConfigResource.ResourceName,
      Icon = ConfigResource and ConfigResource.Icon,
      bCurrency = Id == Config.CostPriceId
    }
    if nil == Owned then
      Reason = SeasonBagCommon.Reason.DataUnavailable
    elseif Need > Owned and not Reason then
      Reason = SeasonBagCommon.Reason.NotEnoughResource
    end
  end
  table_sort(Costs, function(A, B)
    return A.ItemId < B.ItemId
  end)
  return Costs, Reason
end

function M.GetRecycleSelection(Model, ItemUid, bRecycleOnly, CurrentBagPageIndex)
  local Selection = Model:FindSelection(ItemUid)
  if not Selection or not Selection.bEquip and not Selection.bInlay then
    return nil, SeasonBagCommon.Reason.InvalidTarget
  end
  if bRecycleOnly and Selection.ContainerType ~= SeasonBagCommon.ContainerType.Bag then
    return nil, SeasonBagCommon.Reason.DungeonRestricted
  end
  if Selection.ContainerType == SeasonBagCommon.ContainerType.Equip then
    return nil, SeasonBagCommon.Reason.InvalidTarget
  end
  if Selection.bEquip and Selection.bLocked then
    return nil, SeasonBagCommon.Reason.FavoriteProtected
  end
  if nil ~= CurrentBagPageIndex and (Selection.ContainerType ~= SeasonBagCommon.ContainerType.Bag or Selection.PageIndex ~= CurrentBagPageIndex) then
    return nil, SeasonBagCommon.Reason.InvalidPosition
  end
  local Page = Model:GetPage(Selection.ContainerType, Selection.PageIndex)
  if not Page or not Page.bUnlocked then
    return nil, SeasonBagCommon.Reason.StashLocked
  end
  return Selection
end

local function IsValidBreakdownList(ItemIds, ItemCounts)
  if "table" ~= type(ItemIds) or "table" ~= type(ItemCounts) or 0 == #ItemIds or #ItemIds ~= #ItemCounts then
    return false
  end
  for Index, ItemId in ipairs(ItemIds) do
    local Count = ItemCounts[Index]
    if "number" ~= type(ItemId) or ItemId <= 0 or "number" ~= type(Count) or Count < 0 then
      return false
    end
  end
  return true
end

local function GetRecycleRewardConfig(Selection)
  if Selection.bEquip then
    local Config, TierId = SeasonItemUtils.GetDNASeasonEquipBreakdownConfig(Selection.Rarity, Selection.EquipBaseScore)
    local bMatches = Config and Config.RarityId == Selection.Rarity and Config.TierId == TierId
    return Config, bMatches
  end
  local Config = SeasonItemUtils.GetDNASeasonInlayBreakdownConfig(Selection.ItemId)
  local bMatches = Config and Config.DNASeasonResource == Selection.ItemId
  return Config, bMatches
end

function M.GetRecycleView(Model, State)
  local View = {
    Items = {},
    ItemCounts = {},
    Count = 0,
    Rewards = {},
    SellRewards = {},
    bReady = Model:IsReady()
  }
  local BreakdownTotals, SellTotals = {}, {}
  local InvalidReason, SellReason, BreakdownReason
  local CurrentBagPage = State.CraftType == SeasonBagCommon.CraftType.Sell and State.BagPageIndex or nil
  for Uid, StackCount in pairs(State.RecycleCounts or {}) do
    local Selection, SelectionReason = M.GetRecycleSelection(Model, Uid, State.bRecycleOnly, CurrentBagPage)
    if Selection then
      View.Items[#View.Items + 1] = Selection
      local bCrossSeason = Selection.bEquip and Selection.bCrossSeason == true
      local MaxCount = Selection.bEquip and 1 or Selection.Count
      if "number" ~= type(StackCount) or StackCount <= 0 or StackCount ~= math_floor(StackCount) or "number" ~= type(MaxCount) or StackCount > MaxCount then
        if not InvalidReason then
          InvalidReason = SeasonBagCommon.Reason.DataUnavailable
        end
      else
        View.ItemCounts[Uid] = StackCount
        View.Count = View.Count + StackCount
        local Config, bConfigMatchesSelection = GetRecycleRewardConfig(Selection)
        if Selection.bEquip and bCrossSeason then
          View.bHasCrossSeasonEquip = true
        end
        if not bConfigMatchesSelection or "number" ~= type(Config.PriceId) or Config.PriceId <= 0 or "number" ~= type(Config.Price) or Config.Price < 0 then
          if not SellReason then
            SellReason = SeasonBagCommon.Reason.ConfigMissing
          end
        else
          local SellPrice = bCrossSeason and 0 or Config.Price * StackCount
          SellTotals[Config.PriceId] = (SellTotals[Config.PriceId] or 0) + SellPrice
        end
        if bCrossSeason then
          if not BreakdownReason then
            BreakdownReason = SeasonBagCommon.Reason.CrossSeasonRestricted
          end
        elseif not bConfigMatchesSelection or not IsValidBreakdownList(Config.ItemId, Config.ItemCount) then
          if not BreakdownReason then
            BreakdownReason = SeasonBagCommon.Reason.ConfigMissing
          end
        else
          for Index, Id in ipairs(Config.ItemId) do
            local Count = Config.ItemCount[Index]
            BreakdownTotals[Id] = (BreakdownTotals[Id] or 0) + Count * StackCount
          end
        end
      end
    else
      InvalidReason = InvalidReason or SelectionReason
    end
  end
  table_sort(View.Items, function(Left, Right)
    if Left.ContainerType ~= Right.ContainerType then
      return Left.ContainerType < Right.ContainerType
    end
    if Left.PageIndex ~= Right.PageIndex then
      return Left.PageIndex < Right.PageIndex
    end
    return Left.SlotIndex < Right.SlotIndex
  end)
  for Id, Count in pairs(BreakdownTotals) do
    local Resource = (DataMgr.Resource or {})[Id]
    View.Rewards[#View.Rewards + 1] = {
      ItemId = Id,
      Count = Count,
      Icon = Resource and Resource.Icon,
      NameKey = Resource and Resource.ResourceName,
      Rarity = Resource and Resource.Rarity
    }
  end
  for Id, Count in pairs(SellTotals) do
    local Resource = (DataMgr.Resource or {})[Id]
    if not Resource or type(Resource.Icon) ~= "string" or Resource.Icon == "" then
      if not SellReason then
        SellReason = SeasonBagCommon.Reason.ConfigMissing
      end
    else
      View.SellRewards[#View.SellRewards + 1] = {
        ItemId = Id,
        Count = Count,
        Icon = Resource.Icon
      }
    end
  end
  table_sort(View.Rewards, function(A, B)
    return A.ItemId < B.ItemId
  end)
  table_sort(View.SellRewards, function(A, B)
    return A.ItemId < B.ItemId
  end)
  if #View.SellRewards > 1 then
    SellReason = SeasonBagCommon.Reason.ConfigMissing
  end
  if 1 == #View.SellRewards then
    View.SellReward = View.SellRewards[1]
  end
  local ModeReason = State.RecycleMode == SeasonBagCommon.RecycleMode.Sell and SellReason or BreakdownReason
  View.Reason = InvalidReason or ModeReason
  if not View.bReady then
    View.Reason = SeasonBagCommon.Reason.DataUnavailable
  elseif 0 == View.Count and not View.Reason then
    View.Reason = SeasonBagCommon.Reason.EmptySlot
  end
  View.bCanSubmit = View.Reason == nil
  return View
end

function M.GetPunchModeAvailability(Info)
  local Modes = {
    Add = false,
    Inlay = false,
    Detach = false
  }
  if not Info then
    return Modes
  end
  local SlotConfig = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
  Modes.Add = SlotConfig and type(SlotConfig.MaxInlayCount) == "number" and #Info.Sockets < SlotConfig.MaxInlayCount or false
  for _, Socket in ipairs(Info.Sockets) do
    if Socket.bEmpty then
      Modes.Inlay = true
    else
      Modes.Detach = true
    end
  end
  return Modes
end

local function GetInlayPreviews(State)
  local Previews = {}
  for SocketIndex, InlayItemUid in pairs(State.InlayPreviewUids or {}) do
    if "number" == type(SocketIndex) and SocketIndex == math_floor(SocketIndex) and nil ~= InlayItemUid then
      Previews[#Previews + 1] = {SocketIndex = SocketIndex, InlayItemUid = InlayItemUid}
    end
  end
  if 0 == #Previews and State.SocketIndex and State.InlayItemUid then
    Previews[1] = {
      SocketIndex = State.SocketIndex,
      InlayItemUid = State.InlayItemUid
    }
  end
  table_sort(Previews, function(A, B)
    return A.SocketIndex < B.SocketIndex
  end)
  return Previews
end

local function CheckInlayPreview(Model, Info, SocketIndex, InlayItemUid, UsedCounts)
  local Socket = Info.Sockets[SocketIndex]
  local Inlay = Model:FindSelection(InlayItemUid)
  if not (Socket and Inlay) or Inlay.bEquip or Inlay.ContainerType ~= SeasonBagCommon.ContainerType.Bag then
    return SeasonBagCommon.Reason.InvalidTarget
  end
  UsedCounts[InlayItemUid] = (UsedCounts[InlayItemUid] or 0) + 1
  if UsedCounts[InlayItemUid] > (Inlay.Count or 1) then
    return SeasonBagCommon.Reason.InvalidTarget
  end
  local Resource = (DataMgr.DNASeasonResource or {})[Inlay.ItemId]
  local LegacyInlay = (DataMgr.DNASeasonEquipInlay or {})[Inlay.ItemId]
  if (not Resource or Resource.InlayType == nil) and not LegacyInlay then
    return SeasonBagCommon.Reason.InvalidTarget
  end
end

function M.CheckPunch(Model, Info, State)
  local Types = CommonConst.DNASeasonEquipCraftType
  local Mode = State.PunchMode
  if Mode == SeasonBagCommon.PunchMode.Add then
    local Config = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
    if not Config or type(Config.MaxInlayCount) ~= "number" then
      return Types.CreateSocket, SeasonBagCommon.Reason.ConfigMissing
    end
    return Types.CreateSocket, #Info.Sockets >= Config.MaxInlayCount and SeasonBagCommon.Reason.LimitReached or nil
  end
  if Mode == SeasonBagCommon.PunchMode.Detach then
    for _, Socket in ipairs(Info.Sockets) do
      if not Socket.bEmpty then
        return Types.UnEquipInlay
      end
    end
    return Types.UnEquipInlay, SeasonBagCommon.Reason.PunchDetachUnavailable
  end
  local Previews = GetInlayPreviews(State)
  if 0 == #Previews then
    return Types.EquipInlay, SeasonBagCommon.Reason.InvalidTarget, 0
  end
  local UsedCounts = {}
  for _, Preview in ipairs(Previews) do
    local Reason = CheckInlayPreview(Model, Info, Preview.SocketIndex, Preview.InlayItemUid, UsedCounts)
    if Reason then
      return Types.EquipInlay, Reason, #Previews
    end
  end
  return Types.EquipInlay, nil, #Previews
end

function M.GetTemperingOptions(Model, Info)
  if not Info or not Info.bEquip then
    return {}
  end
  local SlotConfig = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
  local Options, Seen = {}, {}
  for _, PoolId in ipairs(SlotConfig and SlotConfig.TemperAffixPoolId or {}) do
    if "number" == type(PoolId) and PoolId > 0 and PoolId == math_floor(PoolId) and not Seen[PoolId] then
      Options[#Options + 1] = {PoolId = PoolId, bAvailable = true}
      Seen[PoolId] = true
    end
  end
  return Options
end

function M.GetView(Model, State)
  if State.CraftType == SeasonBagCommon.CraftType.Sell then
    return M.GetRecycleView(Model, State)
  end
  local Info = State.CraftSelection and Model:FindSelection(State.CraftSelection.ItemUid)
  local Types = CommonConst.DNASeasonEquipCraftType
  local PunchCraftIds = {
    [SeasonBagCommon.PunchMode.Add] = Types.CreateSocket,
    [SeasonBagCommon.PunchMode.Inlay] = Types.EquipInlay,
    [SeasonBagCommon.PunchMode.Detach] = Types.UnEquipInlay
  }
  local CraftId = State.CraftType == SeasonBagCommon.CraftType.Punch and PunchCraftIds[State.PunchMode] or State.CraftType == SeasonBagCommon.CraftType.Temper and Types.Tempering or State.CraftType == SeasonBagCommon.CraftType.Enchant and Types.Enchant or State.CraftType == SeasonBagCommon.CraftType.FinalForge and Types.Masterwork
  local View = {
    Equip = Info,
    CraftId = CraftId,
    Costs = {},
    bReady = Model:IsReady(),
    bCanSubmit = false,
    Reason = SeasonBagCommon.Reason.EmptySlot
  }
  if State.CraftType == SeasonBagCommon.CraftType.Temper then
    View.Options = M.GetTemperingOptions(Model, Info)
  end
  if not Info or not Info.bEquip then
    return View
  end
  if Info.bCrossSeason then
    View.bCrossSeason = true
    View.Reason = SeasonBagCommon.Reason.CrossSeasonRestricted
    return View
  end
  local Limit, InlayPreviewCount
  if State.CraftType == SeasonBagCommon.CraftType.Punch then
    CraftId, Limit, InlayPreviewCount = M.CheckPunch(Model, Info, State)
    View.InlayPreviewCount = InlayPreviewCount
    View.SocketCount = #Info.Sockets
    local SlotConfig = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
    View.MaxSocketCount = SlotConfig and SlotConfig.MaxInlayCount or nil
    View.PunchModes = M.GetPunchModeAvailability(Info)
  elseif State.CraftType == SeasonBagCommon.CraftType.Temper then
    CraftId = Types.Tempering
    Limit = 0 == #View.Options and SeasonBagCommon.Reason.ConfigMissing or SeasonBagCommon.Reason.InvalidTarget
    for _, Option in ipairs(View.Options) do
      if Option.bAvailable and Option.PoolId == State.TemperingPoolId then
        local Affix = (DataMgr.DNASeasonEquipAffix or {})[State.TemperingAffixId]
        if Affix and Affix.AffixPoolId == Option.PoolId then
          Limit = nil
          break
        end
        Limit = SeasonBagCommon.Reason.InvalidTarget
        break
      end
    end
  elseif State.CraftType == SeasonBagCommon.CraftType.Enchant then
    CraftId, Limit = Types.Enchant, M.CheckEnchant(Model, Info, State)
  else
    local Config = (DataMgr.DNASeasonEquipCraft or {})[Types.Masterwork]
    if not Config or type(Config.MaxCount) ~= "number" then
      View.Reason = SeasonBagCommon.Reason.ConfigMissing
      return View
    end
    CraftId = Info.MasterworkLevel >= Config.MaxCount and Types.FinalMasterwork or Types.Masterwork
    View.MaxMasterworkCount = Config.MaxCount
    View.bFinalMasterwork = CraftId == Types.FinalMasterwork
  end
  View.CraftId = CraftId
  local CostReason
  local Times, CostMultiplier = (Info.EnchantCount or 0) + 1, 1
  if CraftId == Types.Tempering then
    Times = (Info.TemperingCount or 0) + 1
  end
  if CraftId == Types.EquipInlay then
    CostMultiplier = InlayPreviewCount and InlayPreviewCount > 0 and InlayPreviewCount or 1
  end
  View.Costs, CostReason = M.GetCosts(Model, CraftId, Times, CostMultiplier)
  View.Reason, View.bCanSubmit = CostReason or Limit, nil == CostReason and nil == Limit
  return View
end

function M.CheckEnchant(Model, Info, State)
  if State.EnchantCandidates then
    return SeasonBagCommon.Reason.Busy
  end
  if not State.AffixSlot then
    return SeasonBagCommon.Reason.SelectAffix
  end
  local Affix = Info.Affixes[State.AffixSlot]
  if not Affix then
    return SeasonBagCommon.Reason.SelectAffix
  end
  if not Affix.bResolved or State.AffixSlot == Info.BaseAffixIdIndex or State.AffixSlot == Info.TemperingAffixIdIndex then
    return SeasonBagCommon.Reason.InvalidTarget
  end
  if Info.UniqueEquipId and Info.UniqueEquipId > 0 then
    local Unique = (DataMgr.DNASeasonUniqueEquip or {})[Info.UniqueEquipId]
    if not Unique or type(Unique.UniqueAffixId) ~= "number" then
      return SeasonBagCommon.Reason.ConfigMissing
    end
    if Affix.AffixId == Unique.UniqueAffixId then
      return SeasonBagCommon.Reason.InvalidTarget
    end
  end
  if Info.EnchantAffixIdIndex and Info.EnchantAffixIdIndex > 0 and State.AffixSlot ~= Info.EnchantAffixIdIndex then
    return SeasonBagCommon.Reason.InvalidTarget
  end
  if not State.bCandidatePopupReady then
    return SeasonBagCommon.Reason.ConfigMissing
  end
end

return M

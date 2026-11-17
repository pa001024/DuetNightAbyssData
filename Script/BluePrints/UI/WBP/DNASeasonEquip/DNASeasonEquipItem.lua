local M = {}
local EMCache = require("EMCache.EMCache")
M.AssetPaths = {
  Tips = "/Game/UI/WBP/Common/Tips/WBP_Com_Tips_Season.WBP_Com_Tips_Season_C"
}
local ItemFrameRarity = {
  [1] = 1,
  [2] = 3,
  [3] = 3,
  [4] = 5,
  [5] = 5,
  [10] = 7
}

function M.GetItemFrameRarity(RarityId)
  return ItemFrameRarity[RarityId]
end

local function GetItemModule(Avatar)
  return Avatar and Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
end

local function IsValidUid(ItemUid)
  return nil ~= ItemUid and "" ~= ItemUid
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

local function GetText(Key)
  if type(Key) ~= "string" or "" == Key then
    return ""
  end
  local Text = GText(Key)
  if Text ~= Key then
    return Text
  end
  return Key
end

local function ResolveEquipIcon(Equip)
  local UniqueInfo = Equip.UniqueEquipId and DataMgr.DNASeasonUniqueEquip[Equip.UniqueEquipId]
  local IconInfo = Equip.IconId and DataMgr.DNASeasonEquipIcon[Equip.IconId]
  local UniqueIcon = UniqueInfo and (UniqueInfo.EquipIcon or UniqueInfo.Icon or UniqueInfo.IconPath)
  local IconPath = IconInfo and (IconInfo.EquipIcon or IconInfo.Icon or IconInfo.IconPath)
  return UniqueIcon or IconPath
end

local function ResolveHighestPower()
  local HighestPower
  for _, TierInfo in pairs(DataMgr.DNASeasonEquipPowerTier or {}) do
    local MaxPower = TierInfo and TierInfo.MaxPower
    if type(MaxPower) == "number" and (nil == HighestPower or HighestPower < MaxPower) then
      HighestPower = MaxPower
    end
  end
  return HighestPower
end

local function HasAncientAffix(Equip)
  for Index = 1, GetListLength(Equip.Affixes) do
    local Affix = GetListValue(Equip.Affixes, Index)
    if Affix and Index ~= Equip.BaseAffixIdIndex and Affix.IsAncient then
      return true
    end
  end
  return false
end

local function BuildSocketRows(ItemModule, Equip, GetText)
  local Rows = {}
  for Index = 1, GetListLength(Equip.Sockets) do
    local InlayItemUid = GetListValue(Equip.Sockets, Index)
    local InlayItem = IsValidUid(InlayItemUid) and ItemModule:GetDNASeasonItem(InlayItemUid) or nil
    local ResourceConfig = InlayItem and DataMgr.DNASeasonResource[InlayItem.ItemId] or nil
    local InlayConfig = InlayItem and DataMgr.DNASeasonEquipInlay[InlayItem.ItemId] or nil
    local CommonResource = InlayItem and DataMgr.Resource and DataMgr.Resource[InlayItem.ItemId] or nil
    local NameKey = InlayConfig and InlayConfig.InlayName or CommonResource and CommonResource.ResourceName
    Rows[#Rows + 1] = {
      PointStyle = InlayItem and 4 or 3,
      Text = GetText(NameKey or "UI_DNASeasonEquip_EmptyGroove"),
      Icon = InlayConfig and InlayConfig.InlayIcon or CommonResource and CommonResource.Icon,
      InlayItemUid = InlayItemUid,
      bOccupied = nil ~= InlayItem,
      bValidInlay = ResourceConfig and nil ~= ResourceConfig.InlayType or false
    }
  end
  return Rows
end

function M.BuildIconView(ItemModule, Equip, ItemUid, TextResolver)
  return {
    ItemUid = ItemUid,
    Icon = ResolveEquipIcon(Equip),
    RarityId = Equip.RarityId,
    SocketRows = BuildSocketRows(ItemModule, Equip, TextResolver or GetText),
    HasAncient = HasAncientAffix(Equip),
    HasFinalMasterwork = -1 ~= Equip:GetFinalMasterworkAffixId(),
    IsHighestPower = Equip.EquipBaseScore == ResolveHighestPower()
  }
end

function M.BuildItemFields(Avatar, ItemUid, Extra)
  if not IsValidUid(ItemUid) then
    return nil, "InvalidItemUid"
  end
  local ItemModule = GetItemModule(Avatar)
  if not ItemModule then
    return nil, "MissingItemModule"
  end
  local Equip = ItemModule:GetDNASeasonEquip(ItemUid)
  if not Equip then
    return nil, "EquipNotFound"
  end
  local ViewModel = M.BuildIconView(ItemModule, Equip, ItemUid)
  local Fields = {IsShowDetails = true, bNotShowAccess = true}
  if type(Extra) == "table" then
    for Key, Value in pairs(Extra) do
      Fields[Key] = Value
    end
  end
  Fields.Id = 1
  Fields.Uuid = ItemUid
  Fields.ItemUid = ItemUid
  Fields.DNASeasonItemUid = ItemUid
  Fields.Avatar = Avatar
  Fields.DNASeasonIconViewModel = ViewModel
  Fields.Type = "DNASeasonEquip"
  Fields.ItemType = "DNASeasonEquip"
  Fields.Icon = ViewModel.Icon
  Fields.Rarity = ViewModel.RarityId
  Fields.bEmpty = false
  Fields.ItemName = nil
  return Fields
end

function M.CreateItemContent(Avatar, ItemUid, Extra)
  local Fields, Reason = M.BuildItemFields(Avatar, ItemUid, Extra)
  if not Fields then
    return nil, Reason
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  for Key, Value in pairs(Fields) do
    Content[Key] = Value
  end
  return Content
end

function M.GetBagEquipContents(Avatar, PageIndex)
  local ItemModule = GetItemModule(Avatar)
  if not ItemModule or type(PageIndex) ~= "number" then
    return {}, 0
  end
  local Container = ItemModule:GetContainer(CommonConst.DNASeasonItemContainerType.Bag, PageIndex)
  local Contents, OccupiedCount = {}, 0
  if not Container then
    return Contents, OccupiedCount
  end
  local SlotItems = {}
  Container:ForeachSlot(function(SlotIndex, ItemUid)
    if IsValidUid(ItemUid) then
      OccupiedCount = OccupiedCount + 1
      if ItemModule:GetDNASeasonEquip(ItemUid) then
        SlotItems[#SlotItems + 1] = {SlotIndex = SlotIndex, ItemUid = ItemUid}
      end
    end
  end)
  table.sort(SlotItems, function(Left, Right)
    return Left.SlotIndex < Right.SlotIndex
  end)
  for _, SlotItem in ipairs(SlotItems) do
    local Content = M.CreateItemContent(Avatar, SlotItem.ItemUid, {
      BagPageIndex = PageIndex,
      BagSlotIndex = SlotItem.SlotIndex
    })
    if Content then
      Contents[#Contents + 1] = Content
    end
  end
  return Contents, OccupiedCount
end

function M.GetMainEquippedEquipContents(Avatar)
  local ItemModule = GetItemModule(Avatar)
  local Container = ItemModule and ItemModule:GetContainer(CommonConst.DNASeasonItemContainerType.Equip, 0)
  local Contents = {}
  for SlotIndex = 1, 8 do
    local ItemUid = Container and Container:GetItemSlot(SlotIndex)
    Contents[SlotIndex] = IsValidUid(ItemUid) and M.CreateItemContent(Avatar, ItemUid, {EquipSlotIndex = SlotIndex}) or nil
  end
  return Contents
end

function M.GetEquipDisplayName(Equip)
  if not Equip then
    return ""
  end
  
  local function TextOf(TextKey)
    if type(TextKey) ~= "string" or "" == TextKey then
      return ""
    end
    return GText(TextKey)
  end
  
  local UniqueTable = DataMgr.DNASeasonUniqueEquip
  local UniqueInfo = Equip.UniqueEquipId and UniqueTable and UniqueTable[Equip.UniqueEquipId]
  if UniqueInfo then
    return TextOf(UniqueInfo.EquipName or UniqueInfo.Name)
  end
  local NameTable = DataMgr.DNASeasonEquipName
  local NameInfo = Equip.NameId and NameTable and NameTable[Equip.NameId]
  if not NameInfo then
    return ""
  end
  local IconTable = DataMgr.DNASeasonEquipIcon
  local IconInfo = Equip.IconId and IconTable and IconTable[Equip.IconId]
  local EquipName = TextOf(NameInfo.EquipName)
  local EquipBaseName = TextOf(IconInfo and IconInfo.EquipBaseName)
  local SystemLanguage = EMCache:Get("SystemLanguage") or "EN"
  if "FR" == SystemLanguage or "EN" == SystemLanguage then
    return EquipBaseName .. EquipName
  end
  return EquipName .. EquipBaseName
end

return M

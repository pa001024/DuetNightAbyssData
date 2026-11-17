local CommonConst = require("CommonConst")
local DNASeasonAffixDumpUtils = {}

function DNASeasonAffixDumpUtils.ToSource(ItemUid)
  if nil == ItemUid then
    return nil
  end
  if type(ItemUid) == "string" and string.find(ItemUid, "^ObjectId%(") then
    return ItemUid
  end
  return CommonUtils.ObjId2Str(ItemUid)
end

local function SlotRange(PhantomIndex)
  local Slot = CommonConst.DNASeasonEquipSlotIndex
  if nil == PhantomIndex then
    return Slot.MainHead, Slot.MainRing2
  elseif 1 == PhantomIndex then
    return Slot.Assist1Amulet, Slot.Assist1Shield
  elseif 2 == PhantomIndex then
    return Slot.Assist2Amulet, Slot.Assist2Shield
  end
  return nil
end

local function InlayAffixIds(InlayItemId, EquipSlot)
  local Result = {}
  local InlayRow = DataMgr.DNASeasonEquipInlay[InlayItemId]
  local AffixSlots = InlayRow and InlayRow.InlayAffixId
  if type(AffixSlots) ~= "table" then
    return Result
  end
  for AffixId, Slots in pairs(AffixSlots) do
    if type(AffixId) == "number" and AffixId > 0 and type(Slots) == "table" then
      for _, Slot in ipairs(Slots) do
        if Slot == EquipSlot then
          Result[#Result + 1] = AffixId
          break
        end
      end
    end
  end
  table.sort(Result)
  return Result
end

function DNASeasonAffixDumpUtils.EquipToAffixEntries(Equip, Source, ItemModule)
  local Result = {}
  if type(Equip) ~= "table" then
    return Result
  end
  Source = Source or DNASeasonAffixDumpUtils.ToSource(Equip.ItemUid) or "Dump"
  local Affixes = Equip.Affixes
  local AffixNum = 0
  if type(Affixes) == "table" then
    AffixNum = type(Affixes.Length) == "function" and Affixes:Length() or #Affixes
  end
  local MasterworkLevel = type(Equip.MasterworkLevel) == "number" and Equip.MasterworkLevel or 0
  local FinalAffixIndex = Equip.FinalMasterworkAffixIdIndex
  for Index = 1, AffixNum do
    local Affix = Affixes[Index]
    if Affix and "number" == type(Affix.AffixId) and Affix.AffixId > 0 then
      Result[#Result + 1] = {
        AffixId = Affix.AffixId,
        RollLevel = "number" == type(Affix.RollLevel) and Affix.RollLevel or 0,
        IsAncient = Affix.IsAncient == true,
        MasterworkLevel = MasterworkLevel,
        IsFinalMasterwork = Index == FinalAffixIndex,
        Source = Source
      }
    end
  end
  local Sockets = Equip.Sockets
  local SocketNum = 0
  if type(Sockets) == "table" then
    SocketNum = type(Sockets.Length) == "function" and Sockets:Length() or #Sockets
  end
  for Index = 1, SocketNum do
    local Inlay = Sockets[Index]
    local InlayItemId
    if type(Inlay) == "number" then
      InlayItemId = Inlay
    elseif type(Inlay) == "string" and "" ~= Inlay and ItemModule then
      local InlayItem = ItemModule:GetDNASeasonItem(Inlay)
      InlayItemId = InlayItem and InlayItem.ItemId or nil
    end
    if InlayItemId then
      for _, AffixId in ipairs(InlayAffixIds(InlayItemId, Equip.EquipSlotType)) do
        Result[#Result + 1] = {
          AffixId = AffixId,
          RollLevel = 1,
          IsAncient = false,
          MasterworkLevel = 0,
          IsFinalMasterwork = false,
          Source = Source
        }
      end
    end
  end
  return Result
end

function DNASeasonAffixDumpUtils.CollectAffixes(Avatar, PhantomIndex)
  local Result = {}
  local First, Last = SlotRange(PhantomIndex)
  local DNASeason = Avatar and Avatar.DNASeason
  local ItemModule = DNASeason and DNASeason.DNASeasonItemModule
  local EquipContainer = ItemModule and ItemModule.Equip
  if not First or not EquipContainer then
    return Result
  end
  local Slots = {}
  EquipContainer:ForeachSlot(function(Slot, ItemUid)
    if Slot >= First and Slot <= Last then
      Slots[#Slots + 1] = {Slot = Slot, ItemUid = ItemUid}
    end
  end)
  table.sort(Slots, function(A, B)
    return A.Slot < B.Slot
  end)
  for _, SlotInfo in ipairs(Slots) do
    local Equip = SlotInfo.ItemUid ~= nil and ItemModule:GetDNASeasonEquip(SlotInfo.ItemUid)
    if Equip and Equip.Affixes then
      local Source = CommonUtils.ObjId2Str(SlotInfo.ItemUid)
      local Entries = DNASeasonAffixDumpUtils.EquipToAffixEntries(Equip, Source, ItemModule)
      for _, Entry in ipairs(Entries) do
        Result[#Result + 1] = Entry
      end
    end
  end
  return Result
end

function DNASeasonAffixDumpUtils.InitInfo(Avatar, ExtraInfo)
  if nil == ExtraInfo or nil ~= ExtraInfo.DNASeasonAffixes then
    return
  end
  
  local function Collect(AffixSlot)
    local Ok, Result = pcall(DNASeasonAffixDumpUtils.CollectAffixes, Avatar, AffixSlot)
    if not Ok then
      print("[DNASeasonAffix] dump：收集装备栏词缀出错，按没有词缀处理：" .. tostring(Result))
      return {}
    end
    return Result
  end
  
  if ExtraInfo.IsPhantom then
    ExtraInfo.DNASeasonAffixes = {
      [1] = Collect(1),
      [2] = Collect(2)
    }
    return
  end
  ExtraInfo.DNASeasonAffixes = Collect(nil)
end

function DNASeasonAffixDumpUtils.DumpAffixes(ExtraInfo)
  local Affixes = ExtraInfo and ExtraInfo.DNASeasonAffixes
  if type(Affixes) ~= "table" then
    return nil
  end
  if ExtraInfo.IsPhantom then
    if #Affixes[1] > 0 or #Affixes[2] > 0 then
      return Affixes
    end
    return nil
  end
  if #Affixes > 0 then
    return Affixes
  end
  return nil
end

return DNASeasonAffixDumpUtils

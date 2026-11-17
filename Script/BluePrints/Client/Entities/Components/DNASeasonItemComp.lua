local Decorator = require("BluePrints.Client.Wrapper.Decorator")
local DNASeasonItemUtils = require("Utils.DNASeasonItemUtils")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local Component = {}
for Key, Value in pairs(Decorator) do
  Component[Key] = Value
end
setmetatable(Component, getmetatable(Decorator))

function Component:_OnPropChangeDNASeason(Keys)
  if not SeasonBagController or not SeasonBagController.bInited then
    return
  end
  SeasonBagController:OnAvatarDataChanged(self)
end

function Component:_OnPropChangeDNASeasonSeasonId(Keys)
  if not SeasonBagController or not SeasonBagController.bInited then
    return
  end
  SeasonBagController:OnAvatarDataChanged(self)
end

function Component:LeaveWorld()
  if SeasonBagController.bInited and SeasonBagController:GetAvatar() == self then
    SeasonBagController:Destory()
  end
end

local function DumpContainer(ItemModule, Container)
  local Result = {}
  for SlotIndex, ItemUid in pairs(Container and Container.SlotList or {}) do
    local Item = ItemModule:GetDNASeasonAsset(ItemUid)
    Result[SlotIndex] = {
      ItemUid = ItemUid,
      ItemInfo = Item and Item.binary_dump and Item:binary_dump(Item) or nil
    }
  end
  return Result
end

local function DumpTemporaryBag(ItemModule)
  local Result = {}
  for SlotIndex, ItemUid in pairs(ItemModule.TemporaryBag or {}) do
    local Item = ItemModule:GetDNASeasonAsset(ItemUid)
    Result[SlotIndex] = {
      ItemUid = ItemUid,
      ItemInfo = Item and Item.binary_dump and Item:binary_dump(Item) or nil
    }
  end
  return Result
end

local function DumpPagedContainers(ItemModule, ContainerDict)
  local Result = {}
  for PageIndex, Container in pairs(ContainerDict or {}) do
    Result[PageIndex] = DumpContainer(ItemModule, Container)
  end
  return Result
end

function Component:DNASeasonBagPrint()
  local DNASeason = self.DNASeason
  local ItemModule = DNASeason and DNASeason.DNASeasonItemModule
  if not ItemModule then
    DebugPrint("DNASeasonBagPrint: DNASeasonItemModule is nil")
    return
  end
  local PrintData = {
    EquipSlots = DumpContainer(ItemModule, ItemModule.Equip),
    BagContainers = DumpPagedContainers(ItemModule, ItemModule.BagContainers),
    StashContainers = DumpPagedContainers(ItemModule, ItemModule.StashContainers),
    TemporaryBag = DumpTemporaryBag(ItemModule)
  }
  PrintTable(PrintData, 20, "DNASeasonBagPrint", true)
end

function Component:GMFillDNASeasonItemModule()
  self:CallServer("DoGmCommand", nil, "GMFillDNASeasonItemModule")
end

function Component:DNASeasonTestUnEquip()
  local ItemModule = self.DNASeason and self.DNASeason.DNASeasonItemModule
  if not ItemModule then
    return
  end
  local EquipContainer = ItemModule:GetContainer(CommonConst.DNASeasonItemContainerType.Equip, 0)
  for SlotIndex = 1, CommonConst.DNASeasonEquipSlotIndex.Max do
    local ItemUid = EquipContainer and EquipContainer:GetItemSlot(SlotIndex)
    local Equip = ItemUid and ItemModule:GetDNASeasonEquip(ItemUid)
    if Equip then
      local BagPageIndex = Equip:GetDNASeasonBagPage()
      local FirstFreeSlot = DNASeasonItemUtils.GetFirstFreeContainerSlot(self, CommonConst.DNASeasonItemContainerType.Bag, BagPageIndex)
      if -1 == FirstFreeSlot then
        return
      end
      self:DNASeasonMoveItem(nil, CommonConst.DNASeasonItemContainerType.Equip, 0, SlotIndex, CommonConst.DNASeasonItemContainerType.Bag, BagPageIndex, FirstFreeSlot)
      return ItemUid
    end
  end
end

function Component:DNASeasonItemContainerSort(Callback, ContainerType, PageIndex, SortRule)
  self:CallServer("DNASeasonItemContainerSort", Callback, ContainerType, PageIndex, SortRule)
end

function Component:DNASeasonMoveItem(Callback, SourceType, SourcePageIndex, SourceSlot, TargetType, TargetPageIndex, TargetSlot)
  self:CallServer("DNASeasonMoveItem", Callback, SourceType, SourcePageIndex, SourceSlot, TargetType, TargetPageIndex, TargetSlot)
end

function Component:DNASeasonUnlockStashPage(Callback, PageIndex)
  self:CallServer("DNASeasonUnlockStashPage", Callback, PageIndex)
end

function Component:DNASeasonSetEquipFilter(Callback, EquipFilterUpdates)
  self:CallServer("DNASeasonSetEquipFilter", Callback, EquipFilterUpdates)
end

function Component:DNASeasonTakeOutTemporaryBag(Callback, ItemUidList)
  self:CallServer("DNASeasonTakeOutTemporaryBag", Callback, ItemUidList)
end

function Component:DNASeasonEquipSetFavorite(Callback, ItemUid, IsFavorite)
  self:CallServer("DNASeasonEquipSetFavorite", Callback, ItemUid, IsFavorite)
end

function Component:DNASeasonEquipMasterwork(Callback, ItemUid)
  self:CallServer("DNASeasonEquipMasterwork", Callback, ItemUid)
end

function Component:DNASeasonEquipTemper(Callback, ItemUid, AffixId)
  self:CallServer("DNASeasonEquipTemper", Callback, ItemUid, AffixId)
end

function Component:DNASeasonEquipEnchant(Callback, ItemUid, AffixSlot)
  self:CallServer("DNASeasonEquipEnchant", Callback, ItemUid, AffixSlot)
end

function Component:DNASeasonEquipEnchantSelectAffixId(Callback, ItemUid, CandidateIndex)
  self:CallServer("DNASeasonEquipEnchantSelectAffixId", Callback, ItemUid, CandidateIndex)
end

function Component:DNASeasonEquipCreateSocket(Callback, ItemUid)
  self:CallServer("DNASeasonEquipCreateSocket", Callback, ItemUid)
end

function Component:DNASeasonEquipSocket(Callback, ItemUid, SocketIndex, InlayItemUid)
  self:CallServer("DNASeasonEquipSocket", Callback, ItemUid, SocketIndex, InlayItemUid)
end

function Component:DNASeasonEquipUnEquipAllSockets(Callback, ItemUid)
  self:CallServer("DNASeasonEquipUnEquipAllSockets", Callback, ItemUid)
end

function Component:DNASeasonEquipSell(Callback, ItemUidList)
  self:CallServer("DNASeasonEquipSell", Callback, ItemUidList)
end

function Component:DNASeasonEquipBreakdown(Callback, ItemUidList)
  self:CallServer("DNASeasonEquipBreakdown", Callback, ItemUidList)
end

function Component:OnDNASeasonEquipChanged(AvatarEid, EquipChangeInfo)
  if not GWorld:IsStandAlone() then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if not Player then
    return
  end
  local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
  local Changes = EquipChangeInfo and EquipChangeInfo.Changes or {EquipChangeInfo}
  local Groups = {}
  for _, Change in ipairs(Changes) do
    local Target = Library.ResolveEquipTarget(Player, Change)
    if Target then
      local Group = Groups[Target]
      if not Group then
        Group = {}
        Groups[Target] = Group
      end
      Group[#Group + 1] = Change
    else
      DebugPrint("OnDNASeasonEquipChanged: 无法确定换装目标（缺槽位号 / 旧装备归属）", AvatarEid)
    end
  end
  local CurrentSeasonId = DNASeasonItemUtils.GetCurrentDNASeasonId(self) or 0
  for Target, TargetChanges in pairs(Groups) do
    Library.ApplyEquipChanges(Target, TargetChanges, CurrentSeasonId)
  end
end

return Component

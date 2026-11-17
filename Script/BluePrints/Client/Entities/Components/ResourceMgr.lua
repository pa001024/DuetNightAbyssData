local ArmoryUtils = require("BluePrints.UI.WBP.Armory.ArmoryUtils")
local Component = {}
local BATTLE_WHEEL_SHORTCUT_TO_SLOT_INDEX = {
  [1] = 2,
  [2] = 1,
  [3] = 8,
  [4] = 7,
  [5] = 6,
  [6] = 5,
  [7] = 4,
  [8] = 3
}

function Component:EnterWorld()
  ArmoryUtils:CreateReddotInfos(CommonConst.DataType.Resource)
end

function Component:_OnPropChangeResources(Keys)
  local ResourceId = Keys and Keys[1]
  if ResourceId then
    EventManager:FireEvent(EventID.OnResourcesChanged, ResourceId)
    local GameUIManager = GWorld.GameInstance and GWorld.GameInstance:GetGameUIManager()
    if GameUIManager then
      GameUIManager:RefreshBattleWheelSlotsIfVisible()
    end
  end
end

function Component:GetResourceNum(ResourceId)
  if self:IsDNASeasonItemResource(ResourceId) then
    return self:GetDNASeasonResourceNum(ResourceId)
  end
  local Resource = self.Resources[ResourceId]
  if not Resource then
    return 0
  end
  return Resource.Count
end

function Component:CheckEnough(Resources)
  for ResourceId, Count in pairs(Resources) do
    if self:IsDNASeasonItemResource(ResourceId) then
      if Count > self:GetDNASeasonResourceNum(ResourceId) then
        return false
      end
    else
      local Resource = self.Resources[ResourceId]
      if not Resource then
        return false
      end
      if Count > Resource.Count then
        return false
      end
    end
  end
  return true
end

function Component:CheckResourceEnough(Resources)
  return self:CheckEnough(Resources)
end

function Component:ResourceSale(ResourceId, Count)
  self.logger.info("ResourceSale", ResourceId, Count)
  
  local function callback(Ret)
    self.logger.info("ResourceSale callback", Ret, ResourceId, Count)
    EventManager:FireEvent(EventID.OnUpdateBagItem, "SaleItems", Ret, ResourceId, Count)
  end
  
  self:CallServer("ResourceSale", callback, ResourceId, Count)
end

function Component:ResourceBulkSale(SaleResources)
  if not SaleResources or type(SaleResources) ~= "table" then
    return
  end
  
  local function callback(Ret, SaleSucc, SaleFali)
    self.logger.info("ZJT_ ResourceBulkSale callback", Ret, SaleFali)
    EventManager:FireEvent(EventID.OnUpdateBagItem, "ResourceBulkSale", Ret, SaleSucc, SaleFali)
  end
  
  self:CallServer("ResourceBulkSale", callback, SaleResources)
end

function Component:LockResourceInBag(Tag, Id, FishSize)
  FishSize = FishSize or 0
  
  local function callback(Ret)
    self.logger.info("zjt_ LockResourceInBag callback", Ret, Id, Tag)
    local OpAction = 0 == FishSize and "StateChange" or "FishStateChange"
    EventManager:FireEvent(EventID.OnUpdateBagItem, OpAction, Ret, Id, FishSize)
  end
  
  if Tag == CommonConst.AllType.Resource then
    self:CallServer("LockResourceInBag", callback, Id, FishSize)
  elseif Tag == CommonConst.AllType.Weapon then
    self:CallServer("LockWeaponInBag", callback, Id)
  elseif Tag == CommonConst.AllType.Mod then
    self:CallServer("LockModInBag", callback, Id)
  end
end

function Component:UnLockResourceInBag(Tag, Id, FishSize, SecondaryPassword)
  FishSize = FishSize or 0
  SecondaryPassword = SecondaryPassword or ""
  
  local function callback(Ret)
    self.logger.info("UnLockResourceInBag callback", Ret, Id)
    local OpAction = 0 == FishSize and "StateChange" or "FishStateChange"
    EventManager:FireEvent(EventID.OnUpdateBagItem, OpAction, Ret, Id, FishSize)
  end
  
  if Tag == CommonConst.AllType.Resource then
    self:CallServer("UnLockResourceInBag", callback, Id, FishSize)
  elseif Tag == CommonConst.AllType.Weapon then
    if CommonUtils.IsObjId(Id) then
      self:CallServer("UnLockWeaponInBag", callback, Id, SecondaryPassword)
    else
      DebugPrint("::Error:: UnLockResourceInBag= 在军械库或者背包中解锁武器Rpc参数非法: 传过来的不是一个ObjId")
    end
  elseif Tag == CommonConst.AllType.Mod then
    self:CallServer("UnLockModInBag", callback, Id, SecondaryPassword)
  end
end

function Component:ChangeWheel(TargetIndex)
  local function callback(ret)
    EventManager:FireEvent(EventID.OnChangeWheel, ret)
  end
  
  self:CallServer("ChangeWheel", callback, TargetIndex)
end

function Component:ChangeBattleWheel(WheelIndex, SlotId, ResourceId)
  local function callback(ret)
    self.logger.debug("ChangeBattleWheel", ret, WheelIndex, SlotId, ResourceId)
    
    EventManager:FireEvent(EventID.OnChangeBattleWheel, ret, WheelIndex, SlotId, ResourceId)
  end
  
  self:CallServer("ChangeBattleWheel", callback, WheelIndex, SlotId, ResourceId)
end

function Component:ExchangeBattleWheel(WheelIndex, SlotId, TargetSlotId)
  local function callback(ret)
    EventManager:FireEvent(EventID.OnExchangeBattleWheel, ret, WheelIndex, SlotId, TargetSlotId)
  end
  
  self:CallServer("ExchangeBattleWheel", callback, WheelIndex, SlotId, TargetSlotId)
end

function Component:TakeOffBattleWheel(WheelIndex, SlotId)
  local function callback(ret)
    EventManager:FireEvent(EventID.OnTakeOffBattleWheel, ret, WheelIndex, SlotId)
  end
  
  self:CallServer("TakeOffBattleWheel", callback, WheelIndex, SlotId)
end

function Component:EquipAssisterWeapon(AssisterId, WeaponUuid)
  local function callback(ret)
    EventManager:FireEvent(EventID.OnEquipAssisterWeapon, ret, AssisterId, WeaponUuid)
  end
  
  self:CallServer("EquipAssisterWeapon", callback, AssisterId, WeaponUuid)
end

function Component:TakeOffAssisterWeapon(AssisterId, WeaponUuid)
  local function Callback(Ret)
    self.logger.info("ZJT_ TakeOffAssisterWeapon ServerCallClient ", Ret, AssisterId, WeaponUuid)
    
    EventManager:FireEvent(EventID.OnTakeOffAssisterWeapon, Ret, AssisterId, WeaponUuid)
  end
  
  self:CallServer("TakeOffAssisterWeapon", Callback, AssisterId, WeaponUuid)
end

function Component:GetBattleWheelShortcutSlotIndex(ShortcutIndex)
  return BATTLE_WHEEL_SHORTCUT_TO_SLOT_INDEX[ShortcutIndex]
end

function Component:ResolveBattleWheelShortcutItem(WheelIndex, ShortcutIndex, QuestBattleWheelID)
  local SlotIndex = self:GetBattleWheelShortcutSlotIndex(ShortcutIndex)
  if not (WheelIndex and SlotIndex) or SlotIndex < 1 or SlotIndex > 8 then
    return
  end
  local ResourceId, ResourceCount
  if QuestBattleWheelID then
    local QuestBattleWheelData = DataMgr.QuestBattleWheel and DataMgr.QuestBattleWheel[QuestBattleWheelID]
    if not QuestBattleWheelData then
      return
    end
    ResourceId = QuestBattleWheelData["ResourceId" .. SlotIndex]
    local Resource = ResourceId and self.Resources and self.Resources[ResourceId]
    local ResourceData = ResourceId and DataMgr.Resource[ResourceId]
    if not Resource or not ResourceData then
      return
    end
    ResourceCount = 0
    local BattleItemLimit = ResourceData.BattleItemLimit
    if BattleItemLimit and BattleItemLimit > 0 then
      ResourceCount = math.min(Resource.Count, BattleItemLimit)
    end
  else
    local CurrentWheel = self.Wheels and self.Wheels[WheelIndex]
    local Slot = CurrentWheel and CurrentWheel[SlotIndex]
    ResourceId = Slot and Slot.ResourceId
    ResourceCount = Slot and Slot.ResourceCount
  end
  if not (ResourceId and 0 ~= ResourceId and self.Resources) or not self.Resources[ResourceId] then
    return
  end
  return ResourceId, ResourceCount
end

function Component:UseWheelItemInBattle(ResourceId, UseWheelItemInBattleCallBack)
  ResourceId = tonumber(ResourceId)
  local InBattleWheelMenuModel = require("BluePrints.UI.WBP.Battle.Widget.Battle_Menu.InBattleWheelMenuModel")
  
  local function callback(ret)
    self.logger.debug("ZJT_ UseItemInBattle ServerCallClient ", ret)
    local CheckRet = ErrorCode:Check(ret)
    if CheckRet then
      InBattleWheelMenuModel:UpdateInBattleWheelPropUseData(ResourceId)
    end
    if UseWheelItemInBattleCallBack then
      UseWheelItemInBattleCallBack(CheckRet)
    end
  end
  
  self:CallServer("UseItemInBattle", callback, ResourceId)
end

local function SyncBagConsumeReddotCache(ResourceId)
  local BagConsumeNode = ReddotManager.GetTreeNode("Bag_Consume")
  local Avatar = GWorld:GetAvatar()
  local Detail = BagConsumeNode and BagConsumeNode.Cache and BagConsumeNode.Cache.Detail
  if not (Avatar and Detail) or not Detail[ResourceId] then
    return
  end
  local Count = Avatar:GetResourceNum(ResourceId)
  Detail[ResourceId].ClickedCount = Count
  Detail[ResourceId].StuffCount = Count
end

function Component:UseResourceInBag(ResourceId, Count, InCallBack)
  local function callback(ErrCode, ...)
    self.logger.info("UseResourceInBag", ErrorCode:Name(ErrCode))
    
    if ErrorCode:Check(ErrCode) then
      SyncBagConsumeReddotCache(ResourceId)
    end
    if InCallBack then
      InCallBack(...)
    end
  end
  
  self:CallServer("UseResourceInBag", callback, tonumber(ResourceId), tonumber(Count))
end

function Component:UseOptResourceInBag(ResourceId, OptIdxList, InCallBack)
  DebugPrint("gmy@ResourceMgr Component:UseOptResourceInBag", ResourceId, OptIdxList)
  
  local function callback(ErrCode)
    self.logger.info("UseOptResourceInBag", ErrorCode:Name(ErrCode))
    if ErrorCode:Check(ErrCode) then
      SyncBagConsumeReddotCache(ResourceId)
    end
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("UseOptResourceInBag", callback, tonumber(ResourceId), OptIdxList)
end

function Component:UseChangeNameResourceInBag(ResourceId, Name, InCallBack)
  local function Callback(ErrCode)
    self.logger.info("UseChangeNameResourceInBag", ErrorCode:Name(ErrCode))
    
    if ErrCode == ErrorCode.RET_SUCCESS then
      SyncBagConsumeReddotCache(ResourceId)
      EventManager:FireEvent(EventID.OnChangeNickName, Name)
    end
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("UseChangeNameResourceInBag", Callback, tonumber(ResourceId), Name)
end

function Component:UseChangeGuildNameResourceInBag(ResourceId, Name, InCallBack)
  local function Callback(ErrCode)
    self.logger.info("UseChangeGuildNameResourceInBag", ErrorCode:Name(ErrCode))
    
    if ErrCode == ErrorCode.RET_SUCCESS then
      SyncBagConsumeReddotCache(ResourceId)
    end
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("UseChangeGuildNameResourceInBag", Callback, tonumber(ResourceId), Name)
end

function Component:ChangeWheelName(NewName, WheelIndex)
  local function Callback(Ret)
    self.logger.debug("ZJT_ ChangeWheelName ServerCallClient Ret ", Ret)
    
    EventManager:FireEvent(EventID.OnWheelNameChanged, Ret, NewName, WheelIndex)
  end
  
  self:CallServer("ChangeWheelName", Callback, NewName, WheelIndex)
end

function Component:TakeOffAllBattleWheel(WheelIndex)
  local function Callback(Ret)
    self.logger.debug("ZJT_ TakeOffAllBattleWheel ServerCallClient Ret ", Ret)
    
    EventManager:FireEvent(EventID.OnWheelItemCleared, Ret, WheelIndex)
  end
  
  self:CallServer("TakeOffAllBattleWheel", Callback, WheelIndex)
end

function Component:TransformCoin4ToCoin1(Count, InCallBack)
  self.logger.debug("TransformCoin4ToCoin1 Begin ", Count)
  
  local function Callback(Ret)
    self.logger.debug("TransformCoin4ToCoin1 Callback ", Ret, Count)
    if InCallBack then
      InCallBack(Count)
    end
  end
  
  self:CallServer("TransformCoin4ToCoin1", Callback, Count)
end

function Component:ResourceBulkSaleFish(SaleResources)
  if not SaleResources or type(SaleResources) ~= "table" then
    return
  end
  
  local function Callback(Ret, SaleSucc, SaleSuccTransformResource)
    self.logger.info("ResourceBulkSaleFish callback", Ret, SaleSucc, SaleSuccTransformResource)
    EventManager:FireEvent(EventID.OnUpdateBagItem, "FishResourceBulkSale", Ret, SaleSucc, SaleSuccTransformResource)
  end
  
  self:CallServer("ResourceBulkSaleFish", Callback, SaleResources)
end

function Component:WalnutBulkSale(SaleWalnuts)
  local function Callback(Ret, SaleFucc)
    self.logger.debug("ZJT_ WalnutBulkSale ", Ret, SaleFucc)
    
    EventManager:FireEvent(EventID.OnUpdateWalnutItem, "WalnutBulkSale", Ret, SaleFucc)
  end
  
  self:CallServer("WalnutBulkSale", Callback, SaleWalnuts)
end

function Component:GetStoredCollectReward(Callback, RewardPaths)
  local function cb(ret, Rewards)
    if not ErrorCode:Check(ret) then
      return
    end
    if Callback then
      Callback(ret, Rewards)
    end
  end
  
  self:CallServer("GetStoredCollectReward", cb, RewardPaths)
end

function Component:RegainItemAutoConvertResource(ItemId, ItemType, ItemCount, RegainItemId, RegainItemNum)
  self.logger.debug("RegainItemAutoConvertResource", ItemId, ItemType, ItemCount, RegainItemId, RegainItemNum)
  assert(DataMgr.Resource[RegainItemId], "未找到对应Resource" .. RegainItemId)
  local GachaMain = UIManager(GWorld.GameInstance):GetUIObj("GachaMain")
  if GachaMain then
    return
  end
  UIManager(GWorld.GameInstance):ShowUITip(UIConst.Tip_CommonTop, GText(string.format(GText("UI_RegainItem_Toast"), GText(DataMgr.Resource[RegainItemId].ResourceName), RegainItemNum)))
end

function Component:SetGestureItemPanel(InCallback, PageIndex, SlotIndex, ResourceId)
  self.logger.info("SetGestureItemPanel begin", PageIndex, SlotIndex, ResourceId)
  
  local function Callback(Ret)
    self.logger.info("SetGestureItemPanel callback", Ret, PageIndex, SlotIndex, ResourceId)
    InCallback(Ret, PageIndex, SlotIndex, ResourceId)
  end
  
  self:CallServer("SetGestureItemPanel", Callback, PageIndex, SlotIndex, ResourceId)
end

function Component:RemoveGestureItemPanel(InCallback, PageIndex, SlotIndex)
  self.logger.info("RemoveGestureItemPanel begin", PageIndex, SlotIndex)
  
  local function Callback(Ret)
    self.logger.info("RemoveGestureItemPanel callback", Ret, PageIndex, SlotIndex)
    InCallback(Ret, PageIndex, SlotIndex)
  end
  
  self:CallServer("RemoveGestureItemPanel", Callback, PageIndex, SlotIndex)
end

function Component:OnAddRewardIdListPets(AllPetInfo)
  self.logger.info(string.format("OnAddRewardIdListPets: %s", CommonUtils.TableToString3(AllPetInfo)))
  local PetRewardInfos = {}
  local PetRewardInfoGroups = {}
  local PetRewardInfoGroupMap = {}
  for Index, RewardInfo in ipairs(AllPetInfo or {}) do
    local PetInfo = RewardInfo.Pet
    local PetData = PetInfo and DataMgr.Pet[PetInfo.PetId]
    if PetData and PetData.GUID then
      local EntryIds = {}
      local bValid = true
      for _, EntryId in ipairs(PetInfo.EntryIds or {}) do
        if 0 ~= EntryId then
          if not DataMgr.PetEntry[EntryId] then
            self.logger.error("OnAddRewardIdListPets invalid PetEntry", Index, EntryId)
            bValid = false
            break
          end
          table.insert(EntryIds, EntryId)
        end
      end
      if bValid then
        table.sort(EntryIds)
        local GroupKey = string.format("%s:%s", PetData.GUID, table.concat(EntryIds, ","))
        local PetRewardInfoGroup = PetRewardInfoGroupMap[GroupKey]
        if not PetRewardInfoGroup then
          PetRewardInfoGroup = {}
          PetRewardInfoGroupMap[GroupKey] = PetRewardInfoGroup
          table.insert(PetRewardInfoGroups, PetRewardInfoGroup)
        end
        table.insert(PetRewardInfoGroup, {
          PetId = PetInfo.PetId,
          GUID = PetData.GUID,
          EntryIds = EntryIds
        })
      end
    else
      self.logger.error("OnAddRewardIdListPets invalid Pet reward", Index, PetInfo and PetInfo.PetId)
    end
  end
  for _, PetRewardInfoGroup in ipairs(PetRewardInfoGroups) do
    for _, PetRewardInfo in ipairs(PetRewardInfoGroup) do
      table.insert(PetRewardInfos, PetRewardInfo)
    end
  end
  if 0 == #PetRewardInfos then
    self.logger.error("OnAddRewardIdListPets has no valid Pet reward")
    return
  end
  UIUtils.ShowGetItemPage(nil, nil, nil, {PetRewardInfos = PetRewardInfos})
end

return Component

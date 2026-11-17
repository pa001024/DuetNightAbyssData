local RewardUtils = require("Utils.RewardUtils")
local DNASeasonDropBonus = require("BluePrints.Client.CustomTypes.DNASeasonDropBonus")
local Component = {}
local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")

function Component:EnterWorld()
  self.logger.debug("DSRewardsComponent EnterWorld")
  self.PersistenceRewards = {}
  self.CacheRewards = {}
  self.CommonRewards = RewardBox:New()
  self.AvatarDNASeasonDropBonus = {}
  local mt = {
    __index = function(t, k)
      rawset(t, k, RewardBox:New())
      return t[k]
    end,
    __newindex = function(t, k, v)
      rawset(t, k, v)
    end
  }
  setmetatable(self.CacheRewards, mt)
  setmetatable(self.PersistenceRewards, mt)
  self.ImmediateResources = {}
  self.RewardCallbackUpValue = {}
  self.RewardCallbackId = 0
end

function Component:AddExpsToCache(ExpMap, BattleAvatars)
  if 0 == ExpMap:Num() then
    return
  end
  for AvatarEid, Character in pairs(BattleAvatars) do
    local ExpStruct = ExpMap:FindRef(Character.Eid)
    if ExpStruct then
      local t = {}
      t[CommonConst.CharExpItemId] = ExpStruct.CharExp
      t[CommonConst.MeleeWeaponExpItemId] = ExpStruct.MeleeWeaponExp
      t[CommonConst.RangedWeaponExpItemId] = ExpStruct.RangedWeaponExp
      self.CacheRewards[AvatarEid]:AddExp(t)
    end
  end
end

function Component:PickUpToSave(FunctionName, PickUpCount, ItemInfo, UnitId, Transform, CharacterEid, bExtra)
  if ItemUtils:IsServerCreate(ItemInfo.DropId) and ItemInfo.IsPickShare then
    self[FunctionName](self, PickUpCount, ItemInfo.UseParam, UnitId, Transform, nil, bExtra)
  else
    local Character = Battle(GWorld.GameInstance):GetEntity(CharacterEid)
    local Controller = Character:GetController()
    local AvatarEid = Controller.AvatarEidStr
    self[FunctionName](self, PickUpCount, ItemInfo.UseParam, UnitId, Transform, AvatarEid, bExtra)
  end
end

function Component:PickupToGetMod(PickUpCount, ModId, UnitId, Transform, AvatarEid, bExtra)
  local Mods = RewardUtils:GetMod(ModId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
  bExtra = bExtra or false
  local Tag = bExtra and "Extra" or "Normal"
  local InTag = RewardBox:GetTag(Tag)
  if AvatarEid then
    self.CacheRewards[AvatarEid]:AddMod(Mods, nil, InTag)
    GameMode.GameState:HandleAndNotifyDungeonPickUpReward(CommonConst.DataType.Mod, ModId, bExtra, AvatarEid)
  else
    self.CommonRewards:AddMod(Mods, nil, InTag)
    GameMode.GameState:HandleAndNotifyDungeonPickUpReward(CommonConst.DataType.Mod, ModId, bExtra)
  end
end

function Component:GetDNASeasonDropBonus(AvatarEid)
  local DropBonus = self.AvatarDNASeasonDropBonus[AvatarEid]
  if DropBonus then
    return DropBonus
  end
  local AvatarInfo = self.AvatarInfos[AvatarEid]
  local PlayerInfo = AvatarInfo and AvatarInfo.PlayerInfo
  DropBonus = DNASeasonDropBonus:New(PlayerInfo and PlayerInfo.DNASeasonDropBonusMap)
  self.logger.info("DNASeasonDropBonus New DropBonusMap", CommonUtils.TableToString3(DropBonus.DropBonusMap))
  self.logger.debug("DNASeasonDropBonus New Effects", CommonUtils.TableToString3(DropBonus.DNASeasonDropBonusEffectForSpecialParamId), CommonUtils.TableToString3(DropBonus.DNASeasonDropBonusEffectForSubBonusType))
  self.AvatarDNASeasonDropBonus[AvatarEid] = DropBonus
  return DropBonus
end

function Component:GetDNASeasonDropBonusResources(Resources, AvatarEid)
  if not self.SeasonRunContext then
    return {}
  end
  local DropBonus = self:GetDNASeasonDropBonus(AvatarEid)
  local ExtraResources = {}
  for ResourceId, Count in pairs(Resources) do
    local Rate = DropBonus:GetAddRate("ResourceId", ResourceId)
    local ExtraCount = DropBonus:GetRewardDNASeasonDropBonusExtraCount(Count, Rate)
    if ExtraCount > 0 then
      ExtraResources[ResourceId] = ExtraCount
    end
  end
  return ExtraResources
end

function Component:CachePickupResources(Resources, AvatarEid, InTag)
  self:AddImmediateRes(Resources, AvatarEid)
  if AvatarEid then
    local ExtraResources = self:GetDNASeasonDropBonusResources(Resources, AvatarEid)
    local Rewards = self.CacheRewards[AvatarEid]
    Rewards:AddResource(Resources, nil, InTag)
    Rewards:AddResource(ExtraResources, nil, Rewards:GetTag("Extra"))
  else
    self.CommonRewards:AddResource(Resources, nil, InTag)
  end
end

function Component:GetCommonRewardsForAvatar(AvatarEid)
  local Rewards = RewardBox:New()
  Rewards:Merge(self.CommonRewards)
  for _, Tag in ipairs(self.CommonRewards.Tags) do
    Rewards:AppendTag(Tag)
  end
  local Resources = Rewards:Dump().Resources
  if Resources then
    local ExtraResources = self:GetDNASeasonDropBonusResources(Resources, AvatarEid)
    Rewards:AddResource(ExtraResources, nil, Rewards:GetTag("Extra"))
  end
  return Rewards
end

function Component:PickupToGetResource(PickUpCount, ResourceId, DropId, Transform, AvatarEid, bExtra)
  if not RewardUtils:CheckResourceSources(DropId, ResourceId) then
    return
  end
  local Resources = {}
  Resources = RewardUtils:GetResources(Resources, DropId, ResourceId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
  bExtra = bExtra or false
  local Tag = bExtra and "Extra" or "Normal"
  local InTag = RewardBox:GetTag(Tag)
  self:CachePickupResources(Resources, AvatarEid, InTag)
  if AvatarEid then
    GameMode.GameState:HandleAndNotifyDungeonPickUpReward(CommonConst.DataType.Resource, DropId, bExtra, AvatarEid, ResourceId)
  else
    GameMode.GameState:HandleAndNotifyDungeonPickUpReward(CommonConst.DataType.Resource, DropId, bExtra, "", ResourceId)
  end
end

function Component:AddImmediateRes(Rewards, Eid)
  local ImmediateRes = {}
  local ResourcesTable = {}
  if Rewards.Resources then
    ResourcesTable = Rewards.Resources
  else
    ResourcesTable = Rewards
  end
  for ResourceId, Count in pairs(ResourcesTable) do
    local Info = DataMgr.Resource[ResourceId]
    if rawget(Info, "ImmediateGet") then
      ImmediateRes[ResourceId] = Count
    end
  end
  if 0 ~= CommonUtils.Size(ImmediateRes) then
    local function AddForAvatar(AvatarEid)
      local FinalResources = CommonUtils.DeepCopy(ImmediateRes)
      
      local ExtraResources = self:GetDNASeasonDropBonusResources(ImmediateRes, AvatarEid)
      for ResourceId, Count in pairs(ExtraResources) do
        FinalResources[ResourceId] = FinalResources[ResourceId] + Count
      end
      self:CallServerMethod("ImmediateAddRes", FinalResources, AvatarEid)
      self:RecordImmediateResources(FinalResources, AvatarEid)
    end
    
    if Eid then
      AddForAvatar(Eid)
    else
      for AvatarEid in pairs(self.AvatarInfos) do
        AddForAvatar(AvatarEid)
      end
    end
    for key, _ in pairs(ImmediateRes) do
      if Rewards.Resources then
        Rewards.Resources[key] = nil
      else
        Rewards[key] = nil
      end
    end
  end
end

function Component:RecordImmediateResources(ImmediateRes, AvatarEid)
  for k, v in pairs(ImmediateRes) do
    if AvatarEid then
      self:RecordImmediateResourcesInternal(AvatarEid, k, v)
    else
      for Eid, _ in pairs(self.AvatarInfos) do
        self:RecordImmediateResourcesInternal(Eid, k, v)
      end
    end
  end
end

function Component:RecordImmediateResourcesInternal(AvatarEid, k, v)
  assert(AvatarEid)
  if not rawget(self.ImmediateResources, AvatarEid) then
    rawset(self.ImmediateResources, AvatarEid, {})
  end
  if not rawget(self.ImmediateResources[AvatarEid], k) then
    rawset(self.ImmediateResources[AvatarEid], k, 0)
  end
  self.ImmediateResources[AvatarEid][k] = self.ImmediateResources[AvatarEid][k] + v
end

function Component:GetCurrentRewards(AvatarEidStr)
  local Rewards = RewardBox:New()
  Rewards:Merge(self.PersistenceRewards[AvatarEidStr])
  Rewards:Merge(self.CacheRewards[AvatarEidStr])
  Rewards:AddResource(self.ImmediateResources[AvatarEidStr])
  return Rewards:DumpAll()
end

function Component:TriggerRewardEvent(LogicRewards)
  local PlayerCount = CommonUtils.Size(self.AvatarInfos)
  for AvatarEid, RewardsArr in pairs(LogicRewards) do
    self.RewardCallbackUpValue[self.RewardCallbackId] = {
      UpValues = RewardsArr.UpValues,
      Count = PlayerCount
    }
    if -1 ~= AvatarEid then
      self:SendAvatar(AvatarEid, "DSGetRewardInDungeon", RewardsArr.Rewards, true, self.RewardCallbackId)
    end
    self:ServerConditionalMulticast({
      [AvatarEid] = false
    }, "DSGetRewardInDungeon", RewardsArr.Rewards, false, self.RewardCallbackId)
    self.RewardCallbackId = self.RewardCallbackId + 1
  end
end

function Component:OnGetRewardFromLogicServer(Rewards, AvatarEidStr, RewardCallbackId)
  local CallbackTable = self.RewardCallbackUpValue[RewardCallbackId]
  local RewardsArr = CallbackTable.UpValues
  local Count = CallbackTable.Count
  if 1 == Count then
    self.RewardCallbackUpValue[RewardCallbackId] = nil
  else
    CallbackTable.Count = CallbackTable.Count - 1
  end
  assert(RewardsArr, "OnGetRewardFromLogicServer: RewardsArr is nil")
  assert(#RewardsArr == #Rewards, "OnGetRewardFromLogicServer: RewardsArr size not match Rewards size")
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  assert(GameMode, "OnGetRewardFromLogicServer: GameMode is nil")
  for i = 1, #Rewards do
    local Reward = Rewards[i]
    if next(Reward) then
      local UpValue = RewardsArr[i]
      local Reason, Transform, ExtraInfo, CB = table.unpack(UpValue)
      GameMode:ResolveRewardsInBattle(Reward, Reason, Transform, ExtraInfo, {Avatar = AvatarEidStr})
      if CB then
        CB(Reward)
      end
    end
  end
end

return Component

local RewardParse = require("BluePrints.GameMode.Components.GameModeRewardParseComponent")
local ItemUtils = require("Utils.ItemUtils")
local CommonConst = require("CommonConst")
local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
local Json = require("rapidjson")
local MonsterSpawnRewardArray = TArray(0)
local Component = {}
local ForceLogicRewardReason = {
  [CommonConst.RewardReason.MonsterDead] = true,
  [CommonConst.RewardReason.PickUp] = true
}

local function BuildRewardDropDatasMapForCpp(LuaDatas)
  local Map = TMap(0, UE4.FRewardDropRegionRows)
  if not LuaDatas or next(LuaDatas) == nil then
    return Map
  end
  for ItemId, Pack in pairs(LuaDatas) do
    if type(Pack) == "table" then
      ItemId = tonumber(ItemId) or ItemId
      local RowsSource = nil ~= Pack.Rows and Pack.Rows or Pack
      local PackCpp = UE4.FRewardDropRegionRows()
      local RowsArr = UE4.TArray(UE4.FRewardDropRegionRow)
      for _, LuaRow in ipairs(RowsSource) do
        if type(LuaRow) == "table" then
          local Row = UE4.FRewardDropRegionRow()
          Row.WorldRegionEid = LuaRow.WorldRegionEid
          Row.SubRegionId = tonumber(LuaRow.SubRegionId) or 0
          Row.RarelyId = tonumber(LuaRow.RarelyId) or 0
          Row.QuestChainId = tonumber(LuaRow.QuestChainId) or 0
          Row.RegionDataType = tonumber(LuaRow.RegionDataType) or 0
          RowsArr:Add(Row)
        end
      end
      PackCpp.Rows = RowsArr
      Map:Add(ItemId, PackCpp)
    end
  end
  return Map
end

function Component:InitRewardParams()
  self.RewardPerFrame = 20
  self.CacheFrontIndex = 1
  self.CacheRearIndex = 1
  self.CacheBattleRewards = {}
  self.CacheLogicRewards = {}
  self.CacheEid2AvatarEid = {}
  self.bNeedNotifyClientCreateDrop = false
end

function Component:TickGenReward(DeltaSeconds)
  if self.bNeedNotifyClientCreateDrop then
    self.EMGameState:ClientCreateReward()
    self.bNeedNotifyClientCreateDrop = false
  end
  if self.CacheRearIndex > self.CacheFrontIndex then
    for i = 1, self.RewardPerFrame do
      local RewardParam = self.CacheBattleRewards[self.CacheFrontIndex]
      self.CacheBattleRewards[self.CacheFrontIndex] = nil
      self.CacheFrontIndex = self.CacheFrontIndex + 1
      self:RealGenerateReward(table.unpack(RewardParam))
      if self.CacheRearIndex <= self.CacheFrontIndex then
        break
      end
    end
  end
  if not next(self.CacheLogicRewards) then
    return
  end
  local ServerEntity = GWorld:GetServerEntity()
  if not ServerEntity then
    return
  end
  local LogicRewards = self.CacheLogicRewards
  self.CacheLogicRewards = {}
  ServerEntity:TriggerRewardEvent(LogicRewards)
end

function Component:AddCacheBattleReward(RewardIds, Reason, Transform, ExtraInfo)
  if 0 == #RewardIds then
    return
  end
  self.CacheBattleRewards[self.CacheRearIndex] = {
    RewardIds,
    Reason,
    Transform,
    ExtraInfo
  }
  self.CacheRearIndex = self.CacheRearIndex + 1
end

function Component:RealGenerateReward(RewardIds, Reason, Transform, ExtraInfo)
  local Rewards = RewardUtils:GetRewards(RewardIds)
  self:ResolveRewardsInBattle(Rewards, Reason, Transform, ExtraInfo)
end

function Component:TriggerRewardEvent(UnitId, Reason, Transform, ExtraInfo, Callback)
  DebugPrint("TriggerRewardEvent", UnitId, Reason, Transform)
  ExtraInfo = ExtraInfo or {}
  local AvatarEid = self:GetAvatarEidByBattleEid(rawget(ExtraInfo, "SourceEid"))
  ExtraInfo.Avatar = AvatarEid
  if Reason == CommonConst.RewardReason.MonsterDead and not AvatarEid then
    ExtraInfo.Avatar = -1
  end
  return self:AddCacheGenUnitReward(UnitId, Reason, Transform, ExtraInfo, Callback)
end

function Component:AddCacheGenUnitReward(UnitId, Reason, Transform, ExtraInfo, Callback)
  local ret, RewardIds = RewardParse:ParseReward(UnitId, Reason, ExtraInfo)
  if not ret then
    print(_G.LogTag, "Cannot Generate Reward for UnitId:", UnitId, "Reason:", Reason)
    return false
  end
  if Reason == CommonConst.RewardReason.MonsterDead then
    self:GetMonsterSpawnRewardId(UnitId, MonsterSpawnRewardArray)
    for _, RewardId in pairs(MonsterSpawnRewardArray) do
      DebugPrint("Add GetMonsterSpawnRewardId", RewardId)
      RewardIds[#RewardIds + 1] = RewardId
    end
  end
  local bHasLogicRewards = false
  if not ExtraInfo.Avatar then
    self:AddCacheBattleReward(RewardIds, Reason, Transform, ExtraInfo)
  else
    local RewardId, BattleRewards = RewardUtils:SplitBattleRewards(RewardIds)
    self:AddCacheBattleReward(BattleRewards, Reason, Transform, ExtraInfo)
    if #RewardId > 0 or ForceLogicRewardReason[Reason] then
      self:AddCacheLogicUnitReward(UnitId, Reason, Transform, ExtraInfo, Callback)
      bHasLogicRewards = true
    end
  end
  return bHasLogicRewards
end

function Component:AddCacheLogicUnitReward(UnitId, Reason, Transform, ExtraInfo, Callback)
  local AvatarEid = ExtraInfo.Avatar
  if not AvatarEid then
    self:AddCacheBattleUnitReward(UnitId, Reason, Transform, ExtraInfo)
    return
  end
  ExtraInfo.Avatar = nil
  DebugPrint("AddCacheLogicUnitReward", UnitId, Reason)
  local AvatarCache = self.CacheLogicRewards[AvatarEid]
  AvatarCache = AvatarCache or {
    UpValues = {},
    Rewards = {}
  }
  local Location = CommonUtils.LocationToTable(Transform.Translation)
  AvatarCache.UpValues[#AvatarCache.UpValues + 1] = {
    Reason,
    Transform,
    ExtraInfo,
    Callback
  }
  AvatarCache.Rewards[#AvatarCache.Rewards + 1] = {
    UnitId,
    Reason,
    ExtraInfo,
    Location
  }
  self.CacheLogicRewards[AvatarEid] = AvatarCache
end

function Component:AddCacheBattleUnitReward(UnitId, Reason, Transform, ExtraInfo)
  local ret, RewardIds = RewardParse:ParseReward(UnitId, Reason, ExtraInfo)
  if not ret then
    print(_G.LogTag, "Cannot Generate Reward for UnitId:", UnitId, "Reason:", Reason)
    return
  end
  self:AddCacheBattleReward(RewardIds, Reason, Transform, ExtraInfo)
end

function Component:GetAvatarEidByBattleEid(Eid)
  if not Eid then
    return
  end
  local AvatarEid = self.CacheEid2AvatarEid[Eid]
  if AvatarEid then
    return AvatarEid
  end
  local PlayerCharacter = Battle(self):GetEntity(Eid)
  if not PlayerCharacter or not PlayerCharacter:IsPlayer() then
    print(_G.LogTag, "Cannot Generate Logic Reward for Player Character is nil")
    return
  end
  local Controller = PlayerCharacter:GetController()
  if not Controller then
    print(_G.LogTag, "Cannot Generate Logic Reward for Player Character has no Controller")
    return
  end
  AvatarEid = CommonUtils.Str2ObjId(Controller.AvatarEidStr)
  self.CacheEid2AvatarEid[Eid] = AvatarEid
  return AvatarEid
end

function Component:ResolveRewardsInBattle(Rewards, Reason, Transform, ExtraInfo, OtherParams)
  DebugPrint("ResolveRewardsInBattle", Reason, Transform)
  self:ResolveExpInBattle(Rewards, OtherParams)
  self:HandleRewardDrop(rawget(Rewards, "Drops"), Reason, Transform, ExtraInfo, OtherParams)
  self:HandleDropInstances(rawget(Rewards, "DropInstances"), Reason, Transform, ExtraInfo, OtherParams)
end

function Component:ResolveExpInBattle(Rewards, OtherParams)
  if not OtherParams then
    return
  end
  local Avatar = OtherParams.Avatar
  local Character = self.BattleAvatars[Avatar]
  if not Character then
    DebugPrint("ResolveExpInBattle no Character", Avatar)
    return
  end
  self:GetExpMap(Character, Rewards)
  self:HandleExpInBattle()
  self.ExpMap:Clear()
end

function Component:GetExpMap(Character, Rewards)
  local Exps = rawget(Rewards, "Exps")
  if not Exps then
    return
  end
  local BattleEid = Character.Eid
  self:SingleAddExpToMap(BattleEid, RewardBox:GetCount(Exps[CommonConst.CharExpItemId]), RewardBox:GetCount(Exps[CommonConst.MeleeWeaponExpItemId]), RewardBox:GetCount(Exps[CommonConst.RangedWeaponExpItemId]))
end

local function SerializeDropInstance(DropInstance)
  local Ok, DropInstanceData = pcall(Json.encode, DropInstance)
  if not Ok or type(DropInstanceData) ~= "string" then
    DebugPrint("RewardGenComponent:HandleDropInstances serialize failed", DropInstanceData)
    return ""
  end
  return DropInstanceData
end

function Component:HandleDropInstances(DropInstances, Reason, Transform, ExtraInfo, OtherParams)
  if not DropInstances or not self:IsInDungeon() then
    return
  end
  local EventMgr = self.EMGameState and self.EMGameState.EventMgr
  if not EventMgr then
    return
  end
  ExtraInfo = ExtraInfo or {}
  OtherParams = OtherParams or {}
  local bStandAlone = IsStandAlone(self)
  local bDedicatedServer = IsDedicatedServer(self)
  if not bStandAlone and not bDedicatedServer then
    return
  end
  local LevelId = bDedicatedServer and self:GetItemLevelId(Transform.Translation) or nil
  for _, DropInstance in pairs(DropInstances) do
    local DropId = tonumber(DropInstance.DropId)
    local DropData = DropId and DataMgr.Drop[DropId]
    if DropData and DropData.UseEffectType == CommonConst.DropUseEffectType.GetRandomEquip and DropInstance.UniqueId and not DropInstance.AlreadyPickUp then
      local Tag = tostring(DropInstance.Tag or RewardBox:GetTag("Normal"))
      local bExtra = RewardBox:HasTag(Tag, RewardBox:GetTag("Extra"))
      if bStandAlone or ItemUtils:IsServerCreate(DropId) then
        EventMgr:RealSpawnDropInstance_Normal(DropId, Transform, Reason, ExtraInfo, bExtra, DropInstance.UniqueId, DropInstance)
      else
        local DropInstanceData = SerializeDropInstance(DropInstance)
        self:PickupToSpecPlayer(DropId, 1, OtherParams.Avatar or "", Reason, Transform, LevelId, {
          DropInstance.UniqueId
        }, bExtra, 0, DropInstanceData)
        self.bNeedNotifyClientCreateDrop = true
      end
    end
  end
end

function Component:HandleRewardDrop(Drops, Reason, Transform, ExtraInfo, OtherParams)
  if not Drops then
    return
  end
  OtherParams = OtherParams or {}
  ExtraInfo = ExtraInfo or {}
  local Params = UE4.FHandleRewardDropParams()
  Params.Reason = Reason
  Params.Transform = Transform
  Params.AvatarEidStr = tostring(OtherParams.Avatar or "")
  Params.ParentEid = ExtraInfo.ParentEid or 0
  Params.WorldRegionEid = ExtraInfo.WorldRegionEid
  Params.RegionDataType = ExtraInfo.RegionDataType or ERegionDataType.RDT_None
  Params.bMultiWave = ExtraInfo.MultiWave == true and self:IsInDungeon()
  Params.RewardDropDatas = BuildRewardDropDatasMapForCpp(OtherParams.RewardDropDatas)
  local DropsArray = UE4.TArray(UE4.FDropEntry)
  for DropId, DropCountTable in pairs(Drops) do
    DropId = tonumber(DropId)
    local DropData = DataMgr.Drop[DropId]
    if not DropData or DropData.UseEffectType ~= CommonConst.DropUseEffectType.GetRandomEquip then
      local Entry = UE4.FDropEntry()
      Entry.DropId = DropId
      Entry.ExtraCount = RewardBox:FindCountByTag(DropCountTable, "Extra")
      Entry.NormalCount = RewardBox:FindCountByTag(DropCountTable, "Normal")
      DropsArray:Add(Entry)
    end
  end
  Params.Drops = DropsArray
  self.Overridden.HandleRewardDrop(self, Params)
end

function Component:TriggerGenerateRewardForMonsterDeath(UnitId, Transform, UniqueSign, KillerEid, bKilledByPlayer, WeaponType, Level, IsSummonMonster, MonEid, DamageCauserLocation, UniqueId, CreatorType, CreatorId, RelationSpawn, DeathReason, IsFallTrigger, bCreateByUnitButNoSummon)
  Transform = UE4.FTransform(Transform.Rotation, Transform.Translation)
  if "" == WeaponType then
    WeaponType = nil
  end
  local ExtraInfo = {
    UniqueSign = UniqueSign,
    SourceEid = KillerEid,
    bKilledByPlayer = bKilledByPlayer,
    WeaponType = WeaponType,
    Level = Level,
    IsSummonMonster = IsSummonMonster
  }
  
  local function Callback(Reward)
    if not Reward then
      return
    end
    local ExpNum = 0
    local Exp = rawget(Reward, "Exps")
    if Exp then
      for _, v in pairs(Exp) do
        ExpNum = ExpNum + RewardBox:GetCount(v)
      end
    end
    if self.GameState and ExpNum > 0 then
      self.GameState:AddMonDeadShowJumpWordInfo(MonEid, ExpNum, KillerEid, DamageCauserLocation)
    end
    DebugPrint("Component:TriggerGenerateRewardForMonsterDeath", ExpNum)
  end
  
  if Const.bServerMonsterDead and self:CheckServerDungeonEnable() then
    local Info = {}
    Info.UnitId = UnitId
    Info.UniqueId = UniqueId
    Info.Reason = CommonConst.RewardReason.MonsterDead
    Info.Transform = CommonUtils:SerializeFTransform(Transform)
    Info.CreatorType = CreatorType
    Info.CreatorId = CreatorId
    Info.RelationSpawn = RelationSpawn
    Info.DeathReason = DeathReason
    Info.IsFallTrigger = IsFallTrigger
    Info.bCreateByUnitButNoSummon = bCreateByUnitButNoSummon
    local AvatarEid = self:GetAvatarEidByBattleEid(rawget(ExtraInfo, "SourceEid"))
    if not AvatarEid then
      ExtraInfo.Avatar = -1
    else
      ExtraInfo.Avatar = AvatarEid
    end
    Info.ExtraInfo = ExtraInfo
    self:NotifyServerMonsterDead(Callback, Info)
    return
  end
  self:TriggerRewardEvent(UnitId, CommonConst.RewardReason.MonsterDead, Transform, ExtraInfo, Callback)
end

function Component:FlushRewards()
  DebugPrint("FlushRewards")
  self:TickGenReward(0)
end

function Component:UploadLevelOnMonsterDead(Level, SpawnId, DungeonId, Dynamic)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:CallServerMethod("OnDungeonMonsterDead", {
    MonsterLevel = Level,
    MonsterSpawnId = SpawnId,
    DungeonId = DungeonId,
    bDynamic = Dynamic
  })
end

return Component

local Component = {}
local DNASeasonAffixLibrary = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")

function Component:EnterWorld()
  self.logger.debug("DSBattleComponent EnterWorld")
  self.AvatarInfos = {}
  self.PersistPlayerInfos = {}
  self.HasLeaveAvatars = {}
  self.SeasonRunContext = nil
  self.CustomDungeonParams = nil
end

function Component:HandleAvatarBattleInfo(Callback, AvatarBattleInfos, SeasonRunContext, CustomDungeonParams)
  self.logger.debug("HandleAvatarBattleInfo [GetAvatarCrossInfo Success]", CommonUtils.TableToString(AvatarBattleInfos))
  local GameMode = UE.UGameplayStatics.GetGameMode(GWorld.GameInstance)
  assert(GameMode, "GameMode is nil")
  if not GameMode.AvatarInfos then
    GameMode.AvatarInfos = {}
  end
  for AvatarEid, Info in pairs(AvatarBattleInfos) do
    local AvatarEidStr = CommonUtils.ObjId2Str(AvatarEid)
    self.AvatarInfos[AvatarEidStr] = Info
    local DungeonInfo = DataMgr.Dungeon[GameMode.DungeonId]
    local PreInitInfo = Info.PlayerInfo and Info.PlayerInfo.PreInitInfo
    if DungeonInfo and DungeonInfo.DungeonType == CommonConst.DungeonType.SoloRaid and PreInitInfo and PreInitInfo.FloorId then
      GameMode.PreInitInfo = CommonUtils.CopyTable(PreInitInfo)
      GameMode:TriggerDungeonComponentFun("HandlePreInitInfo")
    elseif DungeonInfo and DungeonInfo.DungeonType == CommonConst.DungeonType.Rift and PreInitInfo and PreInitInfo.SeasonDungeon and PreInitInfo.SeasonDungeon.FloorId then
      GameMode.PreInitInfo = CommonUtils.CopyTable(PreInitInfo)
      GameMode:TriggerDungeonComponentFun("HandlePreInitInfo")
    elseif DungeonInfo and DungeonInfo.DungeonType == CommonConst.DungeonType.NestBoss and PreInitInfo and PreInitInfo.SeasonDungeon then
      GameMode.PreInitInfo = CommonUtils.CopyTable(PreInitInfo)
      GameMode:TriggerDungeonComponentFun("HandlePreInitInfo")
    elseif DungeonInfo and PreInitInfo and PreInitInfo.SeasonDungeon then
      local DungeonType = DungeonInfo.DungeonType
      if DungeonType ~= CommonConst.DungeonType.Rift and DungeonType ~= CommonConst.DungeonType.NestBoss and DungeonType ~= CommonConst.DungeonType.SoloRaid then
        GameMode.EMGameState:ApplySeasonDungeonPreInitInfo(PreInitInfo.SeasonDungeon)
      end
    end
    self:DungeonObjectAddPlayer(AvatarEid)
    self:AddMoreInfoForDungeonObject(Info)
    local TicketLevel = Info.PlayerInfo and Info.PlayerInfo.IronSurvivalGameModeLevel
    if TicketLevel and not GameMode.IronTicketGameModeLevel and DataMgr.IronSurvivalDungeon[GameMode.DungeonId] and DungeonInfo and DungeonInfo.DungeonType == "Defence" then
      GameMode.IronTicketGameModeLevel = TicketLevel
      GameMode:SetGameModeLevel(TicketLevel)
      self.logger.info("Apply iron ticket level to Defence GameMode", GameMode.DungeonId, TicketLevel)
    end
    if GameMode.AvatarInfos[AvatarEidStr] == nil then
      GameMode.AvatarInfos[AvatarEidStr] = Info
    end
  end
  local PlayerInfos = {}
  for AvatarEid, Info in pairs(GameMode.AvatarInfos) do
    table.insert(PlayerInfos, Info.PlayerInfo)
  end
  self:ServerMulticast("TryAddRecentMatchedFriendList", PlayerInfos)
  GameMode:InitDungeonRandomEvent(AvatarBattleInfos)
  self.SeasonRunContext = SeasonRunContext and CommonUtils.CopyTable(SeasonRunContext)
  self.CustomDungeonParams = CustomDungeonParams and CommonUtils.CopyTable(CustomDungeonParams)
  self:CallSkynetServerCallback(Callback)
end

function Component:GetAvatarInfo(GameMode, AvatarEid)
  print(_G.LogTag, "GetAvatarInfo", CommonUtils.Size(self.AvatarInfos))
  local Info = GameMode.AvatarInfos[AvatarEid]
  if Info then
    return Info
  end
  Info = self.AvatarInfos[AvatarEid]
  if Info then
    GameMode.AvatarInfos[AvatarEid] = Info
  end
  return Info
end

function Component:RequestDSLeaveBattle(Callback, AvatarEid)
  AvatarEid = CommonUtils.ObjId2Str(AvatarEid)
  ServerPrint("RequestDSLeaveBattle", AvatarEid)
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  if not GameMode then
    self:CallSkynetServerCallback(Callback, ErrorCode.RET_FAIL)
    return
  end
  if not GameMode.AvatarInfos[AvatarEid] then
    self:CallSkynetServerCallback(Callback, ErrorCode.RET_FAIL)
    return
  end
  if self.HasLeaveAvatars[AvatarEid] ~= nil then
    self:CallSkynetServerCallback(Callback, ErrorCode.RET_FAIL)
    return
  end
  GameMode:TriggerPlayerFailed({AvatarEid})
  self:CallSkynetServerCallback(Callback, ErrorCode.RET_SUCCESS)
end

function Component:HandleClientNetworkError(AvatarEid)
  ServerPrint("HandleClientNetworkError", CommonUtils.ObjId2Str(AvatarEid))
  local result = self:OnAvatarDestroy(AvatarEid)
  self:CallServerMethod("OnHandleClientNetworkError", AvatarEid, result)
end

function Component:OnAvatarDestroy(AvatarEid)
  local AvatarEidStr = CommonUtils.ObjId2Str(AvatarEid)
  ServerPrint("OnAvatarDestroy", AvatarEidStr)
  local PlayerController = UE4.URuntimeCommonFunctionLibrary.GetPlayerControllerByAvatarEid(GWorld.GameInstance, AvatarEidStr)
  if PlayerController then
    PlayerController:OnRealDisconnect()
    return true
  else
    DebugPrint("OnAvatarDestroy with Controller not found")
    self:HandleNotValidForReconnect(AvatarEidStr)
  end
  return false
end

function Component:HandleNotValidForReconnect(AvatarEidStr)
  ServerPrint("HandleNotValidForReconnect", AvatarEidStr)
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  if not GameMode then
    return
  end
  if not self.HasLeaveAvatars[AvatarEidStr] then
    GameMode:ForceFinishPlayerByFailed({AvatarEidStr})
  end
  GameMode:OnAvatarLogout(AvatarEidStr)
end

function Component:OnAvatarLoseClient(AvatarEidStr)
  ServerPrint("OnAvatarLoseClient", AvatarEidStr)
  local PlayerController = UE4.URuntimeCommonFunctionLibrary.GetPlayerControllerByAvatarEid(GWorld.GameInstance, AvatarEidStr)
  if PlayerController then
    PlayerController:OnLoseClient()
  end
end

function Component:OnAvatarLeaveServer(AvatarEidStr)
  if not self.AvatarInfos[AvatarEidStr] then
    return
  end
  ServerPrint("OnAvatarLeaveServer but still in DS", AvatarEidStr)
  self:HandleNotValidForReconnect(AvatarEidStr)
end

function Component:BattleFinish(IsWin, AvatarEids, PlayerEndReason)
  ServerPrint("BattleFinish", IsWin)
  local RealFinishAvatar = {}
  local AvatarArr = TArray("")
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  local GameTime = GameMode.EMGameState:GetGameEndTime()
  local SumAvatars = CommonUtils.Size(GameMode.AvatarInfos)
  GameMode:FlushRewards()
  local ExtraInfo = {}
  if AvatarEids then
    if type(AvatarEids) == "table" then
      for _, AvatarEid in ipairs(AvatarEids) do
        self:AddFinishAvatar(ExtraInfo, AvatarEid, RealFinishAvatar, AvatarArr, IsWin)
      end
    else
      self:AddFinishAvatar(ExtraInfo, AvatarEids, RealFinishAvatar, AvatarArr, IsWin)
    end
  else
    for AvatarEid, _ in pairs(GameMode.AvatarInfos) do
      self:AddFinishAvatar(ExtraInfo, AvatarEid, RealFinishAvatar, AvatarArr, IsWin)
    end
  end
  local AvatarArrLen = AvatarArr:Length()
  if 0 == AvatarArrLen then
    ServerPrint("BattleFinish with no valid avatar")
    return
  end
  GameMode:NotifyClientGameEnd(IsWin, RealFinishAvatar, PlayerEndReason)
  GameMode:OnPlayersDungeonEnd(RealFinishAvatar)
  ServerPrint("Finish Player Count", AvatarArrLen, SumAvatars)
  self:CallSkynetServerMethod("BattleFinish", IsWin, GameMode.EMGameState.DungeonProgress - 1, GameTime, ExtraInfo)
  GameMode:TriggerOnExit(AvatarArr)
  if AvatarArrLen == SumAvatars then
    self:CallServerMethod("OnAllPlayerFinished")
  end
end

function Component:AddFinishAvatar(ExtraInfo, AvatarEid, RealFinishAvatar, AvatarArr, IsWin)
  local AvatarStr = AvatarEid
  AvatarEid = CommonUtils.Str2ObjId(AvatarEid)
  if rawget(self.HasLeaveAvatars, AvatarStr) ~= nil then
    ServerPrint("AddFinishAvatar duplicated Avatar", AvatarStr)
    return
  end
  ServerPrint("AddFinishAvatar", AvatarStr)
  rawset(ExtraInfo, AvatarEid, {
    PersistenceRewards = {},
    CacheRewards = {},
    ImmediateResources = {}
  })
  if rawget(self.PersistenceRewards, AvatarStr) then
    ExtraInfo[AvatarEid].PersistenceRewards = self.PersistenceRewards[AvatarStr]:DumpAll()
  end
  if IsWin then
    self.CacheRewards[AvatarStr]:Merge(self:GetCommonRewardsForAvatar(AvatarStr))
    ExtraInfo[AvatarEid].CacheRewards = self.CacheRewards[AvatarStr]:DumpAll()
  end
  if rawget(self.ImmediateResources, AvatarStr) then
    ExtraInfo[AvatarEid].ImmediateResources = self.ImmediateResources[AvatarStr]
  end
  local PlayerController = UE4.URuntimeCommonFunctionLibrary.GetPlayerControllerByAvatarEid(GWorld.GameInstance, AvatarStr)
  local Player = PlayerController and PlayerController:GetMyPawn()
  local PlayerTime = Player and Player.PlayerState:GetPlayerEndTime()
  local bInactive = true
  if Player and not Player.PlayerState.bIsEMInactive then
    bInactive = false
  end
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  ExtraInfo[AvatarEid].PlayerTime = PlayerTime
  ExtraInfo[AvatarEid].CombatStatistics = PlayerController and PlayerController:GetCombatStatistics() or {}
  ExtraInfo[AvatarEid].CustomInfo = GameMode:TriggerDungeonComponentFun("CustomFinishInfo", AvatarStr, IsWin) or {}
  if self.SeasonRunContext then
    ExtraInfo[AvatarEid].CustomInfo.DNASeasonId = self.SeasonRunContext.DNASeasonId
    ExtraInfo[AvatarEid].CustomInfo.RunId = self.SeasonRunContext.RunId
  end
  ExtraInfo[AvatarEid].PlayerInfo = self.PersistPlayerInfos[AvatarStr] and self.PersistPlayerInfos[AvatarStr].PlayerInfo
  ExtraInfo[AvatarEid].bInactive = bInactive
  rawset(self.HasLeaveAvatars, AvatarStr, IsWin)
  self.CacheRewards[AvatarStr] = nil
  self.PersistenceRewards[AvatarStr] = nil
  self.ImmediateResources[AvatarStr] = nil
  self.AvatarInfos[AvatarStr] = nil
  self:DungeonObjectRemovePlayer(AvatarEid)
  self.PersistPlayerInfos[AvatarStr] = nil
  GameMode.AvatarInfos[AvatarStr] = nil
  RealFinishAvatar[#RealFinishAvatar + 1] = AvatarStr
  AvatarArr:Add(AvatarStr)
end

function Component:BlockEntrance()
  self.bBlock = true
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  if not GameMode then
    return
  end
  GameMode:BlockEntrance()
end

function Component:OnDNASeasonEquipChanged(AvatarEid, EquipChangeInfo)
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  if not GameMode then
    return
  end
  local PlayerEid = GameMode:GetPlayerEidByAvatarEidStr(AvatarEid)
  local BattleObj = Battle(self)
  local Player = PlayerEid and BattleObj and BattleObj:GetEntity(PlayerEid)
  if not Player then
    DebugPrint("OnDNASeasonEquipChanged: 找不到玩家角色", AvatarEid)
    return
  end
  local Changes = EquipChangeInfo and EquipChangeInfo.Changes or {EquipChangeInfo}
  local Groups = {}
  for _, Change in ipairs(Changes) do
    local Target = DNASeasonAffixLibrary.ResolveEquipTarget(Player, Change)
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
  local CurrentSeasonId = self.SeasonRunContext and self.SeasonRunContext.DNASeasonId or 0
  for Target, TargetChanges in pairs(Groups) do
    DNASeasonAffixLibrary.ApplyEquipChanges(Target, TargetChanges, CurrentSeasonId)
  end
end

function Component:UpdateDungeonProgress()
  ServerPrint("UpdateDungeonProgress")
  for Eid, _ in pairs(self.AvatarInfos) do
    local Rewards = self.CacheRewards[Eid]
    self.PersistenceRewards[Eid]:Merge(Rewards)
    self.CacheRewards[Eid]:Clear()
    self.PersistenceRewards[Eid]:Merge(self:GetCommonRewardsForAvatar(Eid))
    self.PersistPlayerInfos[Eid] = CommonUtils.CopyTable(self.AvatarInfos[Eid].PlayerInfo)
  end
  self.CommonRewards:Clear()
  self:CallServerMethod("UpdateDungeonProgress")
end

return Component

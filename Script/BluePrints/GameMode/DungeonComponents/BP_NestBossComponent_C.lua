local CommonUtils = require("Utils.CommonUtils")
local CommonConst = require("CommonConst")
local ErrorCode = require("BluePrints.Client.ErrorCode")
local M = Class()
local PlayerGameState = {
  NotReady = 1,
  Ready = 2,
  Disconnect = 3,
  Exit = 4
}
local CHEST_STATIC_CREATOR_IDS = {
  9991,
  9992,
  9993,
  9994
}
local CHEST_STATIC_CREATOR_EVENT = "NestBossChest"

function M:InitNestBossComponent()
  self.GameMode = self:GetOwner()
  if self.bNestBossInitialized then
    return
  end
  self.bNestBossInitialized = true
  self.bNestBossVictoryRequested = false
  self.NestBossChestPhase = nil
  self.bChestProgressTimerStarted = false
  self.BossEids = {}
  self:RegisterGameModeEvents()
  DebugPrint("NestBossComponent: InitNestBossComponent IsDedicatedServer:", tostring(IsDedicatedServer(self)), "IsStandAlone:", tostring(IsStandAlone(self)), "DungeonId:", tostring(self.GameMode and self.GameMode.DungeonId))
end

function M:RegisterGameModeEvents()
  self.GameMode.EMGameState:RegisterGameModeEvent("OnExit", self, self.OnPlayerExitGame)
  self.GameMode.EMGameState:RegisterGameModeEvent("OnDisconnect", self, self.OnPlayerDisconnectGame)
  EventManager:AddEvent(EventID.OnAvatarLogout, self, self.OnPlayerAvatarLogout)
end

function M:HandlePreInitInfo()
  self.GameMode = self.GameMode or self:GetOwner()
  local PreInitInfo = self.GameMode and self.GameMode.PreInitInfo
  local SeasonDungeon = PreInitInfo and PreInitInfo.SeasonDungeon
  if not SeasonDungeon then
    DebugPrint("NestBossComponent:HandlePreInitInfo PreInitInfo.SeasonDungeon 缺失")
    return
  end
  DebugPrint("NestBossComponent:HandlePreInitInfo TierId:", tostring(SeasonDungeon.TierId), "MonsterLevel:", tostring(SeasonDungeon.MonsterLevel))
  self.GameMode.EMGameState:ApplySeasonDungeonPreInitInfo(SeasonDungeon)
end

function M:InitNestBossBaseInfo()
  GWorld:DSBLog("Info", "NestBossComponent: InitNestBossBaseInfo", "GameMode")
  if IsDedicatedServer(self) then
    DebugPrint("NestBossComponent: InitNestBossBaseInfo -> 进入等待(DS)")
    self:StartWaitForPlayers()
  else
    DebugPrint("NestBossComponent: InitNestBossBaseInfo -> 单机跳过等待,直接开打")
  end
end

function M:OnStaticCreatorEvent(EventName, Eid, UnitId, UnitType, CreatorId)
  if EventName == CHEST_STATIC_CREATOR_EVENT then
    self:OnChestStaticCreatorCreated(Eid, CreatorId)
    return
  end
  if not IsDedicatedServer(self) or "HardBossMain" ~= EventName or "Monster" ~= UnitType then
    return
  end
  local Boss = Battle(self):GetEntity(Eid)
  if IsValid(Boss) then
    Boss:StopBT("HardBossOpening")
    Battle(self):AddBuffToTarget(Boss, Boss, Const.BossInvincibleBuffId, -1)
    table.insert(self.BossEids, Eid)
  end
end

function M:StartWaitForPlayers()
  self.IsWaitingGameStart = true
  self.ClientReadyMap = {}
  DebugPrint("NestBossComponent: StartWaitForPlayers TargetPlayerNum:", self.GameMode:GetTargetPlayerNum())
  local Players = self.GameMode:GetAllPlayer()
  for _, Player in pairs(Players) do
    local PlayerState = Player.PlayerState
    local AvatarEidStr = PlayerState and PlayerState.AvatarEidStr or ""
    GWorld:DSBLog("Info", "NestBossComponent: StartWaitForPlayers MutePlayerAction IsMute: true PlayerEid: " .. Player.Eid .. " AvatarEidStr: " .. AvatarEidStr .. " IsValid: " .. tostring(IsValid(Player)), "GameMode")
    self:MutePlayerAction(Player, true)
    self.GameMode:PausePhantomBTByPlayer(Player, true, "HardBossOpening")
    local IsClientReady = "" ~= AvatarEidStr and self.GameMode.ClientReadyMap and true == self.GameMode.ClientReadyMap:Find(AvatarEidStr)
    DebugPrint("NestBossComponent: StartWaitForPlayers AvatarEidStr:", AvatarEidStr, "ClientReady:", tostring(IsClientReady))
    if IsClientReady then
      self:MarkPlayerReady(AvatarEidStr)
    end
  end
end

function M:OnPlayerEnter(Eid)
  if not self.IsWaitingGameStart then
    return
  end
  DebugPrint("NestBossComponent: OnPlayerEnter", Eid)
  GWorld:DSBLog("Info", "NestBossComponent: OnPlayerEnter PlayerEid: " .. Eid, "GameMode")
  local Player = Battle(self):GetEntity(Eid)
  if not IsValid(Player) then
    return
  end
  local PlayerState = Player.PlayerState
  local AvatarEidStr = PlayerState and PlayerState.AvatarEidStr or ""
  GWorld:DSBLog("Info", "NestBossComponent: OnPlayerEnter MutePlayerAction IsMute: true PlayerEid: " .. Eid .. " AvatarEidStr: " .. AvatarEidStr .. " IsValid: " .. tostring(IsValid(Player)), "GameMode")
  self:MutePlayerAction(Player, true)
  self.GameMode:PausePhantomBTByPlayer(Player, true, "HardBossOpening")
  if PlayerState and PlayerState.AvatarEidStr then
    self:MarkPlayerReady(PlayerState.AvatarEidStr)
  end
end

function M:MarkPlayerReady(AvatarEidStr)
  if not AvatarEidStr then
    return
  end
  self.ClientReadyMap[AvatarEidStr] = PlayerGameState.Ready
  DebugPrint("NestBossComponent: MarkPlayerReady AvatarEidStr:", AvatarEidStr, "ReadyCount:", self:GetReadyCount(), "TargetNum:", self.GameMode:GetTargetPlayerNum())
  if self:IsAllActiveClientReady() then
    self:OnAllPlayersReady()
  end
end

function M:GetReadyCount()
  local ActiveReadyCount = 0
  for AvatarEidStr, State in pairs(self.ClientReadyMap) do
    if State == PlayerGameState.Ready then
      ActiveReadyCount = ActiveReadyCount + 1
    end
  end
  return ActiveReadyCount
end

function M:IsAllActiveClientReady()
  local PlayerNum = self.GameMode:GetTargetPlayerNum()
  return PlayerNum <= self:GetReadyCount()
end

function M:OnAllPlayersReady()
  if not self.IsWaitingGameStart then
    return
  end
  self.IsWaitingGameStart = false
  DebugPrint("NestBossComponent: OnAllPlayersReady")
  GWorld:DSBLog("Info", "NestBossComponent: OnAllPlayersReady ", "GameMode")
  self.GameMode:TriggerGameModeEvent("Event_OnAllClientOpeningReady")
end

function M:RealGameStart()
  for _, BossEid in pairs(self.BossEids) do
    local Boss = Battle(self):GetEntity(BossEid)
    if IsValid(Boss) then
      Boss:RestartBT()
      Battle(self):RemoveBuffFromTarget(Boss, Boss, Const.BossInvincibleBuffId, false, -1)
    end
  end
  local AllPlayers = self.GameMode:GetAllPlayer()
  for _, Player in pairs(AllPlayers) do
    local PlayerState = Player.PlayerState
    local AvatarEidStr = PlayerState and PlayerState.AvatarEidStr or ""
    DebugPrint("NestBossComponent: RealGameStart", Player.Eid)
    GWorld:DSBLog("Info", "NestBossComponent: RealGameStart MutePlayerAction Begin IsMute: false PlayerEid: " .. Player.Eid .. " AvatarEidStr: " .. AvatarEidStr .. " IsValid: " .. tostring(IsValid(Player)), "GameMode")
    self:MutePlayerAction(Player, false)
    GWorld:DSBLog("Info", "NestBossComponent: RealGameStart MutePlayerAction End IsMute: false PlayerEid: " .. Player.Eid .. " AvatarEidStr: " .. AvatarEidStr .. " IsValid: " .. tostring(IsValid(Player)), "GameMode")
    self.GameMode:PausePhantomBTByPlayer(Player, false, "HardBossOpening")
  end
  local PreAirWallCreatorId = self.GameMode and self.GameMode.PreAirWallCreatorId
  local Creator = PreAirWallCreatorId and self.GameMode.EMGameState:GetStaticCreatorInfo(PreAirWallCreatorId)
  if IsValid(Creator) then
    local ChildEids = Creator:GetChildEids()
    for _, ChildEid in pairs(ChildEids) do
      local AirWall = Battle(self):GetEntity(ChildEid)
      if IsValid(AirWall) and AirWall.HardBossPreAirWallEnd then
        AirWall:HardBossPreAirWallEnd()
      end
    end
  end
end

function M:OnPlayerExitGame(AvatarArr)
  if not self.IsWaitingGameStart then
    return
  end
  local PlayerNum = self.GameMode:GetTargetPlayerNum()
  for i = 1, AvatarArr:Length() do
    local AvatarEidStr = AvatarArr:GetRef(i)
    self.ClientReadyMap[AvatarEidStr] = PlayerGameState.Exit
    DebugPrint("NestBossComponent: OnPlayerExitGame", AvatarEidStr, "PlayerNum", PlayerNum)
    GWorld:DSBLog("Info", "NestBossComponent: OnPlayerExitGame AvatarEidStr: " .. AvatarEidStr .. " PlayerNum: " .. PlayerNum, "GameMode")
  end
  if self:IsAllActiveClientReady() then
    self:OnAllPlayersReady()
  end
end

function M:OnPlayerDisconnectGame(AvatarEidStr)
  if not self.IsWaitingGameStart then
    return
  end
  local PlayerNum = self.GameMode:GetTargetPlayerNum()
  self.ClientReadyMap[AvatarEidStr] = PlayerGameState.Disconnect
  DebugPrint("NestBossComponent: OnPlayerDisconnectGame", AvatarEidStr, "PlayerNum", PlayerNum)
  GWorld:DSBLog("Info", "NestBossComponent: OnPlayerDisconnectGame AvatarEidStr: " .. AvatarEidStr .. " PlayerNum: " .. PlayerNum, "GameMode")
end

function M:OnPlayerAvatarLogout(AvatarEidStr)
  if not self.IsWaitingGameStart then
    return
  end
  local PlayerNum = self.GameMode:GetTargetPlayerNum()
  DebugPrint("NestBossComponent: OnPlayerAvatarLogout", AvatarEidStr, "PlayerNum", PlayerNum)
  GWorld:DSBLog("Info", "NestBossComponent: OnPlayerAvatarLogout AvatarEidStr: " .. AvatarEidStr .. " PlayerNum: " .. PlayerNum, "GameMode")
  if self:IsAllActiveClientReady() then
    self:OnAllPlayersReady()
  end
end

function M:MutePlayerAction(Player, IsMute)
  if not IsValid(Player) then
    return
  end
  if IsMute then
    Battle(self):AddBuffToTarget(Player, Player, Const.MuteBuffId, -1)
  else
    Battle(self):RemoveBuffFromTarget(Player, Player, Const.MuteBuffId, false, -1)
  end
end

function M:RecoverAllDyingPlayers()
  local Players = self.GameMode:GetAllPlayer()
  for Index = 1, Players:Length() do
    local Player = Players:GetRef(Index)
    if IsValid(Player) then
      local PlayerState = Player.PlayerState
      local RecoveryState = PlayerState and PlayerState.TeamRecoveryState
      if RecoveryState == UE4.ETeamRecoveryState.Dying or RecoveryState == UE4.ETeamRecoveryState.IsWaitingRecover then
        Player:QuickRecovery()
        DebugPrint("NestBossComponent: Recover dying player", Player.Eid)
      end
    end
  end
end

function M:OnNestBossVictory()
  local Dedicated = IsDedicatedServer(self)
  if not Dedicated and not IsStandAlone(self) then
    return
  end
  if self.bNestBossVictoryRequested then
    return
  end
  DebugPrint("NestBossComponent: OnNestBossVictory")
  self:RecoverAllDyingPlayers()
  local Sender
  if Dedicated then
    Sender = GWorld:GetDSEntity()
  else
    Sender = GWorld:GetAvatar()
  end
  if not Sender then
    return
  end
  self.bNestBossVictoryRequested = true
  
  local function Callback(Ret, State)
    if not (IsValid(self) and IsValid(self.GameMode)) or GWorld.GameInstance:GetCurrentGameMode() ~= self.GameMode then
      return
    end
    self:OnNestBossChestPhase(Ret, State)
  end
  
  if Dedicated then
    Sender:CallServer("BeginNestBossChestPhase", Callback)
  else
    Sender:CallServer("ClientBeginNestBossChestPhase", Callback)
  end
end

function M:OnNestBossChestPhase(Ret, State)
  if self.NestBossChestPhase then
    return
  end
  if Ret ~= ErrorCode.RET_SUCCESS then
    DebugPrint("NestBoss chest phase not confirmed", Ret)
    return
  end
  DebugPrint("NestBossComponent: OnNestBossChestPhase")
  self.NestBossChestPhase = CommonUtils.CopyTable(State)
  self:StartChestProgressTimer()
  self:ActiveChestStaticCreators()
end

function M:StartChestProgressTimer()
  local TotalTime = CommonConst.DNASeasonNestBossChestDuration
  local BattleProgress = self.GameMode.BP_BattleProgressComponent
  if BattleProgress then
    if BattleProgress.IsStarted then
      BattleProgress:ClearBattleProgress()
    end
    local DisPlayText = TArray(FString)
    DisPlayText:Add("")
    DisPlayText:Add("")
    BattleProgress:StartBattleProgress(EBattleProgressStyle.EClassicTime, TotalTime, true, 1, DisPlayText)
    self.bChestProgressTimerStarted = true
    return
  end
  self.GameMode:AddTimer(TotalTime, function(GameMode)
    GameMode:TriggerDungeonWin()
  end, false, nil, nil, true)
end

function M:BpOnTimerEnd_BattleProgress()
  if not self.bChestProgressTimerStarted then
    return
  end
  if not self.NestBossChestPhase then
    self.bChestProgressTimerStarted = false
    return
  end
  self.bChestProgressTimerStarted = false
  self.GameMode:TriggerDungeonWin()
end

function M:ActiveChestStaticCreators()
  local DungeonId = self.GameMode.DungeonId
  local Config = DataMgr.NestBossConfig[DungeonId]
  local ChestInfo = Config and Config.KeyID and DataMgr.NestBossChestInfo[Config.KeyID]
  local ChestUnitId = ChestInfo and ChestInfo.ChestUnitId
  if not ChestUnitId then
    DebugPrint("NestBossComponent: 未找到宝箱UnitId", DungeonId)
    return
  end
  local Players = self.GameMode:GetAllPlayer()
  local PlayerNum = math.min(Players:Length(), #CHEST_STATIC_CREATOR_IDS)
  self.ChestCreatorId2AvatarEid = {}
  local CreatorIds = TArray(0)
  for Index = 1, PlayerNum do
    local CreatorId = CHEST_STATIC_CREATOR_IDS[Index]
    local Creator = self.GameMode.EMGameState:GetStaticCreatorInfo(CreatorId)
    if Creator then
      Creator.UnitId = ChestUnitId
      local Player = Players:GetRef(Index)
      local PlayerState = Player and Player.PlayerState
      self.ChestCreatorId2AvatarEid[CreatorId] = PlayerState and PlayerState.AvatarEidStr
      CreatorIds:Add(CreatorId)
    end
  end
  if CreatorIds:Length() > 0 then
    self.GameMode:TriggerActiveStaticCreator(CreatorIds, CHEST_STATIC_CREATOR_EVENT)
  end
end

function M:OnChestStaticCreatorCreated(Eid, CreatorId)
  local AvatarEidStr = self.ChestCreatorId2AvatarEid and self.ChestCreatorId2AvatarEid[CreatorId]
  if not AvatarEidStr then
    return
  end
  local Chest = Battle(self):GetEntity(Eid)
  if IsValid(Chest) then
    Chest:SetReplicatedToSingleClient(true, AvatarEidStr)
  end
end

return M

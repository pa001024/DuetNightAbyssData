require("UnLua")
local DungeonDeliveryComponent = {}
local ID_SHIFT = 1000

function DungeonDeliveryComponent:GetRealDeliveryPointId(PrivateEnable, DeliveryPointId, DeliveryPointLevelName)
  if PrivateEnable then
    local Suffix = self:GetSuffixByLevelName(DeliveryPointLevelName)
    return DeliveryPointId * ID_SHIFT + Suffix
  else
    return DeliveryPointId * ID_SHIFT
  end
end

function DungeonDeliveryComponent:GetSuffixByLevelName(DeliveryPointLevelName)
  if nil == DeliveryPointLevelName or "" == DeliveryPointLevelName then
    return 0
  end
  if nil == self.DeliveryPointLevelToSuffix then
    self.DeliveryPointLevelToSuffix = {}
  end
  if nil == self.DeliveryPointLevelToSuffix[DeliveryPointLevelName] then
    if nil == self.NextSuffix then
      self.NextSuffix = 1
    end
    self.DeliveryPointLevelToSuffix[DeliveryPointLevelName] = self.NextSuffix
    self.NextSuffix = self.NextSuffix + 1
  end
  return self.DeliveryPointLevelToSuffix[DeliveryPointLevelName]
end

function DungeonDeliveryComponent:ActiveDungeonDeliveryPoint(DeliveryPointId, PrivateEnable, DeliveryPointLevelName, NewDeliverDis, bPlayTeleportAction)
  if not IsDedicatedServer(self) and self.EMGameState.GameModeType == "Synthesis" then
    return
  end
  local RealDeliveryPointId = self:GetRealDeliveryPointId(PrivateEnable, DeliveryPointId, DeliveryPointLevelName)
  self.ActivatedDeliveryPointId = RealDeliveryPointId
  self.bDeliveryPlayTeleportAction = true == bPlayTeleportAction
  if -1 == NewDeliverDis then
    self.DeliverDis = DataMgr.GlobalConstant.TeleportMinDistance.ConstantValue
  else
    self.DeliverDis = NewDeliverDis
  end
  self:UpdateDeliveryInfo()
  self:AddTimer(Const.DunegonDeliveryPointUpdateInterval, self.UpdateDeliveryInfo, true, 0, Const.DunegonDeliveryPointUpdateTimerHandle)
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: Active DeliveryPoint " .. DeliveryPointId .. ", RealDeliveryPointId " .. RealDeliveryPointId, "GameMode")
end

function DungeonDeliveryComponent:DeactiveDungeonDeliveryPoint()
  self.ActivatedDeliveryPointId = -1
  self.DeliverDis = 0
  self.bDeliveryPlayTeleportAction = false
  local AllPlayers = self:GetAllPlayer()
  for _, Player in pairs(AllPlayers) do
    local PlayerState = Player.PlayerState
    PlayerState:SetActivatedDungeonDelivertPointId(-1)
  end
  self:RemoveTimer(Const.DunegonDeliveryPointUpdateTimerHandle)
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: Deactive DeliveryPoint ", "GameMode")
end

function DungeonDeliveryComponent:UpdateDeliveryInfo()
  self:UpdatePlayerDeliveryPointInfo(self.ActivatedDeliveryPointId)
end

function DungeonDeliveryComponent:OnReceivePlayerDeliveryStart(PlayerEid)
  local DeliverPoint = self.EMGameState.DungeonDeliveryPointMap:FindRef(self.ActivatedDeliveryPointId)
  DebugPrint("DungeonDeliveryComponent: OnReceivePlayerDeliveryStart", PlayerEid, "ActivatedDeliveryPointId", self.ActivatedDeliveryPointId)
  if not IsValid(DeliverPoint) then
    GWorld:DSBLog("Info", "DungeonDeliveryComponent: 找不到传送点！！！！ Id" .. self.ActivatedDeliveryPointId, "GameMode")
    DebugPrint("DungeonDeliveryComponent: 找不到传送点！！！！ ActivatedDeliveryPointId", self.ActivatedDeliveryPointId)
    return
  end
  local Player = Battle(self):GetEntity(PlayerEid)
  if not IsValid(Player) then
    return
  end
  local PlayerState = Player.PlayerState
  if PlayerState and -1 == PlayerState.ActivatedDungeonDeliveryPointId then
    DebugPrint("DungeonDeliveryComponent: DS校验不通过 此时该玩家无法传送", PlayerEid, "ActivatedDeliveryPointId", self.ActivatedDeliveryPointId)
    return
  end
  local LevelLoader = self:GetLevelLoader()
  if not LevelLoader then
    self.EMGameState:ShowDungeonError("尝试传送玩家失败！没有LevelLoader!", Const.DungeonErrorType.DungeonDelivery, Const.DungeonErrorTitle.FindObject)
    return
  end
  if self.PendingTakeoffDeliveries and self.PendingTakeoffDeliveries[PlayerEid] then
    DebugPrint("DungeonDeliveryComponent: 等待起飞动作回执中，忽略重复请求", PlayerEid)
    return
  end
  local TargetLocation, TargetRotation = DeliverPoint:GetDeliveryInfo(Player.Eid)
  if not TargetLocation then
    self.EMGameState:ShowDungeonError("尝试传送玩家失败！该点位有效位置已用完，请检查逻辑！Id:" .. self.ActivatedDeliveryPointId, Const.DungeonErrorType.DungeonDelivery, Const.DungeonErrorTitle.Process)
    return
  end
  self:SetPlayerInvincible(Player, true)
  local bCanEnterInteractive = true
  if Player.CheckCanEnterTagType then
    bCanEnterInteractive = Player:CheckCanEnterTagType("Interactive")
  end
  if self.bDeliveryPlayTeleportAction and bCanEnterInteractive then
    self:StartDeliveryTakeoffPending(Player, TargetLocation, TargetRotation, "DungeonDelivery")
  else
    self:DoPlayerDeliveryTeleport(Player, TargetLocation, TargetRotation, "DungeonDelivery")
  end
end

function DungeonDeliveryComponent:DoPlayerDeliveryTeleport(Player, TargetLocation, TargetRotation, TeleportTag)
  if not IsValid(Player) then
    return
  end
  local LevelLoader = self:GetLevelLoader()
  if not LevelLoader then
    self.EMGameState:ShowDungeonError("尝试传送玩家失败！没有LevelLoader!", Const.DungeonErrorType.DungeonDelivery, Const.DungeonErrorTitle.FindObject)
    return
  end
  local IsSucc = LevelLoader:TeleportInDedicatedServer(Player, TargetLocation, TargetRotation, TeleportTag)
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: Teleport player " .. Player.Eid .. ", IsSucc: " .. tostring(IsSucc), "GameMode")
  if not IsSucc then
    self:OnDungeonPlayerDeliveryEnd(Player, TeleportTag)
  end
end

function DungeonDeliveryComponent:OnDungeonPlayerDeliveryEnd(Player, TeleportTag)
  if not IsValid(Player) then
    return
  end
  self:ClearDeliveryTakeoffPending(Player.Eid)
  if self.TakeoffBroadcastPlayers and self.TakeoffBroadcastPlayers[Player.Eid] then
    self.TakeoffBroadcastPlayers[Player.Eid] = nil
    DebugPrint("DungeonDeliveryComponent: MulticastPlayDeliveryLanding", Player.Eid, TeleportTag)
    Player:MulticastPlayDeliveryLanding(TeleportTag)
  end
  local FunName = "OnDungeonPlayerDeliveryEnd_" .. TeleportTag
  if not self[FunName] then
    return
  end
  self[FunName](self, Player)
end

function DungeonDeliveryComponent:OnDungeonPlayerDeliveryEnd_DungeonDelivery(Player)
  DebugPrint("DungeonDeliveryComponent: OnDungeonPlayerDeliveryEnd_DungeonDelivery", Player.Eid)
  self:SetPlayerInvincible(Player, false)
  Battle(self):RemoveBuffFromTarget(Player, Player, Const.SynthesisSpeedUpBuffId, false, -1)
  if Player.PlayerState then
    Player.PlayerState:SetActivatedDungeonDelivertPointId(-1)
  end
end

function DungeonDeliveryComponent:ActiveExitDelivery(StaticCreatorId, PrivateEnable, bPlayTeleportAction)
  self.EMGameState:SetIsExitDeliveryActive(true)
  self.bExitPlayTeleportAction = true == bPlayTeleportAction
  self.LevelGameMode.ExitStaticCreatorId = StaticCreatorId
  self.LevelGameMode.ExitPrivateEnable = PrivateEnable
  self.LevelGameMode:ChangeBindAfterNotExecuteSkillDelegates(true)
end

function DungeonDeliveryComponent:OnReceiveExitDeliveryStart(PlayerEid)
  DebugPrint("DungeonDeliveryComponent: OnReceiveExitDeliveryStart", PlayerEid, "IsExitDeliveryActive", self.EMGameState.IsExitDeliveryActive)
  if not self.EMGameState.IsExitDeliveryActive then
    return
  end
  if not self.EMGameState:CheckGameModeStateEnable() then
    return
  end
  local Player = Battle(self):GetEntity(PlayerEid)
  if not IsValid(Player) then
    return
  end
  local LevelLoader = self:GetLevelLoader()
  if not LevelLoader then
    self.EMGameState:ShowDungeonError("尝试传送玩家失败！没有LevelLoader!", Const.DungeonErrorType.DungeonDelivery, Const.DungeonErrorTitle.FindObject)
    return
  end
  local ExitCreator
  if self.ExitPrivateEnable then
    local Creators = TMap(0, UObject)
    self.EMGameState:GetSubStaticCreatorInfo(self.LevelName, Creators)
    ExitCreator = Creators:FindRef(self.ExitStaticCreatorId)
  else
    ExitCreator = self.EMGameState.StaticCreatorMap:FindRef(self.ExitStaticCreatorId)
  end
  if not IsValid(ExitCreator) then
    self.EMGameState:ShowDungeonError("激活撤离传送点失败！找不到撤离点的静态点！请检查逻辑！Id:" .. tostring(self.ExitStaticCreatorId), Const.DungeonErrorType.DungeonDelivery, Const.DungeonErrorTitle.Process)
    return
  end
  local TargetLocation = ExitCreator:K2_GetActorLocation()
  local TargetRotation = ExitCreator:K2_GetActorRotation()
  if self.PendingTakeoffDeliveries and self.PendingTakeoffDeliveries[PlayerEid] then
    DebugPrint("DungeonDeliveryComponent: 等待起飞动作回执中，忽略重复撤离请求", PlayerEid)
    return
  end
  if self.bExitPlayTeleportAction then
    self:StartDeliveryTakeoffPending(Player, TargetLocation, TargetRotation, "ExitDelivery")
  else
    LevelLoader:TeleportInDedicatedServer(Player, TargetLocation, TargetRotation, "ExitDelivery")
  end
  DebugPrint("DungeonDeliveryComponent: ExitDeliveryStart", Player.Eid, TargetLocation)
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: ExitDeliveryStart " .. Player.Eid, "GameMode")
end

function DungeonDeliveryComponent:OnDungeonPlayerDeliveryEnd_ExitDelivery(Player)
  DebugPrint("DungeonDeliveryComponent: OnDungeonPlayerDeliveryEnd_ExitDelivery", Player.Eid)
end

function DungeonDeliveryComponent:GetDeliveryTakeoffTimerHandle(PlayerEid)
  return "DeliveryTakeoffReadyTimeout_" .. tostring(PlayerEid)
end

function DungeonDeliveryComponent:StartDeliveryTakeoffPending(Player, TargetLocation, TargetRotation, TeleportTag)
  if not self.PendingTakeoffDeliveries then
    self.PendingTakeoffDeliveries = {}
  end
  self.PendingTakeoffDeliveries[Player.Eid] = {
    Player = Player,
    TargetLocation = TargetLocation,
    TargetRotation = TargetRotation,
    TeleportTag = TeleportTag
  }
  Player.RPCComponent:ClientPlayDeliveryTakeoff(TeleportTag)
  if not self.TakeoffBroadcastPlayers then
    self.TakeoffBroadcastPlayers = {}
  end
  self.TakeoffBroadcastPlayers[Player.Eid] = TeleportTag
  Player:MulticastPlayDeliveryTakeoff(TeleportTag)
  self:AddTimer(Const.DeliveryTakeoffReadyTimeout, function()
    self:OnDeliveryTakeoffReadyTimeout(Player.Eid)
  end, false, 0, self:GetDeliveryTakeoffTimerHandle(Player.Eid))
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: StartDeliveryTakeoffPending " .. Player.Eid .. ", Tag: " .. TeleportTag, "GameMode")
end

function DungeonDeliveryComponent:OnReceiveDeliveryTakeoffReady(PlayerEid, TeleportTag)
  local Pending = self.PendingTakeoffDeliveries and self.PendingTakeoffDeliveries[PlayerEid]
  if not Pending or Pending.TeleportTag ~= TeleportTag then
    return
  end
  self:ClearDeliveryTakeoffPending(PlayerEid)
  self:DoPlayerDeliveryTeleport(Pending.Player, Pending.TargetLocation, Pending.TargetRotation, Pending.TeleportTag)
end

function DungeonDeliveryComponent:OnDeliveryTakeoffReadyTimeout(PlayerEid)
  local Pending = self.PendingTakeoffDeliveries and self.PendingTakeoffDeliveries[PlayerEid]
  if not Pending then
    return
  end
  GWorld:DSBLog("Info", "DungeonDeliveryComponent: 起飞动作回执超时，强制传送 " .. PlayerEid, "GameMode")
  self:ClearDeliveryTakeoffPending(PlayerEid)
  self:DoPlayerDeliveryTeleport(Pending.Player, Pending.TargetLocation, Pending.TargetRotation, Pending.TeleportTag)
end

function DungeonDeliveryComponent:ClearDeliveryTakeoffPending(PlayerEid)
  if not self.PendingTakeoffDeliveries or not self.PendingTakeoffDeliveries[PlayerEid] then
    return
  end
  self.PendingTakeoffDeliveries[PlayerEid] = nil
  self:RemoveTimer(self:GetDeliveryTakeoffTimerHandle(PlayerEid))
end

function DungeonDeliveryComponent:OnReceiveAfterNotExecuteSkill(Player, Skill)
  if not IsValid(Player) and not IsValid(Skill) then
    return
  end
  local IsSupportSkill = Skill.SkillType == "Support"
  if not IsSupportSkill then
    DebugPrint("DungeonDeliveryComponent: OnReceiveAfterNotExecuteSkill Not SupportSkill", Player.Eid)
    return
  end
  local Pet = Player:GetBattlePet()
  local IsPetTeleportAble = Pet and Pet:HasAutoTransfer()
  if not IsPetTeleportAble then
    DebugPrint("DungeonDeliveryComponent: OnReceiveAfterNotExecuteSkill Not PetTeleportAble", Player.Eid)
    return
  end
  self:OnReceiveExitDeliveryStart(Player.Eid)
end

return DungeonDeliveryComponent

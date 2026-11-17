require("UnLua")
local BP_EMPlayerState_C = Class()
local PlayerRecoveryState = {
  Alive = 0,
  Dead = 1,
  WaitingRecover = 2
}

function BP_EMPlayerState_C:Initialize(Initializer)
  local FBattleInfoArray = UE.FBattleInfoArray
end

function BP_EMPlayerState_C:ReceiveEndPlay(EndReason)
  DebugPrint("gmy@BP_EMPlayerState_C:ReceiveEndPlay ", IsClient(self), self.PlayerName)
  self.OnRepbIsEMInactiveDelegate:Clear()
  self.OnReceiveActorStateChangeDelegate:Clear()
  EventManager:RemoveEvent(EventID.CloseLoading, self)
  self:DungeonOtherPlayerChange(false, EndReason)
end

function BP_EMPlayerState_C:DungeonOtherPlayerChange(bIsIn, EndReason)
  local bIsTeammate = TeamController:GetModel():IsTeammateByAvatarEid(self.AvatarEidStr)
  if IsClient(self) and not bIsTeammate and (EndReason == EEndPlayReason.RemovedFromWorld or EndReason == EEndPlayReason.Quit) then
    local UIObj = UIManager(self):GetUIObj("TeamToast")
    if UIObj then
      UIManager(self):UnLoadUINew("TeamToast")
    end
    UIManager(self):LoadUINew("TeamToast", self, bIsIn)
  end
  if not bIsIn then
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local SceneMgrComponent = GameInstance:GetSceneManager()
    if IsValid(SceneMgrComponent) then
      SceneMgrComponent:UpdateSceneOtherPlayerGuide(self.Eid, "Exit")
    end
  end
end

function BP_EMPlayerState_C:RegisterOldBattleInfo(BattleInfo, PlayerInfo)
  self:ClearOldBattleInfo()
  self:SetOldBattleInfo("Player", 0, 0, PlayerInfo.Level, PlayerInfo.Exp)
  local RoleInfo = BattleInfo.RoleInfo
  self:SetOldBattleInfo("Char", RoleInfo.RoleId, RoleInfo.EnhanceLevel, RoleInfo.Level, RoleInfo.Exp)
  local MeleeWeapon = BattleInfo.MeleeWeapon
  self:SetOldBattleInfo("MeleeWeapon", MeleeWeapon.WeaponId, MeleeWeapon.EnhanceLevel, MeleeWeapon.Level, MeleeWeapon.Exp)
  local RangedWeapon = BattleInfo.RangedWeapon
  self:SetOldBattleInfo("RangedWeapon", RangedWeapon.WeaponId, RangedWeapon.EnhanceLevel, RangedWeapon.Level, RangedWeapon.Exp)
end

function BP_EMPlayerState_C:OnRep_PlayerGuideEids()
  DebugPrint("DebugGuideEid OnRep_PlayerGuideEids")
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local SceneMgrComponent = GameInstance:GetSceneManager()
  if IsValid(SceneMgrComponent) then
    SceneMgrComponent:UpdateAllPlayerGuideIcon()
  end
end

function BP_EMPlayerState_C:OnRep_Eid()
  EventManager:FireEvent(EventID.OnRepEidPlayerState, self.Eid)
end

function BP_EMPlayerState_C:OnRep_EMPlayerName()
  EventManager:FireEvent(EventID.OnRepPlayerName)
end

function BP_EMPlayerState_C:OnRep_TeamRecoveryState(PrevRecoveryState)
  DebugPrint("PlayerState OnRep_TeamRecoveryState:", self.TeamRecoveryState, "Eid:", self.Eid, "PrevState:", PrevRecoveryState)
  EventManager:FireEvent(EventID.OnTeamRecoveryStateChange, self.Eid, self.TeamRecoveryState, PrevRecoveryState)
end

function BP_EMPlayerState_C:IsInSettlementScene()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if not GameInstance then
    return true
  end
  return GameInstance.IsInSettlementScene
end

function BP_EMPlayerState_C:OnRep_RecoverySpeed(PrevSpeed)
  DebugPrint("PlayerState OnRep_RecoverySpeed:", self.RecoverySpeed, "Eid:", self.Eid)
  if self.RecoverySpeed > 0 then
    EventManager:FireEvent(EventID.OnTeamRecoverySpeedChanged, self.Eid, self.RecoverySpeed, PrevSpeed)
  end
end

function BP_EMPlayerState_C:OnRep_DyingDuration()
end

local function IsRiftGameMode(Context)
  local GameStateObj = GameState(Context)
  return nil ~= GameStateObj and GameStateObj.GameModeType == "Rift"
end

function BP_EMPlayerState_C:IsClientLoading()
  local GameInstance = GWorld and GWorld.GameInstance
  if not GameInstance then
    return false
  end
  return GameInstance:GetLoadingUI() ~= nil
end

function BP_EMPlayerState_C:RefreshAfterLoading()
  EventManager:RemoveEvent(EventID.CloseLoading, self)
  EventManager:AddEvent(EventID.CloseLoading, self, function()
    EventManager:RemoveEvent(EventID.CloseLoading, self)
    self:HandleDeliveryPointChanged()
  end)
end

function BP_EMPlayerState_C:RefreshRiftToastWarning()
  local UIMgr = UIManager(self)
  if not UIMgr then
    return
  end
  local bCanTeleport = self.ActivatedDungeonDeliveryPointId ~= nil and -1 ~= self.ActivatedDungeonDeliveryPointId
  if bCanTeleport then
    UIMgr:LoadUINew("RiftToastWarning")
    return
  end
  local ToastUI = UIMgr:GetUIObj("RiftToastWarning")
  if ToastUI then
    ToastUI:Close()
    DebugPrint("BP_EMPlayerState_C: 大秘境传送提示关闭")
  end
end

function BP_EMPlayerState_C:HandleDeliveryPointChanged()
  if IsRiftGameMode(self) then
    self:RefreshRiftToastWarning()
    return
  end
  if -1 ~= self.ActivatedDungeonDeliveryPointId then
    EventManager:FireEvent(EventID.OnTeleportReady)
    DebugPrint("ayff test set TeleportReady open")
  elseif -1 == self.ActivatedDungeonDeliveryPointId then
    EventManager:FireEvent(EventID.OnTeleportReady, true)
    DebugPrint("ayff test set TeleportReady close")
  end
end

function BP_EMPlayerState_C:OnRep_ActivatedDungeonDeliveryPointId()
  DebugPrint("ayff test OnRep_ActivatedDungeonDeliveryPointId:", self.ActivatedDungeonDeliveryPointId, "Eid:", self.Eid)
  if self:IsClientLoading() then
    DebugPrint("BP_EMPlayerState_C: 客户端 Loading 中，延迟补刷传送提示")
    self:RefreshAfterLoading()
    return
  end
  self:HandleDeliveryPointChanged()
end

return BP_EMPlayerState_C

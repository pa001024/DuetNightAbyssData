require("UnLua")
local M = Class("BluePrints/Item/MiniGame/BP_OpenUIMechanism_C")

function M:OpenUI(PlayerId, NextStateId)
  M.Super.OpenUI(self, PlayerId, NextStateId)
  local Controller = UE4.UGameplayStatics.GetPlayerController(self, 0)
  local Player = Battle(self):GetEntity(PlayerId)
  self.Camera:SetAspectRatio(Player.CharCameraComponent.AspectRatio)
  self.Camera:SetFieldOfView(Player.CharCameraComponent.FieldOfView)
  Controller:SetViewTargetWithBlend(self, self.OpenBlendTime)
  self.CacheControllerPausedParam = Controller.bShouldPerformFullTickWhenPaused
  Controller.bShouldPerformFullTickWhenPaused = true
  Player.CharSpringArmComponent:SetTickableWhenPaused(true)
  self:SetVariableBool("bIsSuccess", true, PlayerId)
end

function M:CloseMechanism(PlayerId, IsSuccess)
  local Controller = UE4.UGameplayStatics.GetPlayerController(self, 0)
  local Player = Battle(self):GetEntity(PlayerId)
  local PlayerRot = Player:K2_GetActorRotation().Yaw
  Controller:SetControlRotation(FRotator(0, PlayerRot, 0))
  Controller:SetViewTargetWithBlend(Player, self.CloseBlendTime, EViewTargetBlendFunction.VTBlend_Linear, 0)
  EventManager:AddEvent(EventID.UnLoadUI, self, self.ResetPauseState)
  M.Super.CloseMechanism(self, PlayerId)
end

function M:ResetPauseState(UIName)
  if UIName ~= self.UIName then
    return
  end
  EventManager:RemoveEvent(EventID.UnLoadUI, self)
  local Controller = UE4.UGameplayStatics.GetPlayerController(self, 0)
  Controller.bShouldPerformFullTickWhenPaused = self.CacheControllerPausedParam
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  Player.CharSpringArmComponent:SetTickableWhenPaused(false)
end

function M:GetCanOpen(PlayerEid)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    self.CanOpen = true
    return
  end
  local Battle = Battle(self)
  if not Battle then
    return
  end
  local Player = Battle:GetEntity(PlayerEid)
  if Player and Player:IsDead() then
    self.CanOpen = false
    return
  end
  self.CanOpen = not Avatar:IsInHardBoss()
end

function M:SetInteractiveEnabled(bEnabled)
  local function ApplyComp(Comp)
    if not Comp then
      return
    end
    Comp.bCanUsed = bEnabled
    if Comp.UpdateInteractiveUIState and (IsClient(self) or IsStandAlone(self)) then
      Comp:UpdateInteractiveUIState()
    end
  end
  
  if self.InteractiveComponents and self.InteractiveComponents:Length() > 0 then
    for i = 1, self.InteractiveComponents:Length() do
      ApplyComp(self.InteractiveComponents:GetRef(i))
    end
    return
  end
  ApplyComp(self.ChestInteractiveComponent or self.DefaultInteractiveComponent)
end

function M:HideMechanism(NeedCallBack, Reason, AlwaysShow)
  local CompArray = self:K2_GetComponentsByClass(UShapeComponent:StaticClass())
  for i, v in pairs(CompArray) do
    v:SetCollisionEnabled(0)
  end
  if not AlwaysShow then
    self:SetActorHideTag(Reason, true)
    local MeshCompArray = self:K2_GetComponentsByClass(UMeshComponent:StaticClass())
    for i, v in pairs(MeshCompArray) do
      v:SetCollisionEnabled(0)
    end
  end
  if NeedCallBack then
    EventManager:AddEvent(EventID.ConditionComplete, self, self.ShowMechanismWithCondition)
  end
  self:SetInteractiveEnabled(false)
end

function M:ShowMechanismWithCondition(ShowConditionId)
  if ShowConditionId ~= self.Data.ShowConditionId then
    return
  end
  local CompArray = self:K2_GetComponentsByClass(UShapeComponent:StaticClass())
  for i, v in pairs(CompArray) do
    v:SetCollisionEnabled(1)
  end
  local MeshCompArray = self:K2_GetComponentsByClass(UMeshComponent:StaticClass())
  for i, v in pairs(MeshCompArray) do
    v:SetCollisionEnabled(1)
  end
  EventManager:RemoveEvent(EventID.ConditionComplete, self)
  self:SetActorHideTag("Condition", false)
  if not self.HideTags or next(self.HideTags) == nil then
    self:SetInteractiveEnabled(true)
  end
end

function M:OnActorReady(Info)
  M.Super.OnActorReady(self, Info)
  EventManager:FireEvent(EventID.OnMiniGameCreated, self)
end

function M:ReceiveEndPlay(EndReason)
  M.Super.ReceiveEndPlay(self, EndReason)
  EventManager:RemoveEvent(EventID.ConditionComplete, self)
end

return M

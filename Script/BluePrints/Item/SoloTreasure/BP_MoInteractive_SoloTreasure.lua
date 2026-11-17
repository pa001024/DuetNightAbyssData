require("UnLua")
local BP_MoInteractive_SoloTreasure = Class("BluePrints.Item.MiniGame.BP_MiniGame_C")

function BP_MoInteractive_SoloTreasure:OnActorReady(Info)
  BP_MoInteractive_SoloTreasure.Super.OnActorReady(self, Info)
  if self.OutBoundsWarnTrigger then
    self.OutBoundsWarnTrigger.OnComponentEndOverlap:Add(self, self.OutBoundsWarn)
  end
  if self.OutBoundsFailTrigger then
    self.OutBoundsFailTrigger.OnComponentEndOverlap:Add(self, self.OutBoundsFail)
  end
  self:RestoreDefenceGameState()
end

function BP_MoInteractive_SoloTreasure:RestoreDefenceGameState()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not GameMode then
    return
  end
  if not GameMode:TriggerDungeonComponentFun("IsDefenceGameStarted", self.CreatorId) then
    return
  end
  DebugPrint("yly BP_MoInteractive_SoloTreasure Restore Used State, CanOpen=false")
  self.bDefenceGameStarted = true
  self.CanOpen = false
end

function BP_MoInteractive_SoloTreasure:GetCanOpen(PlayerEid)
  if self.bDefenceGameStarted then
    self.CanOpen = false
    return
  end
  local SuperGetCanOpen = (not self.Overridden or not self.Overridden.GetCanOpen) and BP_MoInteractive_SoloTreasure.Super and BP_MoInteractive_SoloTreasure.Super.GetCanOpen
  if SuperGetCanOpen then
    SuperGetCanOpen(self, PlayerEid)
  end
end

function BP_MoInteractive_SoloTreasure:OutBoundsWarn(Component, OtherActor)
  EventManager:FireEvent(EventID.OnPlayerNearbyGuardBounds, self)
end

function BP_MoInteractive_SoloTreasure:OutBoundsFail(Component, OtherActor)
  EventManager:FireEvent(EventID.OnPlayerOutGuardBounds, self)
end

return BP_MoInteractive_SoloTreasure

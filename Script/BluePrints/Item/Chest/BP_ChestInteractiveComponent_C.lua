require("UnLua")
local BP_ChestInteractiveComponent_C = Class({
  "BluePrints.Story.Interactive.InteractiveComponent.BP_InteractiveBaseComponent_C",
  "BluePrints.Common.TimerMgr"
})
local BP_InteractiveBaseComponent_C = require("BluePrints.Story.Interactive.InteractiveComponent.BP_InteractiveBaseComponent_C")

function BP_ChestInteractiveComponent_C:NotDisplayInteractiveBtn(PlayerActor)
  BP_InteractiveBaseComponent_C.NotDisplayInteractiveBtn(self, PlayerActor)
  if PlayerActor and PlayerActor:CheckMechanismEid(self:GetOwner().Eid) and not self:IsCanInteractive(PlayerActor) then
    self:EndPressInteractive(PlayerActor, false)
  end
end

function BP_ChestInteractiveComponent_C:InitInteractiveComponent(InteractiveId)
  if nil == InteractiveId then
    return
  end
  self.bCanUsed = true
  rawset(self, "bHasId", true)
  rawset(self, "bPressed", false)
  self:InitCommonUIConfirmID(InteractiveId)
  print(_G.LogTag, "LXZ InitInteractiveComponent", InteractiveId, self:GetOwner():GetName())
  local InteractiveParam = DataMgr.CommonUIConfirm[InteractiveId]
  rawset(self, "InteractiveParam", InteractiveParam)
  local MontageName = InteractiveParam.TriggerInterAnim
  self.MontageName = MontageName
  self.AutoRotate = InteractiveParam.AutoRotate
  if MontageName then
    self.InteractiveTag = InteractiveParam.InteractiveTag or "Interactive"
  else
    self.InteractiveTag = nil
  end
  self.InteractiveName = self:GetInteractiveName()
end

function BP_ChestInteractiveComponent_C:IsForbidden(PlayerActor)
  if not IsValid(PlayerActor) then
    return false
  end
  if self:HasBuffType(PlayerActor, 73) then
    return true
  end
  local Owner = self:GetOwner()
  if Owner and Owner.IsForbidden then
    local Res = Owner:IsForbidden(PlayerActor)
    if Res then
      return true
    end
  end
  if Owner and Owner.CheckForbidEvents then
    for Obj, Func in pairs(Owner.CheckForbidEvents) do
      if Func then
        local Res = Func(Obj, PlayerActor)
        if Res then
          return true
        end
      end
    end
  end
  return not self:CheckInteractiveSucc(PlayerActor.Eid)
end

function BP_ChestInteractiveComponent_C:HasBuffType(PlayerActor, TargetBuffType)
  if not PlayerActor.BuffManager then
    return false
  end
  local Buffs = PlayerActor.BuffManager.Buffs
  for i = 1, Buffs:Length() do
    local Buff = Buffs:GetRef(i)
    if IsValid(Buff) and Buff.BuffId then
      local BuffConfig = DataMgr.Buff[Buff.BuffId]
      if BuffConfig and BuffConfig.BuffType then
        for _, TypeId in ipairs(BuffConfig.BuffType) do
          if TypeId == TargetBuffType then
            return true
          end
        end
      end
    end
  end
  return false
end

function BP_ChestInteractiveComponent_C:IsForbidden_CPP(PlayerActor)
  if not IsValid(PlayerActor) then
    return false
  end
  return not self:CheckInteractiveSucc(PlayerActor.Eid)
end

function BP_ChestInteractiveComponent_C:IsCanPlayMontage(PlayerActor)
  if self.MontageName then
    return not PlayerActor.WaitCallBack
  end
  return true
end

function BP_ChestInteractiveComponent_C:OnClicked_Forbidden()
  self:InteractiveFailed()
end

function BP_ChestInteractiveComponent_C:CheckInteractiveSucc(PlayerEid)
  local ConditionCheck = BP_ChestInteractiveComponent_C.Super.CheckInteractiveSucc(self, PlayerEid)
  local Player = Battle(self):GetEntity(PlayerEid)
  local TagCheck = self:CheckPlayerTag(Player)
  local Owner = self:GetOwner()
  local ExtraCheck = true
  if Owner and Owner.CheckExtraInteractiveCondition then
    ExtraCheck = Owner:CheckExtraInteractiveCondition(Player)
  end
  return ConditionCheck and TagCheck and ExtraCheck
end

function BP_ChestInteractiveComponent_C:CheckPlayerTag(PlayerActor)
  local Res = BP_ChestInteractiveComponent_C.Super.CheckPlayerTag(self, PlayerActor)
  local InteractiveParam = rawget(self, "InteractiveParam")
  if InteractiveParam and InteractiveParam.IfSkipAnim then
    local Owner = self:GetOwner()
    Res = Res and (PlayerActor:CanEnterInteractive() or Owner.AutoSyncProp ~= nil and Owner.AutoSyncProp.CharacterTag == "Defeated")
  end
  return Res
end

function BP_ChestInteractiveComponent_C:StartInteractive(PlayerActor)
  if not self.bEnter then
    return
  end
  self.CanEnd = true
  print(_G.LogTag, "LXZ StartInteractive", self:IsCanInteractive(PlayerActor), self:IsCanPlayMontage(PlayerActor), not self:IsForbidden(PlayerActor))
  if self:IsCanInteractive(PlayerActor) and self:IsCanPlayMontage(PlayerActor) and not self:IsForbidden(PlayerActor) and not self:IsLocked() then
    local Avatar = GWorld:GetAvatar()
    local Owner = self:GetOwner()
    if Owner.NeedCallBackInteractive and Avatar and Avatar.IsInRegionOnline then
      Owner:SendServerStartInteractive(PlayerActor.Eid)
    else
      PlayerActor:InteractiveMechanism(Owner.Eid, PlayerActor.Eid, self.NextStateId, self.CommonUIConfirmID, true)
      if Owner.InteractiveType == Const.PressInteractive then
        rawset(self, "bPressed", true)
      end
    end
  end
end

function BP_ChestInteractiveComponent_C:BtnPressed(PlayerActor)
  self:StartInteractive(PlayerActor)
end

function BP_ChestInteractiveComponent_C:BtnReleased(PlayerActor, InPressTimeSeconds)
  local Owner = self:GetOwner()
  if Owner and Owner.InteractiveType == Const.PressInteractive and rawget(self, "bPressed") then
    self:EndPressInteractive(PlayerActor, false)
  elseif Owner.InteractiveType == Const.ClickInteractive then
    self:EndInteractive(PlayerActor)
  end
end

function BP_ChestInteractiveComponent_C:EndInteractive(PlayerActor, ReasonId)
  local Owner = self:GetOwner()
  local Avatar = GWorld:GetAvatar()
  if Owner and Owner.InteractiveType ~= Const.PressInteractive and PlayerActor:CheckMechanismEid(self:GetOwner().Eid) then
    if Owner.NeedCallBackInteractive and Avatar and Avatar.IsInRegionOnline then
      Owner:SendServerEndInteractive(PlayerActor.Eid)
    else
      PlayerActor:DeInteractiveMechanism(Owner.Eid, PlayerActor.Eid, ReasonId, true, nil, true)
    end
  end
end

function BP_ChestInteractiveComponent_C:BtnClicked(PlayerActor, InPressTimeSeconds)
  if self:CanPickUpWithOneClick() then
    self:StartInteractive(PlayerActor)
  end
end

function BP_ChestInteractiveComponent_C:EndPressInteractive(PlayerActor, IsSuccess, ReasonId)
  local Owner = self:GetOwner()
  if IsSuccess then
    self.CanEnd = false
  end
  if Owner and Owner.InteractiveType == Const.PressInteractive then
    if rawget(self, "bPressed") then
      if Owner.SetInteractiveCanUsed then
        Owner:SetInteractiveCanUsed(false)
      else
        self.bCanUsed = false
      end
    end
    rawset(self, "bPressed", false)
    PlayerActor:DeInteractiveMechanism(Owner.Eid, PlayerActor.Eid, ReasonId, IsSuccess, 0, true)
    self:RemoveTimer(self.Handle)
    self.Handle = nil
  elseif Owner and Owner.InteractiveType == Const.EndByTargetInteractive then
    PlayerActor:DeInteractiveMechanism(Owner.Eid, PlayerActor.Eid, ReasonId, IsSuccess, 0, true)
    self:RemoveTimer(self.Handle)
    self.Handle = nil
  end
end

function BP_ChestInteractiveComponent_C:ForceEndInteractive(PlayerActor, IsSuccess, ReasonId)
  local Owner = self:GetOwner()
  if Owner.InteractiveType == Const.ClickInteractive then
    self:EndInteractive(PlayerActor, ReasonId)
  else
    self:EndPressInteractive(PlayerActor, IsSuccess, ReasonId)
  end
end

function BP_ChestInteractiveComponent_C:DisplayInteractiveBtn(PlayerActor)
  local UIManager = UGameplayStatics.GetGameInstance(self):GetGameUIManager()
  local InteractiveUI = UIManager:LoadUINew(UIConst.InteractiveUIName)
  if not InteractiveUI then
    return
  end
  InteractiveUI:AddInteractiveItem(self)
  self:SetBtnDisplayed(PlayerActor, true)
end

function BP_ChestInteractiveComponent_C:NotDisplayInteractiveBtn(PlayerActor)
  if not PlayerActor then
    return
  end
  self:SetBtnDisplayed(PlayerActor, false)
  local UIManager = UGameplayStatics.GetGameInstance(self):GetGameUIManager()
  local InteractiveUI = UIManager:GetUIObj(UIConst.InteractiveUIName)
  if not InteractiveUI then
    return
  end
  InteractiveUI:RemoveInteractiveItem(self)
end

function BP_ChestInteractiveComponent_C:IsLastingInteract()
  if self.InteractiveTime > 0 then
    return true
  end
  local Owner = self:GetOwner()
  if Owner and Owner.InteractiveType == Const.PressInteractive then
    return true
  end
  return false
end

function BP_ChestInteractiveComponent_C:GetNeedLongPressTime()
  local Owner = self:GetOwner()
  if Owner and Owner.GetNeedLongPressTime then
    return Owner:GetNeedLongPressTime()
  end
  return 0
end

function BP_ChestInteractiveComponent_C:GetLongPressedPercent()
  local Owner = self:GetOwner()
  if Owner and Owner.GetLongPressedPercent then
    return Owner:GetLongPressedPercent()
  end
  return 0
end

function BP_ChestInteractiveComponent_C:GetReduceTime()
  local Owner = self:GetOwner()
  if Owner and Owner.GetReduceTime then
    return Owner:GetReduceTime()
  end
  return 0.1
end

function BP_ChestInteractiveComponent_C:GetLongPressingText()
  local Owner = self:GetOwner()
  if Owner and Owner.GetLongPressingText then
    return Owner:GetLongPressingText()
  end
  if self.LongPressingTextKey and self.LongPressingTextKey ~= "" then
    return GText(self.LongPressingTextKey)
  end
  return self:GetInteractiveName()
end

function BP_ChestInteractiveComponent_C:GetInteractiveIcon(PlayerActor)
  if self.OverriddenIcon then
    return self.OverriddenIcon
  end
  if self:IsLocked() then
    return "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Lock.T_Interactive_Lock'"
  end
  local Owner = self:GetOwner()
  if not Owner then
    return nil
  end
  if not Owner.UsePlayerId and self:IsForbidden(PlayerActor) then
    return "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Forbidden.T_Interactive_Forbidden'"
  end
  local Data = DataMgr.CommonUIConfirm[self.CommonUIConfirmID]
  if not Data or not Data.Icon then
    return nil
  end
  return Data.Icon
end

function BP_ChestInteractiveComponent_C:GetInteractiveName()
  local Owner = self:GetOwner()
  if not Owner then
    return nil
  end
  local PlayerActor = UGameplayStatics.GetPlayerCharacter(self, 0)
  if not PlayerActor then
    return GText(self.InteractiveName)
  end
  if Owner.GetInteractiveName then
    return Owner:GetInteractiveName(PlayerActor)
  end
  if not Owner.UsePlayerId and self:IsForbidden(PlayerActor) and Owner.IsForbidden then
    return GText(self.InteractiveName)
  end
  local Name = BP_ChestInteractiveComponent_C.Super.GetInteractiveName(self)
  return Name
end

function BP_ChestInteractiveComponent_C:OverrideInteractiveIcon(OverrideIcon)
  rawset(self, "OverriddenIcon", OverrideIcon)
end

function BP_ChestInteractiveComponent_C:CanPickUpWithOneClick()
  if not self:GetOwner().UnitId then
    return false
  end
  local UnitId = self:GetOwner().UnitId
  if not DataMgr.Mechanism[UnitId] then
    return false
  end
  if DataMgr.Mechanism[UnitId].UnitRealType == "Collection" then
    return true
  end
  return false
end

function BP_ChestInteractiveComponent_C:GetQuestID()
  local Owner = self:GetOwner()
  return Owner.QuestChainId
end

function BP_ChestInteractiveComponent_C:GetSpecialQuestID()
  local Owner = self:GetOwner()
  if Owner then
    return Owner.ExtraRegionInfo.SpecialQuestId
  end
  return nil
end

function BP_ChestInteractiveComponent_C:GetCostItemInfo()
  local Owner = self:GetOwner()
  if Owner and Owner.GetCostItemInfo then
    return Owner:GetCostItemInfo()
  end
  return nil
end

function BP_ChestInteractiveComponent_C:GetShowTagNew()
  local Owner = self:GetOwner()
  if Owner and Owner.GetShowTagNew then
    return Owner:GetShowTagNew()
  end
  return false
end

function BP_ChestInteractiveComponent_C:GetInteractivePriority()
  local Owner = self:GetOwner()
  if Owner and Owner.GetInteractivePriority then
    local OwnerPriority = Owner:GetInteractivePriority()
    if nil ~= OwnerPriority then
      return OwnerPriority
    end
  end
  return BP_ChestInteractiveComponent_C.Super.GetInteractivePriority(self)
end

return BP_ChestInteractiveComponent_C

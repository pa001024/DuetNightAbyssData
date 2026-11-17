require("UnLua")
local M = Class({
  "BluePrints.Item.BP_CombatItemBase_C",
  "BluePrints.Common.TimerMgr"
})
local TimerKeyResetRock = "RockGroup_ResetRock"
local TimerKeyWaitRotate = "RockGroup_WaitRotate"

function M:ReceiveBeginPlay()
  self.Super.ReceiveBeginPlay(self)
  self.FinishNum = 0
  self.CurRotate = 0
  self.HasWrongOne = false
  self.RotateHalf = false
end

function M:OnActorReady(Info)
  M.Super.OnActorReady(self, Info)
  EventManager:AddEvent(EventID.OnRingRockFinish, self, self.OnRingRockFinish)
  self:GetAllRocks()
end

function M:ReceiveEndPlay(Reason)
  EventManager:RemoveEvent(EventID.OnRingRockFinish, self)
  M.Super.ReceiveEndPlay(self, Reason)
end

function M:ReceiveTick(DeltaSeconds)
  self.Overridden.ReceiveTick(self, DeltaSeconds)
  if self.IsActive then
    local Rotate = self.RotateSpeed * DeltaSeconds * self.RotateDir
    self.CurRotate = self.CurRotate + Rotate
    for _, v in pairs(self.Rocks) do
      v:K2_AddActorWorldRotation(FRotator(0, Rotate, 0), false, nil, false)
    end
    if self.CurRotate >= self.RotateNum * 360.0 then
      self:RotateEnd()
      return
    end
  end
end

function M:OnRingRockFinish(IsRightOne, Eid)
  if not self:CheckIsSelfRock(Eid) then
    return
  end
  if not IsRightOne then
    self.HasWrongOne = true
  end
  self.FinishNum = self.FinishNum + 1
  if self.FinishNum ~= self.RightNums then
    return
  end
  if not self.HasWrongOne then
    self:ChangeState("Manual", 0, self.FinishStateId)
  else
    if self.Rocks:Num() <= 0 then
      self:GetAllRocks()
    end
    for _, v in pairs(self.Rocks) do
      v.Finish = false
      v.Energy = 0
      if v.AlreadyPull then
        v.IsInReset = true
        v:StartReset()
        v.AlreadyPull = false
      end
    end
    self.FinishNum = 0
    self.HasWrongOne = false
    self:OnWrong()
  end
end

function M:ActiveCombat()
  if self.IsActive then
    return
  end
  M.Super.ActiveCombat(self)
  for _, v in pairs(self.Rocks) do
    v.CanPull = false
    v.Finish = false
    v.Energy = 0
    if v.AlreadyPull then
      v.IsInReset = true
      v:StartReset()
      v.AlreadyPull = false
    end
  end
  self.FinishNum = 0
  self.HasWrongOne = false
  self:AddTimer(self.ResetRockTime, self.OnActive, false, 0, TimerKeyResetRock)
end

function M:DeActive()
  M.Super.DeActive(self)
  self:RemoveTimer(TimerKeyResetRock)
  self:RemoveTimer(TimerKeyWaitRotate)
  self:SetActorTickEnabled(false)
  self.CurRotate = 0
  self.RotateHalf = false
  if self.BaseRotation then
    for _, v in pairs(self.Rocks) do
      v:K2_SetActorRotation(self.BaseRotation, false, nil, false)
    end
  end
  for _, v in pairs(self.Rocks) do
    v.CanPull = true
  end
end

function M:OnActive()
  self.RotateHalf = not self.RotateHalf
  self.CurRotate = 0
  if self.Rocks:Num() <= 0 or not self.Rocks[1] then
    self:GetAllRocks()
  end
  local CurRot = self.Rocks[1]:K2_GetActorRotation()
  if self.RotateHalf then
    self.BaseRotation = CurRot
  end
  self.TargetRotation = FRotator(CurRot.Pitch, CurRot.Yaw + tonumber(string.format("%.1f", self.RotateNum)) % 1 * 360.0, CurRot.Roll)
  self:SetActorTickEnabled(true)
end

function M:RotateEnd()
  self:SetActorTickEnabled(false)
  for _, v in pairs(self.Rocks) do
    v:K2_SetActorRotation(self.TargetRotation, false, nil, false)
  end
  self:OnDeActive()
end

function M:OnDeActive()
  if self.RotateHalf then
    self:AddTimer(self.WaitTime, self.OnActive, false, 0, TimerKeyWaitRotate)
    self:OnRotateEnd()
  else
    self.BaseRotation = nil
    self:ChangeState("Manual", 0, self.InitStateId)
    for _, v in pairs(self.Rocks) do
      v.CanPull = true
    end
  end
end

function M:OnEnterState(NowStateId)
  self.Overridden.OnEnterState(self, NowStateId)
  if NowStateId == self.FinishStateId then
    for _, v in pairs(self.Rocks) do
      v.CanPull = false
      v.Finish = false
      v.Energy = 0
      if v.AlreadyPull then
        v.IsInReset = true
        v:StartReset()
        v.AlreadyPull = false
      end
    end
  end
end

function M:CheckIsSelfRock(Eid)
  for _, v in pairs(self.Rocks) do
    if v.Eid == Eid then
      return true
    end
  end
  return false
end

return M

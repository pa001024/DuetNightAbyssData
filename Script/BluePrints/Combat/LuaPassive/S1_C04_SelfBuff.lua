local M = {}

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local function GetOwner(self)
  local Owner = self.PassiveOwner
  if not Owner then
    return nil, nil
  end
  return Owner, UE4.UCharacterFunctionLibrary.CastToCharacterBase(Owner)
end

function M:GetBuffId()
  local BuffId = GetVar(self, "BuffId", 0)
  if nil == BuffId then
    return 0
  end
  return math.floor(BuffId)
end

function M:BeginPlay()
  local Owner, OwnerActor = GetOwner(self)
  local BuffId = M.GetBuffId(self)
  if not Owner or BuffId <= 0 then
    DebugPrint(string.format("[S1_C04_SelfBuff] BeginPlay 跳过 无Owner或BuffId无效 PassiveEffectId=%d BuffId=%s", self.PassiveEffectId, tostring(BuffId)))
    return
  end
  if not IsAuthority(OwnerActor) then
    return
  end
  local BuffTime = GetVar(self, "BuffTime", -1)
  local BuffNum = math.floor(GetVar(self, "BuffNum", 1))
  local BuffValue = GetVar(self, "BuffValue", 0)
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, BuffId, BuffTime, BuffValue, self.OwnerSkill, BuffNum, self.OwnerSkill)
  DebugPrint(string.format("[S1_C04_SelfBuff] BeginPlay 已挂 buff BuffId=%d 时长=%.1f 层数=%d 数值=%.2f 角色=%s", BuffId, BuffTime, BuffNum, BuffValue, OwnerActor and OwnerActor:GetName() or "?"))
end

function M:EndPlay(EndPlayReason)
  local Owner, OwnerActor = GetOwner(self)
  local BuffId = M.GetBuffId(self)
  if not Owner or BuffId <= 0 then
    return
  end
  if not IsAuthority(OwnerActor) then
    return
  end
  UE4.UBattleFunctionLibrary.RemoveBuffFromTarget(Owner, Owner, BuffId, false)
  DebugPrint(string.format("[S1_C04_SelfBuff] EndPlay 已移除 buff BuffId=%d 角色=%s", BuffId, OwnerActor and OwnerActor:GetName() or "?"))
end

return M

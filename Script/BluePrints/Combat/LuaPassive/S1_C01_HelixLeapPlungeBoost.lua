local M = {}
local DEFAULT_BUFF_ID = 9001
local DEFAULT_DURATION = 20
local DEFAULT_RATE_ADD = 9

local function GetVar(self, Name, Default)
  local Value
  if self then
    Value = self[Name]
    if nil == Value then
      local Vars = self.Vars
      Value = Vars and Vars[Name]
    end
  end
  if nil == Value then
    return Default
  end
  local Num = tonumber(Value)
  if nil == Num then
    return Default
  end
  return Num
end

local function GetBuffId(self)
  local BuffId = GetVar(self, "BuffId", DEFAULT_BUFF_ID)
  if nil == BuffId then
    return DEFAULT_BUFF_ID
  end
  return math.floor(BuffId + 0.5)
end

local function GetDuration(self)
  local Duration = GetVar(self, "Duration", DEFAULT_DURATION)
  if nil == Duration or Duration <= 0 then
    return DEFAULT_DURATION
  end
  return Duration
end

local function IsFallAttack(Skill)
  if not Skill then
    return false
  end
  return Skill:GetSkillType() == UE.ESkillType.FallAttack
end

local function GetBuffNum(Target, BuffId)
  if not (Target and BuffId) or BuffId <= 0 then
    return 0
  end
  local Num = UE4.UBattleFunctionLibrary.GetBuffNumById(Target, BuffId)
  if not Num then
    return 0
  end
  return Num
end

function M:BeginPlay()
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] BeginPlay PassiveEffectId=%s BuffId=%s Duration=%.1f RateAdd=%.2f", tostring(self.PassiveEffectId), tostring(GetBuffId(self)), GetDuration(self), GetVar(self, "FallAttackRateAdd", DEFAULT_RATE_ADD)))
end

function M:QuitBulletJump(Character)
  local Owner = self and self.PassiveOwner or Character
  if not Owner then
    return
  end
  if not IsAuthority(Owner) then
    return
  end
  local BuffId = GetBuffId(self)
  if BuffId <= 0 then
    return
  end
  local Duration = GetDuration(self)
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, BuffId, Duration, 0, self, 1, self.OwnerSkill)
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] QuitBulletJump 已挂 buff %d 时长=%.1f 角色=%s", BuffId, Duration, Owner:GetName()))
end

function M:InitDamage(Character, Damage, Source, Target)
  if not Character or not Damage then
    return
  end
  if not Damage:HaveDamageTag("FallAttack") then
    return
  end
  local BuffId = GetBuffId(self)
  if GetBuffNum(Character, BuffId) <= 0 then
    return
  end
  local RateAdd = GetVar(self, "FallAttackRateAdd", DEFAULT_RATE_ADD)
  if nil == RateAdd or RateAdd <= 0 then
    return
  end
  Damage:AddGlobalDamageRate(1 + RateAdd, "Normal", false)
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] InitDamage 下落攻击倍率 x%.2f 已写入伤害 角色=%s", 1 + RateAdd, Character:GetName()))
end

return M

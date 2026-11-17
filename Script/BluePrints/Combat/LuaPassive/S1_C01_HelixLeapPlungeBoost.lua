local M = {}
local DEFAULT_TAG = "HelixLeapPlungeBoost"

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local function GetAttrTag(self)
  local Tag = GetVar(self, "AttrTag", DEFAULT_TAG)
  if nil == Tag or "" == Tag then
    return DEFAULT_TAG
  end
  return Tag
end

local function IsFallAttack(Skill)
  if not Skill then
    return false
  end
  local SkillType = Skill:GetSkillType()
  return SkillType == UE.ESkillType.FallAttack
end

local function ApplyRate(Character, Tag, Value)
  if not Character then
    return
  end
  Character:SetAddAttr("FallAttackRate", Tag, Value)
end

function M:BeginPlay()
  self.bPendingPlungeBoost = false
  self.bPlungeBoostApplied = false
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] BeginPlay PassiveEffectId=%d", self.PassiveEffectId))
end

function M:QuitBulletJump(Character)
  if not Character then
    return
  end
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] QuitBulletJump 已攒加成 角色=%s 原有待用=%s", Character:GetName(), self.bPendingPlungeBoost and "是" or "否"))
  self.bPendingPlungeBoost = true
end

function M:BeforeSkill(Character, Skill)
  local bFallAttack = IsFallAttack(Skill)
  if not bFallAttack then
    return
  end
  if not self.bPendingPlungeBoost then
    DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] BeforeSkill 下落攻击但无待用加成（未先螺旋飞跃）角色=%s", Character and Character:GetName() or "nil"))
    return
  end
  local RateAdd = GetVar(self, "FallAttackRateAdd", 0.3)
  if nil == RateAdd or RateAdd <= 0 then
    return
  end
  ApplyRate(Character, GetAttrTag(self), RateAdd)
  self.bPlungeBoostApplied = true
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] BeforeSkill 挂上加成 %.3f 角色=%s", RateAdd, Character and Character:GetName() or "nil"))
end

function M:InitDamage(Character, Damage, Source, Target)
  if not Character or not Damage then
    return
  end
  if not self.bPlungeBoostApplied then
    return
  end
  if not Damage:HaveDamageTag("FallAttack") then
    return
  end
  local RateAdd = GetVar(self, "FallAttackRateAdd", 0.3)
  if nil == RateAdd or RateAdd <= 0 then
    return
  end
  Damage:AddGlobalDamageRate(1 + RateAdd, "Normal", false)
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] InitDamage 下落攻击倍率 +%.1f%% 已写入伤害 角色=%s", RateAdd * 100, Character and Character:GetName() or "nil"))
end

function M:AfterSkill(Character, Skill)
  if not IsFallAttack(Skill) then
    return
  end
  local bRevoked = false
  if self.bPlungeBoostApplied then
    ApplyRate(Character, GetAttrTag(self), 0)
    self.bPlungeBoostApplied = false
    bRevoked = true
  end
  self.bPendingPlungeBoost = false
  DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] AfterSkill 下落攻击结束 本次撤销加成=%s 角色=%s", bRevoked and "是" or "否", Character and Character:GetName() or "nil"))
end

function M:AfterNotExecuteSkill(Character, Skill)
  if not self.bPlungeBoostApplied then
    return
  end
  if IsFallAttack(Skill) then
    ApplyRate(Character, GetAttrTag(self), 0)
    self.bPlungeBoostApplied = false
    self.bPendingPlungeBoost = false
    DebugPrint(string.format("[S1_C01_HelixLeapPlungeBoost] AfterNotExecuteSkill 技能未执行 撤销加成 角色=%s", Character and Character:GetName() or "nil"))
  end
end

return M

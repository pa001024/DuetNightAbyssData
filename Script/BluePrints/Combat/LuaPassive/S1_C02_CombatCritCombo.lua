local M = {}

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

function M:BeginPlay()
  self.CachedComboCount = 0
  local HpPercent = self.PassiveOwner and self.PassiveOwner:GetAttr("HpPercent")
  self.CachedHpPercent = HpPercent or 0
end

function M:ComboCountChanged(Character, Weapon, BeforeComboCount, BeforeComboLevel, CurrentComboCount, CurrentComboLevel, ClearComboReason)
  self.CachedComboCount = CurrentComboCount or 0
end

function M:HpChanged(Character, Before, After)
  if not Character then
    return
  end
  local MaxHp = Character:GetAttr("MaxHp")
  if MaxHp and MaxHp > 0 then
    self.CachedHpPercent = (After or 0) / MaxHp
  end
end

function M:InitDamage(Character, Damage, Source, Target)
  if not Character or not Damage then
    return
  end
  if not Damage:HaveDamageTag("Attack") then
    return
  end
  local ComboThreshold = math.floor(GetVar(self, "ComboThreshold", 120))
  if self.CachedComboCount == ComboThreshold then
    local CritRateAdd = GetVar(self, "CritRateAdd", 0.3)
    if CritRateAdd > 0 then
      Damage:AddDamageCritRate(CritRateAdd)
    end
  end
  local HpThreshold = GetVar(self, "HpThreshold", 0.9)
  local HpPercent = self.CachedHpPercent
  if nil == HpPercent then
    HpPercent = Character:GetAttr("HpPercent") or 0
    self.CachedHpPercent = HpPercent
  end
  if HpThreshold < HpPercent then
    local DoubleProb = GetVar(self, "DoubleProb", 0.5)
    if DoubleProb > 0 and DoubleProb >= math.random() then
      local DoubleRate = GetVar(self, "DoubleRate", 2.0)
      if 1.0 ~= DoubleRate then
        Damage:AddGlobalDamageRate(DoubleRate, "", true)
      end
    end
  end
end

return M

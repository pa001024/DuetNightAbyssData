local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local BONUS_BUFF_IDS = {
  901201,
  901202,
  901203,
  901204,
  901205,
  901206
}

local function IsDarkOwner(self)
  return ElementOwnerUtils.IsElementOwner(self, "Dark")
end

function M:BeginPlay()
end

function M:InitDamage(Character, Damage, Source, Target)
  if not Damage then
    return
  end
  if not IsDarkOwner(self) then
    return
  end
  if not Damage:HaveDamageTag("Weapon") then
    return
  end
  local Prob = GetVar(self, "BonusProb", 0.5)
  if nil == Prob or Prob <= 0 then
    return
  end
  if Prob < math.random() then
    return
  end
  local BuffId = BONUS_BUFF_IDS[math.random(1, #BONUS_BUFF_IDS)]
  local Time = GetVar(self, "BonusTime", 10)
  local Owner = self.PassiveOwner
  if not Owner then
    return
  end
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, BuffId, Time, 0, self.OwnerSkill, 1, self.OwnerSkill)
end

return M

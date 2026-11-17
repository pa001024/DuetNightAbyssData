local M = {}
local BUFF_LAST_TIME = 15
local BUFF_LOW = {Id = 180111, Num = 1}
local BUFF_MID = {Id = 180112, Num = 2}
local BUFF_HIGH = {Id = 180114, Num = 2}

local function ResolveBuffByGrade(Grade)
  if Grade <= 1 then
    return BUFF_LOW
  elseif Grade <= 3 then
    return BUFF_MID
  end
  return BUFF_HIGH
end

function M:BeginPlay()
  local Skill = self.OwnerSkill
  local Grade = Skill and Skill.SkillGrade or 0
  local Buff = ResolveBuffByGrade(Grade)
  self.CachedBuffId = Buff.Id
  self.CachedBuffNum = Buff.Num
end

function M:AddPassiveBuff()
  local Owner = self.PassiveOwner
  if not Owner then
    return
  end
  local Skill = self.OwnerSkill
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, self.CachedBuffId, BUFF_LAST_TIME, 0, Skill, self.CachedBuffNum, Skill)
end

return M

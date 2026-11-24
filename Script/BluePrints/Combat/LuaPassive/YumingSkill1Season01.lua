local M = {}
local TARGET_SKILL_ID = 420112
local TRIGGER_SKILL_ID = 420101

function M:BeginPlay()
  self.SkillAdded = false
  self.SkillOwner = nil
end

function M:BeforeSkill(Character, Skill)
  if not (not self.SkillAdded and Skill) or Skill.SkillId ~= TRIGGER_SKILL_ID then
    return
  end
  if not Character or not Character.SkillsComponent then
    return
  end
  local Weapon = Character.MeleeWeapon
  if not Weapon then
    DebugPrint(string.format("[YumingSkill1Season01] 近战武器未就绪，技能 %d 未添加", TARGET_SKILL_ID))
    return
  end
  self.SkillOwner = string.format("DNASeasonAffixUid_%d_YumingSkill1Season01", self.OwnerDNASeasonAffixUid or 0)
  local Code = Character.SkillsComponent:ServerAddDynamicSkill(self.SkillOwner, TARGET_SKILL_ID, Skill.SkillLevel, Skill.SkillGrade, Weapon, true)
  local Result = UE4.EDynamicSkillResult
  if Code ~= Result.Added and Code ~= Result.Existing then
    DebugPrint(string.format("[YumingSkill1Season01] 技能 %d 添加失败（数据行缺失或创建失败）", TARGET_SKILL_ID))
    return
  end
  self.SkillAdded = true
end

function M:EndPlay()
  if not self.SkillAdded or not self.SkillOwner then
    return
  end
  local Owner = self.PassiveOwner
  if not Owner then
    return
  end
  Owner = UE4.UCharacterFunctionLibrary.CastToCharacterBase(Owner)
  if not Owner or not Owner.SkillsComponent then
    return
  end
  Owner.SkillsComponent:ServerRemoveDynamicSkillsByOwner(self.SkillOwner)
  self.SkillAdded = false
end

return M

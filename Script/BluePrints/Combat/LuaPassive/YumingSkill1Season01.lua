local M = {}
local TARGET_SKILL_ID = 420112
local SOURCE_SKILL_ID = 420101

function M:BeginPlay()
  local Owner = self.PassiveOwner
  if not Owner then
    return
  end
  Owner = UE4.UCharacterFunctionLibrary.CastToCharacterBase(Owner)
  if not Owner or not Owner.SkillsComponent then
    return
  end
  local Weapon = Owner.MeleeWeapon
  local Source = Owner:GetSkill(SOURCE_SKILL_ID)
  if not Weapon or not Source then
    DebugPrint(string.format("[YumingSkill1Season01] 近战武器或技能 %d 未就绪，技能 %d 未添加", SOURCE_SKILL_ID, TARGET_SKILL_ID))
    return
  end
  self.SkillOwner = string.format("DNASeasonAffixUid_%d_YumingSkill1Season01", self.OwnerDNASeasonAffixUid or 0)
  local Code = Owner.SkillsComponent:ServerAddDynamicSkill(self.SkillOwner, TARGET_SKILL_ID, Source.SkillLevel, Source.SkillGrade, Weapon, true)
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

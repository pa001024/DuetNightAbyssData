require("UnLua")
local MonsterUtils = require("Utils.MonsterUtils")
local M = Class()
local WeaponMontageTagsConfig = {
  "Bow",
  "Cannon",
  "Claymore",
  "Crossbow",
  "Funnel",
  "Katana",
  "Machinegun",
  "Polearm",
  "Shotgun",
  "Sword",
  "Swordwhip"
}

function M:PreloadEnable()
  if self.Owner:IsPlayer() then
    return Const.EnablePlayerPreload
  end
  return true
end

function M:NeedPreloadAssets_Phantom()
  return Const.EnableDungeonPhantomPreload
end

function M:InitDistructableBody()
  self.Owner.DistructableBodyId = self:GetDistructableBodyId()
end

function M:GetDistructableBodyId()
  if not self.Owner:IsRealMonster() or self.Owner:IsPhantom() then
    return
  end
  local MonsterData = MonsterUtils.GetMonsterDataByOwner(self.Owner)
  return MonsterData and MonsterData.DistructableId
end

function M:GetPlayerWeaponMontageTagsByWeaponIds(WeaponIds)
  local OutWeaponMontageTags = {}
  if not WeaponIds then
    return OutWeaponMontageTags
  end
  for _, Id in pairs(WeaponIds) do
    local WeaponData = DataMgr.BattleWeapon[Id]
    if WeaponData then
      for _, Tag in pairs(WeaponData.WeaponTag) do
        if CommonUtils.HasValue(WeaponMontageTagsConfig, Tag) then
          table.insert(OutWeaponMontageTags, Tag)
        end
      end
    end
  end
  return OutWeaponMontageTags
end

function M:GetPlayerWeaponMontageTags()
  if not self.Owner:IsPlayer() or not self.Owner.InitSuccess then
    GWorld.logger.errorlog("主角预加载武器蒙太奇资源, 获取数据失败", self.Owner.CurrentRoleId, self.Owner.InitSuccess)
    return {}
  end
  local TmpWeaponIds = {}
  for _, Weapon in pairs(self.Owner.Weapons) do
    table.insert(TmpWeaponIds, Weapon.WeaponId)
  end
  return self:GetPlayerWeaponMontageTagsByWeaponIds(TmpWeaponIds)
end

function M:GetPhantomWeaponIds()
  local TmpWeaponIds = {}
  local Info = self.Owner.AvatarInfo
  if Info and Info.MeleeWeapon then
    table.insert(TmpWeaponIds, Info.MeleeWeapon.WeaponId)
  else
    table.insert(TmpWeaponIds, self.Owner:GetMeleeWeaponId())
  end
  if Info and Info.RangedWeapon then
    table.insert(TmpWeaponIds, Info.RangedWeapon.WeaponId)
  end
  if Info and Info.UltraWeapon then
    table.insert(TmpWeaponIds, Info.UltraWeapon.WeaponId)
  else
    table.insert(TmpWeaponIds, self.Owner:GetUltraWeaponId())
  end
  table.insert(TmpWeaponIds, self.Owner:GetCondemnWeaponId())
  return TmpWeaponIds
end

return M

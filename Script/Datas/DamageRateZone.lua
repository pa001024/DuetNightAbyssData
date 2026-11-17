local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DamageRateZone", {
  Abyss = {RateZone = "Abyss"},
  Almighty = {RateZone = "Almighty"},
  BossDown = {RateZone = "BossDown"},
  Enmity = {RateZone = "Enmity"},
  HeavyAttack = {
    RateZone = "HeavyAttack"
  },
  Level = {RateZone = "Level"},
  MultiShoot = {RateZone = "MultiShoot"},
  Normal = {RateZone = "Normal"},
  Phantom = {RateZone = "Phantom"},
  Rouge = {RateZone = "Rouge"},
  S0DamageRate = {
    RateZone = "S0DamageRate"
  },
  Skill1 = {RateZone = "Skill1"},
  Skill2 = {RateZone = "Skill2"},
  SkillSpeed = {RateZone = "SkillSpeed"},
  Strong = {RateZone = "Strong"}
})

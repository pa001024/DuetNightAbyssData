local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonAffixPool", {
  [201] = {
    AffixPoolId = 201,
    AffixPoolName = "UI_EquipCraft_TemperTabAttack"
  },
  [202] = {
    AffixPoolId = 202,
    AffixPoolName = "UI_EquipCraft_TemperTabDefense"
  },
  [203] = {
    AffixPoolId = 203,
    AffixPoolName = "UI_EquipCraft_TemperTabWeapon"
  },
  [204] = {
    AffixPoolId = 204,
    AffixPoolName = "UI_EquipCraft_TemperTabGeneral"
  },
  [205] = {
    AffixPoolId = 205,
    AffixPoolName = "UI_EquipCraft_TemperTabResource"
  },
  [211] = {
    AffixPoolId = 211,
    AffixPoolName = "UI_EquipCraft_TemperTabSupport"
  }
})

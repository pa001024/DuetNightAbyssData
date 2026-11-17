local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("WeaponCostumeTemplate", {
  [530110] = {
    SkinId = 3010201,
    WeaponAccessory = 10001,
    WeaponCostumeId = 530110,
    WeaponSpecialColor = 10001
  },
  [1020101] = {SkinId = 3010402, WeaponCostumeId = 1020101},
  [1020401] = {SkinId = 3010401, WeaponCostumeId = 1020401},
  [2060201] = {SkinId = 3010301, WeaponCostumeId = 2060201},
  [3010107] = {SkinId = 3010107, WeaponCostumeId = 3010107},
  [3010207] = {SkinId = 3010207, WeaponCostumeId = 3010207},
  [3010501] = {SkinId = 3010501, WeaponCostumeId = 3010501},
  [3010615] = {SkinId = 3010615, WeaponCostumeId = 3010615},
  [3010905] = {SkinId = 3010905, WeaponCostumeId = 3010905},
  [3011002] = {SkinId = 3011002, WeaponCostumeId = 3011002},
  [3011104] = {SkinId = 3011104, WeaponCostumeId = 3011104},
  [3011207] = {SkinId = 3011207, WeaponCostumeId = 3011207}
})

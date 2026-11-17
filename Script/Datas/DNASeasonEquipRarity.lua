local T = {}
T.RT_1 = {
  5,
  6,
  7
}
T.RT_2 = {
  1,
  2,
  3,
  4,
  5,
  6,
  7
}
T.RT_3 = {4}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipRarity", {
  [1] = {
    CraftTypes = T.RT_1,
    HasUniqueAffix = false,
    MinAffixCount = {0},
    RarityId = 1,
    RarityName = "UI_DNASeasonEquip_Rarity1",
    ShowRarityId = 1
  },
  [2] = {
    CraftTypes = T.RT_1,
    HasUniqueAffix = false,
    MinAffixCount = {1},
    RarityId = 2,
    RarityName = "UI_DNASeasonEquip_Rarity3",
    ShowRarityId = 3
  },
  [3] = {
    CraftTypes = T.RT_1,
    HasUniqueAffix = false,
    MinAffixCount = {2},
    RarityId = 3,
    RarityName = "UI_DNASeasonEquip_Rarity3",
    ShowRarityId = 3
  },
  [4] = {
    CraftTypes = T.RT_2,
    HasUniqueAffix = false,
    MinAffixCount = {3},
    RarityId = 4,
    RarityName = "UI_DNASeasonEquip_Rarity5",
    ShowRarityId = 5
  },
  [5] = {
    CraftTypes = T.RT_2,
    HasUniqueAffix = false,
    MinAffixCount = T.RT_3,
    RarityId = 5,
    RarityName = "UI_DNASeasonEquip_Rarity5",
    ShowRarityId = 5
  },
  [10] = {
    CraftTypes = T.RT_2,
    HasUniqueAffix = true,
    MinAffixCount = T.RT_3,
    RarityId = 10,
    RarityName = "UI_DNASeasonEquip_Rarity10",
    ShowRarityId = 10
  }
})

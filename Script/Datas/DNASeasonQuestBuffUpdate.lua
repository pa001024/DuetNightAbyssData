local T = {}
T.RT_1 = {
  [1] = 7000005
}
T.RT_2 = {
  [1] = 1
}
T.RT_3 = {
  [1] = 2
}
T.RT_4 = {
  [1] = 3
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonQuestBuffUpdate", {
  [101] = {
    DNASeasonBuffLevel = 1,
    DNASeasonBuffType = "GemPiece",
    DNASeasonBuffUpdateId = 101,
    DNASeasonDropBonusId = 1,
    DNASeasonDropBonusRate = 1500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [102] = {
    DNASeasonBuffLevel = 2,
    DNASeasonBuffType = "GemPiece",
    DNASeasonBuffUpdateId = 102,
    DNASeasonDropBonusId = 1,
    DNASeasonDropBonusRate = 3000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [103] = {
    DNASeasonBuffLevel = 3,
    DNASeasonBuffType = "GemPiece",
    DNASeasonBuffUpdateId = 103,
    DNASeasonDropBonusId = 1,
    DNASeasonDropBonusRate = 4500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_3
  },
  [104] = {
    DNASeasonBuffLevel = 4,
    DNASeasonBuffType = "GemPiece",
    DNASeasonBuffUpdateId = 104,
    DNASeasonDropBonusId = 1,
    DNASeasonDropBonusRate = 6000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_4
  },
  [111] = {
    DNASeasonBuffLevel = 1,
    DNASeasonBuffType = "SeasonCoin",
    DNASeasonBuffUpdateId = 111,
    DNASeasonDropBonusId = 2,
    DNASeasonDropBonusRate = 2000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [112] = {
    DNASeasonBuffLevel = 2,
    DNASeasonBuffType = "SeasonCoin",
    DNASeasonBuffUpdateId = 112,
    DNASeasonDropBonusId = 2,
    DNASeasonDropBonusRate = 4000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [113] = {
    DNASeasonBuffLevel = 3,
    DNASeasonBuffType = "SeasonCoin",
    DNASeasonBuffUpdateId = 113,
    DNASeasonDropBonusId = 2,
    DNASeasonDropBonusRate = 6000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_3
  },
  [114] = {
    DNASeasonBuffLevel = 4,
    DNASeasonBuffType = "SeasonCoin",
    DNASeasonBuffUpdateId = 114,
    DNASeasonDropBonusId = 2,
    DNASeasonDropBonusRate = 8000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_4
  },
  [121] = {
    DNASeasonBuffLevel = 1,
    DNASeasonBuffType = "SeasonExp",
    DNASeasonBuffUpdateId = 121,
    DNASeasonDropBonusId = 3,
    DNASeasonDropBonusRate = 2500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [122] = {
    DNASeasonBuffLevel = 2,
    DNASeasonBuffType = "SeasonExp",
    DNASeasonBuffUpdateId = 122,
    DNASeasonDropBonusId = 3,
    DNASeasonDropBonusRate = 5000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [123] = {
    DNASeasonBuffLevel = 3,
    DNASeasonBuffType = "SeasonExp",
    DNASeasonBuffUpdateId = 123,
    DNASeasonDropBonusId = 3,
    DNASeasonDropBonusRate = 7500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_3
  },
  [124] = {
    DNASeasonBuffLevel = 4,
    DNASeasonBuffType = "SeasonExp",
    DNASeasonBuffUpdateId = 124,
    DNASeasonDropBonusId = 3,
    DNASeasonDropBonusRate = 10000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_4
  },
  [131] = {
    DNASeasonBuffLevel = 1,
    DNASeasonBuffType = "EquipMaterial",
    DNASeasonBuffUpdateId = 131,
    DNASeasonDropBonusId = 4,
    DNASeasonDropBonusRate = 1500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [132] = {
    DNASeasonBuffLevel = 2,
    DNASeasonBuffType = "EquipMaterial",
    DNASeasonBuffUpdateId = 132,
    DNASeasonDropBonusId = 4,
    DNASeasonDropBonusRate = 3000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_2
  },
  [133] = {
    DNASeasonBuffLevel = 3,
    DNASeasonBuffType = "EquipMaterial",
    DNASeasonBuffUpdateId = 133,
    DNASeasonDropBonusId = 4,
    DNASeasonDropBonusRate = 4500,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_3
  },
  [134] = {
    DNASeasonBuffLevel = 4,
    DNASeasonBuffType = "EquipMaterial",
    DNASeasonBuffUpdateId = 134,
    DNASeasonDropBonusId = 4,
    DNASeasonDropBonusRate = 6000,
    DNASeasonId = 1,
    ResourceId = T.RT_1,
    ResourceNum = T.RT_4
  }
})

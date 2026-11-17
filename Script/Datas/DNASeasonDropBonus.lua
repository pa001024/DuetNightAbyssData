local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonDropBonus", {
  [1] = {
    DropBonusId = 1,
    DropBonusParam = {"7001001"},
    DropBonusType = "ResourceId"
  },
  [2] = {
    DropBonusId = 2,
    DropBonusParam = {"7000101"},
    DropBonusType = "ResourceId"
  },
  [3] = {
    DropBonusId = 3,
    DropBonusParam = {"7000000"},
    DropBonusType = "ResourceId"
  },
  [4] = {
    DropBonusId = 4,
    DropBonusParam = {
      "7000104",
      "7000105",
      "7000102",
      "7000103",
      "7000106"
    },
    DropBonusType = "ResourceId"
  }
})

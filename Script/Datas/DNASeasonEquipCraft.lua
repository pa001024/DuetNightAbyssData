local T = {}
T.RT_1 = {
  [1] = 1
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipCraft", {
  [1] = {
    Condition = 29006,
    CostItemCount = T.RT_1,
    CostItemId = {
      [1] = 7000104
    },
    CostPriceCount = 50000,
    CostPriceId = 7000101,
    CraftId = 1,
    MaxCount = 10
  },
  [2] = {
    Condition = 29006,
    CostItemCount = {
      [1] = 1,
      [2] = 1
    },
    CostItemId = {
      [1] = 7000104,
      [2] = 7000105
    },
    CostPriceCount = 500000,
    CostPriceId = 7000101,
    CraftId = 2
  },
  [3] = {
    Condition = 29011,
    CostItemCount = {
      [1] = 50
    },
    CostItemId = {
      [1] = 7000103
    },
    CostPriceCount = 600000,
    CostPriceId = 7000101,
    CraftId = 3
  },
  [4] = {
    Condition = 29006,
    CostItemCount = {
      [1] = 100,
      [2] = 5
    },
    CostItemId = {
      [1] = 7000102,
      [2] = 7000103
    },
    CostPriceCount = 300000,
    CostPriceId = 7000101,
    CraftId = 4,
    EnchantGrowthFactor = 1,
    EnchantGrowthMaxCount = 5
  },
  [5] = {
    CostItemCount = T.RT_1,
    CostItemId = {
      [1] = 7000106
    },
    CostPriceCount = 450000,
    CostPriceId = 7000101,
    CraftId = 5
  },
  [6] = {CraftId = 6},
  [7] = {
    CostPriceCount = 50000,
    CostPriceId = 7000101,
    CraftId = 7
  }
})

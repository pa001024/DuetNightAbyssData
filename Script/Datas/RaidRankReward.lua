local T = {}
T.RT_1 = {1, 100}
T.RT_2 = {101, 500}
T.RT_3 = {501, 1000}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RaidRankReward", {
  [1] = {
    RaidSeason = 1007,
    RangeReward = 10000000,
    RankId = 1,
    RankPercent = 1,
    RankRange = T.RT_1
  },
  [2] = {
    RaidSeason = 1007,
    RangeReward = 10000001,
    RankId = 2,
    RankPercent = 1,
    RankRange = T.RT_2
  },
  [3] = {
    RaidSeason = 1007,
    RangeReward = 10000002,
    RankId = 3,
    RankPercent = 1,
    RankRange = T.RT_3
  },
  [4] = {
    RaidSeason = 1008,
    RangeReward = 10000000,
    RankId = 4,
    RankPercent = 1,
    RankRange = T.RT_1
  },
  [5] = {
    RaidSeason = 1008,
    RangeReward = 10000001,
    RankId = 5,
    RankPercent = 1,
    RankRange = T.RT_2
  },
  [6] = {
    RaidSeason = 1008,
    RangeReward = 10000002,
    RankId = 6,
    RankPercent = 1,
    RankRange = T.RT_3
  }
})

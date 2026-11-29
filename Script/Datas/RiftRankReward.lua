local T = {}
T.RT_1 = {1, 200}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftRankReward", {
  [1] = {
    ID = 1,
    RankRange = {1, 1000},
    RankType = 1,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [2] = {
    ID = 2,
    RankRange = T.RT_1,
    RankSubType = 1,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [3] = {
    ID = 3,
    RankRange = T.RT_1,
    RankSubType = 2,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [4] = {
    ID = 4,
    RankRange = T.RT_1,
    RankSubType = 3,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [5] = {
    ID = 5,
    RankRange = T.RT_1,
    RankSubType = 4,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [6] = {
    ID = 6,
    RankRange = T.RT_1,
    RankSubType = 5,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [7] = {
    ID = 7,
    RankRange = T.RT_1,
    RankSubType = 6,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  }
})

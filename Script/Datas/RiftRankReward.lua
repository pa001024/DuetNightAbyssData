local T = {}
T.RT_1 = {1, 500}
T.RT_2 = {1, 200}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftRankReward", {
  [1] = {
    ID = 1,
    RankRange = T.RT_1,
    RankType = 1,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [2] = {
    ID = 2,
    RankRange = T.RT_2,
    RankSubType = 1,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [3] = {
    ID = 3,
    RankRange = T.RT_1,
    RankType = 1,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [4] = {
    ID = 4,
    RankRange = T.RT_2,
    RankSubType = 1,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [5] = {
    ID = 5,
    RankRange = T.RT_1,
    RankType = 1,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  },
  [6] = {
    ID = 6,
    RankRange = T.RT_2,
    RankSubType = 1,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  }
})

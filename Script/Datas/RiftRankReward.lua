local T = {}
T.RT_1 = {1, 1000}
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
  },
  [7] = {
    ID = 7,
    RankRange = T.RT_2,
    RankSubType = 2,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [8] = {
    ID = 8,
    RankRange = T.RT_2,
    RankSubType = 3,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [9] = {
    ID = 9,
    RankRange = T.RT_2,
    RankSubType = 4,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [10] = {
    ID = 10,
    RankRange = T.RT_2,
    RankSubType = 5,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [11] = {
    ID = 11,
    RankRange = T.RT_2,
    RankSubType = 6,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1001
  },
  [12] = {
    ID = 12,
    RankRange = T.RT_2,
    RankSubType = 2,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [13] = {
    ID = 13,
    RankRange = T.RT_2,
    RankSubType = 3,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [14] = {
    ID = 14,
    RankRange = T.RT_2,
    RankSubType = 4,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [15] = {
    ID = 15,
    RankRange = T.RT_2,
    RankSubType = 5,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [16] = {
    ID = 16,
    RankRange = T.RT_2,
    RankSubType = 6,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1002
  },
  [17] = {
    ID = 17,
    RankRange = T.RT_2,
    RankSubType = 2,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  },
  [18] = {
    ID = 18,
    RankRange = T.RT_2,
    RankSubType = 3,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  },
  [19] = {
    ID = 19,
    RankRange = T.RT_2,
    RankSubType = 4,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  },
  [20] = {
    ID = 20,
    RankRange = T.RT_2,
    RankSubType = 5,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  },
  [21] = {
    ID = 21,
    RankRange = T.RT_2,
    RankSubType = 6,
    RankType = 2,
    RewardMailID = 10091,
    RewardType = 1,
    SubSeasonID = 1003
  }
})

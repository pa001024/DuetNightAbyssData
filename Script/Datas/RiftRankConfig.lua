local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftRankConfig", {
  [1] = {
    Capacity = 1000,
    ID = 1,
    RankType = 1,
    ViewCapacity = 500
  },
  [2] = {
    Capacity = 1000,
    ID = 2,
    RankSubType = 1,
    RankType = 2,
    ViewCapacity = 200
  },
  [3] = {
    Capacity = 1000,
    ID = 3,
    RankSubType = 2,
    RankType = 2,
    ViewCapacity = 200
  },
  [4] = {
    Capacity = 1000,
    ID = 4,
    RankSubType = 3,
    RankType = 2,
    ViewCapacity = 200
  },
  [5] = {
    Capacity = 1000,
    ID = 5,
    RankSubType = 4,
    RankType = 2,
    ViewCapacity = 200
  },
  [6] = {
    Capacity = 1000,
    ID = 6,
    RankSubType = 5,
    RankType = 2,
    ViewCapacity = 200
  },
  [7] = {
    Capacity = 1000,
    ID = 7,
    RankSubType = 6,
    RankType = 2,
    ViewCapacity = 200
  },
  [8] = {
    Capacity = 200,
    ID = 8,
    RankSubType = 1,
    RankType = 3,
    ViewCapacity = 200
  },
  [9] = {
    Capacity = 200,
    ID = 9,
    RankSubType = 2,
    RankType = 3,
    ViewCapacity = 200
  },
  [10] = {
    Capacity = 200,
    ID = 10,
    RankSubType = 3,
    RankType = 3,
    ViewCapacity = 200
  }
})

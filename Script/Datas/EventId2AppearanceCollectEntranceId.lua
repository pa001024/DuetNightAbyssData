local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("EventId2AppearanceCollectEntranceId", {
  [103024] = {
    [1] = 1,
    [2] = 2,
    [3] = 3,
    [4] = 4,
    [5] = 5
  },
  [10302402] = {
    [1] = 6,
    [2] = 7,
    [3] = 8,
    [4] = 9,
    [5] = 10
  },
  [10302403] = {
    [1] = 11,
    [2] = 12,
    [3] = 13,
    [4] = 14,
    [5] = 15
  },
  [10302404] = {
    [1] = 16,
    [2] = 17,
    [3] = 18,
    [4] = 19,
    [5] = 20
  }
})

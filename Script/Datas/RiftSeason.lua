local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftSeason", {
  [1001] = {
    DNASeasonId = 1,
    DNASubSeasonId = 1001,
    DNASubSeasonNum = 1,
    EndTime = LocalTimeProxy(1798992000),
    SeasonName = "UI_Background_Des_1",
    StartTime = LocalTimeProxy(1794240000)
  },
  [1002] = {
    DNASeasonId = 1,
    DNASubSeasonId = 1002,
    DNASubSeasonNum = 2,
    EndTime = LocalTimeProxy(1802620800),
    SeasonName = "UI_Background_Des_1",
    StartTime = LocalTimeProxy(1799726400)
  },
  [1003] = {
    DNASeasonId = 1,
    DNASubSeasonId = 1003,
    DNASubSeasonNum = 3,
    EndTime = LocalTimeProxy(1806249600),
    SeasonName = "UI_Background_Des_1",
    StartTime = LocalTimeProxy(1803355200)
  }
})

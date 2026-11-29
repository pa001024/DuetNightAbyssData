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
    EndTime = LocalTimeProxy(1799596800),
    SeasonName = "UI_Background_Des_1",
    StartTime = LocalTimeProxy(1796054400)
  }
})

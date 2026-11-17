local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("EventId2RaidSeason", {
  [111001] = {
    EventEndTime = LocalTimeProxy(1770584400),
    EventId = 111001,
    EventStartTime = LocalTimeProxy(1769133600),
    RaidSeasonId = 1001
  },
  [111002] = {
    EventEndTime = LocalTimeProxy(1775768400),
    EventId = 111002,
    EventStartTime = LocalTimeProxy(1774317600),
    RaidSeasonId = 1002
  },
  [111003] = {
    EventEndTime = LocalTimeProxy(1780606800),
    EventId = 111003,
    EventStartTime = LocalTimeProxy(1779156000),
    RaidSeasonId = 1003
  },
  [111004] = {
    EventEndTime = LocalTimeProxy(1785445200),
    EventId = 111004,
    EventStartTime = LocalTimeProxy(1783994400),
    RaidSeasonId = 1004
  },
  [111005] = {
    EventEndTime = LocalTimeProxy(1785142800),
    EventId = 111005,
    EventStartTime = LocalTimeProxy(1780279200),
    RaidSeasonId = 1005
  },
  [111006] = {
    EventEndTime = LocalTimeProxy(1792789200),
    EventId = 111006,
    EventStartTime = LocalTimeProxy(1791338400),
    RaidSeasonId = 1006
  },
  [111007] = {
    EventEndTime = LocalTimeProxy(1796418000),
    EventId = 111007,
    EventStartTime = LocalTimeProxy(1794967200),
    RaidSeasonId = 1007
  },
  [111008] = {
    EventEndTime = LocalTimeProxy(1800090000),
    EventId = 111008,
    EventStartTime = LocalTimeProxy(1798596000),
    RaidSeasonId = 1008
  }
})

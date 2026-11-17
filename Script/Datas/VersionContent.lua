local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("VersionContent", {
  [130] = {
    EndTime = LocalTimeProxy(1780344000),
    RewardViewId = 100000130,
    StartTime = LocalTimeProxy(1772676000),
    Version = 130,
    VersionName = "EventVersionName_130"
  },
  [140] = {
    EndTime = LocalTimeProxy(1785182400),
    RewardViewId = 100000140,
    StartTime = LocalTimeProxy(1780344001),
    Version = 140,
    VersionName = "EventVersionName_140"
  },
  [150] = {
    EndTime = LocalTimeProxy(1788811200),
    RewardViewId = 100000150,
    StartTime = LocalTimeProxy(1785182401),
    Version = 150,
    VersionName = "EventVersionName_150"
  },
  [160] = {
    EndTime = LocalTimeProxy(1792454400),
    RewardViewId = 100000160,
    StartTime = LocalTimeProxy(1790553600),
    Version = 160,
    VersionName = "EventVersionName_160"
  },
  [170] = {
    EndTime = LocalTimeProxy(1796083200),
    RewardViewId = 100000170,
    StartTime = LocalTimeProxy(1792454401),
    Version = 170,
    VersionName = "EventVersionName_170"
  },
  [180] = {
    EndTime = LocalTimeProxy(1799712000),
    RewardViewId = 100000180,
    StartTime = LocalTimeProxy(1796083200),
    Version = 180,
    VersionName = "EventVersionName_180"
  }
})
